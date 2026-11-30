# Equations in the prime lamplighter group

Let $L_p=C_p\wr\mathbb Z$ be the restricted wreath product for a prime $p$. Inputs are finite words with constants in $L_p$, and solutions take values in $L_p$. Three decidable families follow from specializing Laurent polynomial matrices. The proofs are informal. Independent formal verification and priority remain open.

## Theorem 1. Systems with at most one free shift

Project a finite system of group equations to the shift quotient $\mathbb Z$. An inconsistent projected system excludes group solutions. If the integer kernel of the shift matrix has rank at most one, group solvability is decidable. In rank one, parametrize all integral shift tuples by one integer $n$ using a primitive kernel basis. The set of feasible parameters is effectively ultimately periodic on both tails.

In particular, every single two-variable equation with nonzero exponent-sum vector is decidable, with arbitrary repetitions. Every single one-variable equation is included, since even a zero shift matrix then has nullity one.

### Laurent reduction

Put $R=\mathbb F_p[t^{\pm1}]$. An element $(u,m)\in R\rtimes\mathbb Z$ has lamp configuration $u$ and shift $m$. The product is $(u,m)(v,k)=(u+t^m v,m+k)$, and the inverse is $(-t^{-m}u,-m)$. Evaluating each word yields an integer linear equation for the shifts and a linear equation for the unknown lamps. Each lamp coefficient and each right-hand side is a sum of constant multiples of monomials whose exponents are integral affine functions of the shifts. Compute the affine shift lattice by Smith normal form over $\mathbb Z$. At a unique shift tuple, solve the lamp system directly over the PID $R$. In nullity one its entries are specializations of elements of $S=R[y^{\pm1}]$. Write $P_n=P(t,t^n)$.

### A scalar ideal after specialization

For $A_1,\ldots,A_s,C\in S$, the set of $n$ with $C_n\in (A_{1,n},\ldots,A_{s,n})R$ is effectively ultimately periodic on both tails. First observe that the zero specializations of a nonzero Laurent polynomial form a computable finite set. Combine identical monomials. A collision between two distinct exponent pairs requires $a+bn=a'+b'n$, with at most one solution. Outside the resulting finite list no cancellation occurs. This handles the case in which all $A_i$ vanish identically by testing $C_n=0$.

Otherwise take a gcd $G$ of the $A_i$ in $\mathbb F_p(t)[y^{\pm1}]$, choosing a primitive representative over $R$ by clearing denominators and removing coefficient content. Gauss's lemma gives $A_i=GU_i$ in $S$. Since the $U_i$ generate the unit ideal over $\mathbb F_p(t)[y^{\pm1}]$, clearing denominators in a Bézout identity gives $\sum_i V_i U_i=D(t)$ with $V_i\in S$ and $0\ne D\in R$.

* If $G$ divides $C$ over $\mathbb F_p(t)[y^{\pm1}]$, then Gauss's lemma gives $C=GW$ in $S$. For $G_n\ne0$ cancel $G_n$ and test $W_n\in(U_{1,n},\ldots,U_{s,n})R$. The ideal contains $D$, so membership can be tested modulo $D$. A nonunit $D$ gives a finite ring $R/(D)$ where $t$ is a unit. The test depends only on $n$ modulo the computable order of $t$ in that ring. A unit $D$ gives automatic membership after cancellation. Test the finite exceptions directly.
* Otherwise choose a primitive representative $H$ of $\gcd(G,C)$ over $\mathbb F_p(t)[y^{\pm1}]$ and write $G=HE$, $C=HW$ in $S$. The polynomial $E$ has positive width in $y$. A Bézout identity for $E,W$ yields a nonzero right-hand side $D'(t)\in R$ after clearing denominators. Away from the finite zeros of $H_n,E_n$, membership requires $E_n\mid W_n$, hence $E_n\mid D'$. The width of a nonzero Laurent polynomial in $t$ is its largest exponent minus its smallest, and widths add under multiplication. Beyond the finite list of monomial collisions, the width of $E_n$ equals the difference between the maximum and minimum of the affine forms $a+bn$ in its support. Two distinct slopes occur, so the width tends effectively to infinity on both tails. Compute a cutoff after which the width exceeds that of $D'$, and test the remaining finite set directly.

### Passage to systems

Let $M$ be the symbolic lamp matrix and $b$ the right-hand side. Off a computable finite set, the ranks of $M_n$ and $[M_n\mid b_n]$ equal their respective ranks over $\mathbb F_p(t,y)$. For each matrix of positive rank use the zero test on one nonzero maximal minor. All larger minors vanish identically. At the exceptional integers solve directly. Unequal ranks exclude solvability. Common rank zero gives solvability.

For equal positive rank $r$, solvability over $R$ is equivalent to equality of the ideals of order-$r$ minors of the original and augmented matrices. Indeed, their column modules $N\subseteq N'$ have a common saturation $T$ in the free ambient row-coordinate module. The saturation is a direct summand over this PID. Choose a basis extending one of $T$. Smith normal form identifies the ideal of maximal minors with the product of the invariant factors for inclusion of the column module into $T$. The determinant for $N\subseteq T$ factors as the determinants for $N\subseteq N'$ and $N'\subseteq T$, up to units. Thus the two maximal-minor ideals coincide exactly when $N=N'$, equivalently when $b_n\in N$. Test each augmented $r$-minor for membership in the ideal of the original $r$-minors using the scalar result. Finite intersections preserve effective ultimate periodicity.

### Example

In $L_2$, let $c$ have lamp $(1+t^6)^3$ and zero shift. The equation $x^4y^{-4}=c$ forces both shifts to equal some $n$. Its lamp equation is $(1+t^n)^3(u-v)=(1+t^6)^3$. At $n=0$ it fails. For $n\ne0$, unique factorization reduces the test to $1+t^{|n|}\mid 1+t^6$. Reduction modulo $t^{|n|}-1$ shows this is equivalent to $|n|\mid6$. The feasible parameters are exactly $\{\pm1,\pm2,\pm3,\pm6\}$.

## Theorem 2. A certificate allowing arbitrarily many free shifts

Parametrize consistent shift equations by $k$ free integers $\mathbf n$, and put $y_j=t^{n_j}$. Suppose the symbolic lamp matrix $M$ has generic rank $r>0$ over $\mathbb F_p(t,\mathbf y)$. If its order-$r$ minors generate the unit ideal of $\mathbb F_p(t)[y_1^{\pm1},\ldots,y_k^{\pm1}]$, then the feasible shift set is effectively semilinear and group solvability is decidable. The hypothesis is decidable by Gröbner bases, introducing inverse variables with relations $y_jz_j=1$.

**Proof.** Clearing denominators in a unit-ideal certificate puts some $0\ne D(t)\in R$ in the integral Laurent ideal generated by the order-$r$ minors. At every specialization the matrix therefore retains rank $r$ and its maximal-minor ideal contains $D$. The augmented matrix has the same rank precisely when every order-$(r+1)$ minor vanishes. For each such minor, combine equal monomials. Enumerate the finite partitions of its support and impose the corresponding equality and inequality conditions on the evaluated exponents. Each pattern is a Presburger predicate because the exponents are affine. Retain precisely the patterns where the coefficients in each block sum to zero in $\mathbb F_p$. This describes the rank condition effectively. For equal ranks, use the maximal-minor criterion from Theorem 1. Since the original ideal contains $D$, membership of each augmented minor can be tested in $R/(D)$, periodically in every $n_j$. A unit $D$ makes these tests automatic. Intersecting this periodic set with the rank condition gives an effective Presburger description, hence effective semilinearity. Generic rank zero can be handled separately by applying the same support-partition construction to each entry of $b$.

### Example

In $L_2$, put $s=(0,1)$, $a=(1,0)$ and $[g,h]=ghg^{-1}h^{-1}$. For any $k\ge2$, consider

$$
\prod_{i=1}^k [x_i,s^{3i}]=\prod_{i=1}^k x_i a x_i^{-1}.
$$

All $k$ shifts are free in the projection. The left lamp coefficients $1-t^{3i}$ generate $(1-t^3)$, and the right lamp polynomial is $\sum_i t^{n_i}$. The prescribed shifts support a solution exactly when each residue modulo 3 occurs an even number of times among the $n_i$. For $k=2$ this gives $n_1\equiv n_2\pmod3$.

## Theorem 3. Binomial lamp rows with freely varying common divisor

Consider one lamp equation after parametrizing the shift lattice, with arbitrary nullity. Suppose its coefficient ideal in the integral symbolic Laurent ring has an explicit generating list of pure binomials (up to Laurent monomial units). These binomials specialize to $t^{u_i(\mathbf n)}-t^{v_i(\mathbf n)}$, where all exponents are integral affine. Then solvability is decidable. This applies directly when each nonzero coefficient is such a binomial. A monomial-unit coefficient gives solvability for every consistent shift tuple. If a different generating list is supplied, equality of the two symbolic ideals and the corresponding description can be verified by Gröbner bases.

**Proof.** Put $\ell_i=u_i-v_i$. At any shift tuple let $d\ge0$ generate the subgroup $\sum_i\ell_i\mathbb Z$ of $\mathbb Z$. The generated Laurent ideal is $(t^d-1)$. This follows from the Euclidean algorithm for the exponents, using $t^{a+b}-1=t^b(t^a-1)+(t^b-1)$ and the fact that $t$ is a unit. This identity includes $d=0$, when the ideal is zero. Modulo this ideal, distinct monomials are identified exactly as indexed by $\mathbb Z/d\mathbb Z$, with $\mathbb Z/0\mathbb Z=\mathbb Z$. The right side is $\sum_j c_jt^{h_j(\mathbf n)}$ with constant coefficients in $\mathbb F_p$. It vanishes in that quotient exactly when its summands can be partitioned into blocks of total coefficient zero such that the exponents within each block have differences in $\sum_i\ell_i\mathbb Z$. Necessity follows by taking the exact residue classes. Sufficiency holds even if two chosen blocks have the same residue.

Enumerate the finitely many zero-sum partitions. For each difference $h$ between a block representative and a term exponent, introduce fresh signed integers $z_i$ satisfying $\sum_i z_i=h$ and $\ell_i\mid z_i$ for every $i$. This exactly expresses membership in the generated subgroup, including $\ell_i=0$, where $0\mid z_i$ requires $z_i=0$. An empty generator list imposes $h=0$. The resulting disjunction uses existential integer quantifiers and linear terms with integer coefficients, addition, equality and divisibility. Decidability follows from the decidability of existential linear arithmetic with divisibility over the integers. [Lipshitz](https://doi.org/10.1090/S0002-9947-1978-0469886-1) · [Lechner, Ouaknine and Worrell, integer formulation](https://doi.org/10.1109/LICS.2015.67)

### Sharpness of the semilinearity conclusion

The single balanced equation $[x,y]=[s,a]$ in $L_2$ has feasible shift pairs exactly $\{(m,n):\gcd(m,n)=1\}$. Indeed, the two lamp coefficients are $1-t^n$ and $t^m-1$, while the right side is $t-1$. Theorem 3's ideal computation includes $(m,n)=(0,0)$, which gives an insoluble lamp equation. This shift set is not semilinear. If it were Presburger definable, the condition $m>1$ and “every integer $k$ strictly between 1 and $m$ is coprime to $m$” would define the primes. Unary Presburger sets are ultimately periodic. The primes are infinite and have arbitrarily long gaps, excluding ultimate periodicity. The example establishes the loss of a general semilinearity property already with two free shifts. Its own solvability is covered by the known quadratic theory.

## An exact normal form for the unrestricted question

For $A_1,\ldots,A_l,C\in\mathbb F_p[t^{\pm1},y_1^{\pm1},\ldots,y_k^{\pm1}]$, ask whether there exists $\mathbf n\in\mathbb Z^k$ such that

$$
C(t,t^{n_1},\ldots,t^{n_k})\in(A_1(t,t^{n_1},\ldots,t^{n_k}),\ldots,A_l(t,t^{n_1},\ldots,t^{n_k}))R .
$$

This unrestricted problem and the arbitrary single equation problem in $L_p$ are computably many-one equivalent. The forward reduction from a group equation is the Laurent reduction above. Inconsistent shifts map to an insoluble ideal-membership instance such as $1\in(0)$. Consistent shifts give a single row after parametrizing the affine lattice.

For the reverse reduction use $s=(0,1)$ and the fixed lamp $a=(1,0)$. Reserve variables $x_j$ with shifts $n_j$ for conjugation, and variables $z_i=(v_i,q_i)$ to carry arbitrary lamps. The commutator $[z_i,s]$ has lamp $(1-t)v_i$ and zero shift, independently of $q_i$. A fixed lamp $b$ with value $1-t$ is a word in $s,a$. For an exponent pair $(e,\mathbf f)$, conjugation by $s^e\prod_j x_j^{f_j}$ multiplies the lamp of any element of shift zero by $t^{e+\sum_j f_j n_j}$. The lamp coordinates of the conjugators have no effect. Realize a monomial of $A_i$ by conjugating $[z_i,s]$ in this way and raising it to an integer representing its coefficient in $\mathbb F_p$. Realize the monomials of $C$ similarly with $b$ as the conjugated element. Multiply all coefficient terms on one side and all right-side terms on the other. These terms all belong to the abelian lamp subgroup. The resulting single word equation has zero exponent sum in every variable and asserts precisely $(1-t)\sum_i A_{i,\mathbf n}v_i=(1-t)C_{\mathbf n}$. The Laurent ring $R$ is a domain, so the fixed factor cancels. Every assignment of integers $\mathbf n$ and lamps $v_i$ lifts to group variables, proving both directions. Thus even balanced single equations express arbitrary specialized Laurent rows. This observation identifies the full arithmetic target without deciding it.

## Packing independent conditions into one Laurent row

The following reductions retain the same shift tuple in several conditions. Write $\phi_k P=P(t^k,y_1^k,\ldots,y_d^k)$. After specialization, $\phi_k P$ evaluates to $P_{\mathbf n}(t^k)$. The module $R$ is free over $R_k=\mathbb F_p[t^{\pm k}]$ with basis $1,t,\ldots,t^{k-1}$, by separating exponent residues. Thus for any ideal $J\subseteq R_k$, an expression $\sum_{h=0}^{k-1}t^h B_h$ with $B_h\in R_k$ belongs to $JR$ exactly when every $B_h$ belongs to $J$.

**Several targets for one ideal.** To require simultaneously $C_{h,\mathbf n}\in(A_{i,\mathbf n}:i)R$ for $0\le h<k$, use a single specialized row with coefficients $\phi_k A_i$ and target $\sum_h t^h\phi_k C_h$. The free-basis criterion proves equivalence before the existential quantifier on $\mathbf n$. This works even if every specialized generator vanishes.

**Different nonzero divisors.** To require $A_{h,\mathbf n}\mid C_{h,\mathbf n}$ for $0\le h<k$, suppose all these divisors are nonzero at every shift tuple in scope. Put $P=\prod_h A_h$ and $B_h=C_h\prod_{j\ne h}A_j$. The preceding construction packs the conditions into divisibility of $\sum_h t^h\phi_k B_h$ by $\phi_k P$. After the residue separation one cancels the product of the other nonzero divisors in the domain $R$. This cancellation is the step that requires the nonvanishing hypothesis.

**Systems of full row rank.** For a finite system whose specialized lamp matrix has full row rank $r$ at every shift tuple, take the $A_i$ to be all ordinary $r$-minors and take the $C_h$ to be all augmented $r$-minors. The rank condition for the augmented matrix is then automatic. The maximal-minor criterion in Theorem 1, followed by packing for one ideal and by the reverse normal form, reduces the entire system to one balanced group equation. The same reduction works if both matrices have the same fixed rank at every shift tuple. A full-row-rank promise can be verified effectively: simultaneous vanishing of all order-$r$ minors is a Presburger predicate by support partitions, and its emptiness is decidable. Unlike the unit-ideal criterion of Theorem 2, full row rank on all integer specializations supplies a reduction without having to generate a constant polynomial in the symbolic minor ideal. This transfer does not by itself decide its target.

## Relation to the open problem

Ushakov and Wang give a decision procedure and complexity bounds for single one-variable equations in $L_2$ and describe general equations as open. Ushakov and Weiers classify quadratic equations in $L_2$ by complexity. The arguments above give qualitative algorithms for systems satisfying the indicated shift, minor or binomial hypotheses. Balanced two-variable words can already have shift nullity two, and the unit-ideal test can fail. Unrestricted single equations in $L_2$ remain unresolved by these proofs. Priority for the extensions and the exact normal form has not been established. [Ushakov and Wang, Journal of Algebra](https://doi.org/10.1016/j.jalgebra.2026.07.034) · [Ushakov and Weiers](https://arxiv.org/abs/2401.08589)
