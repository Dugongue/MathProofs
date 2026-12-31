# Multiplicity recognition of symmetry-characterized graphs in all sufficiently large orders

**Theorem.** There exists an absolute $N$ such that the following holds for every $n>N$. Let $X$ be a simple undirected graph on $n$ vertices characterized by its symmetries in the sense of [Grochow and Urisman, §1.1](https://arxiv.org/pdf/2606.26244v2#page=7). Let $Y$ be any simple undirected graph on $n$ vertices. If the full complex orbit modules of $X$ and $Y$ have the same irreducible multiplicities, then $Y$ is isomorphic to $X$ or its complement.

This gives an asymptotic answer to both parts of [Open Question 1.8](https://arxiv.org/pdf/2606.26244v2#page=10) up to complementation. The ambiguity is unavoidable since complementation preserves the entire automorphism group. We leave the bounded exceptional orders unresolved and make no assertion about a fixed degree cutoff.

The main point is to recognize the almost simple actions. For actions of Lie type we recover the characteristic from the order of the group. The characteristic parts of the group order and the vertex count, or the vertex count minus one, then distinguish the geometries except for the symplectic and parabolic pair. For that pair we detect a transvection by its cycle type.

## 1. Reduction to primitive rank three

Write $G=\operatorname{Aut}(X)$, $H=\operatorname{Aut}(Y)$. The orbit modules are $\mathbb C[S_n/G]$ and $\mathbb C[S_n/H]$. By [Grochow and Urisman, Theorem 6.5 and Corollary 6.6](https://arxiv.org/pdf/2606.26244v2#page=33), the groups have the same cycle index. Indeed the multiplicities give averages of all irreducible characters by Frobenius reciprocity, hence all cycle-type probabilities. The identity probability gives the order. In particular the two groups have the same order, the same number of transpositions, and the same numbers of orbits on points and on ordered pairs by the first two moments of the fixed-point count.

We use the [prime-power and three-orbit theorem](../TensorSubrankAndGraphSymmetry/GraphSymmetry.md), including its §1 for stars and imprimitive actions. We recall the reduction. The symmetry hypothesis says that every union of $G$-orbits on unordered pairs is the edge set of a graph isomorphic to $X$, its complement, the empty graph or the complete graph. The last two graphs are detected by group order $n!$. In the nontrivial case this leaves either two or three pair orbits, since a strictly increasing chain of nonempty proper unions has at most two distinct sizes. The preceding theorem treats all sufficiently large prime powers, all sufficiently large three-orbit cases, and the intransitive and imprimitive cases. It therefore suffices to suppose $n$ is not a prime power and $G$ is primitive with two orbits on unordered pairs.

Each unordered-pair orbit contributes either one self-paired orbital or two mutually reversed orbitals on ordered pairs. Counting the diagonal, the rank is three, four or five. Rank five would exclude involutions since any involution interchanges two distinct points. The group would then be solvable by the Feit–Thompson odd-order theorem (*Solvability of Groups of Odd Order*, Pacific J. Math. 13, 1963). A nontrivial solvable primitive group has prime-power degree, because a minimal nontrivial normal subgroup is elementary abelian, transitive by primitivity, and regular by commutativity. Rank four is excluded by [Allen, *Strongly Regular Graphs of Rank Four*, Theorem 2.3](https://arxiv.org/pdf/2510.25410v2#page=6). In a non-affine primitive rank-four group all orbitals are self-paired apart from an exception of degree 36. This would give three unordered-pair orbits. The non-affine hypothesis holds since affine degree is a prime power.

Thus $G$ and $H$ are transitive of rank three, and $Y$ is nontrivial. Also $H$ is primitive. Indeed a rank-three imprimitive action has within-block and between-block pairs as its two off-diagonal orbitals. Then $Y$ is a union of equal cliques or its complement, and $H$ contains transpositions. A primitive group containing a transposition must be $S_n$, since the connected components of the graph of conjugate transpositions form a block system, and transpositions on a connected graph generate $S_n$. This would contradict the rank of $G$.

Both groups are 2-closed, since their orbitals are precisely the diagonal, ordered edges and ordered distinct nonedges. The [rank-three classification in Skresanov, Theorem 1](https://arxiv.org/pdf/2007.14696#page=2) leaves the square grid or an almost simple action. For the latter we use [Wang, Vasil’ev and Revin, Propositions 1–3, pp. 44–45](https://www.mathnet.ru/php/getFT.phtml?jrnid=timm&option_lang=eng&paperid=2150&what=fullt#page=9), abbreviated WVR. Their hypothesis that the socle is unchanged by 2-closure holds automatically. After discarding finitely many degrees we have, up to complementation,

- the grid $H(2,s)$ on $s^2$ vertices,
- the triangular graph on the $\binom{s}{2}$ unordered pairs of $s$ symbols,
- the Lie-type actions of WVR Proposition 3, treated below.

The grid has group order $2(s!)^2$ and the triangular graph has group order $s!$ for large $s$. The ratios $\log|G|/(\sqrt n\log n)$ tend to $1$ and $1/\sqrt2$, respectively, by Stirling's formula. They tend to zero for the Lie-type actions by the formulas below. This separates the three cases. Within either of the first two, $n$ already fixes the graph up to complement.

## 2. Lie-type order formulas and recovery of the prime

Write $q=p^f$ for the field parameter, using $q^2$ as the size of the vector-space field in the unitary case. Write $M$ for the full group order. We use the following order data from WVR Proposition 3 and §1, together with the [simple group orders in Köster, Table A.1](https://d-nb.info/1130148572/34#page=61). Here $m$ in the linear and unitary families denotes vector dimension, and $r$ in the symplectic and orthogonal families denotes Lie rank.

| Family | $M$ |
|---|---|
| Linear, $m\ge4$ | $cfq^{m(m-1)/2}\prod_{i=2}^m(q^i-1)$, with $c=2$ for $m=4$ and $1$ otherwise |
| Unitary, $m\ge4$ | $2fq^{m(m-1)/2}\prod_{i=2}^m(q^i-(-1)^i)$ |
| Symplectic or odd orthogonal, $r\ge2$ | $fq^{r^2}\prod_{i=1}^r(q^{2i}-1)$ |
| Even orthogonal, $r\ge3$, sign $\epsilon=\pm1$ | $cfq^{r(r-1)}(q^r-\epsilon)\prod_{i=1}^{r-1}(q^{2i}-1)$ |
| $E_6$ | $fq^{36}\prod_{i\in\{2,5,6,8,9,12\}}(q^i-1)$ |

For the even orthogonal row $c=2$ on singular points, $c=1$ on a half-spin family for $r=5$, and $c=2$ or $1$ on the nonsingular action at $q=2$ or $3$, respectively. To explain the multipliers, the projective general linear and unitary groups restore the diagonal factors of the simple orders. The duality in dimension four doubles the linear group and the unitary field has $2f$ automorphisms. For the projective symplectic similitudes and projective odd orthogonal group the linear orders both equal the symplectic order. For even orthogonal singular points one uses the full semisimilarities modulo scalars, giving $f$ times the isometry order. All multipliers occur since scaling preserves Witt type in even dimension. A choice of half-spin family removes the interchange of the two families. At $q=3$ the nonsingular action keeps a fixed norm type and loses the nonsquare multiplier. The corresponding isometry and simple orders are given in [Cameron, *Classical Groups*, Chapter 6](https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/cg.pdf#page=65). The $E_6$ action includes inner-diagonal and field automorphisms. In particular these formulas give $\log M=O((\log n)^2)$, since the vertex counts in §§3–4 grow at least exponentially in the dimension times $\log q$, with absolute constants for large degrees.

**Claim.** For all sufficiently large degrees in this list, $p$ is the unique prime $\ell$ maximizing the prime-power part $\ell^{v_\ell(M)}$.

For a uniform estimate, let $x=\pm q$ or $q^2$ and consider the $\ell$-part of $\prod_{i=1}^k(x^i-1)$ with $\ell\ne p$, taking absolute values. For odd $\ell$ let $d$ be the order of $x$ modulo $\ell$. Only multiples of $d$ contribute, and
$$
v_\ell(x^{dj}-1)=v_\ell(x^d-1)+v_\ell(j).
$$
This follows by the binomial theorem, separating the prime-to-$\ell$ and $\ell$-power factors of $j$. Thus the $\ell$-part is at most $(|x|+1)^k k!$. For $\ell=2$ and $q$ odd, $v_2(x^i-1)=v_2(x-1)$ for odd $i$, and for even $i$ it is $v_2(x^2-1)+v_2(i)-1$ by repeated squaring. For $x=\pm q$, one of $q-1,q+1$ has 2-part two, so the product's 2-part is at most $(2(q+1))^k k!$. For $x=q^2$, use $v_2(x^i-1)=v_2(q^2-1)+v_2(i)$ to obtain the same bound.

These estimates apply with $k=m$ for the linear and unitary rows, $k=r$ with $x=q^2$ for the symplectic and orthogonal rows, and $k=12$ with $x=q$ for $E_6$. For even orthogonal groups use $q^r-\epsilon\mid q^{2r}-1$. The remaining multiplier is at most $2f$. As $k\to\infty$ the base-$q$ logarithm of every cross-characteristic prime part is $O(k\log(k+1))$ uniformly since $f\le\log_2 q$, whereas the defining prime contributes a quadratic exponent.

For fixed dimension and $q\to\infty$, the bounds are $O(fq^m)$ in the linear and unitary cases, $O(fq^{2r})$ for symplectic and orthogonal, and $O(fq^{12})$ for $E_6$. The defining exponents are strictly larger except for $r=2$ symplectic or odd orthogonal and $r=3$ even orthogonal. For $r=2$ the product is $(q^2-1)^2(q^2+1)$. An odd prime divides only one of $q-1,q+1,q^2+1$, giving part $O(q^2)$, and the 2-part bound above suffices. For $r=3$ the product equals the product of the dimension-four linear or unitary row. The resulting $O(fq^4)$ is smaller than $q^6$. This proves the claim, since any unbounded sequence of exceptions would have a subsequence with fixed dimension or dimension tending to infinity.

Thus both groups must have the same defining characteristic. We separate the actions according as $p$ divides $n$ or not.

## 3. The actions with $p\mid n$

These are WVR Proposition 3, cases 5, 8, 9, 15 and 16. We use the standard point counts of the nonsingular geometries, as in [Bamberg, Giudici, Lansdown and Royle, §3.2](https://arxiv.org/pdf/2211.02326#page=7) and [Allen, Example 1.1](https://arxiv.org/pdf/2510.25410v2#page=1). In even orthogonal dimension over $\mathbb F_3$ one takes one of two equally numerous norm types, interchanged by a similitude. For the odd-dimensional hyperplane actions the counts are also obtained from the orthogonal stabilizer index.

| Action | $n$ | $a=v_p(n)$ |
|---|---|---|
| Unitary nonsingular points, $q=2$ | $2^{m-1}(2^m-(-1)^m)/3$ | $m-1$ |
| Even orthogonal, $q=2$ | $2^{r-1}(2^r-\epsilon)$ | $r-1$ |
| Even orthogonal, $q=3$ | $3^{r-1}(3^r-\epsilon)/2$ | $r-1$ |
| Odd orthogonal, $q=3$ | $3^r(3^r+\epsilon)/2$ | $r$ |
| Hyperplanes for the symplectic group, $q=4,8$ | $q^r(q^r+\epsilon)/2$ | $fr-1$ |

In the last two rows $\epsilon$ denotes the sign of the hyperplane. For the last row the stabilizer inside $\mathrm{Sp}_{2r}(q)$ is the full orthogonal group of that type, with the same index as in the table.

Since $q$ is bounded here, $a\to\infty$ as the degree grows. The ratio $n/p^{2a}$ tends in the five rows to
$$
2/3,\qquad 2,\qquad 3/2,\qquad 1/2,\qquad 2,
$$
respectively. For the only repeated limit the ratio $v_2(M)/a^2$ tends to $1$ in the second row, and to $1/f$ in the last row, giving $1/2$ or $1/3$. Thus even the two field choices in the last row are separated. Once the row and field are known, $a$ determines the dimension and $n$ determines any remaining sign.

## 4. The actions with $p\nmid n$

Define the numerical invariants
$$
t=v_p(n-1),\qquad R=\frac{v_p(M)-v_p(t)}{t},\qquad L=\log_{p^t} n,
$$
where $t>0$ in every row below. The following table gives the vertex counts, the ratio $t/f$, and the leading values $R_0,L_0$ used for comparison. Here $J$ denotes the Grassmann graph of two-dimensional subspaces, $U$ the Hermitian polar point graph, $B,C$ the parabolic and symplectic polar point graphs, and $D$ the even orthogonal polar point graphs.

| Graph | $n$ | $t/f$ | $R_0$ | $L_0$ |
|---|---|---|---|---|
| $J_m$, $m\ge4$ | $(q^m-1)(q^{m-1}-1)/((q^2-1)(q-1))$ | $1$ | $m(m-1)/2$ | $2m-4$ |
| $U_m$, $m\ge4$ | $(q^m-(-1)^m)(q^{m-1}+(-1)^m)/(q^2-1)$ | $2$ | $m(m-1)/4$ | $m-3/2$ |
| $B_r,C_r$, $r\ge2$ | $(q^{2r}-1)/(q-1)$ | $1$ | $r^2$ | $2r-1$ |
| $D_r^\epsilon$, $r\ge3$ | $(q^r-\epsilon)(q^{r-1}+\epsilon)/(q-1)$ | $1$ | $r(r-1)$ | $2r-2$ |
| Maximal singular subspaces for $\mathrm{PSU}_5(q)$ | $(q^3+1)(q^5+1)$ | $3$ | $10/3$ | $8/3$ |
| Half-spin $D_{5,5}$ | $\prod_{i=1}^4(q^i+1)$ | $1$ | $20$ | $10$ |
| $E_{6,1}$ | $(q^9-1)(q^{12}-1)/((q-1)(q^4-1))$ | $1$ | $36$ | $16$ |

We detail the conventions and counts to avoid counting a change of geometric description as a second graph. These are WVR Proposition 3, cases 1–4, 6–7, 10–14 and 17, with the following identifications.

- By the [Klein correspondence and its restrictions](https://api.research-repository.uwa.edu.au/ws/portalfiles/portal/10036891/THESIS_MASTER_OF_PHILOSOPHY_LEE_Melissa_Chuekmun_2016.PDF#page=26), $D_3^+$ is $J_4$. The generalized quadrangles $H(3,q^2)$ and $Q^-(5,q)$ are dual, as are $W(3,q)$ and $Q(4,q)$. Thus the maximal-subspace actions in cases 3, 7 and 14 are respectively $D_3^-$, $B_2$ and $U_4$. The Hermitian space in vector dimension three gives a doubly transitive point action and no nontrivial rank-three graph.
- The first row counts ordered bases of two-spaces divided by the number of bases of one such space. For polar spaces the usual point count with Witt rank $j$, line size $Q+1$ and parameter $e$ is $(Q^j-1)(Q^{j-1+e}+1)/(Q-1)$, with $e=0,1,2$ in hyperbolic, parabolic or symplectic, and elliptic type, and $e=1/2,3/2$ in even and odd Hermitian dimension with $Q=q^2$. The generator count is $\prod_{i=0}^{j-1}(Q^{i+e}+1)$, obtained inductively by counting incident point-generator pairs and passing to the rank-$(j-1)$ polar space at a point. This gives the $\mathrm{PSU}_5$ row and, taking one of two equally large systems in split dimension ten, the half-spin row. See [De Boeck, Rodgers, Storme and Švob, Lemma 2.10](https://arxiv.org/pdf/1712.06176#page=5) for the polar parameters.
- The $E_6$ parabolic has Levi type $D_5$ with one extra torus dimension. In the Bruhat index formula the Weyl degrees for $E_6$ are $2,5,6,8,9,12$ and those for $D_5$ are $2,4,5,6,8$. Dividing the products of $(q^i-1)/(q-1)$ gives the last count.

The $t$ column follows by taking the first nonconstant power of $q$ in the counts. Its coefficient is one. With $b=t/f$ and $c$ the multiplier of $f$ in the group order in §2 (including $c=2$ in unitary type), we have
$$
R=R_0+\frac{v_p(c)-v_p(b)}{bf}.
$$
In particular $R-R_0$ is uniformly bounded and tends to zero when $q\to\infty$. Also $L=L_0+O(1/\log q)$ uniformly, by factoring out the top powers of $q$ from the counts. These estimates suffice even if the two field sizes differ.

Suppose two different rows or parameters survive these tests along a sequence $n\to\infty$. Pass to subsequences with fixed rows and each dimension either fixed or tending to infinity.

**Bounded dimensions.** Both field sizes then grow. Equality of invariants implies exact equality of the limiting pairs $(R_0,L_0)$. The Hermitian and $\mathrm{PSU}_5$ rows are separated by their distinct fractional parts of $L_0$, and the $B,C$ row by odd parity. For $J_m$ and $D_r$ equality in $L_0$ requires $r=m-1$, and equality in $R_0$ then forces $m=4$, the Klein identification. At $L_0=10$ the linear and even orthogonal values of $R_0$ are $21$ and $30$, distinct from the half-spin value $20$. At $L_0=16$ they are $45$ and $72$, distinct from $36$. Within each row the dimension is determined and $t$ fixes $f$. The two signs in the $D$ row give different $n$, since the numerator changes by $2(q^r-q^{r-1})$.

**Unbounded dimensions.** If one dimension tends to infinity, so does the other by the $R$ estimate. Now $R/L^2$ tends to $1/8$ for $J_m$ and $1/4$ for each of $U,B,C,D$. Within each row successive values of $R_0$ have gaps tending to infinity. The same holds between distinct rows among $U$, the combined $B,C$ row and $D$. Indeed the square and consecutive-product values interlace, and the Hermitian values sit midway between them:
$$
r(r-1)<\frac{(2r)(2r-1)}4<r^2
<\frac{(2r+1)(2r)}4<r(r+1).
$$
Every gap displayed is $r/2$. Bounded corrections therefore leave only the same row and dimension, and again $t$ and $n$ recover the field and sign. This excludes an unbounded sequence of unresolved comparisons except within the $B,C$ pair.

## 5. Distinguishing the symplectic and parabolic actions

For even $q$ the graphs are isomorphic. Projecting the odd-dimensional quadratic space modulo its one-dimensional bilinear radical gives the symplectic space. Every vector in the quotient has a unique singular lift since the quadratic form is nonzero on a generator of the radical and squaring is bijective. This correspondence respects projective points and orthogonality.

Let $q$ be odd. In the symplectic action a transvection $v\mapsto v+\langle v,u\rangle u$ for $u\ne0$ has order $p$ and fixes precisely
$$
F=\frac{q^{2r-1}-1}{q-1}
$$
projective points, those in $u^\perp$. Its remaining cycles all have length $p$. We show that no order-$p$ permutation in the full parabolic group fixes this many singular points. Here that group acts by projective semisimilarities of a quadratic space of dimension $2r+1$, by WVR Proposition 3.

If the field part is nontrivial, it has order $p$ and fixed field of size $q_0=q^{1/p}$. The number of all fixed projective points is at most $(q_0^{2r+1}-1)/(q_0-1)$. Indeed choose independent representatives of fixed lines spanning all fixed lines. A semilinear representative sends these basis vectors to scalar multiples of themselves. Normalize the first nonzero coordinate of any fixed point to one. Each later coordinate must solve $z^\sigma=az$ for a prescribed nonzero $a$ and the field automorphism $\sigma$ of the transformation, allowing at most $q_0$ choices since two nonzero solutions have ratio in the fixed field. Summing over the leading coordinate gives the bound. It is less than $2q^{2r/p}<q^{2r-2}$ for $q\ge3$, $p\ge3$, $r\ge2$, using $3^{2/3}>2$.

For trivial field part choose a linear representative $A$. Its $p$-th power is scalar. Rescale it to have $A^p=I$ using the bijectivity of the $p$-power map in the field. Then it is unipotent and its similarity multiplier is one, since $\mathbb F_q^\times$ has no element of order $p$. The fixed projective points are exactly the lines in $\ker(A-I)$. This kernel has dimension at most $2r-1$. Otherwise $A-I$ would have rank one, say $(A-I)v=\lambda(v)u$, with $\lambda(u)=0$ by nilpotence. Invariance of the polar bilinear form gives $u\perp\ker\lambda$ by pairing a fixed vector with a vector $v$ such that $\lambda(v)=1$. Thus $u$ is isotropic, and comparing the norms of $v$ and $v+u$ gives $u\perp v$, contradicting nondegeneracy.

A subspace of dimension below $2r-1$ contains fewer than $F$ projective points. One of dimension exactly $2r-1$ cannot be totally singular since $2r-1>r$. Hence the singular fixed points are again fewer than $F$. This separates the last pair by the cycle index, including the dual quadrangle case $r=2$.

All identifications throughout are up to complementation, since each rank-three action permits exactly the two nontrivial invariant graphs. The reductions and the exclusion of unbounded exceptional sequences prove the theorem.
