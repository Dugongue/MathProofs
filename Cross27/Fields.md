# Two adaptive versus three simultaneous queries for quadratic equations in algebraic subrings

Let $W$ be the ordinary halting set, indexed by positive integers. An existence query asks whether one polynomial of degree at most two with rational integer coefficients has a zero over the given ring. All rings contain one. An algorithm must produce its questions and answer rules computably from the input, without a presentation of the ring. In a simultaneous reduction all questions are fixed before receiving any answer. In an adaptive reduction the next question can depend on earlier answers. We require correctness for every sufficiently large input, allowing the finite exceptional set to depend on the ring. This last convention is important.

**Theorem.** There is a totally real algebraic field $K$ of infinite degree with decidable membership in an effective algebraic closure of $\mathbb Q$, with the following property. Use as domains **all** subrings $R$ of $FK$ with $[\operatorname{Frac}(R):\mathbb Q]=\infty$, allowing $F$ to range over all number fields. The exact numbers of queries required to decide $W$ in the preceding sense are

* two adaptive queries,
* three simultaneous queries.

The upper bounds use one linear test, a smooth binary conic and a ternary cone. The lower bounds allow arbitrarily many variables per query, arbitrary computable Boolean answer rules depending on the input, and already hold on the field $K$ together with its integral subrings of fraction field $K$. Moreover **no monotone simultaneous reduction** works, even with a computable input-dependent number of queries. Here monotonicity means that changing answers from no to yes never changes the output from yes to no.

There is a common computable list of ternary cones alone for **all nonfield** domains in the theorem. On each such domain every point of every sufficiently late cone is smooth. Each $FK$ has effective Northcott, meaning that its elements of bounded absolute height can be listed effectively from the bound and $F$.

These are uniformity results. The lower bound does not assert that one fixed domain requires two queries when the reduction is allowed to depend on that domain.

## 1. A conic inside every infinite subfield

We use T. Zhu, [*Conics over subfields of infinite degree*, Theorem 3.1 and §§3.1–3.3](https://hexagonmath.org/pdf/2612.09357v1#page=2). We spell out the data used from this preprint. For $W$ there is a computable increasing tower of totally real number fields $K_j$ with union $K$ as above and a computable sequence
$$
 C_i: \qquad X^2-r_iY^2=b_i,\qquad b_i=p_iq_i.
$$
The $p_i,q_i,r_i$ are pairwise distinct odd primes across all indices, $r_i\equiv1\bmod 8$, and $r_i$ is a nonsquare modulo $p_i$. For each $F$ and each infinite-degree subfield $L$ of $FK$, beyond a bound depending only on $F$,

* if $i\in W$, $C_i$ has a point in $\mathcal O_L$,
* otherwise $FK$ embeds into $\mathbb Q_{p_i}$.

In the second case there is no $L$-point since each nonzero norm on the left has even valuation. Also $r_i$ has no square root in $L$. The cited construction takes disjoint symmetric normal closures with the chosen factor fields fixed by point stabilizers. An infinite-degree subfield must contain arbitrarily late factors, which carry all earlier positive instances once enumerated. The negative primes split completely. Theorem 3.1(ii) of Zhu already gives a single quartic query on the entire class, using $X^2-r_iY^2=b_i(Z^2-s_i)^2$. Thus the quadratic restriction is substantive. We leave degree three undecided. We take the simultaneous integral-point construction and the field theorem as external inputs. The lower bound in §3 is independent of them.

## 2. Passing through an arbitrary order

The cone technique is related to Zhu, [*Which binary cubics decide the halting problem?*, Lemma 9.3 and Theorem 9.1](https://hexagonmath.org/pdf/2612.09359v1#page=21). We need no choice of a special order or of a particular nonunit.

Let $d_i$ be the product of the primes at most $i$ other than $p_i,q_i,r_i$. Consider
$$
 T_i: \qquad X^2-r_iY^2=b_i(1+d_iZ)^2.
$$
In any nonfield domain $R$ at least one rational prime is a nonunit, since an algebraic domain containing $\mathbb Q$ is a field. Thus $d_i$ is a nonunit eventually. The vertex $(0,0,-1/d_i)$ is then excluded, so every point is smooth. In a negative instance, any point off the vertex would yield either a point of $C_i$ by division or a square root of $r_i$. Both are impossible.

For a positive instance choose a number field $E\subseteq L=\operatorname{Frac}(R)$ carrying a point of $C_i$. Some $m>0$ satisfies $\mathbb Z+m\mathcal O_E\subseteq R$. Indeed for each member of an integral basis clear a denominator in $R$, then replace it by a nonzero rational integer multiple in the ideal it generates, using the denominator's polynomial equation with nonzero constant term. Take a common multiple.

Suppress the index. At every prime $l\mid d$ the conic has a $\mathbb Z_l$-point. For odd $l$, use the surjection of the split or nonsplit residue norm on units and lift a smooth point. For $l=2$ take $X=(b+1)/2$, $Y=(b-1)/(2\sqrt r)$ using $r\equiv1\bmod8$. Take $Z=0$ at each such prime. At $l\mid m$ not dividing $d$ take the vertex, which is integral there.

At all places of $E$ above $dm$ approximate these local targets by one nonvertex $E$-point of the cone. Indeed in variables $X,Y,U=1+dZ$ the form splits off a hyperbolic plane over $E$ since $C$ has a point. In coordinates $st=cw^2$, $c\ne0$, the open chart $s\ne0$ is rational and dense locally, including at zero. At $s=w=0$ with $t\ne0$ take small nonzero $w$ and $s=cw^2/t$. Ordinary weak approximation gives the required point. Make the affine coordinates integral there and congruent to the selected rational local triples modulo $m$.

Choose a positive integer $h\equiv1\bmod dm$ clearing denominators of the three affine coordinates outside $dm$. Replace the point by
$$
 (hX,hY,hZ+(h-1)/d).
$$
This scales the homogeneous coordinates by $h$. The result is integral everywhere, preserving every prescribed congruence modulo $m$. The rational Chinese remainder theorem therefore puts its three coordinates in $\mathbb Z+m\mathcal O_E$. This proves the cone assertion.

Finally ask whether $d_iZ=1$ is soluble. On a yes answer use $C_i$, otherwise use $T_i$. Eventually the first branch is used on fields and the second on nonfields. Asking all three questions in parallel gives the simultaneous upper bound.

## 3. A lower bound over every computable totally real tower

Let $K$ now be the union of any computably given ascending sequence $K_j$ of totally real number fields of unbounded degree. Fix any undecidable computably enumerable set $W$. The domains needed below are $K$ and all subrings of $\mathcal O_K$ with fraction field $K$.

We first record a stabilization fact. For each finite set $P$ of rational primes, from some level onward, every rational quadratic polynomial with a $K$-zero has a zero in **every** completion of $K_j$ above $P$ and infinity. The level need not be found effectively.

In fact a rational linear change and completion of squares reduce the problem to a trivial linear variable, a constant, a homogeneous equation with its zero solution, or
$$
 \sum_{a=1}^r c_a x_a^2=c,\qquad c_a,c\in\mathbb Q^\times .
$$
At infinity use total reality. At a fixed finite $p$, ranks $r\ge4$ represent all nonzero scalars over $\mathbb Q_p$ by the classical isotropy theorem in dimension five applied to the homogenization. An isotropic nondegenerate left side itself represents every scalar by splitting a hyperbolic plane. For smaller ranks only finitely many lists of square classes occur over $\mathbb Q_p$. Among equations of each type having a $K$-zero, choose one such representative with a witness. All these finitely many witnesses lie in a common stage. At any completion above $p$ the changes by $\mathbb Q_p$-squares transport them to the other equations of their types. This proves stabilization.

We use the standard Hasse–Minkowski theorem and local quadratic form theory, for example J.-P. Serre, *A Course in Arithmetic*, Chapters IV and VI, and O. T. O'Meara, *Introduction to Quadratic Forms*, on number fields. In particular field solubility for one affine quadratic is decidable uniformly at the finite levels. In the displayed case test isotropy of the homogenization. If only a zero at infinity is initially known, split a hyperbolic plane as above. For effectivity one can run a search for a field point against a search for a local obstruction, testing real signatures and enumerating finite places and precisions at which the cleared homogeneous form has no primitive zero modulo a prime power. Compactness gives a finite obstruction when local isotropy fails.

### Forcing a finite collection of negative answers

Suppose $j$ is beyond stabilization for $P$. For a finite list of rational quadratics soluble over $K$ but insoluble over $K_j$, assign each a finite obstruction place of $K_j$ over a prime $p\notin P$, by the preceding paragraph. Clear denominators. For each such $p$ choose $a_p>0$ large enough that each equation assigned to $p$ has no solution modulo $p^{a_p}\mathcal O_{K_j}$. This follows from compactness at its obstruction place. Impose
$$
 R\ \subseteq\ \mathcal O_{K_j}+p^{a_p}\mathcal O_K
$$
for all the newly selected primes. Each right side is a subring containing $\mathcal O_{K_j}$. Every equation on the list is now insoluble over $R$, since
$p^{a_p}\mathcal O_K\cap K_j=p^{a_p}\mathcal O_{K_j}$
by integrality. A finite intersection of restrictions of this kind is decidable on given elements of the tower. For each condition test the finitely many residue representatives from its finite level by divisibility in the algebraic integers.

### Four nested answer vectors

Suppose a computable simultaneous procedure works eventually on each indicated domain. Write $f_n$ for its Boolean answer rule at input $n$. A vector of answers is ordered coordinatewise, with yes larger than no. Begin with $R_0=\mathcal O_K$. At each step the current ring $S$ has just finitely many imposed restrictions, at primes $P$, and contains $m\mathcal O_K$ for some positive integer $m$. Thus its fraction field is $K$.

For fixed $n$ use vectors

* $D(n)$ for solubility over $K$,
* $A_j(n)$ for solubility over $K_j$,
* $B_j(n)$ for witnesses found among the first $j$ enumerated elements of $S$ which belong to $K_j$, allowing arbitrary tuples from that finite list.

Use a fixed effective enumeration of $S$ for this step. Both finite-level vectors are computable, $B_j\le A_j$, and their limits give the answers in $S$ and $K$ respectively. Choose a lower bound $J$ beyond stabilization for $P$ and larger than the previous stage index.

For arbitrarily large $n\in W$ there exists $j\ge J$ with
$$
 f_n(B_j(n))=f_n(A_j(n))=0.
$$
Indeed the set of $n$ admitting such a $j$ is computably enumerable and contains all sufficiently large $n\notin W$ by eventual correctness on $S$ and $K$. If it met $W$ only finitely often it would be a finite modification of the complement of $W$, contradicting undecidability. This argument needs no effective control of $J$ or the exceptional prefixes.

Select such an $n$, larger than all previous choices and sufficiently large that $f_n(D(n))=1$. Apply the forcing construction to every query with $D(n)$ positive and $A_j(n)$ negative in that coordinate. Add the resulting restrictions to $S$ and continue, using increasing $j$.

The intersection $R$ of all these rings has fraction field $K$. For each fixed level, all sufficiently late restrictions contain its entire integer ring, and the finitely many earlier ones contain a common integer multiple of that ring. At every selected input the final answer vector $C(n)$ over $R$ therefore satisfies
$$
 B_j(n)\le C(n)\le A_j(n)\le D(n).
$$
Indeed the witnesses counted by $B_j$ were in $S$ and are protected by every later restriction, including the restrictions just added. The middle bound follows from the forced exclusions and $R\subseteq K$.

Eventual correctness on this single $R$ gives, at all sufficiently late selected inputs, outputs
$$
 0,\quad 1,\quad 0,\quad 1
$$
along the displayed chain. Thus all three inclusions must be strict. Two simultaneous bits cannot supply such a chain, and no monotone rule of any finite arity can have those outputs. A single adaptive question is also a single simultaneous question. This proves all lower bounds.

The new ring in the lower bound need not have a computable presentation. The construction uses that arbitrary subrings are included, and that all questions concern single quadratics. It does not give the same lower bound for arbitrary systems of equations.

