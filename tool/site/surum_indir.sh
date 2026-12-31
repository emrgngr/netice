#!/usr/bin/env bash
# GitHub sürümündeki dosyaları indirir; "gh release download" ile aynı kullanım:
#   surum_indir.sh <etiket> [-p desen]... -D <klasör> [--clobber]
# gh her dosya için ayrı bir API isteği harcar (site yayını ~900 dosya); art arda yayınlarda saatlik
# istek sınırı dolup videolar eksik kalıyordu. Burada yalnız dosya listesi API'den alınır,
# dosyalar herkese açık adreslerinden iner.
set -uo pipefail
etiket=$1; shift
klasor=. ; desenler=()
while [ $# -gt 0 ]; do
  case "$1" in
    -p) desenler+=("$2"); shift 2 ;;
    -D) klasor=$2; shift 2 ;;
    --clobber) shift ;;
    *) echo "surum_indir: bilinmeyen seçenek $1" >&2; exit 2 ;;
  esac
done
depo=${GITHUB_REPOSITORY:-emrgngr/netice}
liste=$(mktemp); ayar=$(mktemp); hata=$(mktemp); trap 'rm -f "$liste" "$ayar" "$hata"' EXIT

listele() {
  local no sayfa=1 parca
  no=$(gh api "repos/$depo/releases/tags/$etiket" --jq .id 2>"$hata") || return 1
  : > "$liste"
  while :; do
    parca=$(gh api "repos/$depo/releases/$no/assets?per_page=100&page=$sayfa" --jq '.[]|[.name,.browser_download_url]|@tsv' 2>"$hata") || return 1
    [ -n "$parca" ] || return 0
    printf '%s\n' "$parca" >> "$liste"
    [ "$(printf '%s\n' "$parca" | wc -l)" -eq 100 ] || return 0
    sayfa=$((sayfa + 1))
  done
}
for deneme in $(seq 1 "${SURUM_DENEME:-15}"); do
  listele && break
  grep -q "HTTP 404" "$hata" && { echo "surum_indir: $etiket sürümü yok" >&2; exit 1; }
  [ "$deneme" -eq "${SURUM_DENEME:-15}" ] && { cat "$hata" >&2; exit 1; }
  echo "surum_indir: $etiket listesi alınamadı, bir dakika sonra yeniden denenecek" >&2; sleep 60
done

mkdir -p "$klasor"; say=0
while IFS=$'\t' read -r ad adres; do
  [ -n "$ad" ] || continue
  uygun=1
  if [ ${#desenler[@]} -gt 0 ]; then
    uygun=0
    for d in "${desenler[@]}"; do
      # shellcheck disable=SC2053
      [[ $ad == $d ]] && { uygun=1; break; }
    done
  fi
  [ $uygun = 1 ] || continue
  printf 'url = "%s"\noutput = "%s/%s"\n' "$adres" "$klasor" "$ad" >> "$ayar"; say=$((say + 1))
done < "$liste"
[ $say -gt 0 ] || { echo "surum_indir: $etiket içinde uygun dosya yok" >&2; exit 1; }
curl -sS --fail --location --parallel --parallel-max 8 --retry 5 --retry-delay 5 --retry-all-errors --config "$ayar" || { echo "surum_indir: $etiket dosyaları tam inmedi" >&2; exit 1; }
echo "surum_indir: $etiket, $say dosya"
