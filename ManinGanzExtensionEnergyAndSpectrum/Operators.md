# Arithmetic in the order on K-theory and in one commutative C*-algebra

## Main results

The class of a complex line bundle has a quadratic Chern character in dimension four. The issue is that the additive ordered group has no named Chern coordinates. We recover the missing coordinate relation by translating the set of line classes. This permits a transfer of the arithmetic behind the Manin–Ganz extension problem into questions about stable classes and approximate matrix equations.

**Theorem A.** Fix a connected finite CW complex $X$ of dimension at most four and write $G=K_0(C(X))$, with addition, order and arbitrary fixed constants. Suppose the image of
$$
H^2(X;\mathbb Q)\otimes H^2(X;\mathbb Q)\longrightarrow H^4(X;\mathbb Q)
$$
has dimension at most one. There is the following dichotomy.

* For zero image the full first-order theory with constants is decidable.
* For one-dimensional image, finite conjunctions of linear equations and weak inequalities with existential unknowns in $G$ give a computably enumerable complete decision problem. A fixed finite list of constants suffices. The full first-order theory with those constants is many-one equivalent to true arithmetic.

In particular this covers every connected closed oriented smooth four-manifold. The dividing line there is $b_2=0$ versus $b_2>0$. In both cases the ordered group has computable operations and a decidable positive cone. For $X=\mathbb{CP}^2$ the only constants needed are the class of the trivial line and that of the tautological line.

**Theorem B.** Let $X$ be any connected finite simplicial complex of dimension at most four in the one-dimensional-image case of Theorem A, for instance $\mathbb{CP}^2$. In the ordinary unital C*-algebra $C(X)$ there is a computable translation of first-order integer arithmetic into **parameter-free continuous first-order sentences**. Their values are exactly zero for true sentences and one for false sentences. Even approximating sentence values within $1/3$ is at least as hard as true arithmetic. Both the strict rational cut problem for sentence values and the zero-value theory are many-one equivalent to true arithmetic. The same equivalence holds for the discrete first-order theory of the ordered group with the order unit alone.

For $C(\mathbb{CP}^2)$ there is also a single fixed existential continuous formula $\Phi(P,Q)$. Take $P$ to be the three-by-three tautological projection and $Q=P_k$ its pullback by the degree-$k$ homogeneous coordinate powers. For $k\ge1$ the values are in $\{0,1\}$, zero is attained when it occurs, and the set of zero inputs is computably enumerable complete. With $P$ alone as a named matrix of functions the same hardness holds by varying the existential formula.

**Further consequence.** Section 6 constructs, for each simply connected closed smooth four-manifold, a single continuous sentence recognizing its homeomorphism type within that class from its commutative function algebra. The corresponding statement also holds for ordered K-theory with order unit.

These are fixed-structure results. [Work on computable K-theory](https://arxiv.org/abs/2501.08526) and [examples with no computable K-group presentation](https://arxiv.org/abs/2602.06877) concern different questions. [Eagle, Farah, Kirchberg and Vignati](https://arxiv.org/abs/1502.00573) discuss quantifier elimination for C*-algebras. Here all the norm tests will be given explicitly. For the topological facts used below see [Hatcher, *Vector Bundles and K-Theory*](https://pi.math.cornell.edu/~hatcher/VBKT/VBpage.html), especially the universal bundle, Chern classes and Chern character.

## 1. The rank-one locus in the ordered group

Identify $G$ with complex topological $K^0(X)$ using projection bundles. Write $e$ for the trivial line. Rank zero elements of the positive cone consist of zero alone. Every class of rank at least two is positive. Indeed a virtual bundle can be written $[E]-m e$ by adding a complement. A complex bundle of rank $r\ge3$ has a trivial line summand by the connectivity of its unit sphere $S^{2r-1}$ over a four-complex. Split off $m$ such lines. Thus
$$
\mathcal L(x)\quad\Longleftrightarrow\quad 0\le x,\quad e\le3x\le5e
$$
says exactly that $x$ is a line class. Rank is used only to prove this formula.

By the classification of lines write $p(t)=[L_t]$ for $t\in H^2(X;\mathbb Z)$, where $t$ is the first Chern class. The rank-one cone is decidable for fixed $X$. For clarity, put $r(t)=p(t)-e$ and use the skeletal filtration in complex K-theory. Each $r(t)$ restricts to zero on the one-skeleton. Products of three such reduced classes vanish since the filtration is multiplicative and the dimension is at most four. This multiplicativity also follows by relative exterior products and cellular approximation of the diagonal, mapping the $(i+j-1)$-skeleton into the union of the products with the $(i-1)$ and $(j-1)$ skeleta in the corresponding factors. Consequently
$$
p\left(\sum n_i t_i\right)=\prod_i(e+r(t_i))^{n_i}
$$
is given by truncating the binomial expansions after total order two, including for negative powers. In fixed finitely generated abelian group coordinates we can hardwire the finitely many coefficients and the additive map $c_1$. A rank-one input $g$ is positive precisely if it equals $p(c_1(g))$.

If the rational product in Theorem A vanishes, all the quadratic coefficients just described are torsion by the rational Chern character isomorphism. For torsion exponent $m$ the binomial terms modulo $m$ are periodic modulo $2m$. Thus the graph of $p$ is Presburger definable in free coordinates with finitely many torsion residues. The full ordered group structure is interpretable in Presburger arithmetic, proving decidability.

Now suppose the image of rational multiplication is a line. In this proof
$$
a\doteq b\quad\Longleftrightarrow\quad M_0(a-b)=0
$$
denotes equality modulo torsion for one fixed positive annihilator $M_0$ of the torsion of $G$. This is a linear test. We use $\doteq$ throughout the arithmetic construction, except for the actual line predicate.

Let $U$ be the free lattice obtained from integral $H^2$ by quotienting by the inverse image of the rational radical of the product. This inverse image is saturated. Let $\beta$ be the resulting nonsingular symmetric pairing with values in the chosen rational line, identified with $\mathbb Q$. Choose the generator of this line so that $\beta$ has integral values on $U$. In Chern character coordinates the line classes become
$$
p(t)\mapsto(1,t,\tfrac12\beta(\bar t,\bar t)),
$$
where $t$ in the middle denotes its rational image and $\bar t$ its image in $U$. The degree-four entry is on the chosen line. We call a term **balanced** when it is a sum of line classes minus the same number of line classes. For such a term $w$ write $\pi w\in U$ for the projection of its degree-two entry. Its degree-four entry belongs to $\frac12\mathbb Z$.

## 2. Eliminating the invisible coordinates

We construct a positive existential test $V(w)$ on balanced terms for $\pi w=0$.

**Rank at least two.** Choose an orthogonal rational basis $h_1,\ldots,h_d$ for the pairing, scaled into $U$. Each has nonzero square. Fix lifts to integral cohomology. A line $p(t)$ lies in the slice perpendicular to $h_i$ precisely when
$$
p(t)+p(h_i)-e\doteq p(s)
$$
for some line $p(s)$. Indeed its middle coordinate forces $s=t+h_i$ rationally, and the last coordinate gives orthogonality.

For each $i$ choose $j\ne i$, put $b=\beta(h_j,h_j)$ and $N=2|b|$. Require
$$
Nw\doteq N(x-e)+y_1+y_2-y_3-y_4
$$
with all five lines in the slice perpendicular to $h_i$. This forces $\pi w$ into that hyperplane.

Conversely if $\pi w$ is in that hyperplane, take $x$ with first Chern class equal to the degree-two entry of $w$. Then $N(w-x+e)$ is pure degree four with coefficient in $b\mathbb Z$. The expression
$$
p((a+1)h_j)+e-p(ah_j)-p(h_j)
$$
has coefficient $ab$ there and lower coordinates zero. Every required multiple occurs. Taking the conjunction over $i$ proves the claim.

**Rank one.** Let $h$ lift a generator of $U$, set $b=\beta(h,h)\ne0$ and put
$$
u=p(h)-e,\qquad v=p(2h)-2p(h)+e .
$$
Measure the last coordinate in units of $b$. A line with projected coordinate $n$ has last coordinate $n^2/2$. Write $D(z)$ for being, modulo torsion, the difference of two lines. For a balanced term of projected coordinate $d$ and last coordinate $c$,
$$
D(z)\quad\Longleftrightarrow\quad c\in d^2/2+d\mathbb Z .
\tag{1}
$$
Indeed the two projected coordinates must be $d+m,m$, and the radical part of the difference can always be matched by choosing the two degree-two entries with exactly the required difference.

Use the four tests
$$
D(w+u),\quad D(w+u+v),\quad D(w-u),\quad D(w-u+v).
$$
For each sign the two last coordinates differ by one. Thus $\pi w+1$ and $\pi w-1$ must both have absolute value one, giving $\pi w=0$. Conversely the last coordinate of a balanced term of projected coordinate zero is integral since $n^2\equiv n\bmod 2$. All four tests then hold by (1). The constants can be reduced to $p(h)$ and $e$. In fact the equation $a-b'=3u$ modulo torsion, with $a,b'$ lines, forces $a\doteq p(2h)$ and $b'\doteq p(-h)$ in the absence of rational radical, by the two coordinates. This is the case of $\mathbb{CP}^2$.

**Integer arithmetic.** Choose a primitive nonisotropic $h\in U$. Restrict line variables to projected coordinates in $\mathbb Z h$ by the slice tests for a basis of $h^\perp$. In rank one there are no tests. Equality and addition of the represented integers use $V(A-B)$ and $V(A+B-C-e)$. Denote the addition test by $\operatorname{Add}(A,B,C)$ and let $H=p(h)$ using a chosen lift. Multiplication is
$$
\exists S,T\quad
\operatorname{Add}(A,B,S)\ \land\
\operatorname{Add}(C,H,T)\ \land\
S-A-B+e\doteq T-C-H+e .
\tag{2}
$$
The quantified variables are lines in the domain. In degree four this asserts exactly $\beta(h,h)ab=\beta(h,h)c$ for represented integers $a,b,c$. Conversely take the actual sums of the degree-two entries for the two auxiliary lines. Then (2) holds whenever $ab=c$, including for arbitrary choices of representatives in the radical.

This interprets the integer ring by conjunctions of existential linear order tests. The [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) gives the lower bound. Enumeration of witnesses gives the matching upper bound. First-order truth reduces both ways by this interpretation and the computability of the structure. This proves Theorem A.

## 3. Removing all parameters over the projective plane

For $X=\mathbb{CP}^2$, write $p(n)$ for the line of class $n$ times the tautological generator. We give a second interpretation using only the sort of lines, the trivial line, and equality of finite sums of lines in $G$. This time quantifier alternation is allowed. All displayed differences can be moved across equalities. Equality modulo torsion is equality here by the standard calculation $K^0(\mathbb{CP}^2)=\mathbb Z[u]/(u^3)$ for $u=p(1)-e$.

Use coordinates on balanced terms $(d,c)$ with $d=\pi w$ and $c$ the last coordinate in (1). Thus $c\in d^2/2+\mathbb Z$. The following formula replaces the parameter-dependent $V$.
$$
\forall A,B\qquad D(A-B+w)\ \Longrightarrow\ D(A-B-w).
\tag{3}
$$
If $d=0$, this follows from (1), since the allowed last coordinates at each fixed first coordinate form a coset of a subgroup. Suppose $d\ne0$. Choose $n=-\operatorname{sgn}(d)$ when $|d|>1$, and $n=d$ when $|d|=1$. At first coordinate $n$ every last coordinate $s\in1/2+\mathbb Z$ occurs for a difference $A-B$. The antecedent restricts $s$ to a nonempty arithmetic progression of step $|n+d|$, by (1) and the parity condition on $c$. For $|d|>1$ the consequent imposes a strictly larger step $|n-d|$, so the implication fails for some $s$. For $|d|=1$ the consequent permits at most one $s$, again impossible. This proves (3).

The vertical terms $w$ with first coordinate zero and arbitrary integral last coordinate can be represented using two positive and two negative lines. Indeed $p(m+1)+e-p(m)-p(1)$ works. This is an existence argument and the formula quantifies all four lines. Consequently the condition
$$
\forall A,B,C,F\quad V(A+B-C-F)\ \Longrightarrow\
D(H-e+A+B-C-F)
$$
selects precisely $H=p(1)$ or $p(-1)$ by (1). With either choice (2) gives a copy of the integer ring, with that $H$ representing its unit. Existentially choosing $H$ before a translated sentence removes every parameter except $e$.

## 4. Uniform norm gaps in the commutative algebra

We now work entirely in $C(\mathbb{CP}^2)$, quantifying scalar functions in its unit ball. Matrices are arrays of scalar variables. A line variable uses a $3\times3$ projection of pointwise trace one. Every line has such a representative. In homogeneous coordinates $p(k)$ for $k>0$ is realized by projection onto
$$
[z_0^k:z_1^k:z_2^k].
$$
Use the complex conjugate representatives for negative integers and a constant projection for $e$. The degree statement follows by pulling back the hyperplane divisor or restricting to a coordinate projective line.

An atomic equality of balanced sums of lines is tested by forming block diagonal projections $R,S$ on opposite sides, adding two trivial lines to both, and asking for a matrix $W$ with
$$
W^*W=R,\qquad WW^*=S .
\tag{4}
$$
Use square matrices of equal size by padding with zeros. Equality in $K^0$ is equivalent to an isomorphism of these bundles. To see cancellation, a stable isomorphism can use trivial stabilizing summands by taking a complement. When cancelling one trivial summand from bundles of rank $r+1$ with $r\ge2$, the two unit sections in the identified bundle are homotopic through unit sections. The fibre is $S^{2r+1}$ and the homotopy problem has base dimension at most five. Their orthogonal complements are therefore isomorphic. Iterate. A bundle isomorphism gives (4) by polar decomposition on the ranges. Exact witnesses have entries in the unit ball.

Here are explicit rounding margins. For a line variable $A$ let its defect be the maximum of the norms of the scalar entries of $A-A^*, A^2-A$ and the norm of $\mathrm{Tr}(A)-1$. A defect less than $\eta=10^{-5}$ gives a unique spectral cut of $B=(A+A^*)/2$ at $1/2$. Indeed $\|A\|,\|B\|\le3$, $\|A-B\|\le 3\eta/2$ and $\|B^2-B\|<14\eta$ in matrix norm.

For real $\lambda$ the distance to $\{0,1\}$ is at most $2|\lambda^2-\lambda|$. Hence the cut is within $30\eta$ of $A$, and its integral trace is one since the deviation from one is less than $91\eta$. These estimates hold for each block, so they do not grow with the number of summands.

To test (4) let $s$ be the largest scalar entry norm of either residual. Write $N$ for the size of the two matrices. For a true equality of **rounded** bundles we can obtain $s<30\eta$ with exact witnesses for the rounded matrices. For the converse we need operator norm bounds independent of $N$ on large residuals. Use the following scalar predicate in place of $s$,
$$
s'=\max_{i}\sum_j
\left(\|(W^*W-R)_{ij}\|+\|(WW^*-S)_{ij}\|\right)
+\max_j\sum_i
\left(\|(W^*W-R)_{ij}\|+\|(WW^*-S)_{ij}\|\right).
$$
It bounds both operator norms by the row and column norm inequality. For true equalities an exact witness for the rounded projections gives $s'<360\eta<1/100$ because only three entries per row or column in each rounding error can be nonzero. Conversely $s'<1/10$ gives both residuals for the rounded projections $R',S'$ operator norm less than $\epsilon=1/8$. On the range of $R'$ the norm of $W$ is bounded below by $\sqrt{1-\epsilon}$ while $\|(1-S')W\|\le\sqrt{\epsilon}$. Thus $S'WR'$ gives a bundle injection, and the ranks are equal. The equality is true.

Use a continuous piecewise linear function of $s'$ equal to zero on $[0,1/100]$ and one on $[1/10,\infty)$, interpolating between. Take its infimum over $W$. This computes an exact Boolean value, zero for true, on arbitrary line inputs with defects less than $\eta$. All sums, norms, rescalings and cutoffs use ordinary scalar continuous syntax with fixed bounds for each formula.

For a quantified line let $d(A)$ be its defect divided by $\eta$, truncated at one. Translate existential and universal line quantifiers by
$$
\inf_A\max(d(A),F(A)),\qquad
\sup_A\min(1-d(A),F(A))
$$
respectively. Use maximum, minimum and $1-F$ for conjunction, disjunction and negation. By induction the result is Boolean and correct on the rounded classes of every tuple of free inputs of defect below $\eta$. Outside that range a quantified variable is harmless by the displayed guards. Inside, the inductive hypothesis gives correctness on its rounded line, and each genuine line has a representative with zero defect. This proves the parameter-free claim of Theorem B by §3.

For the fixed existential formula use the parameter-dependent positive tests in §2 in rank one. They involve only line variables and balanced equalities. With $H=P$ interpret $Q=P_k$ as input $k$. Translate a fixed Diophantine definition of a complete computably enumerable set using (2). All quantifiers are existential, including those for (4), and exact solutions attain zero. In fact a true instance realizes all the underlying projection and partial isometry equations exactly. For varying formulas use repeated additions of $P$ to define the input line from the fixed parameter. This proves Theorem B.

The source of the distinction is visible here. Without parameters an existential infimum of a maximum of ordinary polynomial relation defects in a unital commutative C*-algebra reduces to scalar solutions by evaluation and constant functions. A fixed nonconstant projection, or quantified selection of a generator as in §3, supplies the missing topological information. No unproved number-theoretic estimate enters these results.

## 5. An intrinsic theorem for all the nonzero cases

In fact the parameter-free result of Theorem B holds for **every** $X$ in the one-dimensional-image case of Theorem A. Here $X$ can be taken to be a finite simplicial complex when discussing effective upper bounds. No choice of orientation, cup-product basis or named nonconstant function will enter the resulting sentence.

Retain the lattice of §2, now normalizing $\beta$ so that the gcd of all its entries is one. For $x\in U$ put $q(x)=\beta(x,x)/2$, and let $g(x)$ be the nonnegative generator of $\beta(x,U)$, including $g(0)=0$. The analogue of (1) for a balanced term with projected coordinate $x$ and degree-four coordinate $c$ is
$$
D(w)\quad\Longleftrightarrow\quad c\in q(x)+g(x)\mathbb Z .
\tag{5}
$$
Use equality modulo torsion for the difference of lines. Indeed choosing the second line with projected coordinate $z$ and adding the prescribed degree-two difference for the first gives $q(x)+\beta(x,z)$. For any balanced term $c-q(x)\in\mathbb Z$ by polarization. As before (3) holds for $\pi w=0$.

Suppose $\pi w=d\ne0$. Rank one is covered by §3, with a possible global change of sign in the last coordinate. In higher rank choose an odd prime $\ell$ avoiding the determinant of the pairing and with $d\ne0\bmod\ell$. There exists $n\equiv d\bmod\ell$ with $g(n)=1$. Indeed take Smith bases of the source and target of $U\to U^*$, with diagonal $1,s_2,\ldots,s_r$. Choose $n_1$ nonzero in the required residue and coprime to $s_2\cdots s_r$. If $\ell\mid n_1$, choose $j>1$ with $d_j\ne0\bmod\ell$, and otherwise use any $j>1$. Choose $n_j$ in the required residue and coprime to $n_1$, possible by the Chinese remainder theorem. The other coordinates can be any lifts. The image of $n$ is primitive.

For the difference $A-B$ with projected coordinate $n$ the available last coordinates form $q(n)+\mathbb Z$. If $c$ is the last coordinate of $w$, the antecedent of (3) therefore allows every value in $q(n+d)-c+g(n+d)\mathbb Z$. Its step is nonzero modulo $\ell$, since $n+d\equiv2d\bmod\ell$ and $\beta$ is nonsingular there. The consequent permits only one residue after subtracting $q(n)$, because $\ell$ divides $g(n-d)$. This disproves (3) and establishes the parameter-free projection-kernel test in all ranks.

For a line $H$, write $h$ for its projected coordinate. The universal generator condition in §3 now selects $g(h)=1$. Indeed the vertical terms tested have integral last coordinate and realize every integer by polarization using a vector $v$ with $g(v)=1$, available from Smith form. Impose also $\beta(h,h)\ne0$. Such an $h$ exists since all vectors with first Smith coordinate one have $g(h)=1$, and a homogeneous nonzero quadratic cannot vanish on that entire affine integer lattice.

Orthogonality of the projections of any two lines is definable by the slice test of §2 with both inputs variable. Consequently one can restrict to lines $A$ for which every line perpendicular to $H$ is perpendicular to $A$. These are precisely the lines projecting to $\mathbb Z h$, since the pairing is nonsingular over $\mathbb Q$ and $h$ is primitive. Apply (2). This gives an interpretation with the singleton constant $e$ in the ordered group. In continuous syntax $e$ is a constant scalar matrix and equality modulo torsion is tested by repeating both sums $M_0$ times. Every line bundle on a four-complex is pulled back from $\mathbb{CP}^2$ by cellular approximation of its classifying map to $\mathbb{CP}^\infty$. Hence all line variables and the proof in §4 work unchanged.

**Exact complexity.** For each such fixed finite simplicial $X$, the set of pairs $(\varphi,r)$ with $\varphi$ a parameter-free continuous sentence, $r$ rational and $\varphi^{C(X)}<r$ is many-one equivalent to true arithmetic. Here we use the usual effective syntax with rational piecewise linear connectives. This also holds for $\mathbb{CP}^2$ by finite triangulation, or directly by using its semialgebraic model of rank-one projections.

For the upper bound use the countable dense family of rational complex piecewise linear functions on subdivisions of $X$, retaining those in each specified norm ball. The tests on vertices suffice for the ball condition by convexity. Density follows by first shrinking into the open ball. Norms of polynomial terms on these inputs can be approximated effectively by real closed field decision on the finitely many simplices. Thus for a quantifier-free formula the strict rational cuts in either direction have effective arithmetic definitions. For an infimum, testing less than $r$ is existential over the dense set by continuity. Testing greater than $r$ requires some rational $s>r$ below every value on the dense set. Supremum tests are dual. Rational piecewise linear connectives preserve arithmetic definitions of the two cuts by arbitrarily tight rational enclosures. This constructs one arithmetic sentence for each question. The reverse reduction uses $r=1/2$ and the Boolean translation above. The same proof gives the exact degree for the zero-value theory by testing all positive rational thresholds.

The same argument applies to any effective extension of this syntax by uniformly computable connectives supplied with effective moduli on bounded domains. Arbitrarily tight rational enclosures for the input cuts then give arbitrarily tight enclosures of the output. The cuts for quantifier-free formulas remain uniformly arithmetical.

## 6. A single sentence recognizing a four-manifold

**Theorem C.** Fix a simply connected closed smooth four-manifold $M$. There is a single parameter-free continuous sentence $\sigma_M$, with values zero or one throughout the class of function algebras of simply connected closed smooth four-manifolds, such that
$$
\sigma_M^{C(N)}=0\quad\Longleftrightarrow\quad N\text{ is homeomorphic to }M .
$$
The sentence is obtainable from an integral intersection matrix of $M$. An analogous single discrete first-order sentence works for the additive ordered $K_0$ group with order unit. Thus within this class all of the following are equivalent.

1. $C(M)$ and $C(N)$ are elementarily equivalent in continuous logic.
2. Their ordered $K_0$ groups with order unit are elementarily equivalent.
3. The underlying spaces are homeomorphic.
4. The unital C*-algebras are isomorphic.

These implications concern homeomorphism, with orientation forgotten. The smooth structure is not part of the conclusion.

**Proof.** Take any test manifold $N$ in this class. It is orientable and $H^2(N;\mathbb Z)$ is a free lattice by simple connectivity and the universal coefficient theorem. The pairing into $H^4(N;\mathbb Z)\cong\mathbb Z$ is unimodular by Poincaré duality. There is no torsion in $K^0(N)$. Indeed its skeletal spectral sequence has only free even cohomology and vanishes in odd degrees, so all differentials vanish and the resulting extensions are of free groups. Thus one can use actual equality in every balanced equation above, uniformly for all test manifolds. Use the same grade-four coordinate convention, with generator given by either choice of orientation.

For $b_2=0$ use the sentence saying every line equals $e$. It also detects exactly this case among all test manifolds. Suppose henceforth that $M$ has positive second Betti number, and require at least one nontrivial line on the test manifold.

A line $A$ now has a unique integral coordinate $a\in H^2(N;\mathbb Z)$, its first Chern class. The formula $V$ of §3, proved in all ranks in §5, identifies addition of these coordinates. In particular there is a unique line $S$ satisfying $\operatorname{Add}(A,B,S)$. The balanced term
$$
J(A,B)=S-A-B+e
$$
is a pure degree-four class with coefficient $\beta(a,b)$. Each occurrence of $J$ is shorthand for choosing $S$ by the displayed addition test. Thus equality, zero and integral linear relations among arbitrary pairing values have uniform line formulas.

Choose a line $H$ with primitive nonisotropic coordinate $h$ by §5. Define the domain of projected multiples of $h$ by the perpendicular test there. Choose a second line $T$ subject to
$$
\forall A,B\ \exists Z\in\mathbb Zh\qquad J(A,B)=J(Z,T),
$$
where the restriction on $Z$ refers to its coordinate. Since the pairing is unimodular, this says precisely $\beta(h,t)=\pm1$. It is achievable for every such $h$. This fixes a generator $J(H,T)$ up to the unavoidable sign.

Write $Q$ for the integral unimodular intersection matrix of $M$, of size $r>0$. Ask for lines $A_1,\ldots,A_r$ satisfying
$$
J(A_i,A_j)=Q_{ij} J(H,T)\quad(1\le i,j\le r),
$$
and require every line perpendicular to all $A_i$ to equal $e$. This is a single formula with no named nontrivial line. The coordinates $a_i$ are rationally independent by the displayed Gram matrix. The orthogonality condition forces them to span over $\mathbb Q$, since a nonzero rational orthogonal vector could be scaled to an integral one. The sublattice they span has index one, since the determinant of its pairing is the determinant on the full lattice multiplied by the square of the index, and both determinants have absolute value one. Conversely any basis with matrix $Q$ or $-Q$ supplies witnesses by choosing the sign of $t$ appropriately.

The resulting sentence recognizes the intersection form up to overall sign. By [Freedman's classification, as stated by Friedl, Nagel, Orson and Powell](https://friedl.app.uni-regensburg.de/papers/GuideTopMfd.pdf#page=54), this recognizes exactly the unoriented homeomorphism type, since the Kirby–Siebenmann invariants vanish for smooth manifolds. Apply §4 for the continuous sentence, using only trivial scalar constants. A homeomorphism induces an isomorphism of function algebras, hence of their scaled ordered K-groups, proving the equivalences. $\square$

Here the two conclusions of §5 and §6 coexist. For example, one sentence recognizes $\mathbb{CP}^2$ within the indicated class, while the collection of all true sentences of its function algebra has the full degree of true arithmetic.
