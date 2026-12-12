# Restrictions and symmetries of the intrinsic operators on matrices

**Research draft.** We use the setting of [the quadratic rank bound](SharpSpectrum.md). Let $T\in X\otimes Y\otimes Z$ be uniform in three distinguished modes of dimension $n$ over $k=\mathbb F_q$ of characteristic two. Let $U=\nabla D(T)$ be the [mixed discriminant gradient](../TensorGradientRanks/Gradient.md). Write $T_x$ for the first-mode slice at $x\in X^*$ and $V_y=U_y^{\mathsf T}$ for the transposed dual slice at $y\in X$. With $yx$ denoting the rank-at-most-one map $v\mapsto x(v)y$, set
$$
  \Phi_Y(yx)=T_x V_y,\qquad \Phi_Z(yx)=T_x^{\mathsf T} V_y^{\mathsf T},
  \qquad \Theta=\alpha\Phi_Y^*\Phi_Y+\beta\Phi_Z^*\Phi_Z .
$$
Here $(\alpha,\beta)\in k^2\setminus\{(0,0)\}$, and adjoints use $\langle A,B\rangle=\operatorname{tr}(AB)$. In particular
$$
 \langle\Theta(yx),wz\rangle
   =\alpha\operatorname{tr}(T_x V_y T_z V_w)
     +\beta\operatorname{tr}(T_x V_w T_z V_y).
 \tag{1}
$$
The second term follows by transposing and rotating the trace. Under a change of bases the two summands undergo the same scalar rescaling and conjugation by $\operatorname{Ad}_f$ for the first-mode change $f$. Write $\operatorname{Ad}_g(A)=gAg^{-1}$ and $\operatorname{ad}_H(A)=HA-AH$. All spaces and matrices in this note are over $k$.

**Theorem.** Fix $0<\epsilon\le1/10$. Except with probability $O_{q,\epsilon}(q^{-n})$, the following statements hold simultaneously for all coefficient pairs, for sufficiently large $n$. There is a constant $c_\epsilon>0$.

1. For $L,L'\le X$, $M,M'\le X^*$ all of dimension at least $\epsilon n$, the pairing
$$
     (A,B)\longmapsto\langle\Theta(A)-aA-b\operatorname{tr}(A)I,B\rangle
$$
has rank at least $c_\epsilon n^2$ on $(L\otimes M)\times(L'\otimes M')$ for all $a,b$.
2. If $\min_a\operatorname{rank}(H-aI)\ge\epsilon n$, then $[\operatorname{ad}_H,\Theta]$ has rank at least $c_\epsilon n^2$. If $g$ is invertible and satisfies the same distance condition, then $\operatorname{Ad}_g\Theta-\mu\Theta\operatorname{Ad}_g$ has rank at least $c_\epsilon n^2$ for every $\mu\in k$.
3. If $[\operatorname{ad}_H,\Theta]=0$ or $\operatorname{Ad}_g\Theta=\mu\Theta\operatorname{Ad}_g$, the corresponding $H$ or $g$ differs from a scalar by rank at most **one** when $\alpha\ne\beta$ and at most **two** when $\alpha=\beta$. In the group case $\mu=1$.

For $\alpha\ne\beta$, if the Lie centralizer in part 3 contains any nonscalar, it gives a distinguished line in $X$ or $X^*$ by deterministic polynomial-time linear algebra given $\Theta$ and fixed $q$. This last assertion is conditional. No nontriviality of the Lie centralizer is assumed in the theorem or deduced from it.

## 1. Two exposure bounds

Put $\eta=1/400$. By the [third moment estimate, §4](../TensorTraceExtensions/ThirdMoment.md), for each $y\ne0$ the probability that $V_y$ has rank less than $\eta n$ is at most $O_q(n^2)q^{3\eta n-2.01n}$. The union over $q^n-1$ labels costs $O_q(q^{-n})$. We therefore seek conclusions uniform over all candidate gradient lists of the requisite minimum rank. This lets us work with independent ordinary slices without conditioning on the gradient.

We use [the product rank lemma, §1](SharpSpectrum.md). For any fixed positive integer $l$ and $\gamma=\eta^2/(8l)$, a nonzero tensor $\sum A_i\otimes B_i$ of at most $2l$ terms in $\mathcal V\otimes\mathcal V$, with $\mathcal V$ of minimum nonzero rank at least $\eta n$, gives a map $C\mapsto\sum A_i C B_i$ of rank at least $\gamma n^2$. The proof there works unchanged for every fixed $l$.

### Rectangular restrictions with prescribed shifts

Set
$$
 l=\lceil1000/\epsilon^2\rceil,\quad
 \delta=\epsilon\gamma/(1000l),\quad t=\lfloor\delta n\rfloor,\quad
 m=\lfloor\epsilon n/4\rfloor,\qquad d=\lfloor mt/16\rfloor .
$$
Take a basis of $X^*$ including disjoint lists $x_1,\ldots,x_m$ and $z_1,\ldots,z_m$. Call the $z$ slices right slices and the $x$ slices left slices. Fix matrices $V_i,W_j$ for $1\le i,j\le t$ forming a jointly independent list of $2t$ matrices with span of minimum nonzero rank at least $\eta n$. We use an $mt$ by $mt$ matrix with entries
$$
 \alpha\operatorname{tr}(T_{x_b} V_i T_{z_e} W_j)
 +\beta\operatorname{tr}(T_{x_b} W_j T_{z_e} V_i)
 -R_{bi,ej}.
 \tag{2}
$$
For each basis, lists and coefficient pair, allow any preassigned family of at most $q^{6tn^2}$ rules for $R$. Each rule may use all ordinary slices outside the right list. It may also use the given lists and basis. Then with failure $q^{-\Omega_\epsilon(n^3)}$, (2) has rank at least $d$ simultaneously over all these choices.

Here are the details of the exposure argument. For any $l$ independent combinations $W'_j$ of the $W$ list, consider
$$
  \alpha W'_j T_{x_b}V_i+\beta V_i T_{x_b} W'_j,
    \qquad b\le m,\ i\le t,\ j\le l .
 \tag{3}
$$
For one $b$ every nonzero combination of its $lt$ expressions has rank at least $\gamma n^2$ as a map of $T_{x_b}$. Indeed its coefficient tensor is nonzero since $W'\otimes V$ and $V\otimes W'$ use disjoint blocks of a tensor basis. Grouping by $j$ uses at most $2l$ terms. Exposing left slices in order, the conditional probability of failing to add $lt$ dimensions at any step is at most
$$
       q^{lt+mlt-\gamma n^2}\le q^{-\gamma n^2/2}.
$$
This counts the combinations that could enter the previous span. If fewer than $m/4$ steps fail, (3) spans at least $lmt/2$ dimensions. A union over choices of combinations and failure locations gives exception at most $q^{lt}2^m q^{-\gamma n^2m/8}\le q^{-\gamma n^2m/10}$.

Condition on all slices outside the right list with this left bound holding. The shifts are now fixed for each rule. Expose right slices successively. While column rank is below $d$, an increment at most $t-l$ implies that some $l$ independent combinations of the new columns lie in the old span. For any such choice, the simultaneous linear part in the new slice has rank at least $lmt/2$ by (3) and nondegeneracy of the trace pairing. Thus the conditional probability, including the choices, is at most
$$
             q^{lt+ld-lmt/2}\le q^{-lmt/3}.
$$
If final rank is below $d$, at most $d/(t-l)\le m/8$ steps had larger increments. In particular at least $3m/4$ small increments occurred while the rank was below $d$. This costs at most $2^m q^{-lm^2t/4}\le q^{-14tn^2}$ for large $n$. Both failure estimates survive the union over $q^{2tn^2}$ lists, $q^{6tn^2}$ rules, and $q^{O(n^2)}$ choices of basis, frame positions and coefficients. This proves the rectangular assertion.

### Vanishing on a common large space of ordinary slices

There is a second bound when both sets of ordinary slices range over the same large space. Put $u=2$ if $\alpha\ne\beta$ and $u=3$ otherwise. Fix $v=32$. With failure $q^{-\Omega(n^2)}$, simultaneously for every subspace $M\le X^*$ of dimension at least $0.9n$ and every jointly independent matrix list $V_1,\ldots,V_u,W_1,\ldots,W_v$ with the same minimum rank condition, the expressions
$$
    \alpha\operatorname{tr}(T_x V_i T_z W_j)
      +\beta\operatorname{tr}(T_x W_j T_z V_i)
 \tag{4}
$$
cannot vanish for all $x,z\in M$ and all $i,j$.

To see this, take $p=\lceil0.9 n\rceil$ independent covectors in $M$ and write $C_1,\ldots,C_p$ for their ordinary slices. Test (4) for both orders of two different covectors. Since the two by two mixing matrix has determinant $\alpha^2-\beta^2$, when $\alpha\ne\beta$ vanishing forces both traces individually zero. In the equal case use only the sum. Thus for each earlier $C_b$ the coefficient matrices against a future slice are
$$
  W_j C_b V_i,\quad V_i C_b W_j
$$
in the unequal case, and their pairwise sums in the equal case. There are $s=2uv=128$ or $s=uv=96$ coefficients per slice respectively. A nonzero linear combination has rank at least $\gamma_0 n^2$ as a map on $C_b$ by disjointness of the tensor blocks and the product rank lemma with $l=64$, $\gamma_0=\eta^2/512$.

For fixed covectors and matrices expose $C_b$ in order. The probability conditional on the past that its coefficients fail to add all $s$ dimensions is at most $q^{s+ps-\gamma_0 n^2}\le q^{-\gamma_0 n^2/2}$. Except with probability $2^p q^{-\gamma_0 n^3/200}$ at most $n/100$ steps fail. At step $b$ with at most $n/100$ preceding failures, the conditional cost of all the required zero pairings is at most
$$
          q^{-s\max(0,b-1-n/100)} .
$$
Multiply these bounds along histories that never exceed the failure limit. This is legitimate since the count of preceding failures is known before the fresh slice. The probability of vanishing on those histories is at most
$$
                  q^{-s(0.89^2/2-o(1))n^2}.
$$
Even for $s=96$ the exponent coefficient tends to a number greater than $38$. The union over at most $q^{35n^2}$ lists of matrices, $q^{n^2}$ frames and $q^2$ coefficient pairs proves the claim.

## 2. Restrictions and commutators

For part 1 choose $t$ vectors $y_i$ in $L$ and $t$ vectors $w_j$ in $L'$ jointly independent. Similarly choose $m$ covectors in $M$ and $m$ in $M'$ jointly independent. These choices are possible since $2t,2m\le\epsilon n$. Substitute $V_{y_i},V_{w_j}$ for the matrix lists in (2). The initial minimum rank event ensures eligibility. The shifts in part 1 are prescribed by the chosen vectors and covectors and $a,b$, with $q^{O(n^2)}$ possibilities. Thus the restriction has rank at least $d$, which is at least $c_\epsilon n^2$ for $c_\epsilon=\epsilon\delta/100$ and large $n$.

For part 2 use the following elementary fact. If $F$ on $X^*$ is at distance at least $\epsilon n$ in rank from the scalars, we can find $m$ covectors $z_e$ with the $2m$ covectors $z_e,Fz_e$ jointly independent. Otherwise a maximal system spans a space $J$ of dimension less than $2m$. For $z\notin J$ maximality forces $Fz\in kz+J$. Comparing $z$ with $z+j$ for each $j\in J$ gives $Fj\in kz+J$ for every $z\notin J$. Since $J$ has codimension at least two this implies $FJ\subseteq J$. The quotient map preserves all lines and hence is scalar, contradicting the distance bound.

First let $F=H^{\mathsf T}$. Take a complement $D$ to the span of the $Fz_e$ containing all $z_e$. We can take $m$ independent $x_b$ with both $x_b,Fx_b$ in $D$, by the dimension bound $n-2m\ge m$. Complete the $x_b$ to a basis of $D$ and use the $Fz_e$ as right covectors. For $A=y_i x_b$, $B=w_j z_e$ and $2t$ independent $y_i,w_j$, the pairing of the Lie commutator with $B$ is
$$
 -\langle\Theta(A),\operatorname{ad}_H(B)\rangle
 -\langle\Theta(\operatorname{ad}_H(A)),B\rangle.
$$
Expand $\operatorname{ad}_H(yx)=(Hy)x-y(Fx)$. The term $\langle\Theta(y_i x_b),w_j(Fz_e)\rangle$ is exactly the unshifted block (2). Every other term uses ordinary slices in $D$. To prescribe them, in addition to the two main matrix lists and all slices in $D$, store $V_{Hy_i}$ and $V_{Hw_j}$ as arbitrary matrices. This takes at most $q^{2tn^2}$ choices, independent of how the actual gradient depends on the right slices. All parameters $H$, vectors, covectors and bases contribute only $q^{O(n^2)}$ choices. The resulting family of shift rules is within the bound of §1.

For the group case let $F=g^{\mathsf T}$ and choose $z_e,D$ in the same way, now taking independent $x_b$ with $x_b,F^{-1}x_b$ in $D$. Choose $y_i,g^{-1}w_j$ jointly independent. The relevant pairing is
$$
 \langle\Theta(A),\operatorname{Ad}_{g^{-1}}(B)\rangle
     -\mu\langle\Theta(\operatorname{Ad}_g(A)),B\rangle .
$$
The first term uses $y_i,g^{-1}w_j$ and $x_b,Fz_e$, exactly the main block. The second term uses $F^{-1}x_b,z_e$ in $D$ and two additional lists $V_{gy_i},V_{w_j}$, which are again included as arbitrary matrices in the shift rules. The rectangular assertion applies to both cases, proving part 2.

## 3. Exact symmetries

Write $H=aI+P$ in the case of Lie commutation. Part 2 allows $r=\operatorname{rank}P<\epsilon n$. Set $M=\ker P^{\mathsf T}$. For $x,z\in M$ and $w\in\ker P$ the commutator identity gives
$$
                \langle\Theta((Py)x),wz\rangle=0
                      \qquad (y\in X).
 \tag{5}
$$
For a group symmetry $g=aI+P$ with $r<\epsilon n$, necessarily $a\ne0$. Take $x,z\in M$ and $y,w\in\ker P$. Both $yx$ and $wz$ are fixed by conjugation under $g$, giving $(1-\mu)\langle\Theta(yx),wz\rangle=0$. Part 1 forces $\mu=1$. Allow $y$ arbitrary and keep $w\in\ker P$. Then $\operatorname{Ad}_g(yx)=yx+a^{-1}(Py)x$, so (5) holds in this case too.

If $r\ge u$ we can select $u$ independent vectors in $\operatorname{im}P$ and extend the list by $v=32$ vectors in $\ker P$, since $\dim\ker P\ge0.9n$. Their gradient slices are an eligible list for (4), and $\dim M\ge0.9n$. Equation (5) contradicts the vanishing bound of §1. This proves part 3. $\square$

## 4. Intrinsic lines and invariant subspaces

For $\alpha\ne\beta$ let
$$
           \mathfrak l=\{H:[\operatorname{ad}_H,\Theta]=0\}.
$$
On the event of the theorem every element has a unique expression $H=a(H)I+P(H)$ with $\operatorname{rank}P(H)\le1$. The scalar is linear. Indeed the difference between the scalar parts for a sum and the sum of the scalar parts has rank at most three, forcing equality for $n>3$. Homogeneity is immediate. Thus $\mathcal P=\{P(H):H\in\mathfrak l\}$ is a linear space of matrices of rank at most one.

If $\mathcal P\ne0$, either its images span a line or the images of its transposes span a line. Two rank-one maps whose sum has rank at most one must share an image line or a row line, by writing the maps as outer products. If two have distinct image lines they share a row line, and every other nonzero map shares it by comparison with at least one of those two. This proves the assertion. Prefer the image line in $X$ if both exist. This choice is intrinsic by conjugation covariance. Compute $\mathfrak l$ by linear equations, find the scalar on each basis element by rank tests, and compute both spans from the residual matrices. Even on unrestricted inputs the procedure can require uniqueness of the scalar for each basis element and require that one span be a line. If these checks hold, every linear combination has residual rank at most one, certifying the same intrinsic conclusion. This is deterministic polynomial time for fixed $q$ given the matrix of $\Theta$.

For the group of projective symmetries of $\Theta$ the analogous structural assertion holds. Normalize each $g$ by its unique scalar part so that it has the form $I+P$, $\operatorname{rank}P\le1$. In a product $(I+P)(I+Q)$ the deviation from $I$ has rank at most two, so the scalar part is still one by uniqueness and $n>3$. Hence $P+Q+PQ$ has rank at most one. If $P=yx$ and $Q=wz$ have independent column vectors and independent row covectors, then
$$
              P+Q+PQ=yx+(w+x(w)y)z
$$
has rank two. The same comparison as for the linear space gives an invariant line if a nonscalar group symmetry exists. This does not provide a procedure to find the group.

Part 1 also rules out invariance of the spaces of all maps with image in $L$, or of all maps vanishing on $L$, whenever $\epsilon n\le\dim L\le(1-\epsilon)n$. These two spaces are $L\otimes X^*$ and $X\otimes L^\perp$, trace-orthogonal complements. The rank of the map from either space to its ambient quotient after applying $\Theta$ is at least $c_\epsilon n^2$. The theorem makes no assertion about invariance of arbitrary subspaces of $\operatorname{End}(X)$.
