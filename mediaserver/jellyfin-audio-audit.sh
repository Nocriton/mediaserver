#!/usr/bin/env bash
# One-time, read-only loudness audit for Jellyfin movie files.
# Run this script on the Docker host, not inside the Jellyfin container.

set -Eeuo pipefail

readonly CONTAINER="${JELLYFIN_CONTAINER:-jellyfin}"

docker exec -i "$CONTAINER" bash -s <<'CONTAINER_SCRIPT'
set -Eeuo pipefail

readonly MEDIA_ROOT='/data/movies'
readonly REPORT_DIR='/config/audio-audit'
readonly FFMPEG='/usr/lib/jellyfin-ffmpeg/ffmpeg'
readonly FFPROBE='/usr/lib/jellyfin-ffmpeg/ffprobe'
readonly CANDIDATE_THRESHOLD='-28.0'

mkdir -p "$REPORT_DIR"
if ! mkdir "$REPORT_DIR/.lock" 2>/dev/null; then
  echo "An audio audit is already running or was not cleaned up: $REPORT_DIR/.lock" >&2
  exit 1
fi

cleanup() {
  rm -rf "$REPORT_DIR/.lock"
}
trap cleanup EXIT INT TERM

readonly STARTED_AT="$(date --iso-8601=seconds)"
readonly ALL_REPORT="$REPORT_DIR/movie-audio-loudness.tsv"
readonly CANDIDATE_REPORT="$REPORT_DIR/movie-audio-candidates.tsv"
readonly PROGRESS_FILE="$REPORT_DIR/progress.tsv"
readonly RUN_LOG="$REPORT_DIR/audit.log"

exec > >(tee -a "$RUN_LOG") 2>&1

mapfile -d '' -t files < <(
  find "$MEDIA_ROOT" -type f \( \
    -iname '*.mkv' -o -iname '*.mp4' -o -iname '*.m4v' -o \
    -iname '*.avi' -o -iname '*.ts' -o -iname '*.webm' \
  \) -print0
)

total="${#files[@]}"
printf 'status\tstarted_at\tupdated_at\tprocessed\ttotal\tcandidates\tcurrent_file\n' > "$PROGRESS_FILE"
printf 'running\t%s\t%s\t0\t%s\t0\t\n' "$STARTED_AT" "$STARTED_AT" "$total" >> "$PROGRESS_FILE"
printf 'path\tlanguage\ttitle\tcodec\tchannels\tduration_seconds\tsample_lufs\tstatus\n' > "$ALL_REPORT"
printf 'path\tlanguage\ttitle\tcodec\tchannels\tduration_seconds\tsample_lufs\trecommendation\n' > "$CANDIDATE_REPORT"

sanitize() {
  tr '\t\r\n' '   ' <<<"$1"
}

measure_at() {
  local file="$1"
  local start="$2"
  nice -n 15 "$FFMPEG" -hide_banner -nostats -ss "$start" -t 30 -v info -i "$file" \
    -map 0:a:0 -filter:a ebur128=peak=true -f null - 2>&1 \
    | awk '/^[[:space:]]*I:/ { value=$2 } END { if (value != "") print value }'
}

processed=0
candidates=0
for file in "${files[@]}"; do
  ((processed+=1))
  now="$(date --iso-8601=seconds)"
  printf 'running\t%s\t%s\t%s\t%s\t%s\t%s\n' \
    "$STARTED_AT" "$now" "$processed" "$total" "$candidates" "$(sanitize "$file")" > "$PROGRESS_FILE"

  duration="$($FFPROBE -v error -show_entries format=duration -of default=nokey=1:noprint_wrappers=1 "$file" 2>/dev/null || true)"
  meta="$($FFPROBE -v error -select_streams a:0 \
    -show_entries stream=codec_name,channels:stream_tags=language,title \
    -of default=nokey=1:noprint_wrappers=1 "$file" 2>/dev/null || true)"

  if [[ ! "$duration" =~ ^[0-9]+([.][0-9]+)?$ ]] || [[ -z "$meta" ]]; then
    printf '%s\t\t\t\t\t%s\t\tunsupported-or-no-audio\n' \
      "$(sanitize "$file")" "$(sanitize "$duration")" >> "$ALL_REPORT"
    continue
  fi

  mapfile -t meta_lines <<<"$meta"
  codec="${meta_lines[0]:-}"
  channels="${meta_lines[1]:-}"
  language="${meta_lines[2]:-und}"
  title="${meta_lines[3]:-}"

  # Three short samples reduce false positives from a quiet scene while keeping
  # this whole-library audit practical on the media server.
  mapfile -t starts < <(awk -v d="$duration" 'BEGIN {
    for (i = 0; i < 3; i++) {
      p = (i == 0 ? .15 : (i == 1 ? .50 : .85));
      s = d * p - 15;
      if (s < 0) s = 0;
      printf "%.3f\n", s;
    }
  }')

  values=()
  for start in "${starts[@]}"; do
    value="$(measure_at "$file" "$start")"
    [[ "$value" =~ ^-?[0-9]+([.][0-9]+)?$ ]] && values+=("$value")
  done

  if ((${#values[@]} == 0)); then
    printf '%s\t%s\t%s\t%s\t%s\t%s\t\tmeasurement-failed\n' \
      "$(sanitize "$file")" "$(sanitize "$language")" "$(sanitize "$title")" \
      "$(sanitize "$codec")" "$(sanitize "$channels")" "$duration" >> "$ALL_REPORT"
    continue
  fi

  lufs="$(printf '%s\n' "${values[@]}" | awk '{ sum += $1; count++ } END { printf "%.1f", sum / count }')"
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\tok\n' \
    "$(sanitize "$file")" "$(sanitize "$language")" "$(sanitize "$title")" \
    "$(sanitize "$codec")" "$(sanitize "$channels")" "$duration" "$lufs" >> "$ALL_REPORT"

  if awk -v value="$lufs" -v threshold="$CANDIDATE_THRESHOLD" 'BEGIN { exit !(value < threshold) }'; then
    ((candidates+=1))
    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\tsearch for a replacement release\n' \
      "$(sanitize "$file")" "$(sanitize "$language")" "$(sanitize "$title")" \
      "$(sanitize "$codec")" "$(sanitize "$channels")" "$duration" "$lufs" >> "$CANDIDATE_REPORT"
  fi
done

finished_at="$(date --iso-8601=seconds)"
printf 'status\tstarted_at\tupdated_at\tprocessed\ttotal\tcandidates\tcurrent_file\n' > "$PROGRESS_FILE"
printf 'completed\t%s\t%s\t%s\t%s\t%s\t\n' \
  "$STARTED_AT" "$finished_at" "$processed" "$total" "$candidates" >> "$PROGRESS_FILE"
echo "Completed: $processed files checked, $candidates candidates below $CANDIDATE_THRESHOLD LUFS."
CONTAINER_SCRIPT
