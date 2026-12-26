# Nonsemidecidable equality with a fixed Lovász number at every rational above two

Write
$$
B(G)=\inf_{k\ \mathrm{field}}\mathcal H_f(G;k)
$$
for the best fractional Haemers bound allowing every field.

**Theorem 1.** Fix any rational $q>2$. On an effective family of finite simple graphs with
$$
\alpha(G)=\lfloor q\rfloor,\qquad \vartheta(G)=q,
$$
it is not semidecidable whether $B(G)=q$. The same decision obstruction holds for $\xi_f(\overline G)=q$ and for $\mathcal H_f(G;k)=q$ at any fixed field of characteristic different from two. On each graph either all these parameters equal $q$, or all exceed it by a positive amount uniform over fields. There is no computable positive lower bound on that gap by graph order.

**Theorem 2.** Suppose in addition that $q$ is the Shannon capacity of a fixed graph $Y$ with
$$
\Theta(Y)=\vartheta(Y)=\mathcal H_f(Y;\mathbb Q)=\xi_f(\overline Y)=q,
$$
and both fractional witnesses are attained. Then the family can also be required to have **Shannon capacity exactly $q$**, with the same nonsemidecidability assertions for $B$, projective rank and characteristic-zero fractional Haemers bounds. This applies to every integer $q\ge3$, every half-integer at least $19/2$, and all sufficiently large rationals of each fixed denominator. For nonintegral $q$ no graph in this family attains Shannon capacity in a finite strong power. For integral $q$ all attain it in every power.

The proof transfers a rank obstruction while extending a vector certificate with a prescribed handle. These two parts can be checked independently.

## 1. The input graphs

For a graph $X$ let $\rho(X)$ be the infimum of $n/l$ over representations by rank-$l$ idempotents in dimension $n$ annihilating one another in both orders on edges. Over a field $k$ this equals $\mathcal H_f(\overline X;k)$ by factoring fitting matrices through the corresponding images. If the idempotents must be complex orthogonal projections the infimum is $\xi_f(X)$.

Use the complements $X$ of the graphs in [Undecidable sharpness of all-field Haemers bounds at known Shannon capacity three](../KnownCapacityHaemersSharpness/README.md). We state the needed properties. The input is a word of a fixed finitely presented group with undecidable word problem.

1. Each $X$ has real unit vectors $v_x$ orthogonal on edges with a common unit handle $h$ satisfying $\langle h,v_x\rangle=1/\sqrt3$. This holds independently of the word.
2. For a nontrivial word the infimum $\rho(X)$ is three for every field of characteristic different from two and in the projective model. The approximating models can use prime-field coefficients in the field case and rational orthogonal projections in the projective case.
3. For a trivial word $\rho(X)$ exceeds three by a positive gap uniform over **all** fields. The underlying contradiction holds in a product ring modulo sequences of negligible relative rank, even when the characteristic varies.

The words giving the second alternative are not recursively enumerable. Here and below the affirmative alternative is nontriviality of the word.

## 2. Extending the vector certificate

Write $q=N/m$ with $m\ge2$, $N\ge2m+2$ by scaling. Take the graph $H$ of [the uniform excess comparison](../EveryRationalHaemersThreshold/README.md) on $X$. Begin with the Kneser graph of $m$-sets of $[N]$ under disjointness. Reserve three labels $A$ and write $D$ for the other labels. For each $x$ add vertices $U_{x,P}$ for $(m-1)$-sets $P$ in $D$ and $W_{x,Q}$ for $(m-2)$-sets $Q$ in $D$. Join these to the Kneser vertices disjoint from $A\cup P$ and $A\cup Q$, respectively. Join $U_{x,P}$ and $W_{x,Q}$ for disjoint $P,Q$. Join $U_{x,P}$ and $U_{y,P'}$ for disjoint $P,P'$ whenever $xy$ is an edge of $X$. Set $G=\overline H$.

Choose three orthonormal vectors $e_i$, $i\in A$, whose sum is $\sqrt3 h$, enlarging the ambient space if necessary. This is possible by an isometry taking the normalized all-ones vector to $h$. Choose $e_i$ for $i\in D$ as new orthonormal coordinates orthogonal to all prior vectors. Write $e(S)=\sum_{i\in S}e_i$.

Assign to the three types of vertex the following vectors before normalization:
$$
S\mapsto e(S),\qquad
U_{x,P}\mapsto e(P)+v_x,\qquad
W_{x,Q}\mapsto e(Q)+\sqrt3 h-v_x.
$$
All have squared norm $m$ because $\|\sqrt3 h-v_x\|^2=2$. Each has inner product $m$ with $e([N])$. All edges give orthogonal pairs. Indeed the active parts of the two types at the same $x$ are orthogonal since $\langle v_x,\sqrt3 h-v_x\rangle=0$. The remaining orthogonalities are immediate from disjointness and the vector model on $X$. Dividing by $\sqrt m$ and using handle $e([N])/\sqrt N$ proves $\vartheta(G)\le q$.

## 3. A matching Lovász lower certificate

It suffices to use the induced complement of the Kneser graph. Let $M$ be the disjointness adjacency matrix on the $m$-sets and $s=\binom Nm$. Its least eigenvalue is at least $-a$ with $a=\binom{N-m-1}{m-1}$. For completeness let $V_i$ be the span of the functions $f_T(S)=\mathbf 1_{T\subseteq S}$ for $|T|=i$. They are nested by summing over one-element extensions and $V_m$ is the full space. We have
$$
Mf_T=\binom{N-m-i}{m-i}\sum_{R\subseteq T}(-1)^{|R|}f_R.
$$
Indeed the sum tests avoidance of $T$, and the coefficient counts disjoint sets containing $T$ in that case. Thus the eigenvalues on successive quotients are $(-1)^i\binom{N-m-i}{m-i}$, whose negative terms have magnitude at most $a$. The argument is over the reals.

Consequently $(I+M/a)/s$ is positive semidefinite with trace one and vanishes on edges of the complement. Its sum of entries is
$$
1+\frac{\binom{N-m}{m}}a=\frac Nm .
$$
This gives the usual Lovász lower bound directly. If $z_i$ are Gram vectors of this matrix and $u_i$ are unit vectors of any Lovász representation of the complement, then $\|\sum_i u_i\otimes z_i\|^2=1$ by orthogonality of the respective off-diagonal supports. For a handle with nonzero overlaps $c_i$, use $u_i/c_i$ instead. The squared norm is at most $\max_i |c_i|^{-2}$ while projection onto the handle gives $\sum_i z_i$ of squared norm $N/m$. Thus $\vartheta(G)=q$.

Disjoint $m$-sets give $\lfloor q\rfloor$ independent vertices of $G$. Since independence is at most the Lovász number, equality follows.


## 4. Rank comparison and deciding equality

The comparison theorem in [Nonsemidecidable fractional Haemers thresholds at every rational value above two](../EveryRationalHaemersThreshold/README.md) gives
$$
c_{N,m}\min\{1,(\rho(X)-3)_+\}
\le \rho(H)-q
\le \frac{(\rho(X)-3)_+}{m}
$$
for an absolute positive constant once $N,m$ are chosen. The estimate holds separately over every field, including characteristic two, with the **same constant** and also for orthogonal projections. Thus $B(G)$ equals $q$ for nontrivial words and exceeds it uniformly across fields for trivial words. The same alternatives apply to the other parameters stated in Theorem 1. An equality test accepting precisely the affirmative instances would semidecide nontriviality, proving the decision claim.

As in the comparison proof, upper-bound representations extend by padding and coordinate direct sums. They preserve prime-field witnesses and rational orthogonal witnesses, since rational subspaces admit rational orthogonal projections. A computable positive gap by graph order would permit enumerating these witnesses below $q$ plus a positive rational lower estimate for that gap. For $B$ it suffices to enumerate over the field of three elements. Success would be equivalent to nontriviality, a contradiction.

## 5. Fixing Shannon capacity as well

Take the join $Z=G\vee Y$, adding all edges across the parts. Each parameter $\rho(\overline Z)$ is the maximum of the corresponding two values. Indeed restrictions give the lower bounds. For the upper bound repeat representations to a common rank $l$ and pad the smaller ambient space with zeros up to the larger dimension. Across the parts there are no annihilation requirements. The two families can then occupy the same space. This works for each field separately, so the rational certificate on $Y$ is especially useful. It extends to every characteristic-zero field.

The Lovász number of the join is also the maximum. Two representations can share a handle by putting their orthogonal complements of the handle into separate summands. Hence
$$
q=\Theta(Y)\le\Theta(Z)\le\vartheta(Z)=q .
$$
Independence stays $\lfloor q\rfloor$ since $G$ already achieves that number. In the affirmative case rational witnesses for the graph $G$ approach $q$ and can be combined with the fixed witnesses for $Y$. In the negative case the uniform lower gap from $G$ persists over every field. The nonsemidecidability and gap arguments apply unchanged, using the rational field in the search for $B$.

For integer $q$ take $Y$ edgeless of order $q$. For the other promised cases use [Rational Shannon capacities with matching projective and Haemers certificates](../RationalSharpCapacity/README.md), which gives the rational and orthogonal witnesses along with the exact capacity, including $19/2$ on 42 vertices. If $q$ is nonintegral rational then $q^j$ is nonintegral for every positive integer $j$, excluding finite attainment. For integer $q$ the independent set of order $q$ already gives equality in every power. $\square$
