#!/usr/bin/env bash
# Trabalhos que citam as referências-chave (OpenAlex cites:). Saída: raw/cit_*.json
UA="footrule-av-litsearch/0.1"
ids() { curl -s -A "$UA" "https://api.openalex.org/works/$1?select=id" | python3 -c "import json,sys;print(json.load(sys.stdin)['id'].split('/')[-1])"; }
declare -A K=( [elizalde_thesis]=W1500093560 [petersen_tenner]=W1971424194 [diaconis_graham]=W1600537614 )
K[miner_pak]=$(ids "doi:10.1016/j.aam.2013.12.004")
K[hrs1]=$(ids "doi:10.1002/rsa.20677")
K[elizalde_ejc]=$(ids "doi:10.37236/1804")
for k in "${!K[@]}"; do
  for p in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17; do
    curl -s -A "$UA" -G https://api.openalex.org/works --data-urlencode "filter=cites:${K[$k]}" \
      --data-urlencode "per-page=50" --data-urlencode "page=$p" \
      --data-urlencode "select=id,title,publication_year,doi,authorships" -o raw/cit_${k}_$p.json
    n=$(python3 -c "import json;print(len(json.load(open('raw/cit_${k}_$p.json'))['results']))")
    [ "$n" -lt 50 ] && break
    sleep 1
  done
  echo "$k ${K[$k]}"
done
