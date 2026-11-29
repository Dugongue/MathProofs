# Finite-field tensor nonisomorphism in linear PC degree

Fix $F=\mathbb F_q$. The conjecture asks for an $O_q(n)$ degree bound for ordinary Polynomial Calculus (PC) on every $F$-nonisomorphic pair of three-tensors of side at most $n$. The axioms are the literal cubic action equations, two-sided inverse equations on the three matrix pairs, and $x^q-x$ on their entries. These proofs apply to odd $q$ as requested and also work in even characteristic. They are informal. The universal upper bound remains open. For the underlying proof system see [Galesi–Grochow–Pitassi–She](https://doi.org/10.4230/LIPIcs.CCC.2023.4).

**Theorem 1.** A uniformly random $n\times n\times n$ source has probability at least $1-q^{-2n\lfloor n/2\rfloor}$ of admitting an $O_q(n)$-degree refutation against **every** nonisomorphic target. There is a deterministic polynomial-time test accepting a set of sources of at least this density. The test looks only at the source. The proof uses a bound on the difference of two endomorphism-space dimensions that can also handle large stabilizers.

**Theorem 2.** The worst-case conjecture is equivalent to its restriction to pairs supplied with an explicit isomorphism over the fixed quadratic extension $\mathbb F_{q^2}$. Even multiplication tensors of absolutely local algebras with radical cube zero suffice. [Quadratic reduction](Quadratic.md)

**Theorem 3.** The linear upper bound holds against arbitrary targets when the source is multiplication in a product of matrix algebras over truncated one-variable algebras over arbitrary finite extensions of $F$, up to $F$-isotopy and zero padding. This includes negative pairs that become isomorphic over the algebraic closure, every semisimple associative algebra over $F$, and nonsemisimple blocks of unbounded nilpotence length. [Frobenius proof](Frobenius.md) · [Matrix block proof](MatrixBlocks.md)

## A bound from selected slices

View the $m$ source slices as maps $A_i:F^b\to F^a$ and write $\mathcal A$ for their linear span. Write $\mathcal B$ for the corresponding target span. Suppose their dimensions agree. If they differ the flattening minor of order one greater than the smaller rank gives a refutation of degree $O(n+1)$ by Cauchy–Binet, using reverse transport if required. Here $a,b,m\le n$. Select $t$ source slices, or $t$ independent constant combinations that can be made the first $t$ slices by an $F$-basis change. Define
\[
E_t=\{(U,V): U A_i=A_i V\ (1\le i\le t)\},\qquad
E=\{(U,V): U A_i=A_i V\ (1\le i\le m)\}.
\]
Both are unital associative subalgebras of $M_a(F)\times M_b(F)$. Put $d=\dim E_t-\dim E$. Every negative pair has a refutation of degree
\[
O\big(n+q+(q-1)(mt+d)\big).
\tag{1}
\]
In particular bounded $t$ and $d=O(n)$ suffice. The dimension of $E_t$ itself can be quadratic. For example if an identity slice and selected ratio matrices generate the same unital algebra as all the normalized slice ratios, their common centralizers agree and $d=0$. The earlier bound obtained by fixing the entire smallest-mode matrix is $O(a+b+q m^2+1)$. [Fixed-mode certificate](https://github.com/Dugongue/MathProofs/blob/main/ExactMatrixProofDegrees/FiniteModeDegree.md)

**Finite-grid rules.** In independent $F$-coordinates a polynomial of degree $D$ vanishing at every $F$-point has a derivation from the field equations in degree at most $\max(D,q)$. Reduce each monomial by $z_i^q=z_i$. The remainder has individual degrees $<q$ and vanishes on the grid, hence is zero by iterated univariate interpolation. The reductions only lower degree. The same rule works on any fixed affine linear space with its defining equations: project onto it along a constant complement, telescope the substitution difference, and use free coordinates chosen as affine $F$-linear forms in the original entries. Their field equations follow from the original field equations since the coefficients lie in $F$.

A subspace of codimension $d$ in such a space has indicator $\prod_{j=1}^d(1-\ell_j^{\,q-1})$ for independent defining linear equations $\ell_j=0$. A proof with those extra equations can be replayed multiplied by that indicator. The weighted extra axioms follow by the finite-grid rule. This costs $(q-1)d$ additional degree, up to the degrees of the initial equations. Coordinate pins use the same rule. Summing the pin indicators over every assignment gives one by univariate interpolation.

**After fixing slice images.** Use the equivalent raw identity
\[
P A_i=B(w_i)Q,\qquad B(w)=\sum_j w_j B_j .
\]
Here the $w_i$ are columns of the appropriate third-mode map or inverse transpose, and $Q$ is the appropriate named map or inverse transpose in the column mode. Cancelling inverse pairs gives these identities in constant degree. Pin the $mt$ entries of the chosen $w_i$ to constants. The first $t$ identities now put $(P,Q)$ in a fixed linear space $H$. Write $g(P,Q)=\det P\det Q$. If $H$ contains no pair with both matrices invertible, $g$ vanishes on its $F$-points. The finite-grid rule gives $g=0$ in degree $O(n+q)$, contradicting the named inverses. For this cancellation, the determinant of an inverse product equals one by column telescoping against the identity in degree $O(n)$.

Otherwise, take any invertible $h=(P_0,Q_0)\in H$. Then $H=h E_t$ by left multiplication. Its invertible points partition into right cosets of $E^\times$, where units are exactly the pairs with both entries invertible (their inverses satisfy the reversed intertwining equations). The coset through $h'$ is exactly the invertible part of the linear subspace $h'E$ of $H$. Choose one representative per coset and use the codimension-$d$ indicator $e_{h'}$ of its linear subspace. The spaces may meet at singular points. The polynomial
\[
g(P,Q)\left(1-\sum_{h'} e_{h'}(P,Q)\right)
\]
vanishes everywhere on $H(F)$, including those intersections. The finite-grid rule and determinant cancellation give $\sum_{h'}e_{h'}=1$ in degree $O(n+q+(q-1)d)$, independently of the number of cosets.

On the subspace through $h'=(P_1,Q_1)$, every matrix identity
\[
P A_i=P_1 A_i Q_1^{-1} Q
\]
is linear and follows from the subspace equations. There must be some $i$ with $P_1 A_i Q_1^{-1}\notin\mathcal B$. Otherwise the slice spaces of equal dimension would be equivalent, and the two spanning lists would differ by an invertible change on their indexing space, also for redundant lists. That would give an $F$-isomorphism. Take an $F$-linear functional killing $\mathcal B$ and nonzero at the offending matrix. Cancel $Q$ using its named inverse in the raw action equation and apply the functional to get a nonzero constant. Replaying with $e_{h'}$ derives $e_{h'}=0$. Sum over the cosets and discharge the outer $mt$ pins to obtain (1). This is a degree argument on the original variables. It uses no axiom naming a coset or a representative.

## Why two slices usually suffice

For independent uniform $n\times n$ matrices $A_1,A_2$ put $h=\dim E_2$. We show $\mathbb E q^h\le q^{6n}$. For fixed $P,Q$ put $u(P,Q)=\dim\{M: PM=MQ\}$ and $c(P)=u(P,P)$. Counting the pairs in $E_2$ gives
\[
\mathbb E q^h=\sum_{P,Q}q^{-2(n^2-u(P,Q))}.
\]
There are at most $2^n q^n$ similarity types of $n\times n$ matrices over $F$: in rational canonical form the degrees of the monic invariant factors form a composition of $n$, and there are at most $q^n$ choices of polynomials for each composition. Also $2u(P,Q)\le c(P)+c(Q)$. To see this, regard the matrices as $F[x]$-modules. A pair of cyclic primary blocks $f^i,f^j$ contributes $\deg(f)\min(i,j)$ to Hom, and unlike primaries contribute zero. Hence $u(P,Q)$ is the weighted dot product of the two lists that count primary blocks of length at least $k$, summed over $f,k$. Apply $2xy\le x^2+y^2$ coordinatewise.

The similarity class of $P$ has size at most $q^{n^2-c(P)+n}$. Indeed the determinant is a degree-$n$ function on its linear centralizer, nonzero at the identity. Any nonzero polynomial function of total degree at most $n$ on $F^v$ has support at least $q^{v-n}$. In its reduced representative take a monomial of highest total degree. After any specialization outside the support of that monomial its coefficient survives, since an extension of the monomial with positive outside degree would have larger degree. At least one assignment on its at most $n$ remaining coordinates is nonzero. This bounds the number of centralizer units from below and proves the class bound by orbit-stabilizer. Grouping the expectation by the two similarity types now gives
\[
\mathbb E q^h\le (2^n q^n)^2 q^{2n}\le q^{6n}.
\]
So $\Pr(h>8n)\le q^{-2n}$. Consecutive disjoint pairs among the $n$ coordinate slices are independent. Except with probability at most $q^{-2n\lfloor n/2\rfloor}$ one pair has $h\le8n$. Testing each pair is linear algebra over $F$. Use that pair in (1). The sufficient property of having some pair in the slice space is basis invariant, while the fast acceptance test uses the displayed coordinate pairs. The target was never sampled. Individualizing slices and examining the resulting matrix-tuple symmetries has average-case algorithmic precedents. The assertion here concerns ordinary proof degree and the exceptional-set estimate. [Grochow, Qiao and Tang](https://arxiv.org/abs/2012.01085)

In $O(n^2)$ witness variables a degree-$D$ proof can be chosen with expanded size $n^{O(D+1)}$: retain a basis for successive bounded-degree spans of derived lines and record the polynomially many additions and variable multiples per basis update in the ambient monomial dimension. Thus the requested $n^{O_q(n)}$ size bound also holds on this set of sources. Formula (1) allows $d$ to be quadratic in the worst case. [Explicit surviving cases](Quadratic.md)
