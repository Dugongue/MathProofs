# Local equations on regular tournaments

Two kinds of robustness arise when the arcs of a tournament are tested against a common parameter. In the first, a bounded number of missing tests leaves an entire scheme unchanged, even over nonreduced rings. In the second, a constant fraction of missing tests still leaves a computationally hard decision problem. The distinction matters because changing one coordinate can only affect the tests that read it.

Use the cyclic tournament on $N=2d+1$ vertices with steps $1,\ldots,d$ modulo $N$. This is the sharp example for the path bound in [Brukhman, *An elementary proof of Thomassé's directed path conjecture*](https://arxiv.org/abs/2612.09406). Its consecutive order gives a Hamilton path directly. Each vertex carries one equation, tested on leaving that vertex. All steps use the same parameter. A passing path is simple and its length counts arcs. Occurrences count vertex tests, including repetitions. No regularity is asserted after removing failing arcs.

## Uniform scheme recovery with bounded occurrences

**Theorem.** Fix $t\ge1$. Given a closed subscheme of projective space over the integers presented by finitely many homogeneous equations, one can construct a cyclic tournament with $N>t$ and a projective parameter space having the following properties.

* Each vertex tests one homogeneous linear or quadratic equation involving at most four coordinates. The coefficients belong to $\{0,1,-1\}$.
* Each coordinate appears in at most $t+2$ vertices.
* For **every** path of length at least $N-t$, its equations cut out the same embedded scheme, isomorphic to the given one. This holds after arbitrary base change. In fact one can discard any $t$ vertex tests.

For affine schemes of finite presentation over the integers the same conclusion holds with at most **three** coordinates per test. In the affine case the number of vertices is $O((t+1)^2(s+1))$ for a division-free circuit presentation of size $s$ counting inputs, output constraints and constant bits. Over a field the projective construction also works for arbitrary coefficients if the coefficient restriction is dropped. Over prime fields the restriction holds by lifting the input equations to the integers.

**Proof.** First construct a sparse presentation without an occurrence bound. In affine space use a variable per circuit wire, generate integers from zero and one by doubling, addition and subtraction, and impose the graph equations of the operations. Every added coordinate is determined polynomially by the inputs over every algebra. Repeated uses of one coordinate in a single equation will become distinct copies below.

In projective space choose a positive Veronese degree $e$ at least all generator degrees. Index coordinates by degree-$e$ monomials. The image of projective space is cut out by quadratic binomials exchanging factors between two monomials. Indeed, any two partitions of a common multiset of factors into blocks of size $e$ are connected by exchanges, filling one prescribed block at a time. Grouping terms by their monomial images proves generation of the kernel over the integers. For each input generator of degree $a$, take its products with all monomials of degree $e-a$ as linear equations on the new coordinates. These generate the positive-degree part of the induced ideal, since each monomial multiplier of degree $ke-a$ factors off one of degree $e-a$ for $k\ge1$. The charts obtained by inverting the $e$th powers of the original coordinates have the original degree-zero coordinate rings and glue by the same localizations. This verifies the scheme assertion, including generators of degree zero. Compute the linear equations by homogeneous linear addition and subtraction gates, using doubling for integer multipliers. Adjoining each auxiliary coordinate by a linear graph equation preserves the graded quotient. Thus every test has at most four slots.

Put $k=t+1$. Repeat each sparse equation $k$ times. Give every coordinate slot a separate copy of its variable. For each original variable pad its group of copies with unused copies to an even size $n\ge4$, adding at most four copies. Index the group cyclically. Between consecutive copies put $\lfloor k/2\rfloor$ equality tests, and for odd $k$ add a matching joining opposite copies. Each copy now occurs in $k$ equalities and at most one arithmetic test.

Every nontrivial cut of this multigraph has at least $k$ edges. For even $k$ this follows from the two cycle boundaries. For odd $k$, four or more boundaries already suffice. A cut with two boundaries has a smaller side consisting of a consecutive interval of size at most $n/2$, so its opposite lies outside and a matching edge crosses. Deleting $t$ tests therefore leaves every copy group connected. Along surviving equality paths, telescoping generates every copy difference in the ideal. Modulo these differences at least one instance of each arithmetic equation survives. The ideals before and after deletion are identical by this argument over any coefficient ring.

Give the tests distinct vertices, padding with tautologies for odd order and $N>t$ as needed. A path of length $r$ tests $r$ distinct tails. The claimed recovery follows. There are $O(k(s+1))$ affine copies with $k$ incident equality edges each, giving the size estimate. $\square$

**Locality bound.** If changing one coordinate of a field-valued solution can produce a nonsolution, at least $t+1$ tests must read that coordinate for recovery under arbitrary $t$ erasures. Otherwise discard its readers. Thus the occurrence bound is within one of this obstruction. For $t=1$ the construction uses only three occurrences and every Hamilton order suffices.

## A constant gap with three occurrences over the reals

**Theorem.** Using [Stade, *Probabilistically checkable proofs for the Existential Theory of the Reals*, Theorem 2](https://arxiv.org/pdf/2605.23517), there is an absolute $\delta>0$ for which the following promise problem is $\exists\mathbb R$-hard. Parameters lie in $[1/2,2]$. Each appears in at most three vertex tests of the forms $x=1$, $xy=1$, $x+y=z$, or $x=y$. Distinguish the following cases on a cyclic tournament.

* Some assignment passes every test.
* For every assignment, every passing path has length at most $(1-\delta)(N-1)$.

The reduction uses the cited gap result and the standard explicit expander construction. It does not require a path theorem for arbitrary orientations.

**Proof.** Start with $m\ge1$ constraints of the first three forms. The cited theorem supplies a fixed $\epsilon>0$ separating satisfiability from failure of at least $\epsilon m$ constraints under every assignment. We may first repeat the input list any fixed number of times with shared variables, preserving this gap. Hereafter $m$ counts the resulting constraints.

For a variable occurring in $a$ slots choose $b=\lceil\sqrt a\rceil^2\le4a$ vertices of an explicit 8-regular expander on a square number of vertices, assigning the slots injectively to vertices. Use [Goldreich, *Basic Facts about Expander Graphs*, Theorem 6](https://www.wisdom.weizmann.ac.il/~/oded/COL/expander.pdf#page=9). We need only that for some absolute $h>0$ every set of size at most $b/2$ has at least $h$ times its size in crossing edges. This follows by subtracting the mean from its indicator and applying the spectral gap to the graph Laplacian, with $h$ half the gap. For $b=1$ use a single vertex with no edges. Ignore loops throughout.

Replace each expander vertex by a cycle of nine fresh variables. Eight positions serve as ports for incident edges, one per incidence. The ninth serves its assigned arithmetic slot, if any. Test equality along each cycle and along each expander edge between its designated ports. Every variable is now read at most three times. Constant copies of a satisfying assignment pass every test.

Conversely let $A$ arithmetic tests and $B$ equality tests fail. First make each cycle constant using the value of its ninth position. This preserves the arithmetic tests. At most $B$ cycles needed correction, so at most $9B$ expander edges now disagree. Within each expander choose a most frequent value. All other value classes have size at most half. Summing expansion over them counts each disagreeing edge at most twice. Thus at most $18B/h$ vertices in total need changing to obtain one value per original variable. At most one arithmetic slot is affected per changed vertex. In the negative case this gives

$$
\epsilon m \le A+18B/h \le C(A+B),\qquad C=\max(1,18/h).
$$

There are at most $12m$ expander vertices, hence at most $157m$ tests including the arithmetic ones. Pad to odd order with at most one fresh unary test. To absorb the single untested endpoint, take enough initial copies that $\epsilon m/C\ge2$. Then $N\le158m$, and any path passes at most $N-\epsilon m/C\le (N-1)-\epsilon m/(2C)$ steps. Taking $\delta=\epsilon/(316C)$ proves the claim. The graph and all equations are constructed in polynomial time. $\square$
