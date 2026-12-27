# Criticality in symplectic tensor constructions

Let $A_i/\mathbb Q$ be polarized abelian varieties of dimensions $g_i>0$, and set $V_i=H^1(A_i)$. Allow finite direct sums of tensor words in the $V_i$, duals and Tate motives, all of one weight $w$, with coefficients in a number field $E$. Use ordinary tensor operations on realizations. The polarization takes values in $\mathbb Q(-1)$. Put

$$
G=\{(g_i')\in\prod_i\operatorname{GSp}_{2g_i}:\text{all multipliers equal }\nu\}.
$$

The character $\nu$ represents $\mathbb Q(-1)$. Take any summand defined by an $E$-linear projector commuting with $G$. We also allow finite direct sums of such summands tensored with Dirichlet motives over $E$. We use [Deligne's conventions](https://publications.ias.edu/node/379) for critical integers, the comparison from Betti to de Rham, and all finite Euler factors.

**Theorem.**

1. In even weight, if every $g_i\ge2$, every critical summand in this construction is a sum of Tate twists of Dirichlet motives. In particular the simultaneous coefficient assertion of Deligne holds for the entire even-weight construction.
2. Allowing elliptic factors, the only further possible irreducible contributions in weight $2k$ are

$$
\operatorname{Sym}^{2a} V_i\otimes\mathbb Q(-(k-a))\otimes\chi,\qquad
g_i=1,\quad a\ge1.
$$

They have critical integers exactly $k,k+1$ when $(-1)^a\chi(-1)=-1$ and none otherwise. All summands of a direct sum must be critical at the same integer.
3. In weight $2k+1$ the only critical integer is $k+1$ for any nonzero object here. An explicit formula below computes the two period vectors of every such construction using only the original degree-one determinants, the Tate period and the Dirichlet determinants. It leaves an analytic value test.

The hypotheses on the projector are automatic for arbitrary motivic summands of the untwisted words if the joint Hodge group of the $V_i$ is the full product $\prod_i\operatorname{Sp}_{2g_i}$. The conclusion about even weights then covers, for example, all even-weight summands in the cohomology of all powers of a single abelian variety with full symplectic Hodge group in dimension at least two. The claims about general symplectic constructions themselves require no large Hodge group assumption.

## Realization and weights

Use symplectic bases with a common choice of basis in the Tate line in each realization. The comparison matrices are in the common similitude group. The same holds for the Galois action in the étale realizations, with its multiplier the action on $\mathbb Q_\ell(-1)$. Thus a projector commuting with the group has identical matrices in the corresponding frames and all decompositions by $G$-intertwiners give isomorphisms of realizations, including at the bad primes. One may use Betti bases transported to étale cohomology here. Under the full Hodge group hypothesis the Betti projector of a motivic summand commutes with the Hodge group, by the defining Hodge-circle condition on each rational coefficient matrix in an $E$-basis expansion. Common scalars act by the same power $w$ on all words. Over an algebraic closure these scalars and the product of symplectic groups generate $G$, proving the assertion about arbitrary summands.

We use complete reducibility and highest weights for split reductive groups in characteristic zero. Over the product of symplectic groups an irreducible $G$-representation remains irreducible since the additional scalars are central. Its factors have torus weights with coordinates in $\mathbb Z^{g_i}$, the standard weights being $\pm e_j$. A common scalar $-1$ acts by $(-1)^w$. Hence the parity of the sum of all coordinates is $w$ modulo two.

Here are the elementary weight facts needed for one symplectic factor. With even coordinate sum, zero is a weight. With odd coordinate sum, $e_1$ is a weight. In addition every nontrivial even factor of rank at least two contains $e_1-e_2$. Indeed use signed permutations to arrange nonnegative coordinates. When an entry is at least two, subtract the root $2e_i$. When at least two entries are one, subtract $e_i+e_j$. Both steps are allowed by the $\mathfrak{sl}_2$ root strings since the pairing with the coroot is positive. Iteration gives the first two claims. Starting from a nonzero weight of even sum and stopping immediately before zero gives either two ones or one two. From $2e_1$ subtract $e_1-e_2$ to get two ones, and change the second sign.

Choose complex Hodge bases in $H^{1,0}$ and $H^{0,1}$ dual under the polarization. Complex conjugation on Betti cohomology, acting complex linearly, interchanges them. They may be chosen so it interchanges corresponding coordinates. Indeed the pairing of a vector in the first space with the conjugation operator applied to another vector there is symmetric and nondegenerate, since the operator reverses the alternating form. Diagonalize this symmetric form over $\mathbb C$. The Hodge circle gives exponent $p-q$ equal to the sum of the coordinates, and the Betti involution sends each weight to its negative.

In even weight, if any factor has odd parity then at least two do. Choose weights $\pm e_1$ in the odd factors with signs balancing, and zero elsewhere. If all factors are even but a nontrivial one has rank at least two, choose $e_1-e_2$ there and zero elsewhere. If at least two nontrivial even factors have rank one, choose opposite weights $2,-2$ there and zero elsewhere. In each case a nonzero weight of coordinate sum zero and its negative give two distinct interchanged spaces in $H^{k,k}$. Both Betti signs occur there, even after any Dirichlet twist.

Both signs in the middle exclude every critical integer. Indeed the archimedean factors then include both $\Gamma_{\mathbb R}(s-k)$ and $\Gamma_{\mathbb R}(s-k+1)$, and the dual test substitutes $1-s+k$ for $s-k$. One test has a pole at every integer. What remains is either a multiplier character $\nu^k$ or one nontrivial even rank-one factor. The latter has exactly the form asserted, by the highest weights of $\operatorname{SL}_2$ and the prescribed scalar action. Its nearest off-middle Hodge pair forces $k\le n\le k+1$, since a pair $p<q$ requires $p<n\le q$. In the middle the symmetric monomial with equal powers is fixed by the interchange. Accounting for the Tate and Dirichlet factors gives middle sign $(-1)^{k-a}\chi(-1)$. The real gamma factor has shift one relative to $s-k$ precisely in the stated case, giving both integers. In odd weight choose signs in the odd factors summing to one and zero in the others. This gives the nearest Hodge pair, proving the criticality assertion.

## The even-weight value statement

For completeness consider a primitive Dirichlet character $\chi$ of conductor $f$ with values in $E$. Shifting off the Tate factor reduces the problem to its integer $m=n-k$. For $m\le0$ criticality requires $\chi(-1)=(-1)^{1-m}$. The Betti eigenspace for the required sign is zero and the period is one. The Hurwitz zeta formula gives

$$
L(\chi,m)=-\frac{f^{-m}}{1-m}\sum_{a=1}^f\chi(a) B_{1-m}(a/f),
$$

simultaneously in all embeddings. Here $B_j$ are the Bernoulli polynomials.

For $m>0$ criticality requires $\chi(-1)=(-1)^m$. In the cyclotomic realization take the Betti vector with entries $\chi(b)$ at embeddings $\zeta_f\mapsto\zeta_f^b$ and the de Rham vector $\sum_a\overline\chi(a)\zeta_f^a$, using the inverse character on units. The latter evaluates to $\chi(b)\tau(\overline\chi)$, where $\tau$ is the Gauss sum with positive exponential. Thus the comparison in the required direction is $\tau(\overline\chi)^{-1}$. This convention gives geometric Frobenius eigenvalues $\chi(p)$ since arithmetic Galois acts by inverse translation on the Betti function model transported to the étale realization. The Bernoulli Fourier series gives

$$
\frac{\tau(\overline\chi)L(\chi,m)}{(2\pi i)^m}
=-\frac{1}{2m!}\sum_{a=1}^f\overline\chi(a)B_m(a/f).
$$

Indeed the sum of $\overline\chi(a)\exp(2\pi i ja/f)$ is $\chi(j)\tau(\overline\chi)$ by primitivity, and the two frequency signs contribute equally. At $m=1$ take symmetric partial sums, with no nonzero endpoint term since the character is odd. For the trivial character take conductor one and Gauss sum one. Each formula gives one element of $E$ evaluated at all embeddings. Direct sums multiply both the finite functions and the critical comparison determinants. This proves part 1 without an analytic assumption on higher tensors.

## An odd-weight period formula

Let $W$ be an untwisted summand of weight $2k+1$, with representation $\rho$ of $G$ and rank $2h$. Choose symplectic Betti bases ordered by the two signs, positive first, and de Rham bases with the last half spanning $F^1$ on each original $V_i$. Both indicated halves are Lagrangian, using the sign of the multiplier for the Betti statement. Choose a Lagrangian complement on the de Rham side. Put $\delta=(2\pi i)^{-1}$, using corresponding bases in $\mathbb Q(-1)$. Write the original comparisons as

$$
C_i=\begin{pmatrix}A_i'&B_i'\\ D_i'&E_i'\end{pmatrix}.
$$

Thus $a_i=\det A_i'$ and $b_i=\det B_i'$ represent $c^+(V_i),c^-(V_i)$. Both blocks are invertible since either Betti sign projects isomorphically modulo $F^1$. Use the Levi matrices

$$
L_i(S)=\operatorname{diag}(S,S^{-t}),\qquad
J(t)=(\operatorname{diag}(I,tI))_i.
$$

Here $L_i$ acts trivially outside factor $i$. Write $W_{\rm low}$ for the quotient by $F^{k+1}$, identified in these coordinates with the sum of $J$-weights at most $k$. The prescribed splitting gives the Hodge filtration since the original last halves have filtration index one. Define the integers $\alpha_i,\beta_i^\epsilon,\gamma$ by

$$
\det(\rho(L_i(S))|W_{\rm low})=(\det S)^{\alpha_i},
\qquad
\det(\rho(L_i(S))|W_B^\epsilon)=(\det S)^{\beta_i^\epsilon},
\qquad
\det(\rho(J(t))|W_{\rm low})=t^\gamma.
$$

These characters are read directly from the representation. For either sign, modulo a single diagonal $E^\times$,

$$
c^\epsilon(W)\sim_E
\delta^\gamma\prod_i
a_i^{(\alpha_i+\beta_i^\epsilon)/2}
b_i^{(\alpha_i-\beta_i^\epsilon)/2}.
$$

**Proof.** The symplectic similitude relations give the block factorization

$$
C_i=
\begin{pmatrix} I&0\\D_i'(A_i')^{-1}&I\end{pmatrix}
L_i(A_i')\operatorname{diag}(I,\delta I)
\begin{pmatrix} I&U_i\\0&I\end{pmatrix},
\qquad U_i=(A_i')^{-1}B_i'.
$$

The $U_i$ are symmetric and invertible. The first factor preserves the filtration and induces a unipotent operator on the quotient. It contributes determinant one. For the last factors write $f(U)$ for the determinant of their action from $W_B^\epsilon$ followed by projection to $W_{\rm low}$, using fixed $E$-bases. Conjugating by the Levi gives

$$
f((S_i U_i S_i^t)_i)=f(U)\prod_i(\det S_i)^{\alpha_i-\beta_i^\epsilon}.
$$

At the actual comparison this determinant is nonzero. Indeed the Hodge summands of filtration at least $k+1$ are exchanged with their complementary summands under the Betti involution. All invertible symmetric matrices are congruent over $\mathbb C$, so $f(I)\ne0$. A reflection fixing $I$ in one factor proves each exponent difference even. Taking $U_i=S_i S_i^t$ proves the formula since $\det U_i=b_i/a_i$. Crucially $f(I)$ is computed over $E$ with the same bases in every embedding. The argument takes no unspecified algebraic root of a comparison determinant.

For a Dirichlet twist replace $\epsilon$ by $\epsilon\chi(-1)$ on the right and multiply by $\tau(\overline\chi)^{-h}$. For a finite-image Artin twist of rank $r$ with Betti sign dimensions $r_\pm$, the formula more generally is

$$
c^\epsilon(W\otimes R)\sim_E
c^+(W)^{r_\epsilon} c^-(W)^{r_{-\epsilon}}\det(C_R)^h,
$$

where $C_R$ is the full Artin comparison. Apply the separate $W$ comparisons first and then $I_h\otimes C_R$. These are determinant identities and do not assert algebraicity of the associated analytic values.

### Both critical tests for the even elliptic exception

For $\operatorname{Sym}^{2a}V_i\otimes\mathbb Q(-(k-a))\otimes\chi$ in the critical parity of part 2, set $n=k$ or $k+1$, and let $l=a+n-k$. The denominator in the critical-value assertion is

$$
(2\pi i)^{nl}
\delta^{l(k-a)+l(l-1)/2}
(a_i b_i)^{a(a+1)/2}\tau(\overline\chi)^{-l}
\quad\bmod E^\times.
$$

Indeed in the same factorization the quotient now keeps the symmetric monomials with lower-coordinate exponent $j=0,\ldots,l-1$. Its Levi exponent is $\sum_j(2a-2j)=a(a+1)$ and its $J$ exponent is the displayed exponent of $\delta$. The required Betti monomials form a parity class of the integers $0,\ldots,2a$ of size $l$, stable under $j\mapsto2a-j$, giving Levi exponent zero. The projection is invertible because the middle line has the excluded Betti sign for $n=k$ and the included sign for $n=k+1$. The same congruence argument therefore applies. In particular the ratio of the two denominators in ascending order, later divided by earlier, is $(2\pi i)^{a+1}/\tau(\overline\chi)$ modulo $E^\times$. A relation between the values up to this ratio would still leave one absolute period test.

## The degree-three value formula without a nonvanishing hypothesis

Here is a translation of an existing analytic theorem into these determinant conventions. For three elliptic curves $B_i/\mathbb Q$ take $W=\bigotimes_{i=1}^3 H^1(B_i)$, allowing repetitions. The critical-value assertion holds at $2$, including after scalar extension. This uses [Chen, Theorems 1.1 and 1.2](https://arxiv.org/pdf/2108.02111) in the split balanced triple-product case.

Indeed $h=4$, $\gamma=3$, $\alpha_i=2$ and $\beta_i^+=0$ by counting the eight tensor basis vectors. Write $\mathcal A_i$ for the area of the complex period lattice of a rational invariant differential. In a symplectic basis the holomorphic column of the inverse comparison is $(-b_i,a_i)^t/\delta$. Its two entries are real and purely imaginary in some order. Consequently $a_i b_i$ is $i\delta^2\mathcal A_i$ up to a nonzero rational factor, allowing a rational lattice index. Here the italic $i$ multiplying the area denotes the imaginary unit. Thus

$$
(2\pi i)^8 c^+(W)\sim_{\mathbb Q}
(2\pi i)^8\delta^3\prod_{j=1}^3 a_j b_j
\sim_{\mathbb Q}\pi^{-1}\prod_{j=1}^3\mathcal A_j.
$$

Use the weight-two normalized newforms of the curves. By modularity and local-global compatibility for modular forms the unitary triple product at $1/2$ gives the stated finite function at $2$, using the tensor of local Weil–Deligne parameters also at bad primes. Chen's denominator, with split cubic algebra, trivial central characters and $m=0$, is $(2\pi i)^8$ times the three Tamagawa Petersson pairings. Each pairing is a rational multiple of $\mathcal A_j/\pi^3$. To see the normalization, the pullback of the differential under a modular parametrization is a nonzero rational multiple of $2\pi i f(z)\,dz$. Integrating the area form and dividing by the degree gives $\mathcal A_j$ up to rational factors as $4\pi^2$ times the unnormalized classical Petersson integral. In the adelic pairing (Chen, (1.1)) the normalized newvector and its reflected dual give $y^2|f(z)|^2$ on the classical quotient, using the real Fourier coefficients. Passing from the hyperbolic integral to its average divides by $[\operatorname{PSL}_2(\mathbb Z):\overline{\Gamma_0(N)}]\pi/3$, while the total Tamagawa volume of $\operatorname{PGL}_2$ is two. These averages agree by strong approximation, since the level subgroup has full unit determinant image and $\mathbb Q$ has class number one. This accounts for the third power of $\pi$ in each pairing. Chen's denominator therefore agrees with the comparison above up to $\mathbb Q^\times$. The normalized value is fixed by every automorphism of $\mathbb C$ since the three forms have rational coefficients.

For a non-CM elliptic curve with $L(B,1)\ne0$, this also yields the symmetric cube case by splitting

$$
V^{\otimes3}=\operatorname{Sym}^3 V\oplus(V\otimes\det V)^{\oplus2}.
$$

The two removed factors have the ordinary elliptic critical-value formula by modular symbols, equivalently by integrating the pulled-back differential from zero to the cusp at infinity and using the Manin–Drinfeld torsion theorem. Their normalized values are nonzero, so division is legitimate. This last argument gives no information about the symmetric cube when the degree-one value vanishes.

## A vanishing consequence in unbounded odd degrees

Let $V=H^1(B)$ for a non-CM elliptic curve over $\mathbb Q$ with $L(B,1)=0$. This last condition follows, for instance, from negative functional equation sign. For every $r\ge0$ and $a\ge2$ the full simultaneous critical-value assertion holds for

$$
\operatorname{Sym}^{2r+1}(V^{\oplus a})
\quad\text{and}\quad V^{\otimes(2r+1)}
$$

over every coefficient extension. Indeed every irreducible polynomial $\operatorname{GL}_2$ constituent is $\operatorname{Sym}^{2r+1-2j}V\otimes(\det V)^j$. All their finite functions are holomorphic at $r+1$ by modularity and [Newton and Thorne, Corollary B](https://arxiv.org/abs/2009.07180), with the determinant shifting the argument by $j$. Both displayed objects contain $V\otimes(\det V)^r$. For the tensor power antisymmetrize $r$ disjoint pairs. For the symmetric power take the bidegree $(r+1,r)$ in two copies and multiply the first-copy vectors by the $r$-th power of the nonzero determinant tensor in bidegree $(1,1)$. This is injective in the symmetric algebra. Hence the finite product contains a vanishing factor with no pole to cancel it. Its only critical vector is zero in every embedding.

## Scope and sources

The representation method is related to [Deligne and Raghuram, *Motives, Periods, and Functoriality*, §§2–3](https://arxiv.org/abs/2403.03342). The weight argument uses the usual root-string theorem and highest-weight theory, for example Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§20–21. The value formulas use the [Hurwitz zeta special values](https://dlmf.nist.gov/25.11#E14) and [Bernoulli Fourier series](https://dlmf.nist.gov/24.8).

The period computation retains the simultaneous rational bases before taking determinants. It does not derive a tensor $L$-value from the original degree-one values. General nonzero odd central values, the indicated even elliptic symmetric powers, and additional projectors when the Hodge group is smaller remain outside the general value proof here.
