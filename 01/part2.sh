sort input | uniq -c | sort -n | head -n3 | awk '{print $2}' | perl -pe 's/\n/*/' | rev | cut -c2- | rev | bc -l
