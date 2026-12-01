sort input | uniq -c | sort -n | tail -n3 | awk '{print $2}' | perl -pe 's/\n/*/' | rev | cut -c2- | rev | bc -l
