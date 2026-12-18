# Bypass pairs Q(al,ga) vs Q(ga,al)^T for al,ga>=2, al*ga<=t+1 (so p=t+1+al*ga<=2t+2)
for t in $(seq 3 14); do for al in $(seq 2 $((t+1))); do for ga in $(seq $al $((t+1))); do m=$((al*ga)); [ $m -gt $((t+1)) ] && continue
 a1=$((al-1)); b1=$((t+2-al+ga)); c1=$al; d1=$((t+1-al))
 a2=$((ga-1)); b2=$ga; c2=$((t+2+al-ga)); d2=$((t+1-ga))
 mx=$b1; [ $c2 -gt $mx ] && mx=$c2; cap=$((mx+4)); [ $cap -gt 40 ] && cap=40
 r=$(timeout 30 ./sse_bfsq 1 4 $cap 2 $a1 $b1 $c1 $d1 2 $a2 $b2 $c2 $d2 2>/dev/null | head -1)
 echo "t=$t p=$((t+1+m)) al=$al ga=$ga Q=[[$a1,$b1],[$c1,$d1]] Q'=[[$a2,$b2],[$c2,$d2]] : ${r:-timeout}"
done; done; done
echo BYPASS_COMPLETE
