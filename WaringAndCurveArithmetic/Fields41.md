# Universal rank tests on genus-one curves with one Jacobian

**Theorem.** There is a computable sequence of smooth projective geometrically integral genus-one curves $C_i/\mathbb Q$, $i\ge1$, all with the same Jacobian over $\mathbb Q$, all of index two, such that the sets
$$
    \{i:X(\mathbb Q(C_i))\ne\varnothing\}
$$
as $X$ ranges over affine schemes of finite type over $\mathbb Q$ are exactly the computably enumerable sets. The same classification holds for each of these tests on $\mathbb Q(C_i)$.

* Representability of a simple rank-three matroid with at most three points per line and six three-point lines through any point.
* Attainment of the first flattening bound by a rational three-way tensor, or attainment at any positive grouped power.
* The lower of two consecutive ranks of a concise absolutely irreducible rational form in any prescribed degree $d\ge3$, for ordinary tensor rank and weighted Waring rank simultaneously.
* The lower of two consecutive multiplication costs of a commutative local rational algebra with radical cube zero, for unrestricted and symmetric bilinear algorithms simultaneously.

The witnesses may be chosen to pass over **every completion** of every field in the sequence at a nontrivial absolute value. All constructed tests agree on every algebraic extension of $\mathbb Q$ and every extension of a completion of $\mathbb Q$. In each tensor, form or algebra model a fixed format and threshold suffice with one scalar parameter. One fixed object per model has a c.e.-complete problem as only the curve varies. Inclusion and equality of the spectra on this sequence are $\Pi^0_2$-complete.

The [genus-five construction](../CurveTestsAndOptimalLists/Fields40.md) needed a rigid parameter curve to ensure that any chosen parameter meant the intended function up to two possibilities. In genus one the possible choices include arbitrarily large multiples. We interpret the integers relative to **any** nonzero choice by recovering divisibility from all its real poles. We use [Yangcheng Li, Comparing Rank-Three Matroid Representability over All Fields](https://hexagonmath.org/2612.12145v1), Lemma 3.1 for the auxiliary elliptic curve and Proposition 6.1 for matroid transfer, as preprint inputs.

## 1. The curves

Take distinct odd primes $\ell_i,q_i$ all congruent to three modulo four, and write $d_i=\ell_i q_i$. Require $d_j$ to be a square modulo $\ell_i$ for every $i\ne j$. Recursively choose both new primes congruent to $-1$ modulo all previous primes by Dirichlet's theorem. Then their product is one modulo the previous primes, and every previous prime is a square modulo the new primes by quadratic reciprocity.

Let
$$
 E: \ y^2=x^3+x,\qquad T=(0,0),\qquad
 K_i=\mathbb Q(E)(\sqrt{d_i x}).
$$
Write $C_i$ for the smooth projective model and $\gamma:C_i\to E$ for its natural map. The divisor of $x$ is $2T-2O$, and $T-O$ is not principal even geometrically. Thus these covers are geometrically connected and étale of degree two, giving genus one. Over $\overline{\mathbb Q}$ they are identified over $E$, with descent differing by the deck involution. With an origin above $O$ the map is an isogeny, so this involution is translation and acts trivially on the Jacobian. Hence the Jacobians are all isomorphic over $\mathbb Q$.

We have $E(\mathbb Q)=\{O,T\}$. Indeed a nonzero rational $x$ on this curve must be positive and every prime valuation of $x$ is even by the equation. Write $x=(a/b)^2$. Then $a^4+b^4$ is a square, excluded by Fermat's classical infinite descent. The two fibres over $O,T$ have residue field $\mathbb Q(\sqrt{d_i})$, since the leading coefficients of $x$ there are one in parameters $x/y$ and $y$ respectively. This proves the index assertion. Moreover the map on real points is surjective, since $x>0$ off these two points.

We claim
$$
                       E(K_i)=\mathbb Z\gamma+ E(\mathbb Q).
$$
Every such point is a morphism. The induced homomorphism of Jacobians, composed with the dual of the degree-two isogeny induced by $\gamma$, is a rational endomorphism of $E$, hence multiplication by an integer. Indeed the differential is rational and acts on the period lattice. This integer must be even by taking degrees, so the homomorphism is a multiple of the one from $\gamma$. Subtracting that multiple leaves a rational constant. Also for $B:y^2=x^3+x+1$ we have $B(K_i)=B(\mathbb Q)$, since a nonconstant map would make $B$ isogenous to $E$, impossible by their rational ranks. Here $B$ has a point of infinite order and rational affine first coordinates arbitrarily large by Li, Lemma 3.1.

## 2. Detecting boundedness

For a field element $R$ use the existential test
$$
          \exists a,b,w_1,\ldots,w_{15}\quad b^2=a^3+a+1,\qquad
                      a-R=\sum_{j=1}^{15}w_j^2.                 \tag{1}
$$
On nonnegative functions $R$ pulled back from $\mathbb Q(x)$ on $E$, this detects precisely absence of real poles. Necessity follows from rationality of $a$ and surjectivity on real points. A positive blowup contradicts the sum of squares on a punctured real neighborhood. This necessity also applies to any function unbounded above near a real point of $C_i$.

Conversely choose $a$ above the maximum. Then $a-R(z^2)$ is a positive rational function on the real line. By Pourchet's five-square theorem, also used in Li, Lemma 3.2, it is a sum of five rational function squares over $\mathbb Q$, by clearing the denominator with its square. Averaging the representations at $z$ and $-z$ gives five squares plus $x$ times five squares over $\mathbb Q(x)$, using even and odd parts.
Since $x=(y/(1+x^2))^2+(xy/(1+x^2))^2$, this gives (1).

## 3. Arbitrary multiples as units for integer arithmetic

Existentially choose any nonzero $N$ in $2E(K_i)$. Write $N=[n]\gamma$ for some nonzero even $n$. Use the rational functions
$$
 q=1+x,\qquad r=x/y
$$
on $E$, with $r(O)=r(T)=0$. The only real pole of $q$ is $O$, of order two. The function $r$ is regular on the entire real locus and a uniformizer at $O$.

Take as domain $O$ and the nonzero $M\in 2E(K_i)$ satisfying (1) for
$$
                            R=q(N)/q(M).
$$
If $M=[m]\gamma$, this is a nonnegative rational function in $x$, since $q$ is even. It has no real poles exactly when $n\mid m$. Indeed $E(\mathbb R)$ is a circle since the cubic has only one real root. The real $n$-torsion is contained in the real $m$-torsion exactly when $|n|$ divides $|m|$. At a common pole both orders are two since multiplication is étale. Thus the domain is exactly $\mathbb Z N$.

Use $O,N$ as zero and one and the group law for addition. For three domain elements $M=[j]N$, $U=[k]N$, $V=[l]N$ test (1) on
$$
               R=q(N)^3\big(r(M)r(U)-r(V)r(N)\big)^2 .
$$
Again this lies in $\mathbb Q(x)$ by inversion symmetry. The only potential real poles lie above $N=O$. There, writing $z=r(N)$, we have $r([j]N)=jz+O(z^2)$ and $q(N)$ has leading term $z^{-2}$. Thus the test succeeds precisely when $jk=l$.

This is a uniform existential interpretation, since the graphs of the group operations and of all the functions on their indicated domains are given by finite chart conditions. The case $M=O$ in the domain is a separate disjunct. All nonzero even choices of $n$ give the same integer arithmetic.

## 4. Reading the index

For an arbitrary c.e. set $W$ require by integer Diophantine representation that $M=[j]N$ with $j\in\{d_h:h\in W\}$. Put
$$
                       u=q(N)r(M)r(N).
$$
At each point over $N=O$ this is regular with residue $j$. Seek a field variable $v$ passing (1) with $R=q(N)(u-v)^2$, and a projective point on
$$
                         X^2+Y^2=vZ^2.
$$
At a point over $\gamma=O$ the residue field $\mathbb Q(\sqrt{d_i})$ is real. The sum-of-squares bound forces $v$ regular with residue $j$ there, since otherwise $R$ blows up positively. Reducing primitive projective coordinates now exhibits $j=d_h$ as a sum of two squares over that residue field. If $h\ne i$ the residue field embeds in $\mathbb Q_{\ell_h}$ by construction. But $-1$ is nonsquare there and $d_h$ has valuation one, impossible for an unramified quadratic norm.

Conversely if $i\in W$ take $j=v=d_i$. The test works by (1), since the potential poles cancel and $u$ is even. Also $d_i$ is a sum of two squares in $K_i$, being the square of $\sqrt{d_i x}$ divided by the sum of two squares $x$. This proves the required equivalence.

## 5. Local agreement and transfer

Add the following independent alternatives to the existential predicate.

* Two is a square or minus one is a sum of four squares.
* There are affine points $(x',y')$ on $E$ with $x'\ne0$ and $(a,b)$ on $B$ such that $a-x'$ is a sum of four squares.

Neither alternative holds over $K_i$. The first fails by regularity and real points. In the second, the point on $E$ must be nonconstant and surjective on real points by §1 and connectedness of $E(\mathbb R)$. Its first coordinate is therefore unbounded above while $a$ is rational.

Over extensions of completions of $\mathbb Q$ the first alternative holds by the real square root or the local four-square theorem. Over algebraic extensions the answer is independent of $W$, since any original witness supplies an affine point on $E$ with nonzero first coordinate by the choice of $N$. Then choose $a$ above every real conjugate of that coordinate. The difference is a sum of four squares over the number field of definition by Hasse–Minkowski. For any completion of $K_i$ at an absolute value trivial on $\mathbb Q$, choose a rational point of $B$ with $a>0$. Take $y'$ nonzero of positive valuation and solve $x'^3+x'=y'^2$ near zero by Hensel lifting. Then $x'\ne0$ and $a-x'$ is a sum of four squares by lifting a rational representation of $a$ at a nonzero coordinate. Completions nontrivial on the constants contain a completion of $\mathbb Q$.

Use ordinary inverse variables for inequations and idempotent selectors for disjunctions to obtain affine equations. Apply Li Proposition 6.1 over the infinite fields here for the matroids. For the three-way tensor take [the boundary construction](../ArithmeticRankAndLocalDimension/Pencil38.md), including its power argument. For the forms and algebras use [the local lifting theorem](../CurveTestsAndOptimalLists/Transfer40.md). A universal c.e. relation on the index and code keeps the format fixed. To pin a code $e$ as one scalar use $M'=[j']N$ in the interpreted domain and (1) on
$$
                    q(N)\big(q(N)r(M')r(N)-e\big)^2 .
$$
This enforces $j'=e$ on all test curves by the same residue argument. The scalar is pinned by a single equation outside the selectors.

Conversely all these predicates on the sequence are computably enumerable by enumeration of coordinates in the explicit function fields and testing identities. For the power question also enumerate powers. For inclusion or equality the upper bound follows by quantifying universally over indices and witnesses on one side, then existentially over witnesses on the other. For hardness compare the full set with the domain of an arbitrary program, with the full set on the left for inclusion. Either comparison decides totality.

## 6. Witness growth

For any partial computable nonnegative integer function $g$ on positive indices we can choose the test of $\operatorname{dom}g$ so that every successful affine witness for index $i$ has a coordinate of pole degree at least $g(i)$. Indeed include a further domain element $P=[g(i)+1]N$ by the same integer representation, retaining its affine first coordinate explicitly. The selected index must be $i$ by §4 and neither alternative is available. The degree of $x(P)$ on $C_i$ is
$$
                   4 n^2(g(i)+1)^2,
$$
by degrees of $\gamma$, elliptic multiplication and the first coordinate. In particular no large choice of the interpreting unit can decrease this bound.

This consequence holds also for the maximum pole degree of factor coordinates of optimal lists for the ordinary or weighted form, and the maximum pole degree of scalar coordinates of optimal bilinear algorithms. Indeed the pivot decoders in [the local lifting argument](../CurveTestsAndOptimalLists/Transfer40.md) recover the witness by a bounded number of field operations, chosen from finitely many charts in fixed format. Pole degree is subadditive for sums and products, and unchanged by inversion. Use a universal relation with a code as in §5, so that an integer factor $c\ge1$ bounding the increase in height is fixed independently of the program, since the code itself is rational. Ask instead for $P=[g(i)+c]N$ by choosing the corresponding program. This gives the asserted bound since $4n^2(g(i)+c)^2/c\ge g(i)$.
