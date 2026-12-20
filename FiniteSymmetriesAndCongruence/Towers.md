# An undecidable drop from the sharp trace distance to zero

Fix any finite set of rational primes $S$. There exists a computable tower
$$
 \mathbb Q=K_0\subset K_1\subset\cdots,\qquad K_\infty=\bigcup_n K_n,
$$
of totally real multiquadratic fields such that $[K_n: \mathbb Q]=2^n$ and every prime of $S$ splits completely at every stage.

**Theorem.** There is one non-CM elliptic curve $E/\mathbb Q$ of rational rank at least 18 and a computable sequence of rational quadratic twists $D_u$ of $E$ such that
$$
 u\equiv v \quad\Longleftrightarrow\quad
 D_u\simeq D_v\text{ over }K_\infty
$$
is universal among computably enumerable equivalence relations. The same holds for isogeny with exactly the same relation. At every finite stage two distinct indices either already give isomorphic curves or have trace disagreement density exactly $1/2$ over $K_n$.

More generally, for each $k\ge1$ put $v(k)=2^{\lfloor\log_2 k\rfloor}$. From distinct indices $u,v$ one can compute rational products $A,B$ of exactly $k$ twists each of the same $E$, with
$$
 d_{K_n}(A,B)=
 \begin{cases}
  0 & D_u\simeq D_v\ \text{over }K_n,\\
  1/(2v(k)) & \text{otherwise}.
 \end{cases}
$$
The second value is the sharp minimum for nonisogenous products of $k$ non-CM elliptic curves over **each** $K_n$. The density is among prime ideals ordered by norm at that finite stage. There is no density over an infinite field in this statement.

For fixed $k$ this quantity starts at its positive value and either stays there forever or drops to zero in one step. Deciding whether the drop ever happens is computably enumerable complete. Even approximation of the limiting density to absolute error strictly less than $1/(4v(k))$ is impossible uniformly by an algorithm. All twists used are already locally trivial over $\mathbb Q$ at the places in $S$ and at infinity. More strongly, for **each** prime $p$ there is a computable stage $n(p)$ at which **all** the twists used, for all indices and all $k$, are trivial over every completion of $K_{n(p)}$ above $p$. Hence over every completion of $K_\infty$ all the $D_u$ are isomorphic, even on the negative global instances. One fixed reference curve and orbit work for every input $S$, with the tower and twists computable uniformly in $S$ once those data are fixed.

## 1. Choosing the rational square classes

Apply [the affine independence theorem](Independence.md), Theorem 1, to the regular quadratic extension
$$
 \mathbb Q(t)(\sqrt{1+t^2})/\mathbb Q(t).
$$
Exclude the fibre at infinity and impose no local conditions for this choice. Fix one of the resulting free orbits $z+H$ assigned this test. Its parameters are all distinct and give pairwise geometrically nonisogenous non-CM elliptic curves of rank at least 18. Take one such curve as $E$. The rank bound is on this reference curve and the original orbit fibres. We impose no rank bound on their twists.

On this orbit there is a **computable** sequence of distinct points with parameters $t_i$ such that the classes
$$
                        r_i=1+t_i^2,\qquad i\ge1,
$$
are jointly independent in $\mathbb Q^\times/\mathbb Q^{\times2}$. The points can include translates of arbitrarily large lattice boxes. To see why this needs no effective Mordell conjecture, fix the finite rational data of this one orbit, including its basis. At step $j$ search over $x\in H$ for all the points $z+x+u$ with $\|u\|_\infty\le j$ in that basis. Require new points and independence of the accumulated list, a finite test by square classes. Theorem 1(4) with the previously adjoined radicals in the auxiliary number field guarantees success outside finitely many $x$. Concatenate the boxes in a fixed order. This uses only one fixed choice of initial orbit, independent of $S$.

For each $i\ge1$ choose two previously unused indices $a,b$ with the same vector of local square classes of $r_a,r_b$ at the primes in $S$ and at the first $i$ rational primes. Put $q_i=r_a r_b$. The search terminates since each local square class group is finite and computable by valuation parity and the unit residue modulo $p$ for odd $p$, or modulo eight at two. The $q_i$ remain independent by disjoint supports. They are positive, locally square at $S$ and eventually locally square at each prime with an explicit cutoff.

## 2. Turning connectivity into isomorphism

Use the fixed forest of [Arithmetic §2](Arithmetic.md) on the positive integers, placing vertex $i$ at the even integer $2i$. For every such vertex attach a private infinite ray of new vertices, and do the same for every vertex $4j-1$, $j\ge1$, which otherwise has no edges. Label all new ray vertices by the integers congruent to one modulo four, via a computable bijection with pairs consisting of a ray origin and a positive depth. This remains a forest and does not change connectivity among the even vertices. Enumerate its edges effectively without repetition. For the first $n$ edges $ij$ in these new labels adjoin the square roots of $q_iq_j$ to obtain $K_n$. Independence of the vertex classes and the leaf argument of [Arithmetic §3](Arithmetic.md) prove the degree assertion. All radicands are positive and locally squares at the specified primes. The products of the chosen positive radicals with exponents zero or one give a compatible rational basis at each stage, with explicit multiplication. In particular the union itself has a computable field presentation.

At the $j$-th rational prime all $q_i$ with $i\ge j$ are local squares. For each of the finitely many vertices below $j$, follow its ray to a vertex at least $j$ and take a stage containing all these finite paths. Along each edge the two endpoint classes become equal. Thus **every** $q_i$ is a square in every completion there from this stage on. The stage can be found effectively. The assertion passes to the infinite field by completion at any extension of this place. In fact these completions are finite over $\mathbb Q_p$, since the tower embeds locally in the compositum of the finitely many quadratic extensions of $\mathbb Q_p$.

Set $D_u=E^{(q_{2u})}$, writing the superscript for quadratic twist. Over any field in the tower two such curves are isogenous exactly when the quotient of their twisting parameters is a square, and then they are isomorphic. Indeed over the algebraic closure the homomorphism group identifies with $\operatorname{End}(E)=\mathbb Z$, acted on by the quotient character. A nonzero invariant exists precisely for trivial character. By the multiquadratic kernel calculation in [Arithmetic §3](Arithmetic.md) this is exactly connectivity in the graph of the first $n$ edges. Over the union use finite paths, since any square root in the union already occurs at a finite stage. This proves universality.

In particular a single computable substitution of indices can take the relation on rational parameters in [Symmetries §5](Symmetries.md) to the relation just constructed. Enumerate the orbit relation of $N$ on a computable list of rational parameters and use its program index in [Arithmetic §2](Arithmetic.md). Thus existence of an involution on the product attached to a pair of distinct parameters is equivalent to the trace drop below for the substituted indices. The substitution acts on each parameter separately.

## 3. Maintaining sharpness until the first identification

Write $v(k)=2^a$. In square classes take
$$
                 h=q_{2u}q_{2v},\qquad b_j=q_{4j-1}\quad(1\le j\le a).
$$
The $b_j$ remain independent at every stage, even modulo the even classes. Each is supported on a distinct component disjoint from all even vertices, and the edge span has even parity on each component. Form one list of twists by the $2^a$ monomials in the $b_j$ with exponents zero or one. For the other list multiply each parameter by $h$. Pad the two products with identical copies of $E$ up to length $k$.

Once $h$ becomes square, the products are isomorphic. Before that happens the $a+1$ classes displayed above are independent over $K_n$. For the corresponding quadratic characters the difference of the two trace sums is the trace of $E$ times
$$
                  (1-\chi_h)\prod_{j=1}^a(1+\chi_{b_j}).
$$
The sign condition for nonvanishing has probability $2^{-a-1}$ by independence. The non-CM trace vanishes on a density-zero subset there by [Recovery §2](Recovery.md). This gives the asserted density, and also the assertion for the individual twists by taking the single quotient character. The lower bound for arbitrary products follows from [Recovery §§2–3](Recovery.md) since some geometric class survives with at most $k$ constituents on either side.

Every finite stage of this test is decidable from the finite graph. The complete set of positive instances with distinct indices follows by encoding the disjoint pairs of a computably enumerable complete set as in [Arithmetic §3](Arithmetic.md). In particular there can be no total computable upper bound, in terms of $u,v$, on the stage of the drop when it occurs. Any such bound, or the stated uniform approximation to the limit, would decide this set. $\square$
