# Three regimes for extension games into one four-dimensional space

Fix a based simply connected finite simplicial target $Y$ and a dimension bound $D$. The input is a finite simplicial complex $X$ of dimension at most $D$ containing a marked subcomplex
$$
L=A\vee K_1\vee\cdots\vee K_s,
$$
a based simplicial map on $A$, and a quantifier prefix on the marked pieces $K_i$. Each move chooses an arbitrary based continuous map $K_i\to Y$. The final test is whether the union of the chosen maps and the given map extends continuously over $X$. We use explicit simplicial inputs and polynomial reductions for finite complexity results, computable reductions for arithmetic degrees. The main counts use $k\ge1$ alternating nonempty blocks ending existentially. The final extension itself is an existential test, so a prefix ending universally can always be treated by appending a dummy existential block. We assert no converse elimination in this game.

Write $d(Y)$ for the least degree of a generator with nonzero differential in a minimal Sullivan model, or infinity if none exists.

**Theorem 5.** For every fixed $Y$ the following statements hold.

* For fixed $D\le d(Y)$ the game is in PSPACE, and in the corresponding level of the polynomial hierarchy for $k$ blocks.
* For $D>d(Y)$ the game is many-one equivalent to true arithmetic. Its $k$-block fragments are complete at level $k$ of the arithmetical hierarchy with the given starting polarity. Hardness uses only spheres as variable pieces and a fixed initial boundary map.

**Theorem 6.** Take $Y_m=S^2\cup_{m\eta}e^4$ for an integer $m\ge1$, with $\eta$ the Hopf generator. Use a fixed finite triangulated model. The complete dimension table for the prefixes specified above is

| Dimension bound | $m=1,2$ | $m\ge3$ |
|---|---|---|
| At most 3 | P | P |
| 4 or 5 | P | PSPACE-complete, with complete polynomial hierarchy levels |
| At least 6 | True arithmetic, with complete arithmetic levels | True arithmetic, with complete arithmetic levels |

In particular the same target $Y_3$ realizes all three regimes. Its rational cohomology algebra is the same as that of $Y_1$. The distinction in the middle row comes from finite homotopy data. As usual, completeness does not assert separation of complexity classes.

These results extend the **existential** constructions of [David Ganz, Theorems 4.16, 5.9 and 6.4](https://hexagonmath.org/pdf/2612.00484v2), building on [Manin's extension problem](https://arxiv.org/abs/2007.10632). We give the arguments for the additional quantifiers, including why later choices do not invalidate the reductions.

## Moving a game to a comparison space

Homotopic based choices give identical terminal outcomes by homotopy extension for subcomplexes. A comparison $Y\to P$ inducing isomorphisms below $D$ and a surjection in degree $D$ permits the whole game to be played in $P$. Indeed, replacing the comparison by a fibration gives a $(D-1)$-connected fiber. Each map of a marked piece lifts up to based homotopy by the dimension bound, and every extension in $P$ lifts relative to the prescribed choices by the same obstruction calculation. A homotopy on the boundary can first be extended over $X$. Thus the payoff factors through surjections on independent moves. Induction on the prefix proves equivalence, also for universal moves. The same reasoning applies when two targets map to a common comparison space.

## The upper bound below the first differential

For $2\le D\le d(Y)$ use the [finite congruence model of Ganz, Theorem 5.9 and Proposition 5.10](https://hexagonmath.org/pdf/2612.00484v2#page=53), with trivial deck group. Its comparison is $D$-connected and its Kan target has the form $P=B\times_{B_M} E$, where $B$ is a product of integral lattice Eilenberg–Mac Lane models and $B_M$ is the corresponding reduction modulo a fixed $M$. Only finitely many simplices of $E$ in each of the fixed degrees are used. These data can be fixed once for $Y,D$. For $D<2$ all maps in question are nullhomotopic and extend.

On a piece $K$ a simplicial map into $P$ consists of a finite label (the simplices of $E$ with face, degeneracy and basepoint checks) and integral cocycles with prescribed residues determined by the label. Simplicial maps suffice because the target is Kan, including for relative extension. For each label, test the integral linear system by normal form. If legal, the solutions are
$$
z_0(\text{label})+M Z(K)u,
$$
where $Z(K)$ is a fixed basis matrix for the lattice of homogeneous cocycles with basepoint conditions. In fact the difference is a multiple of $M$ and division preserves the homogeneous integral equations. Particular solutions and basis matrices have polynomial bit size by integer linear algebra. Labels have polynomial length. The maps on $X$ have the same description, and are chosen in the terminal existential block. Restriction requires finite label matching and linear equality of cocycles with the pieces and the fixed input. Thus the integer coefficient matrices are independent of the labels. Apply the [finite choices and linear equations lemma](Algebra.md). This proves the alternating upper bounds, including for pieces of arbitrary topology within the dimension bound.

## Arithmetic completeness above the threshold

For the upper bound represent based maps by simplicial approximations on subdivisions. Codes can be decoded totally by assigning invalid ones the constant map. Every homotopy class occurs. Extension is enumerable by searching compatible piecewise linear maps and boundary homotopies, using relative simplicial approximation and the homotopy extension property. Thus the last existential block absorbs this search.

For the lower bound the pointwise property of [Ganz, Proposition 4.10, Lemmas 4.12 and 4.14, Proposition 4.15](https://hexagonmath.org/pdf/2612.00484v2#page=43) is essential. Set $d=d(Y)<\infty$. The construction uses two distinguished sphere dimensions $a,b$, a fixed nonzero integral bilinear pairing on the free quotients of $\pi_aY,\pi_bY$, fixed higher-product slots, and fixed $d$-spheres carrying the right sides. Here is how to retain the independent moves.

Mark the **target** spheres of the degree-multiplication mapping cylinders for the first two slots, one target sphere per variable. They are wedged at the basepoint and disjoint from the fixed boundary away from it. Use reduced based cylinders, or collapse the basepoint intervals in each cylinder. This relative model is homotopy equivalent to the based mapping cylinder with constant basepoint track, and may be triangulated by subdivision. Extending an assigned target map over its cylinder permits its prescribed degree multiple on the source sphere. Conversely any filling induces that multiple in homotopy. For unrestricted basepoint tracks the action of the fundamental group is trivial.

With **any** such variable maps fixed, the divisibility choices of Lemma 4.12 permit filling the fat wedges used for the individual terms. The free coordinate of each top attaching obstruction is independent of those fillings by Proposition 4.10 and equals the pairing of the two free input classes by Lemma 4.14. For each equation the final attaching map adds the terms with their coefficients and subtracts the prescribed combination of the fixed $d$-spheres. Multiplication by the exponent of the torsion of $\pi_dY$ kills all remaining ambiguity, and kills no nonzero free discrepancy. Therefore extension for the specified moves is equivalent to the raw bilinear rows, in both directions. All free input classes lift to actual sphere maps. The fixed templates and final cones have dimension at most $d+1$. This is the needed pointwise version of the reduction. The [arithmetic hierarchy for the pairing](Arithmetic.md) now transfers with the prefix unchanged.

## The four-dimensional targets

The cohomology calculation and rational cutoff in [Ganz, Theorem 6.4](https://hexagonmath.org/pdf/2612.00484v2#page=66) give $d(Y_m)=5$. The rational model has a degree-two generator $x$ and a degree-five generator with differential $x^3$. The map to $K(\mathbb Z,2)$ classifying the degree-two generator is 3-connected, since $\pi_2=\mathbb Z$ and the target has trivial $\pi_3$. Thus through dimension 3 only the linear cohomology restriction game remains.

For $m\ge3$, $\pi_3(Y_m)=\mathbb Z/m$ and the Whitehead pairing on $\pi_2$ is $(x,y)\mapsto \pm 2xy\bmod m$. It is nonzero. Wedge one marked two-sphere per variable and one fixed three-sphere carrying the Hopf class. Attach a four-cell for each row by the sum of the prescribed Whitehead products minus the right-side multiple of that fixed sphere, with sign chosen consistently. Naturality gives exactly the equation on degrees for every play. All integers occur. The finite-image proof in [the bilinear chapter](Arithmetic.md) gives the lower bounds. The circuit translation uses only finitely many bounded row templates for fixed $m$. Mapping cylinders and cones as in Ganz's construction give linear size after gluing copies along the wire spheres. This proves hardness already in dimension 4.

For $m=1$, $\mathbb CP^2\to\mathbb CP^\infty$ has homotopy fiber $S^5$, giving the required 5-connected comparison. For $m=2$ there is a different stable comparison. Extend the identity of the bottom $S^5$ to a map
$$
\Sigma^3 Y_2\longrightarrow S^5
$$
since the third suspension of $2\eta$ is null. The adjoint $Y_2\to\Omega^3 S^5$ induces isomorphisms through degree 4. In degree 2 this follows from the bottom sphere, and in degree 3 reduction modulo two sends the generator to the stable Hopf element. In degree 4 the inclusion $S^2\to Y_2$ is surjective on $\pi_4$, since the relative group in degree 4 is $\mathbb Z$ and its boundary sends 1 to $2\eta$ injectively. The composite on $\pi_4(S^2)=\mathbb Z/2$ hits the nonzero stable square $\eta^2$ by suspension. Here we use the Hopf fibration, Freudenthal and the [first two stable stems](https://strickland1.org/research/stableintro.pdf#page=3). Both targets therefore compare 5-connectedly to the common fourth Postnikov stage. No surjectivity in degree 5 of the adjoint itself is required.

### Polynomial-time restriction games

For the integral cohomology comparisons compute the restriction homomorphism to the wedge by integer normal forms. For the stable comparison use
$$
[K,\Omega^3 S^5]_*=[\Sigma^3 K,S^5]_*.
$$
The suspended domains have dimension at most 8, exactly within $2\,\mathrm{conn}(S^5)=8$. Apply [Filakovský and Vokřínek, Theorem 1.1 and the effective group algorithms in Sections 4, 6 and 7](https://arxiv.org/pdf/2104.10152). We use their effective representatives and conversion to group coordinates, not just abstract invariant factors. With the same fixed target Postnikov construction for the domains, precompose representatives by the suspended inclusions, then convert to coordinates. This computes restriction on generators. Use the constant map for the origin. The prescribed boundary class is obtained by composing its suspension with the fixed bottom-sphere retraction above. Reduced simplicial suspension a fixed number of times has polynomial size. These operations occur in the fixed-dimensional stable range.

In all cases we now have a homomorphism from the group of classes on $X$ to the product of the groups on the wedge summands. Fix the prescribed component and ask whether the tuple lies in its image. Introduce coefficients on image generators at the final existential step. This is a purely linear quantified system in finitely generated abelian groups. Set universal inputs to zero and solve once, then check each universal generator can be canceled by later existential generators, including the image coefficients. Subtraction and superposition prove necessity and sufficiency. Integer normal forms on these polynomial-size presentations give P for arbitrary prefixes, as claimed.
