# The complex field with totally real numbers and algebraic isogeny orbits

Let $R=\mathbb Q^{\mathrm{tr}}$ be the field of all totally real algebraic numbers in $\mathbb C$. Write $O(a)$ for the set of finite complex $j$-invariants geometrically isogenous to an elliptic curve with invariant $a$.

**Theorem.** Assume [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1 and the construction for powers in §§3 and 8](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). The first-order theory of

$$
(\mathbb C,+,\cdot,0,1,R,(O(a))_{a\in\overline{\mathbb Q}})
$$

is decidable, including algebraic constants in the language. Each input uses finitely many algebraic anchors, given with isolating data. No reality or non-CM restriction on those anchors is needed.

More generally let $A\subseteq\overline{\mathbb Q}$ be nonempty with $[R(u):R]\le d$ for every $u\in A$. Arbitrary extra relations on $A$ are allowed. In the field expanded by $A$, these relations and the anchored orbit predicates, the complete theory with named algebraic constants is truth-table equivalent to the theory on $A$ with its extra relations and all algebraic polynomial traces. The reductions use the given bound $d$ and fixed modular data.

The main arithmetic ingredient below is unconditional. In a fixed algebraic isogeny orbit, elements of bounded degree **over the infinite field $R$** form an effectively listable finite set. For a non-CM anchor we give a linear lower bound in the least cyclic isogeny degree. This is what permits arithmetic coordinates of unbounded absolute degree in the logical application.

## Isogeny degree over the totally real field

Let $E$ have algebraic invariant $a$ and no complex multiplication. There is an effective integer $C_E$ such that, for every $z\in O(a)$ of least isogeny degree $N$,

$$
N\le C_E [R(z):R]. \tag{1}
$$

Take an algebraic model for $E$, and write $c$ for complex conjugation. Every isogeny of least degree has cyclic kernel, since otherwise full prime torsion can be divided out. Two cyclic subgroups of order $N$ yielding isomorphic quotient curves coincide. Indeed the homomorphisms from $E$ to a fixed isogenous elliptic curve form a free group of rank one by $\operatorname{End}(E)=\mathbb Z$, and equal-degree maps differ only by sign. Consequently the orbit of the kernel under a Galois group fixing $E$ has the same size as the orbit of $z$.

Work over a finite Galois extension $F/\mathbb Q$ containing the model and its conjugate, enlarged below if necessary. Put $G_F=\operatorname{Gal}(\overline{\mathbb Q}/F)$. For every $g\in G_F$ the commutator $cgc^{-1}g^{-1}$ fixes $FR$. It fixes $F$ by normality and fixes $R$ because $R/\mathbb Q$ is Galois and $c$ acts trivially there. We bound the kernel orbit under $G_{FR}$ from below.

Use the full adelic Tate module. An index bound $I$ for a subgroup in an ambient group ensures that every $I!$th power of the ambient group belongs to the subgroup, by the action on cosets. In particular every elementary unipotent with entry in $I!\widehat{\mathbb Z}$ is available, in any integral adelic basis. The index bounds used below are effective by Lombardo's results for [one elliptic curve](https://arxiv.org/abs/1403.3813) and [products, Theorem 1.1](https://arxiv.org/abs/1501.04600). The stable Faltings height inputs admit effective upper bounds from the [comparison with $j$-height](https://arxiv.org/abs/1611.01094).

**If $E$ and $E^c$ are not geometrically isogenous**, the joint image over $F$ has bounded index in the group of pairs of adelic matrices with equal determinants. Write $m=I!$ for an index bound. Lift a generator of the cyclic subgroup to a primitive adelic vector $v$ and complete it to a basis $v,w$. We may realize $g$ acting on $E$ by $v\mapsto v+mtw,\ w\mapsto w$ and trivially on $E^c$ for any $t\in\widehat{\mathbb Z}$. Then $cgc^{-1}$ acts trivially on $E$. The commutators give at least $N/\gcd(N,m)$ different cyclic subgroups modulo $N$, proving (1) in this case.

**If $E$ and $E^c$ are geometrically isogenous**, fix an isogeny $\phi:E^c\to E$ of degree $D$, enlarging the Galois field $F$ to define it. These cases and such a map can be determined effectively by the [isogeny bound of Gaudron and Rémond](https://arxiv.org/abs/1105.1230), modular polynomial tests and algebraic kernel enumeration. The composite $T=\phi c$ acts on the adelic module of $E$ by an integral matrix of trace zero and determinant $-D$, so $T^2=D I_2$. Indeed on complex uniformizing lattices it is induced by an antilinear map of the complex line, of trace zero, reversing orientation and of lattice index $D$. Passing to torsion gives the same relations on the Tate modules. For $g\in G_F$ with matrix $U$ on $E$, the matrix of $cgc^{-1}$ is $TUT^{-1}$ over the rational Tate modules, since $\phi$ is defined over $F$.

Now $m=I!$ uses the index bound for $E/F$ alone. Begin with the primitive lift and basis as above, writing

$$
T=\begin{pmatrix}a_0&b_0\\ c_0&-a_0\end{pmatrix}.
$$

After replacing $v$ by $v+t w$ for some $t\in m\widehat{\mathbb Z}$, we may assume the lower left entry $b$ of $T$ in the new basis satisfies

$$
v_p(b)\le v_p(4m^2D)\qquad\text{for every prime }p. \tag{2}
$$

Indeed that entry is $c_0-2a_0t-b_0t^2$. Its values at $0,m,-m$ recover $c_0,4ma_0,2m^2b_0$ by integral linear combinations up to signs. At each prime the minimum valuation of $a_0,b_0,c_0$ is at most $v_p(D)$ by the determinant. One of the three choices therefore works locally, and we choose them independently in the adelic product. The replacement is realized by $G_F$ and does not change the size of the $G_{FR}$-orbit because $FR/F$ is Galois.

Use the new basis, again denoted $v,w$. For any integer $t$, choose $g$ acting by $U_t$ fixing $v$ and sending $w$ to $w+mtv$. The commutator sends $v$ to

$$
T U_t T^{-1}U_t^{-1}v
=v+\frac{mtb}{D}Tv.
$$

The determinant of the two output vectors for $t,t'$ in this basis is $m(t'-t)b^2/D$. If the resulting cyclic subgroups agree modulo $N$, this determinant vanishes modulo $N$. By (2) this implies $N\mid m(4m^2D)^2(t'-t)$. Thus at least $N/(m(4m^2D)^2)$ distinct subgroups occur. Their count is bounded above by $[FR(z):FR]\le[R(z):R]$, proving (1).

## CM anchors

For a CM anchor all points of its orbit have endomorphism orders in one imaginary quadratic field $K$. The field can be found by searching ring class polynomials for the anchor after a [CM test](https://lucant.org/papers/230123-Cremona.pdf). Write $A_f$ for the class group of the order of conductor $f$ and $h_K$ for the field class number. By [ring class field theory](https://ocw.mit.edu/courses/18-783-elliptic-curves-fall-2025/mit18_783_f25_lec21.pdf), $A_f$ acts simply transitively on the $j$-invariants of that order. Complex conjugation acts on the group by inversion. Commutators of conjugation with lifts of these automorphisms fix $R$ and induce all squares. Hence

$$
[R(z):R]\ge |A_f|/|A_f[2]|.
$$

For an explicit bound, the [order class group exact sequence](https://www.math.ku.dk/bibliotek/arkivet/phd-theses/phd21fc.pdf#page=21) gives $|A_f|\ge h_K\varphi(f)/3$ by the quadratic order class number formula. Its kernel over the maximal order class group is a quotient of

$$
(\mathcal O_K/f\mathcal O_K)^\times/(\mathbb Z/f\mathbb Z)^\times.
$$

At an odd prime power the reduction kernel is a group of odd order and the quotient of residue units by scalar units is cyclic up to a group of odd order. This follows in the split, inert and ramified cases from the two residue factors, the quadratic residue field and the nilpotent radical, respectively. Each odd prime thus contributes at most one generator modulo squares. At $2$ there are at most six, since reduction modulo $4$ has size at most $16$ and $1+4(\mathcal O_K\otimes\mathbb Z_2)$ is isomorphic by logarithm to the additive rank-two group $4(\mathcal O_K\otimes\mathbb Z_2)$. For finite abelian groups the size modulo squares equals the size of the two-torsion. It follows that $|A_f[2]|\le64h_K\,2^{\omega(f)}$.

Consequently $[R(z):R]\ge\varphi(f)/(192\cdot2^{\omega(f)})\ge\sqrt f/1536$. The last inequality follows prime by prime, since $(p-1)/2\ge\sqrt p$ for $p\ge7$ and the three smaller primes cost a combined factor less than eight. This gives an effective conductor cutoff in every fixed CM orbit.

Thus for every algebraic anchor and every degree bound over $R$ one can compute a finite superset of the eligible values, using modular polynomials in the non-CM case and ring class polynomials in the CM case. Exact filtering is easy. For a finite Galois extension $L/\mathbb Q$ containing the candidate $z$, the field $L\cap R$ is the fixed field of the normal subgroup generated by complex conjugation in $\operatorname{Gal}(L/\mathbb Q)$. Orbit counting in that subgroup computes $[R(z):R]$.

## Separating the domains

For any finite tuple of anchored orbits let $\Omega$ be their product. For a field polynomial $P(u,z)$ with algebraic coefficients and $u\in A^k$, the absolute irreducible components of $P(u,\cdot)=0$ have uniformly bounded degrees. Their fields of definition, with the anchors adjoined, have **bounded relative degree over $R$**. Indeed adjoining $u$ costs at most $d^k$ over $R$, and conjugation permutes at most a bounded number of components. The original coefficients and anchors are fixed for this polynomial test.

The [positive orbit intersection argument](../ZariskiClosureWithMovingIsogenyPredicates/) applies to each component with the anchors appended. Each assigned point lies on an optimum that is a product of constant coordinates and free modular blocks after dropping the anchors. To recall why, the point has defect equal to the number of distinct non-CM anchor classes. Take a maximal subvariety through it of no larger defect. Fixing the anchors in its special closure drops dimension by at least this number, so the subvariety must be an entire component of the anchor fiber. The degree and number of these optima are bounded by the assumed theorem. Conjugation over the field of definition of the anchored component permutes the optima. Each constant coordinate thus has bounded relative degree over $R$ and belongs to its assigned orbit.

The unconditional cutoff proved above supplies a finite effective list of such constants independent of $u$. Free modular blocks also range over a finite list because pairwise modular levels are bounded by the projection degrees of the optima. For the uniform bound in varying dimension we use the fixed modular record and product construction of §§3 and 8 of the assumed paper. Therefore there is a single computable list of products $V$ with

$$
\{(u,z)\in A^k\times\Omega:P(u,z)=0\}
=\bigcup_V \{u\in A^k:P(u,\cdot)|_V=0\}\times (V\cap\Omega).
$$

The first factor is given by polynomial traces on $A$ by reducing modulo the ideal of $V$. Products not contained in a given specialized zero set contribute nothing for that specialization.

To pass to all formulas use the [finite-fiber elimination for ordinary complex quantifiers](../FirstOrderTestsWithMovingIsogenyOrbits/). Its first step works with arbitrary extra relations on a named countable set. Replace relation arguments by fresh variables restricted to that set and impose the field equalities separately. A generic complex witness avoids all nonzero specialized polynomials at all restricted assignments, since the domains are countable. Every other outcome is attained in a finite root set of one such polynomial. Quantifiers over countable domains move past the finite witness search using one possible counterexample per candidate for a universal test. Pure extra relations on restricted variables are unchanged by field elimination. This reduces the sentence to restricted quantification and field tests.

Use the rectangle identity on those tests. Boolean operations and projection preserve finite unions of rectangles, leaving a finite Boolean combination of separate sentences. The pure orbit sentences are decidable by the modular product description, since for one variable to be eliminated each product either imposes no restriction on it or supplies a finite fiber entirely in its assigned orbit. One tests those fibers and the generic case outside their union. Conversely every sentence about $A$ translates into the expanded field by restricting quantifiers. This proves the truth-table claim.

## Why the totally real side is decidable with all polynomial traces

The elementary field theory of $R$ is decidable by [Fried, Haran and Völklein](https://www.math.uci.edu/~mfried/paplist-cov/TotallyRealAbsGG.pdf). To handle the algebraic coefficients of a finite input, place them in a finite Galois field $L/\mathbb Q$. Compute $L_0=L\cap R$ as above. A basis of $L$ over $L_0$ remains independent over $R$ by Galois disjointness over the intersection. Expand each field test in this basis. On $R$ it is equivalent to the vanishing of all coefficient polynomials over $L_0$. Express the remaining coefficients in a single primitive element of $L_0$ and existentially quantify a root of its minimal polynomial in $R$. Every conjugate gives the same truth value because the corresponding automorphism of $\overline{\mathbb Q}$ preserves $R$. The decision procedure for the pure field now applies. Taking $A=R$ proves the first assertion.
