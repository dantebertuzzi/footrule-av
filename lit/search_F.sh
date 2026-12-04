#!/usr/bin/env bash
# Busca direcionada: o funcional F (mínimo da excursão em janela simétrica) e leis-limite em 132.
UA="footrule-av-litsearch/0.1"; mkdir -p rawF; : > rawF/queries.txt
q=(
 "Brownian excursion minimum over window around midpoint"
 "Brownian excursion local minimum symmetric interval"
 "integral of minimum of Brownian excursion"
 "Brownian excursion last passage before midpoint first passage after"
 "tunnels Dyck path distance from center limit"
 "tunnels Dyck paths asymptotic distribution"
 "132-avoiding permutations limit law"
 "132-avoiding permutations Brownian excursion"
 "312-avoiding permutations scaling limit statistic"
 "rank of a 132-avoiding permutation"
 "Dyck path height at middle sum of minima"
 "excursion meander decomposition at time one half functional"
 "total displacement random 132-avoiding permutation"
 "pattern-avoiding permutations distance from anti-diagonal fluctuations"
)
i=0
for s in "${q[@]}"; do i=$((i+1))
  curl -s -A "$UA" -G https://api.openalex.org/works --data-urlencode "search=$s" --data-urlencode "per-page=40" \
    --data-urlencode "select=title,publication_year,doi,authorships" -o rawF/oa_$i.json
  curl -s -A "$UA" -G http://export.arxiv.org/api/query --data-urlencode "search_query=all:\"$s\"" \
    --data-urlencode "max_results=40" -o rawF/ax_$i.xml
  echo "$i|$s" >> rawF/queries.txt; sleep 3
done
