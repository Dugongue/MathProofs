# A single quartic syzygy suffices, even with zero cubic quotient

Work over $k=\mathbb F_3$. For $Q\subset S^2V$ define
$$
K(Q)=\ker\left( (S^2V\otimes Q)/\bigwedge^2 Q
\xrightarrow{\ \mathrm{mult}\ } S^4V\right),
$$
where $q\wedge r$ maps to $q\otimes r-r\otimes q$. This is the degree-four space of syzygies modulo the Koszul ones.

**Theorem.** Unrestricted special-linear three-tensor isomorphism reduces by a constant number of nonadaptive tests to asking whether some linear transporter $g:V\to V'$ of quadratic spaces $Q,Q'$ has prescribed sign on the single space $K(Q)\to K(Q')$. The tests may be restricted to
$$
n=\dim V\equiv2\pmod4,\qquad
\operatorname{codim}Q\equiv0\pmod2,\qquad VQ=S^3 V.
$$
In particular the displayed quartic map is onto. The ordinary transporter condition must be kept. The determinant question on abstract syzygy spaces alone has no such meaning. The reduction preserves an ordinary-equivalence promise. The reverse reduction on this restricted domain uses the commutative local multiplication table and one sign test. All dimensions are polynomial, with $n$ linear in the sum of the original mode sizes.

## Quartic determinant identity and a universal variant

Write $n=2h$, $m=\dim Q$, $v=\det g$ and $w=\det(g|_Q)$ with symmetric square understood. For the quartic map above the product of source and target determinants is
$$
(vw)^{m-h-1}
$$
up to fixed frame corrections. Indeed the three contributions before cancellation are $v^{(n+1)m}w^{\binom{n+1}{2}}$ from the tensor product, $w^{m-1}$ from the exterior relations and $v^{\binom{n+3}{3}}$ from the target. The last exponent has parity $h+1$ by the binomial formula modulo two. Since signs are their own inverses the formula follows. It also follows directly from the homogeneous Koszul determinant series.

When $m-h-1$ is even there is a **single-map** replacement for the previous degree-six transfer. Adjoin to the source $Q\oplus\bigwedge^2 V$, mapping to the same quartic target by restrictions of
$$
xy\mapsto x^3y+xy^3,\qquad x\wedge y\mapsto x^3y-xy^3 .
$$
These are natural linear maps by ternary Frobenius. The added determinant is $wv^{n-1}=wv$. Thus in both parities one can read orientation on the sum of kernel and cokernel of one quartic map. This improvement alone need not reduce the difficulty. We next force the unaugmented, surjective case by a reduction.

In every identity, use adapted bases on subquotients. To recover the sign in arbitrary frames take the determinant ratios of target to source basis changes. Concretely for a linear map take a kernel basis followed by lifts of an image basis in the domain and the same image basis followed by cokernel lifts in the target. The two image signs cancel. Apply the identical rule to the exterior relations. This computes all constant corrections from the two inputs separately.

## Encoding a character in the output alone

For a concise bilinear map $T:U\times B\to W$, write $u,b,w_0$ for the dimensions. For a transporter $h_0T=T'(f-,g-)$ we want the bit
$$
(\det f)^a(\det g)^c\det h_0,\qquad a,c\in\{0,1\}.
$$
If $au$ or $cb$ differs from $w_0$ modulo two, scaling the corresponding input and output by $-1$ flips the bit. Both signs then occur on every nonempty transporter set. In the reduction one can skip such characters as soon as ordinary equivalence has been ensured by any one test for both signs. Below we allow any $a,c$ with $au+cb$ even, including $a=c=0$ which always suffices for testing nonemptiness.

Use one index of type $U$ if $a=1$ and two otherwise, and similarly one or two of type $B$ according to $c$. Put $D_i=U,B$ respectively and $d_i=\dim D_i$. Add dummy indices with $D_i=0$. Choose a simple graph on these indices as follows.

* Pair the indices of odd $d_i$ arbitrarily, possible since $au+cb$ is even. Join each pair by a length-two path with its own new dummy intermediate vertex.
* If needed add a disjoint five-cycle of new dummy vertices to make the number of edges $e$ congruent to $w_0$ modulo two.
* Add isolated dummy vertices if needed to make $u+b+t+1$ even, where $t$ is the final index count.

Thus vertex $i$ has degree congruent to $d_i$ modulo two. The graph is triangle-free and no two nondummy vertices are adjacent. The number of indices is absolutely bounded.

Take pads $Y_i$ of distinct even dimensions $y_i>w_0+t+1$, of size $O(w_0+1)$, choosing the last large enough that
$$
n=u+b+\sum_i y_i+t+1\equiv2\pmod4.
$$
Define
$$
S=U\oplus B\oplus\bigoplus_iY_i,\qquad
M=S\oplus\bigoplus_i k x_i\oplus k z,
$$
$$
N=W\oplus\bigoplus_i(D_i\oplus Y_i)_{x_i}
\oplus\bigoplus_i(Y_i)_z\oplus k^{e}.
$$
Use the following symmetric bilinear map $M\times M\to N$ with all unspecified products zero:
$$
U B=T,\qquad s x_i=\operatorname{pr}_{D_i\oplus Y_i}s,\qquad
s z=\operatorname{pr}_{\oplus Y_i}s,\qquad
x_i x_j=e_{ij}\quad(ij\text{ an edge}).
$$
Each displayed output is in its own summand. The output span is $N$, whose dimension $w_0+\sum d_i+2\sum y_i+e$ is even.

## Intrinsic recognition and determinants

The vectors with multiplication rank at most $w_0+t+1$ are exactly $S$. Every marker component acts injectively on at least one pad into the direct sum of its two copies. Inside $S$ the product span is $W$ and the radical is $R=\bigoplus Y_i$ by conciseness. On $R$ a marker $\sum c_i x_i+c_z z$ modulo $S$ acts with kernel the sum of the pads for which both $c_i$ and $c_z$ vanish.

The maximal proper kernels in this family are exactly the sums omitting one pad, distinguished by dimension. Their corresponding nonzero marker vectors are precisely the nonzero elements of the individual lines $k x_i$ modulo $S$, since $t\ge2$. Intersecting the appropriate kernels recovers each pad. The remaining one-dimensional marker quotient has a scalar $c_z$ under any transporter. No distinguished lift of that quotient is required.

For each nondummy index multiplication by its marker on $S$ modulo $W$ has kernel the kernel of the indicated projection. Its image of the kernel in $S/R$ is the opposite side. Thus both sides are recovered and every transporter induces an original triple $f,g,h_0$. Conversely each original transporter extends by fixing markers and pads, using the indicated maps on the corresponding output copies and fixing the edge outputs.

Write $c_i$ for the marker scalars and $P_i$ for the pad maps. In the filtration of $N$, first $W$ contributes $\det h_0$. Modulo $W$, the outputs from the $x_i$ acting on $S$ contribute
$$
\prod_i c_i^{d_i+y_i}\det(f_i)\det(P_i),
$$
where $f_i$ is the corresponding side map or the empty map of determinant one. The remaining outputs of $S M$ contribute $c_z^{\sum y_i}\prod_i\det(P_i)$, since added $x_i$ components disappear in this quotient. Finally the edge outputs modulo $S M$ contribute $\prod_i c_i^{\deg i}$. Shifts by $S$ have disappeared at each stage. Pad signs occur twice, and all scalar exponents are even. Thus the determinant on $N$ alone is exactly the required bit.

## Annihilator and the vanishing cubic quotient

Put $V=M$ and $Q=\ker(S^2M\to N)$. Transporting this subspace is equivalent to transporting the symmetric product with its forced output map. Moreover
$$
\det(g_M)\det(g_Q)=\det(g_N)
$$
in adapted frames because $\det(S^2g_M)=\det(g_M)^{n+1}$ and $n$ is even.

Consider the graph on basis variables joining pairs with possibly nonzero product. It has no loops and no triangles. Indeed the original variables give a bipartite graph, each marker $x_i$ sees only its own pad and at most one original side, and adjacent markers never share an original side or pad. The common marker $z$ sees only the mutually nonadjacent pads. The marker graph itself is triangle-free. Hence every cubic monomial has a quadratic divisor in $Q$, including monomials with a repeated variable. This proves $VQ=S^3V$. Since the codimension is even, $m-h-1$ is odd and the plain quartic identity recovers the desired bit from $K(Q)$ alone.

Finally the determinant triples of ordinary tensor transporters form an empty set or an affine binary subspace. A nonempty such subspace contains the identity exactly when every nonzero character admits positive sign. Pass first to the minimal supports of all modes, since unused complements supply free signs independently. For any relevant character choose a selected mode as output and dualize the others. Apply the preceding construction, skipping automatic signs as explained above. Two opposite tests on the output-only character ensure nonemptiness if needed. Zero tensors and mismatched support dimensions are immediate. This proves the claimed constant-query reduction.

Conversely in the stated congruences the unital algebra with tangent $V^*$, radical square $Q^*$ and multiplication dual to the inclusion has even dimension. Its algebra orientation is $vw$ by the radical filtration. For any multiplication isotopy $(F,G,H)$ evaluation at the unit gives $(L_s\sigma,R_t\sigma,L_sR_t\sigma)$ for an algebra isomorphism $\sigma$ and units $s,t$. Unit multipliers have determinant one by even dimension and the radical filtration, so each determinant equals the algebra orientation. A simultaneous target basis change adjusts any prescribed sign. Thus the single-syzygy test reduces back to special-linear tensor isomorphism.

The theorem isolates a remaining problem with no cubic quotient and no quartic cokernel. It supplies neither a small flag in the syzygy space nor a method to infer its sign from dimensions.
