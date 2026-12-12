# The arithmetic of the reflected heptagon graph

## Short realizations, decidable direction equations and the effect of one rotation relation

Put $\xi=e^{\pi i/21}$, $\mathcal O=\mathbb Z[\xi]$, $R=\mathcal O[1/7]\subset\mathbb C$ and
$$
D=\{z\in R:|z|=1\}.
$$
Two points of $R$ are adjacent if their difference lies in $D$. Consider three relations or operations of increasing scope.

* The graph records only adjacency.
* The linear structure permits addition on $R$, constants and multiplication by fixed elements of $R$, the predicate $D$, and the ternary relation $u,v,w\in D,\ uv=w$. It can compose directions.
* The rotation structure further permits $u\in D,\ x,y\in R,\ ux=y$. It can apply a direction to any point.

**Theorem 1 (short realizations).** Every pattern of equalities, adjacencies and nonadjacencies on $n\ge1$ points of $R$ occurs in
$$
(1-\xi^6)^{-h}\mathcal O,\qquad
h=\left\lceil (n-1)(2G+1)/2\right\rceil,\qquad
G=12\lceil\log_2(2n+2)\rceil .
$$
The points can simultaneously be chosen with polynomially many coordinate bits. Thus injective induced realization belongs to NP. Graph homomorphism to this single infinite unit-distance graph is NP-complete.

**Theorem 2 (linear structure).** The full first-order theory of the linear structure is decidable. Every definable relation on directions, in exponent and torsion coordinates, is effectively Presburger definable. Existential satisfiability, allowing negation and binary input coefficients, is NP-complete. In particular this includes arbitrary systems of linear equations on directions and multiplicative equations among directions, without an arity bound or any conjectural height estimate.

**Theorem 3 (rotation structure).** Allowing the mixed relation $ux=y$ with only $u$ constrained to be a direction makes the first-order theory many-one equivalent to true arithmetic. Its existential-universal fragment is undecidable. This holds with only finitely many constants and without additional fixed scalar maps. The theorem does not decide the purely existential mixed problem.

The source is [MathLab, contributed by Chengyi Fang, *Additive colourings of localized heptagon unit-distance graphs*, Hexagon 2612.01379v1, §§1–2](https://hexagonmath.org/pdf/2612.01379v1). Its description of the layers provides a valuation coordinate for every allowed step. We verify the arithmetic needed for that description below. The graph hardness implication uses [Fei, Minzer and Wang, Corollary 1.7](https://arxiv.org/pdf/2610.12378#page=6). The other complexity lower bounds do not need that implication. No part uses the announced abc or effective Subspace results of Alpöge and collaborator.

## 1. The two places and a gap estimate

Set $\zeta=\xi^6$, $\omega=\xi^{14}$ and
$$
\delta=\frac{\zeta^4-\omega(1+\zeta+\zeta^3+\zeta^5)}{1-\zeta}.
$$
These conventions match §1 of the heptagon paper. Write $K=\mathbb Q(\xi)$, of degree 12. Complex conjugation commutes with its Galois group. In this field
$$
D=\{\xi^a\delta^m:a\in\mathbb Z/42,\ m\in\mathbb Z\},
$$
with unique coordinates. Here are details including a way to check the computation. For
$$
b(X)=-1+3X+2X^2+X^4-4X^5+X^6+3X^7+3X^8-4X^9-5X^{10}-2X^{11}
$$
reduce modulo $\Phi_{42}=X^{12}+X^{11}-X^9-X^8+X^6-X^4-X^3+X+1$. The two identities are
$$
\begin{split}
(1-X^6)b(X)&\equiv7(X^{24}-X^{14}(1+X^6+X^{18}+X^{30})),\\
b(X)b(X^{41})&\equiv49 .
\end{split}
$$
Thus $\delta=b(\xi)/7$ and $\delta\bar\delta=1$, so all its complex conjugates have modulus one. The prime over 7 in $\mathbb Q(\zeta)$ has uniformizer $1-\zeta$ and residue field $\mathbb F_7$. It splits in $K$ since $X^2+X+1$ has distinct roots $2,4$ modulo 7. The two primes are interchanged by conjugation and both have norm 7. At the prime with $\omega\equiv4$ the numerator reduces to $1-4\cdot4\ne0$. It follows that the normalized valuations of $\delta$ at the two primes, in suitable order, are $1,-1$. At all other primes both $\delta$ and its inverse are integral.

Any $u\in D$ satisfies $u\bar u=1$, so it has opposite valuations at the two primes and valuation zero elsewhere. Dividing by the matching power of $\delta$ gives an algebraic integer all of whose complex conjugates have modulus one. By Kronecker’s theorem it is a root of unity. The roots of unity in $\mathbb Q(\zeta_{21})$ are exactly $\mu_{42}$ by the cyclotomic degree formula. This proves the description. The same valuation computation places $\xi^a\delta^m$ in $(1-\zeta)^{-h}\mathcal O$ exactly for $|m|\le h$.

**Gap lemma.** In a sum $\sum_{\nu=1}^k c_\nu\delta^{m_\nu}$ with $c_\nu\in\mathcal O$ and $|\sigma c_\nu|\le B$ at every complex embedding, $B\ge1$, sort the exponents. At a cut with lower exponents at most $t$ and upper exponents at least $t+g$, if
$$
7^g>(kB)^{12},
$$
vanishing of the sum implies vanishing on both sides separately.

Indeed the lower subsum has valuation at least $t+g$ at the positive prime, since it equals the negative upper subsum. Its valuation at the negative prime is at least $-t$, and all other valuations are nonnegative. If nonzero, its absolute field norm is at least $7^g$ by the fractional ideal norm formula. The complex embeddings bound that norm by $(kB)^{12}$. This contradiction proves the lemma, including for negative $t$.

Take any integer $G$ with $7^{G+1}>(kB)^{12}$. Split at every consecutive gap greater than $G$. The sum vanishes iff every resulting block vanishes. After removing its first power of $\delta$, a block has exponents in $[0,(k-1)G]$. This yields an exact polynomial-time zero test even for exponents written in binary. For coefficients in $K$ given in the power basis, first clear a common integer denominator. The sum of the absolute integral coordinates bounds every conjugate of each resulting coefficient. Thus $G$ can always be chosen polynomial in the input length. Within each block, degree 12 arithmetic with $\delta=b(\xi)/7$ requires only polynomially many bits.

## 2. Compressing a finite realization

First identify labels at the same point, retaining the original $n$ in all bounds. Restore the duplicate labels after the construction. In each connected component of the realized adjacency graph choose a spanning tree. Assign each oriented tree step its actual torsion and exponent. Write all exponents for that tree in increasing order. Replace every consecutive gap greater than $2G+1$ by $2G+1$, keeping all smaller gaps unchanged, and center the integer interval about zero up to rounding. Keep the torsion factors unchanged. Integrate the new steps along the tree. The exponent interval has length at most $(n-1)(2G+1)$ and every resulting point, based at zero, is in the asserted layer.

Every difference in a component is a path sum $s$ of at most $n-1$ tree steps with signs absorbed into the torsion. The gap lemma with $B=1$ shows that $s=0$ is preserved in both directions. The same holds for $s\in D$. To see this, test
$$
s-\xi^a\delta^m=0 .
$$
In a vanishing sum the additional term must be within $G$ of some path exponent, since an isolated block containing a single nonzero term cannot vanish. Partition the **entire tree** at gaps larger than $2G$. Within each part the compression is a translation of exponents. An additional term within $G$ of one part is at distance greater than $G$ from every other part, both before and after translating that term with its part. Thus the vanishing blocks carry over. This also proves the converse by reversing the translation. The empty path has difference zero and is never a unit step.

Translate distinct components by distinct integer multiples of $10n$ with multipliers between 0 and $n-1$. Each component has radius at most $n-1$ about its base, so the translations introduce neither coincidences nor edges. Powers $\delta^m$ of negative exponent can be computed using $\bar\delta$, so the point coordinates use polynomially many bits. This proves the size bound and the NP upper bounds by direct verification.

For hardness the target contains a triangle $0,1,\xi^7$. It has an eight-colouring by Theorem 1 of the heptagon paper. Even the coarser colouring by residues modulo $2R$ would suffice since directions are invertible and this quotient has $2^{12}$ elements. Consequently a 3-colourable graph maps to the target, and a graph that is not eight-colourable cannot map to it. The cited Corollary 1.7 of Fei–Minzer–Wang gives precisely the required promise hardness. This argument concerns homomorphisms, permitting nonadjacent vertices to coincide.

## 3. Deciding arbitrary quantifier alternations

Use a separate sort for $D$ with its inclusion into $R$ and its group law. A direction test is equality to some element of the direction sort. The restricted product is replaced by three such identifications and a group equation. Temporarily permit congruences of affine expressions modulo $dR$ for positive integers $d$. The quotient is finite and computable by removing factors of 7 from $d$ and using the power basis.

Eliminate an innermost unrestricted quantifier $\exists x\in R$, with any number of direction quantifiers inside. Universal unrestricted quantifiers are handled by negation. Each atomic equality involving $x$ has the form $a x+b=0$ with fixed $0\ne a\in R$ and $b$ affine in the other variables, including directions. There are two possibilities.

1. Some such equality holds at $x$ for some assignment of its internal direction variables. Choose the atom and existentially quantify fresh direction witnesses for those variables. Put $x=-b/a$ with these witnesses, impose $b\in aR$, and substitute into the **whole original scope**, leaving the original bound direction variables independent of the fresh witnesses.
2. None holds for any assignment. Replace the equalities involving $x$ by false and try every residue of $x$ modulo a common multiple of the congruence moduli. Every residue has a representative avoiding all the equalities. Indeed, for fixed outer parameters every forbidden value $-b/a$ belongs to a bounded subset of the chosen complex plane, as the direction variables have modulus one. Every residue class contains translates by arbitrarily large integers.

These cases are exhaustive and effective. After substitution clear denominators in equalities. In a congruence, multiplying by $a$ changes the modulus ideal $dR$ to $adR$. For any $0\ne c\in R$, membership in $cR$ is a finite disjunction of congruences modulo a rational integer. Multiply $c$ by a power of 7 to make it integral without changing its ideal. The absolute norm of this integral generator belongs to its ideal, and the image of the ideal in the quotient by the norm is computable. This also handles the guard in case 1.

When only directions remain, use coordinates $(a,m)$ in $\mathbb Z/42\times\mathbb Z$. Direction multiplications are linear in these coordinates. Congruences are periodic in each exponent since $\delta$ is a unit modulo every $dR$. For each affine equality first expand the finitely many torsion possibilities. Apply the gap lemma, treating constants as exponent zero. Enumerate orders of the exponents and the exact consecutive differences up through $G$, with one further case for a larger gap. In each case the equality has constant truth value by the block test. All case conditions are Presburger. This gives an effective translation, including with free direction variables, and hence full decidability.

The model theory of additive groups with predicates for recurrence sequences has a related literature, for example [Conant and Laskowski, *Weakly minimal groups with a new predicate*](https://arxiv.org/abs/1809.04940). The argument here handles a group law on the distinguished directions and gives explicit algorithms.

## 4. Polynomial certificates for the existential fragment

Use the ordinary bit encoding of power-basis coordinates and rational numerators and denominators. Only the sizes of individual constants count here, and a power of 7 in a denominator is given in expanded binary. The previous elimination procedure alone need not be polynomial. Instead handle all unrestricted variables simultaneously.

Guess a satisfying Boolean branch after pushing negations to atoms. Replace positive direction occurrences by equalities to direction variables. A false restricted multiplication means either one of the entries is not a direction or all three are directions and the group equation fails. This leaves group tests, linear equalities on $R$ and negative tests of the form $\ell\ne0$ or $\ell\notin D$. Guess torsion coordinates. The exponents $m_j$ of the remaining direction variables are unknown integers.

**Linear algebra.** Perform elimination over $K$ on the unrestricted variables in all equalities. Their coefficient matrix is fixed by the input and branch. The right sides are linear combinations of $1,\delta^{m_j}$ with known coefficients. Record the consistency tests, and write pivot variables in terms of free variables and these same powers. All coefficients have polynomial bit length by the determinant bounds for rational linear systems, or by expanding fixed-degree field arithmetic in the power basis and clearing denominators. Choose a common positive integer $d$ clearing the coefficients of the pivot expressions into $\mathcal O$.

Guess each free variable modulo $dR$ using bounded representatives. Then requiring the cleared pivot numerators to vanish modulo $dR$ is necessary and sufficient for integral solutions in $R$. Every further shift of the free variables by $d$ times an element of $R$ is permitted. For negative tests, any expression with genuine dependence on a free variable can simultaneously be made larger than one in modulus. Choose a single integer vector outside the finitely many proper linear kernels of their free parts, and translate by large integer multiples of $d$ times that vector. Such a vector exists by evaluating at $(1,t,\ldots,t^{s-1})$ for a sufficiently large integer $t$ in $s$ free variables. Thus only negative tests whose expressions are fixed by the equalities remain.

**Exponents.** The remaining equalities and zero tests are precisely the sums treated in Section 1. For a fixed expression $s$, testing $s\notin D$ requires only polynomially many additional zero tests. In $s-\xi^a\delta^m=0$, the extra exponent must lie within $G$ of one already present, with $G$ computed after clearing denominators for this enlarged sum. Try all 42 torsion choices and all offsets from $-G$ through $G$ at each term. If there are no terms, $s=0$ is already resolved. The new exponents are affine expressions in the old. For each resulting zero test record the sorted order and capped gaps from Section 3. This costs polynomially many bits and gives linear conditions on the exponents. The group tests are linear equalities or disequalities after choosing torsion. Integer disequalities split into two strict inequalities.

Modulo $dR$, the powers of $\delta$ depend on residues modulo a common period $q\le d^{12}$, since the quotient has size at most $d^{12}$. For the trivial quotient take $q=1$. Otherwise one can guess $q$ and check $\delta^q=1$ in the quotient by repeated squaring. Guess the exponent residues and evaluate all the congruences there. The remaining exponent conditions, including $m_j=q t_j+r_j$ for fixed residues, are integer linear constraints of polynomial bit size.

For completeness, such a feasible linear system has a solution of polynomial bit length. Introduce nonnegative slack variables and split signed variables into differences to obtain $Ax=b$ with $x\ge0$ integral. Take an integral solution minimizing the sum of its coordinates. The vector $(x,1)$ lies in the nonnegative kernel cone of $[A,-b]$. This cone is generated by its minimal-support nonnegative rays. Indeed if the kernel on a positive support has dimension greater than one, perturb the point within that support along a nonzero kernel direction of coordinate sum zero, stopping at a smaller support in each direction, and take the convex combination. The one-dimensional cases have integral generators of polynomial bit length by minors. A conic combination needs at most the ambient dimension many rays, by eliminating linear dependences between generators. A ray with positive last coordinate has coefficient at most one. A ray with zero last coordinate must have coefficient less than one, since otherwise subtracting it decreases the minimal solution. This proves the size bound. Consequently every viable branch admits a polynomial certificate.

Finally even a positive system of unit tests and linear equations encodes monotone one-in-three SAT. Require $u,1-u$ both to be directions for each Boolean variable. The only possibilities are $\rho=\xi^7$ and $\bar\rho=1-\rho$. Impose $u+v+w=\rho+2\bar\rho$ for each clause. This proves NP-hardness independently of promise colouring and finishes Theorem 2.

## 5. Allowing the same rotations on arbitrary points

We show how one mixed action recovers the divisibility of integer exponents. The localization matters because the quotient in a divisibility test can have poles at 7. We must exclude accidental divisibilities caused by the removal of those primes.

For $m\ge1$ let $L_m$ be the order of the finite quotient $R/(\delta^m-1)R$. The valuations of $\delta^m-1$ at the two inverted primes are $0,-m$. Thus
$$
L_m=7^m\prod_{\sigma:K\hookrightarrow\mathbb C}
|\sigma(\delta)^m-1|.
$$
Indeed, localization deletes precisely the two prime factors over 7 from the fractional principal ideal norm. The remaining integral factors give the order of the quotient by the Chinese remainder theorem. The product is at most $2^{12}$, and there exist constants $c,C>0$ with
$$
c\,7^m m^{-C}\ \le L_m\le 2^{12}7^m .
$$
For the lower bound use the classical [Baker–Wüstholz theorem on linear forms in logarithms, Theorem 5.2.3 in these notes](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf). For each fixed conjugate $\eta$, take a principal logarithm and choose the integer $j$ nearest to $m\arg(\eta)/(2\pi)$. The form $m\log\eta-2j\log(-1)$ is nonzero since $\eta$ has infinite order, with coefficients $O(m)$ and imaginary part in $[-\pi,\pi]$. Its modulus is bounded below by a fixed inverse power of $m$ up to a positive factor. The inequality $|e^{it}-1|\ge 2|t|/\pi$ on this interval gives the stated product bound.

Choose a fixed positive multiple $b$ of 42 so large that $L_m>L_d$ whenever $m\ge b$ and $1\le d\le m/2$, possible by the exponential bounds. Put $\lambda=\delta^b$. Then for **all** signed integers $n,k$,
$$
n\mid k\quad\Longleftrightarrow\quad
\exists x\in R\quad \lambda^n x-x=\lambda^k-1 .
\tag{1}
$$
The forward implication follows from the geometric sum and invertibility. For the reverse, zero exponents are immediate and signs do not affect the ideals. For nonzero $n,k$, the ideal generated by the two differences is generated by $\delta^{b\gcd(|n|,|k|)}-1$ by the Euclidean algorithm on exponents. If the right side of (1) holds, this ideal equals $(\delta^{b|n|}-1)R$. A proper divisor of $|n|$ is at most $|n|/2$, so equality of the two quotient orders rules it out.

The powers of $\lambda$ are precisely $D^b$, an existentially definable group by the restricted product. It represents the additive integers with $1$ represented by $\lambda$. Formula (1) uses just the new mixed relation, addition and constants. We spell out why the **existential-universal** fragment already suffices for integer polynomial feasibility.

In additive exponent notation let $L(a,c,t)$ assert that $a,c$ divide $t$ and that
$$
\forall d\quad
(a\mid d\ \wedge\ c\mid d\ \wedge\ d\mid t)
\ \Longrightarrow\ (d=t\ \vee\ d=-t).
$$
This describes the two signs of the least common multiple, with value zero if either argument is zero. The two required divisibilities have existential witnesses by (1). In the implication the divisibility witnesses and the witness that $d$ belongs to $D^b$ are universally quantified, as they occur in the antecedent. All uses of the group law on fixed tuples can be written by its graph, with intermediate values in the appropriate block. In particular $d=-t$ is just the restricted multiplication of the representing elements giving the unit $1\in R$.

Impose $L(n,n+1,t)$, $L(n,n-1,s)$ and $t-s=2n$. The choices are $t=\pm n(n+1)$ and $s=\pm n(n-1)$. With both signs positive the equation holds. Two negative signs force $n=0$, and opposite signs force $n=0,1$ or $n=0,-1$, respectively. In each feasible case $t=n(n+1)$. Thus $t-n$ represents the square of $n$. Polarization gives multiplication with an existential-universal formula. Introducing all gate values and positive witnesses first, followed by all universal checks, translates arbitrary integer polynomial feasibility to this fragment. The Davis–Putnam–Robinson–Matiyasevich theorem proves undecidability.

The full interpretation of the integer ring gives the lower bound by true arithmetic. Conversely the structure has a computable presentation in the power basis. Adjacency and direction membership are decided by conjugation, and all action tests are exact field computations. Arithmetizing this presentation yields the reverse many-one reduction.

## 6. Scope of the transition

The distinction is also visible on a single copy of the exponent group. In the linear structure divisibility of exponents cannot be defined even with quantifier alternations. Otherwise Theorem 2 would make it Presburger, contradicting the square and multiplication definitions of Section 5. The mixed rotation allows an arbitrary point as the witness to (1). It changes what can be expressed on the original directions without introducing any multiplication of two unrestricted points.
