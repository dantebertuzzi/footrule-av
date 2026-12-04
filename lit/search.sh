#!/usr/bin/env bash
# Busca sistemática de literatura (OpenAlex + arXiv). Saída: lit/raw/*.json
set -u
mkdir -p raw
UA="footrule-av-litsearch/0.1"
q=(
 "pattern avoiding permutations displacement"
 "pattern-avoiding permutations Spearman footrule"
 "pattern avoiding permutations total displacement"
 "pattern avoiding permutations depth"
 "123-avoiding permutations fixed points excedances"
 "231-avoiding permutations fixed points"
 "132-avoiding permutations distribution statistic"
 "restricted permutations Spearman"
 "Spearman footrule Catalan"
 "footrule restricted permutations"
 "permutation statistic sum |pi(i)-i| avoiding"
 "Brownian excursion area pattern avoiding permutation"
 "Airy distribution permutations avoiding"
 "position value matrix pattern avoiding permutations"
 "displacement of entries in random pattern-avoiding permutations"
 "sum of squared displacements permutations Catalan"
)
i=0
for s in "${q[@]}"; do
  i=$((i+1))
  curl -s -A "$UA" -G "https://api.openalex.org/works" --data-urlencode "search=$s" \
       --data-urlencode "per-page=50" --data-urlencode "select=id,title,publication_year,doi,authorships" \
       -o "raw/oa_$i.json"
  curl -s -A "$UA" -G "http://export.arxiv.org/api/query" \
       --data-urlencode "search_query=all:\"$s\"" --data-urlencode "max_results=50" -o "raw/ax_$i.xml"
  echo "$i|$s" >> raw/queries.txt
  sleep 3
done
