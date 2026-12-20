# Tensor powers and arithmetic capacity

Use the [comparison theorem](Contexts.md) and its independently proved field criterion. For central simple $A/\mathbb Q$ of degree $a$ and index $d$ define $u(A)$ as the largest $r$ such that every number field of degree at most $r$ is visible in its multiplication. The following computations use the classical local invariant theorem, Brauer–Hasse–Noether and period equals index over number fields. See [Gille and Szamuely, Central Simple Algebras and Galois Cohomology](https://www.math.ens.psl.eu/~benoist/refs/Gille-Szamuely.pdf). Specifically the index is the least common multiple of the local invariant denominators, and restriction multiplies a local invariant by the local extension degree.

## Exact finite-copy law

$$
 u(A)=a/d,\qquad
 u(A^{\otimes k})=a^k\frac{\gcd(d,k)}{d}\quad(k\ge1).
$$

The largest degree of any single visible field is $a$, attained by a maximal subfield. Indeed the field criterion bounds it by $a$, and a maximal subfield of degree $a$ exists by the central simple algebra structure theorem over infinite perfect fields (equivalently take a maximal subfield in the division factor and a separable extension of it of degree $a/d$, acting by regular matrices).

Restriction cannot increase the index, so every degree at most $a/d$ works. To show sharpness choose a field of degree $a/d+1$ split completely at all ramified places, including the real one if needed. Such a field is obtained by weak approximation on coefficients of a monic polynomial. Require distinct local roots near fixed distinct rational numbers at those places and Eisenstein at one new finite prime. The local splitting conditions are open by simple-root lifting and continuity. The index remains $d$ and the field criterion fails. Tensor powers multiply each invariant by $k$, giving the formula. The proof of this paragraph uses no contextual implication of the comparison theorem.

In bits the normalized limit is $\log_2 a$, while the finite-copy difference from $k\log_2 a$ is exactly $\log_2(d/\gcd(d,k))$. Thus the limit forgets a periodic obstruction. This price measures universal field coverage, not an assertion about asymptotic tensor rank.

## An effective finite comparison given local indices

Let $d_{A,v}$ be the local indices. For a degree $r$ field let $g_v$ be the greatest common divisor of the degrees of the local field factors at $v$. Then

$$
 J_A(g)=\operatorname{lcm}_{v}\frac{d_{A,v}}{\gcd(d_{A,v},g_v)}
       =\operatorname{ind}(A\otimes F).
$$

This follows prime by prime from the restriction formula. To compare $A,B$ take only the union of their ramified places, using value one at unramified places. For each $1\le r\le a$ try every divisor $g_v$ of $r$ at finite places, and 1 or, for even $r$, also 2 at the real place. Every such profile occurs. At finite places prescribe $r/g_v$ distinct separable irreducibles of degree $g_v$, using translates of an irreducible polynomial. Their factor degrees persist in a sufficiently small neighborhood by Hensel factorization and Krasner's lemma. At the real place take all real roots or all nonreal conjugate pairs as requested. Use weak approximation and one extra Eisenstein condition as above.

Consequently ordinary visibility inclusion holds precisely when $rJ_A(g)\le a$ always implies $rJ_B(g)\le b$. For equal degrees this reduces to $d_{B,v}\mid d_{A,v}$ at every place. Sufficiency is direct. For necessity use $r=a$ and $g_v=d_{A,v}$, so $J_A=1$. A failure gives a single degree-$a$ primitive polynomial separating the two commutative tests.

## A separation with identical flattening ranks

Take the degree-three division algebra with invariants $1/3,-1/3$ at two finite places and zero elsewhere, which exists by Brauer–Hasse–Noether. Its opposite has the same local indices and the two multiplication tensors have identical flattening ranks (each rank is 9 by the unit). They see exactly the same number fields at **every individual power**. Yet composing each with the opposite algebra produces respectively a split degree-nine algebra and an index-three degree-nine algebra. The two universal capacities are 9 and 3. A quartic field completely split at the two places distinguishes them. Thus singleton prices and even all unassisted commutative power tests can miss a difference exposed by one composition.

## Conversion and cancellation

Write $A\preceq B$ for the equivalent conditions in the comparison theorem. For central simple $C$,

$$
 A\otimes C\preceq B\otimes C\quad\Longleftrightarrow\quad A\preceq B.
$$

The common degree cancels and $C\otimes C^{\rm op}$ contributes a split factor to the index. Thus a common central simple auxiliary factor cannot enable a failed simulation. By contrast a common power can. At equal degrees the positive $k$ for which $A^{\otimes k}\preceq B^{\otimes k}$ are precisely the multiples of the order of $[B]-[A]$ in the Brauer group, since the relative algebra must split.

More generally, for $a,b>1$ let $m(k)$ be the largest nonnegative $m$ such that $A^{\otimes m}\preceq B^{\otimes k}$. Put $j_{k,m}$ equal to the index of the class $k[B]-m[A]$. Then

$$
 m(k)=\max\{m\ge0:a^m j_{k,m}\le b^k\},\qquad
 \lim_{k\to\infty}m(k)/k=\log b/\log a.
$$

Indeed $m=0$ works, and $j_{k,m}$ depends only on the two exponents modulo the respective periods. It is bounded by a fixed $J$. For large $k$ the floor of $(k\log b-\log J)/\log a$ works, while $k\log b/\log a$ is an upper bound. These rates refer to the balanced simulations specified in the theorem.