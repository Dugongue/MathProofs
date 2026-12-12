# High powers determine bounded multisets

**Conditional result.** If the truncated height inequality of Vojta holds for rational points, then for every $h\ge 2$ there is an $n_0(h)$ such that, for every $n\ge n_0(h)$, a sum of $h$ positive rational $n$th powers determines the multiset of its bases. Repetitions are allowed.

In particular $f(T)=(T+1)^n$ is an integer polynomial whose values on nonnegative integers form a Sidon sequence. This answers [Erdős problem 324](https://www.erdosproblems.com/324) under the stated input. A second proof below needs only non-density on a single quintic surface to obtain the existence of an exponent for pairs.

We use the conjectural height inequality announced in [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*](https://github.com/openai/math/blob/main/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/README.md). Neither proof in this note verifies that manuscript. The reductions are qualitative and do not produce a numerical exponent.

## A uniform bound on exceptional subsums

Fix $s\ge 2$ and nonzero rational coefficients $c_i$. Write $T$ for the open torus of $\mathbb P^{s-1}$ where no coordinate vanishes. A point $P=[z_1:\cdots:z_s]$ of $T$ on the hyperplane $\sum_i c_i z_i=0$ is **nondegenerate** if no proper nonempty subsum vanishes. Use primitive integer coordinates at rational points, and write

$$
H(P)=\log\max_i |z_i|,\qquad
R(P)=\sum_{p\mid z_1\cdots z_s}\log p .
$$

We first prove that there is a constant $C>0$, depending only on the coefficients, such that every nondegenerate rational point satisfies

$$
H(P)\le C(1+R(P)). \tag{1}
$$

The essential issue is to include points on the exceptional subvarieties, since the powers under consideration could all lie there.

**Stabilizers.** Let $Z$ be a geometrically irreducible closed subvariety of the hyperplane inside $T$, containing a nondegenerate point. Its stabilizer under torus translation is finite. Otherwise its connected stabilizer contains a positive-dimensional subtorus $S$. Translating a nondegenerate point by $S$ gives

$$
\sum_i c_i z_i\chi_i(u)=0\qquad(u\in S)
$$

with coordinate characters normalized by $\chi_s=1$. At least two characters differ because $S$ is nontrivial. Independence of distinct Laurent monomials forces each group with a common character to sum to zero, contrary to nondegeneracy.

By the structure theorem for closed subvarieties of a semiabelian variety, such a $Z$ is of log general type. See [Morrow and Rosso, Theorem 7.16, citing Vojta's Theorem 5.16](https://content.algebraicgeometry.nl/2023-3/2023-3-009.pdf#page=29) with additional divisor zero.

**Induction on dimension.** Prove (1) for closed subsets of the hyperplane in $T$ defined over $\mathbb Q$. Dimension zero is immediate. Take one irreducible component over $\mathbb Q$ at a time. If it splits geometrically, every rational point belongs to the intersection of all its conjugate components, a proper closed subset defined over $\mathbb Q$. Components containing no nondegenerate points need no bound.

For a remaining component $Z$, take a smooth projective resolution $X$ of its projective closure, with morphism $\pi$ to the closure and reduced simple normal crossings boundary $D$ over the coordinate hyperplanes. Take the resolution to be an isomorphism over the smooth part in the torus. The divisor $K_X+D$ is big by the structure theorem. Fix an ample divisor $A$ on $X$ with $A-\pi^*\mathcal O(1)$ ample as well. Choose an integer $b>0$ with $b(K_X+D)$ linearly equivalent to $A+F$ for some effective divisor $F$. Off its support $h_A\le b h_{K_X+D}+O(1)$.

The precise external hypothesis used here gives, off a further proper closed set, for rational lifts $Q$ of smooth points $P$,

$$
h_{K_X+D}(Q)\le N^{(1)}(D,Q)+\frac{1}{2b}h_A(Q)+O(1).
$$

The truncated count is at most $R(P)+O(1)$. Indeed outside a fixed finite set of primes the morphism and boundary extend to integral models, and any reduction meeting $D$ maps to a coordinate hyperplane. Such a prime divides the primitive coordinate product and is charged only once. One may omit the fixed set of bad primes from the counting function.

Absorbing the half-height now gives $H(P)\le h_A(Q)+O(1)\le 2bR(P)+O(1)$. The singular locus and images of the exceptional sets are contained in a proper closed subset of $Z$, by properness and dimension. One may include their finite Galois conjugates. Apply induction there. Taking the maximum of the finitely many constants proves (1).

## Applying the bound

Suppose that the $z_i$ are positive rational $n$th powers. Their primitive coordinates can be written $u_i^n$ with positive integers $u_i$ of common gcd one, by first clearing denominators of the bases and then dividing out their common gcd. Thus

$$
R(P)\le\sum_i\log u_i\le sH(P)/n.
$$

For $n>2Cs$ we obtain $H(P)\le2C$. If any two bases differ then $H(P)\ge n\log 2$. Thus for every sufficiently large $n$ all entries of a nondegenerate solution are equal.

Given two equal sums of $h$ powers, move everything to one side and partition the signed terms into minimal vanishing subsums. Only finitely many coefficient patterns of length at most $2h$ with coefficients $\pm1$ can arise. Take the maximum of their thresholds. In each minimal subsum the bases are then equal, with as many plus as minus signs. This proves the multiset claim.

## A second route for pairs using only a single surface

Here assume only that the rational points of the smooth surface

$$
X \; : \quad x_1^5+x_2^5=x_3^5+x_4^5\quad\text{in }\mathbb P^3
$$

are not Zariski dense. This is an instance of weak Bombieri–Lang, since adjunction gives $K_X=\mathcal O_X(1)$. We prove that there is a positive integer $d$ such that **every positive multiple of $d$** works for pairs.

The rational points are contained in finitely many geometric curves and points. Retain only irreducible curves that contain a positive rational point with unequal unordered pairs and all coordinates nonzero. On the smooth model of each retained curve write $f_i=x_i/x_4$ for $1\le i\le3$ and $f_4=1$. Some ratio is nonconstant. Let $B$ be the union of the supports of their divisors.

If the genus is zero, $B$ has at least three points. Otherwise, over an algebraic closure choose a parameter placing $B$ inside $\{0,\infty\}$. Every $f_i$ is then $c_i t^{a_i}$. Grouping equal exponents in the quintic identity gives a separate identity in each group. Evaluate at a positive nontrivial point, lifting to the smooth model. Each group has terms of both signs. A single group would make the map constant, and two groups force paired equalities, both impossible.

Choose a prime $\ell\ge5$ larger than every absolute nonzero order of these functions at the finitely many boundary points on all retained curves. Pull the curves back by the coordinatewise $\ell$th-power map of projective space. For each curve component of the pullback, its smooth model covers the original smooth model with some degree $D'$. Above any $P\in B$ choose $i$ with nonzero order there. Writing $g_i$ for the corresponding ratio upstairs yields

$$
\ell\operatorname{ord}_Q g_i=e_Q\operatorname{ord}_P f_i
$$

at every $Q$ above $P$, so $\ell\mid e_Q$. Riemann–Hurwitz bounds the upstairs genus $g'$ by

$$
2g'-2\ \ge\ D'\big(2g-2+|B|(1-1/\ell)\big)>0.
$$

This is positive also in genus one, where $B$ is nonempty. Over a common number field defining the finitely many components and their normalizations, [Faltings's theorem](https://www.mathunion.org/imu-awards/fields-medal/fields-medals-1986) gives finitely many points on each smooth model. Singular points, isolated components and fibers above the original isolated points contribute only finitely many more. Positivity ensures that unequal unordered pairs remain unequal on taking powers. Hence only finitely many nontrivial positive rational projective points survive at exponent $5\ell$.

For each surviving point pick a coordinate ratio different from one and a prime where it has nonzero valuation. Choose $M$ strictly larger than the absolute values of all these chosen valuations, or take $M=1$ if there are no points. No surviving point can be a coordinatewise $M$th power of a rational point. Therefore $d=5\ell M$ works, and a solution at any multiple of $d$ would give one at $d$ by powering the bases. This proves the second assertion.
