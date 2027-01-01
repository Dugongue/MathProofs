# Smaller second dimensions using pencils

**Theorem.** For $n\ge6$, $s\ge2$, the format $(n,2s,s(n-1))$ admits a nonempty open test with the same comparison and determinant conclusions as [Koszul](Koszul.md) in characteristic zero or characteristic greater than $\max(n,s)$. In particular $2s$ can grow arbitrarily slowly compared with $n$.

Use the same wedge map with $k=1$, projector trace $E$, and final slice-pair test. Replace the traced-word test by the following one. Write $E_{uv}$ for the $W$-matrix coefficients of $E$, acting on $V$. Form
$$
\Omega=\sum_{u,v}E_{uv}\otimes E_{vu}=\sum_\alpha X_\alpha\otimes Y_\alpha,
$$
$$
T=\sum_{\alpha,\beta}\operatorname{tr}(Y_\alpha X_\beta)X_\alpha Y_\beta,\qquad
C_j=\sum_\alpha X_\alpha\operatorname{tr}(Y_\alpha T^j),\quad 0\le j<n.
$$
The first contraction pairs the two $W$ endomorphisms by trace of their product, so these formulas are independent of basis and tensor expansion. Require the common commutant of $T,C_j$ to be scalar. As they transform by conjugation at $V$, their simultaneous intertwining equations recover the first comparison up to scalar whenever it exists. The rest of [Koszul](Koszul.md) applies, including nonemptiness of the final slice-pair test. It remains to prove the new rank condition on a nonempty open.

## A pencil calculation

Use indices $0,\ldots,n-1$. On one two-dimensional block take slices $s_i=v_i w_0+v_{i+1}w_1$ for $0\le i<n-1$, omitting tensor signs. Then
$$
E(v_i w_0)=(n-1-i)s_i,\qquad E(v_i w_1)=i s_{i-1}
$$
with out-of-range terms zero. Indeed, to invert the wedge map on $(v_i\wedge v_j)w_0$ with $j>i$, begin with $s_i\otimes v_j$. The residual $w_1$ wedge is canceled by adding $s_{j-1}\otimes v_{i+1}$ if needed, and the next residual involves only the inner indices from $i+1$ to $j-1$. Iteration terminates at a zero wedge. Only the first term has last factor $v_j$. For $j<i$ negate the expansion with indices exchanged, whose last factors all have index greater than $j$. This gives the first trace formula. Reversal of both bases gives the second.

Take $s$ copies independently conjugated at $V$ by diagonal matrices with independent successive ratios $t_{a,e}$ for copy $a$ and edge $e=(e,e+1)$ of the index path. Write
$$
A=\operatorname{diag}(n-1-i),\quad B=\operatorname{diag}(i),\quad
(R_a)_{e+1,e}=(n-1-e)t_{a,e},\quad (L_a)_{e,e+1}=(e+1)/t_{a,e},
$$
with other entries of $R_a,L_a$ zero. Then
$$
\Omega=s(A\otimes A+B\otimes B)+\sum_a(R_a\otimes L_a+L_a\otimes R_a).
$$
Thus $T$ is diagonal. Up to terms independent of the ratios it equals
$$
\sum_{a,b}c_{ab}(R_aL_b+L_bR_a),\qquad
c_{ab}=\operatorname{tr}(L_aR_b)=\sum_f w_f t_{b,f}/t_{a,f},\quad
w_f=(f+1)(n-1-f).
$$
For $a\ne b,e\ne f$ the monomial $t_{b,f}t_{a,e}/(t_{a,f}t_{b,e})$ has coefficient at vertex $i$ equal to $w_e w_f$ times the number of edges among $e,f$ incident with $i$. The two contributions interchange copies and edges together. For distinct vertices choose $e$ incident with exactly one and $f$ touching neither. Such $f$ exists since two vertices cannot cover the path for $n\ge6$. Thus $T$ has simple spectrum. Its first $n$ powers starting at the identity span all diagonal matrices. Consequently the $C_j$ span $A,B$ by trace pairing and independence of $A,B$.

## Moving one copy

Conjugate the first copy by $I+zZ$ where $Z_{ij}=1$ for $|i-j|\ge3$ and zero otherwise. Use primes for derivatives at zero. Every trace pairing between pencil coefficients has zero derivative, since the original matrices have bandwidth one and a product of two cannot reach distance three. In $T'$ only products of diagonal matrices or opposite shifts with a commutator inserted occur, so $T'$ is supported at distances at least three. The same holds for $(T^j)'$. Hence
$$
C_j'=[Z,C_j]/s
$$
at zero. Indeed all trace derivatives vanish and only the first copy contributes a moving diagonal coefficient. Choose a constant linear combination $C$ with $C(0)=B$. Conjugate all the outputs by $I-zZ/s$ so that $C'=0$ and the new derivative of $T$ is $\Delta=T'-[Z,T]/s$.

For $|i-j|\ge3$ take $e$ incident with $i$ and $f$ touching neither $i$ nor $j$. In $\Delta_{ij}$ the monomial above with $a=1,b\ne1$ has coefficient
$$
w_e w_f(1/s-\mathbf 1_{i=e}).
$$
Indeed the trace $c_{1b}$ supplies the ratio at $f$. In $[Z,R_1]L_b+L_b[Z,R_1]$ the term $ZR_1L_b$ would need $e$ incident with $j$, and $-L_bR_1Z$ contributes at the lower endpoint $i=e$. The middle terms with $Z$ between the shifts use different edge indices at distinct vertices and cannot supply the ratio at the same edge. The interchanged contribution requires $f$ at an endpoint and vanishes. The basis correction contributes $1/s$ times the original coefficient at $i$. This proves the formula, nonzero by the characteristic bound.

If a nonscalar common commuting matrix existed over the Laurent series field, subtract its first diagonal entry times the identity and scale to have nonzero constant coefficient and no negative powers. Commutation with $C$ makes its first two coefficients diagonal since $B$ is simple and $C'=0$. Commutation with the moving $T$ now forces equal constant diagonal entries along every edge $|i-j|\ge3$. This graph is connected since the two extreme vertices are adjacent and every vertex is adjacent to at least one extreme. The first diagonal entry is zero, a contradiction. This proves the open rank condition.
