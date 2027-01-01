# Canonical field encodings and the degrees of ordinary tensor isomorphism

Let $C$ be the separable closure of $\mathbb F_2(t_0,t_1,\ldots)$, with the variables algebraically independent. All complexity bounds below count bits. Tensors are explicit arrays, and polynomial systems use explicit lists of monomials with field coefficients and binary exponents. Every element has **one** valid name in each presentation, and every symbol of the name is charged.

**Theorem.** There is a uniformly computable family of presentations of this one field with polynomial-time validity, equality, field operations and guarded division. In every presentation each of the following problems is decidable.

1. Testing whether a field element is a square.
2. Ordinary tensor isomorphism on all pairs of $2\times2\times2$ tensors, or against the fixed multiplication tensor of the dual numbers.
3. Ordinary tensor isomorphism in unrestricted dimensions.
4. Solvability of finite systems of polynomial equations over the field.

In both tensor statements the three ordered modes may independently change bases under the product of general linear groups, or one may require determinant one in all three modes. The conclusions hold for each convention separately.

There is a single universal $\Sigma^0_2$ preorder $U$ such that for **each** problem $D$ in the list,

$$
a\,U\,b \quad\Longleftrightarrow\quad
D_a\le_m^p D_b
\quad\Longleftrightarrow\quad
D_a\in\mathrm{BPP}^{D_b,\mathrm{GI}} .
$$

Here $a,b$ index presentations. At a positive comparison even the **identity map of the field**, from names in $a$ to names in $b$, is polynomial-time computable. At a negative comparison even the square test in $a$ resists bounded-error randomized polynomial-time computation with simultaneous adaptive access to **all** the listed problems in $b$, GI, and the fixed unpadded polynomial-system oracle specified below. For items 1 and 2 the sets of indices admitting polynomial time, polynomial time with GI, and randomized polynomial time with GI are identical and $\Sigma^0_2$-complete.

Items 1 and 2 even lie in $\mathrm P/1$, with one advice bit for each input length. The claims for item 2 extend to every fixed format with sides at least two and to the entire $m\times b\times c$ problem with fixed $b,c\ge2$ and arbitrary $m$.

The conclusion for unrestricted TI includes decidability in every dimension. In particular there are presentations with a strict separation above GI, for either group. All hardness here comes from the encodings of infinite-field coefficients. The theorem gives no separation on prime-field coefficients alone, or for the usual finite-field problems.

## A decidable reference problem

Write $R_i=\mathbb F_2(t_0,\ldots,t_{i-1})$. Use a fixed effective tower $C_0=\mathbb F_2\subset C_1\subset\cdots$ with union $C$, where $C_{i+1}$ is finite separable over $C_i(t_i)$. Choose bases over $R_i$ starting with 1 and extending every earlier basis. This is possible because adjoining a fresh variable preserves linear independence.

For detail, dovetail all monic separable polynomials over earlier stages and successively split them, introducing a new transcendental at each step. One can include a finite batch of pending polynomials per step, eventually treating every polynomial. For an effective root adjunction over a current finite separable field extension $L/R_{i+1}$, form the finite separable algebra $L[X]/(f)$. A primitive generator over $R_{i+1}$ can be found by enumerating elements and testing the rank of their powers. Indeed the base is infinite, and separating every pair of distinct geometric projections excludes just finitely many proper linear subspaces. Factor the generator's minimal polynomial over the rational function field by clearing contents and using Gauss's lemma. Multivariate factorization over $\mathbb F_2$ here needs only exhaustive search up to the input degree in each variable. An irreducible factor gives a field quotient containing $L$ and a root. Repeat on the remaining factors. Linear algebra supplies the nested bases. This constructs a separably closed separable algebraic extension of the indicated rational function field.

The squarefree monomials in $t_0,\ldots,t_{i-1}$ form a basis of $C_i$ over $C_i^2$. Indeed this holds over $R_i$ by parity, and separable extensions are linearly disjoint from purely inseparable ones. The dimension is unchanged since $[C_i^2:R_i^2]=[C_i:R_i]$. Thus the $t_j$ form a $2$-basis of $C$, meaning their squarefree monomials form a vector space basis over $C^2$.

Let $O$ decide finite polynomial systems over $C$ using ordinary unpadded stage indices and rational coordinates in the tower above. Its definition is independent of every subsequent choice. We give a decidability proof to handle coefficients and infinite imperfection degree explicitly. For background on separability and reduction after extension see the Stacks Project on [separable extensions](https://stacks.math.columbia.edu/tag/030I) and [geometrically reduced algebras](https://stacks.math.columbia.edu/tag/05DS).

Choose $K=C_i$ containing all coefficients, with $i\ge1$. Enumerate solutions in $C$. In parallel enumerate polynomials over $K$ deducible from the equations by ideal operations and the rule

$$
\sum_e t^e f_e^2=0\quad\Longrightarrow\quad f_e=0\quad\text{for all }e\in\{0,1\}^i.
$$

The rule is sound at $C$-points by the basis property. All finite deductions are enumerable by polynomial identity checks. Reject if 1 is deduced.

For completeness let $J$ be the ideal of all deduced polynomials. If proper, $A=K[\mathbf X]/J$ stays reduced after adjoining square roots of $K$. In fact the square of $\sum_e\sqrt{t^e}\,a_e$ vanishes precisely when all $a_e$ vanish by the rule. Localize at a minimal prime of $A$. The resulting ring is a field $L$ since $A$ is reduced, and is the fraction field of that component. Localization preserves the asserted reducedness after extending scalars. Consequently the displayed monomials $t^e$ are independent over $L^2$.

Here is an elementary specialization argument. If $r=\operatorname{trdeg}_K L$, then $[L:L^2]=2^{i+r}$ by comparison with a rational function subfield of finite index and its square. Extend the $t_j$ for $j<i$ to a $2$-basis of $L$ by adjoining $r$ elements $u_1,\ldots,u_r$, each outside the field so far generated over $L^2$. Each step doubles its degree. The whole tuple is algebraically independent over $\mathbb F_2$ since splitting a nonzero relation of least degree by parity would give a relation of smaller degree. Thus $L/K(\mathbf u)$ is finite and separable. Indeed $L=K(\mathbf u)L^2$, and iterating gives $L=K(\mathbf u)L^{2^h}$ for all $h$, while sufficiently high powers of a finite generating set are separable.

Express the coordinates of the resulting point using a primitive element of this last finite extension and specialize $\mathbf u$ into the infinite field $K$. Avoid the finitely many denominators of its monic minimal polynomial, coordinate expressions and polynomial identities modulo that polynomial, and the zero set of its discriminant. Taking a root of the specialized separable polynomial in $C$ yields the required point. This proves termination. Inequalities can be imposed via inverse witnesses, so both GL and SL isomorphism with unpadded coefficients reduce effectively to $O$.

## Finite supports and the names

Use decidable supports $S_a\subseteq\mathbb N$ with membership polynomial in unary $i$ for fixed $a$, such that

$$
a\,U\,b\iff S_a\subseteq^*S_b ,
$$

where the inclusion allows finitely many exceptions. Choose $U$ universal under computable embeddings, with a least vertex of empty support whose lower cone is $\Sigma^0_2$-complete.

Here is the finite-cut construction. Take one column for every program testing a predicate of four integers. Put an arrow from $x$ to $y$ if some witness $u$ has no $v$ for which the program on $(x,y,u,v)$ halts with false. Take reflexive transitive closure within each column. Witnessed finite paths with no finite refutation give a $\Sigma^0_2$ definition, and a program representing any $\Sigma^0_2$ preorder gives exactly that preorder on its column. Add a least element and points $w_j$ lying below everything if $j$ belongs to a fixed $\Sigma^0_2$-complete set, and below only themselves otherwise. Put no original vertex below a new one. Enumerate the vertices by integers.

At step $s$, for each budget $d\le s$, consider vertices through $d$ and arrows whose witness codes for $U$ are at most $d$ and survive refutations through $s$. For each ordered pair at that budget, the first time there is no path from the first vertex to the second, output the set reachable from the first, including itself. Replace any output containing the least vertex by the empty set. Serialize this process and let $S_a$ contain exactly the elementary times when an output containing $a$ completes. True arrows are permanent for every sufficiently large budget. For a false comparison, at each sufficiently large budget all false arrows eventually disappear. At first failure the reachable set excludes the least vertex because its arrow to the second vertex is permanent. This proves the equivalence and the time bound by bounded simulation.

We construct one increasing sequence of positive integers $N_i$ and bits $\beta_i$, independent of $a$. At level $i$ presentation $a$ allows the field

$$
H_{a,i}=
\begin{cases}
 C_i(X_i),\qquad X_i=t_i^{\,1+\beta_i},& i\in S_a,\\
 C_i,&i\notin S_a .
\end{cases}
$$

The formal variable $X_i$ is transcendental over $C_i$. Its exponent in the actual field will be visible at the next level. These fields are nested since $H_{a,i}\subseteq C_{i+1}$. Each name uses its **least** allowed level, an exact unary prefix of length $N_i$, and rational coordinates in the indicated basis over $R_i$ with $X_i$ adjoined when available. Use one common polynomial denominator and a primitive tuple of numerators and denominator, meaning no nonconstant common factor. For each name use one joint minimal dense rectangular box for all coordinates and the denominator, with explicit bounds, canonical delimiters and unary level indices. Zero has denominator 1. This is unique by unique factorization and $\mathbb F_2^\times=\{1\}$.

We require $N_i$ large enough to recover all earlier bits and level data, including the basis multiplication table, the change of basis to the squares of the basis elements, and the derivatives of its elements with respect to the $t_j$ for $j<i$. Derivations extend uniquely across a separable algebraic extension by implicit differentiation, so these data are effective. Clear a single common denominator in all the tables at this level. With $n_i=[C_i:R_i]$ and simultaneous bounds $c_j$ for the degrees in each ordinary variable of the cleared entries and denominator, require

$$
N_i\ \ge\ (4n_i+4)^{i+1}\prod_{j<i}(1+c_j).
$$

### Polynomial time including canonical division

When combining names, lift to the highest input level. Earlier basis vectors persist and each earlier formal $X_j$ becomes $t_j$ or $t_j^2$ using a known bit. Doubling a bound $d$ replaces $1+d$ by at most $(1+d)^2$. Multiplying boxes has polynomial cost because $1+d+e\le(1+d)(1+e)$ per variable. For the basis multiplication table use its single denominator to avoid a product of unrelated denominators. These facts bound the cost of sums and products and give, also for division, an intermediate fraction $P/Q$ with $P,Q$ polynomial vectors in the basis and $Q\ne0$. In this intermediate form division simply exchanges numerator and denominator of the divisor before multiplication.

To convert to a scalar denominator seek polynomials $A_\ell,D$ with $D\ne0$ satisfying

$$
Q\sum_\ell A_\ell b_\ell = D P
$$

for basis elements $b_\ell$. These are linear coefficient constraints over $\mathbb F_2$ after clearing the table denominator. If $d_j$ bounds the degrees of $P,Q$, the cleared multiplication matrix and right-hand vector have bounds $d_j+c_j$, with $c_j=0$ for $X_i$. Cramer's rule gives a solution with bounds $n_i(d_j+c_j)$ since multiplication by $Q$ is invertible over the rational function field. The product of one plus these bounds is polynomial in the input lengths by the padding inequality and the box estimates. Hence even the expanded coefficient system has polynomial size. One tests existence of a solution with nonzero denominator by linear algebra on the solution space.

Minimize these simultaneous bounds one variable at a time by repeating the test. This recovers the primitive tuple. Indeed every solution with nonzero denominator is a polynomial multiple of that tuple by unique factorization, and maximum degrees add under a common polynomial multiplier. Thus the same primitive solution attains every minimum and the final scaling is unique. This also gives a polynomial validity test for the fraction itself.

To descend one level, first require absence of the current formal variable and zero coordinates outside the preceding basis. Test the remaining primitive tuple for absence of $t_{i-1}$ if the preceding level is inactive, and for even exponents there if it is active with $\beta_{i-1}=1$. In the active case with bit zero there is no additional constraint. These tests are exact. For absence, a tuple over the smaller polynomial ring remains primitive on adjoining a variable. For parity, if all rational coordinates have zero derivative in that variable, writing them as $A_\ell/D$ gives $D\mid A_\ell D'$ for every $\ell$. Primitivity implies $D\mid D'$, forcing $D'=0$ and then every $A_\ell'=0$. In characteristic two this is precisely even exponents. Conversely even powers can be renamed directly. Descent shrinks the boxes and preserves primitivity. Repeating gives the canonical name. Checking a proposed name needs only to exclude one descent. In particular no operation at level $i$ requires knowing $\beta_i$.

## The diagonal construction

List all triples $(a,b,M)$ with $M$ a probabilistic oracle Turing machine equipped with an explicit worst-case polynomial clock. Its input is a name to test for squareness in presentation $a$. It may access $O$, GI and all the problems in presentation $b$. A finite join of the oracles suffices. Reject malformed inputs throughout.

Prepare the level $i$ data and $N_i$ before choosing $\beta_i$. Among the first $i+1$ triples take the first previously unserved one with $i\in S_a\setminus S_b$. If none exists set $\beta_i=0$. Otherwise run its full finite coin tree on the canonical name of $X_i$ in $a$. This name is known before the bit is chosen since $X_i$ is transcendental over every lower level. Answer all queries as follows.

* $O$ and GI are independently decidable.
* For $b$, reject names at levels higher than $i$. At every allowed level names and their field values can be read without $\beta_i$ because $i\notin S_b$. Use the already stored prefix data directly. Solve every valid query using $O$, interpreting each coefficient in an ordinary tower level.

Set $\beta_i$ opposite to the majority answer, breaking ties arbitrarily, and mark this triple served. This is the actual square-test bit because $t_i$ is a member of a $2$-basis. Choose $N_{i+1}$ exceeding the entire query length bound from this run. Higher names really are inaccessible, so all simulated answers agree with the ultimate oracles.

For precision on the padding, each step preparing $N_i$ computes the previous diagonal run (if any), its clock bound, and the next table data from the saved earlier prefix. Measure the finite time of this subroutine by ordinary step counting. Take $N_i$ to be one plus the maximum of that time, the previous padding length, the previous clock bound, the table size, the displayed padding lower bound and $i+1$, omitting absent terms. The subroutine takes earlier lengths as inputs and never needs its own length. On a proposed string of length $m$ replay these subroutines successively with a cutoff of $m$ steps per subroutine, stopping as soon as a cutoff is exceeded or a length exceeds $m$. No later prefix can then be legal. Simulation overhead, counter handling and at most $m$ replays have polynomial cost in $m$. During construction every simulated query is answered using the finite stored table of earlier lengths, without calling this replay recursively. This proves the required uniform effectiveness and validity bounds.

A triple with $S_a\setminus S_b$ infinite is eventually served because only finitely many earlier triples can intervene, each once. Its error on the chosen input is at least one half. Thus if $a\,U\,b$ fails there is no stated randomized reduction even for squareness.

For $a\,U\,b$ translate each valid coefficient to the same element in presentation $b$. At level $i$ outside the finite exceptional difference the target permits the same expression, and one recanonicalizes at that level. At any exceptional $i$ promote it to level $i+1$ using the true exponent and recanonicalize. The finitely many extra padding sizes and bits are constants for this reduction. All names therefore translate in polynomial time. Invalid inputs can be sent to fixed no instances.

## Recovering the comparisons on tensors

All the listed problems are decidable in every presentation. After validity checks one may compute the remaining bit without time bounds and apply $O$. The square test reduces to one polynomial equation. It also reduces to comparison of the multiplication tensor of $C[T]/(T^2-x)$ against the dual numbers, even under the special linear group. If $x$ is a square, translation of the generator is an algebra isomorphism of determinant one, giving determinant one in both arguments and in the inverse transpose on the output. Otherwise the algebra is a field and its multiplication has no pair of nonzero zero divisors, an invariant of independent basis changes. The reduction writes only constants and $x$. This proves all the comparison assertions.

For additional precision, put

$$
B_a=\{1^{N_i}:i\in S_a,\ \beta_i=1\}.
$$

The square and two-cube problems can each be solved in polynomial time with at most **one** query to $B_a$. Conversely $B_a$ reduces many-one in polynomial time to the square test, by checking the prefix length and activity and then using the name of $X_i$. Here is the upper bound.

Lift all input coefficients to the highest level $i$. Only the bit for that level can be unknown, obtained by the one query if active. Work internally with the true variables through $t_i$, replacing the last formal variable by $t_i$ or $t_i^2$. This uses the previous box estimates and needs no output names at a higher level. For a field element $x$ write $\mathrm dx$ for the vector of its partial derivatives with respect to the $2$-basis. All components beyond $i$ vanish. Compute the others using the precomputed table, formal differentiation and the quotient rule. Each component involves only a bounded number of vector and table operations using common denominators. The following tests use polynomial time.

* $\mathrm dx=0$ exactly when $x\in C^2$.
* For $d\notin C^2$, one has $x\in C^2+dC^2$ exactly when $\mathrm dx$ is proportional to $\mathrm d(d)$.

For the first test expand in squarefree monomials. For the second, work in the finite extension of $R_{i+1}$ given by $C_i(t_i)$, whose $2$-basis is the displayed list through $t_i$. Extend the nonsquare $d$ to another $2$-basis by successive degree doublings. In either basis the coordinate derivatives span all derivations, as is seen by differentiating the unique squarefree expansions with square coefficients. Thus proportionality is basis independent. In the new basis it says precisely that terms involving any other basis variable vanish. This gives the desired representation already in that stage field. Conversely a representation over $C$ implies the derivative condition by differentiation.

Apply the [quadratic-algebra reductions](Zero.md) for the complete two-cube. They use only a bounded number of field operations, since both an invertible slice in a concise pencil and a cyclic vector after normalization can be found by trying the two coordinate vectors and their sum. For clarity, in characteristic two a quadratic algebra has equation $T^2+pT+d=0$. With $p\ne0$ it splits over $C$ by separable closedness. With $p=0$ the ordinary isomorphism condition between parameters $d,d'$ is equality of $C^2+C^2d$ and $C^2+C^2d'$, by changing generators with nonzero slope. If both parameters are squares, slope one suffices. The split separable case is distinguished by the existence of an element with nonscalar square. The special-linear reduction additionally tests nonzero norm values and solvability of $a^2+pa=u$. For $p\ne0$ all nonzero norms and all such roots occur. For $p=0$ the norm values are $C^2+C^2d$ and the root condition is a square test. This also treats the dual numbers, and the nonconcise cases need at most a square test. All comparisons use the same recovered bit.

At the least vertex $B_a$ is empty. For every vertex below it the positive translation gives polynomial time for items 1 and 2. Off that cone even randomized GI assistance fails by the diagonal construction. This proves the completeness assertion.

Finally, GI reduces to both unrestricted tensor problems over every presentation. To graphs of equal order append two disjoint edges as separate components, and take as slices all coordinate diagonal matrices together with the adjacency matrix $A$. These are independent. In their span the only rank-one lines are the diagonal coordinate lines, since a diagonal matrix plus $cA$ has a minor $c^2$ on a row and column from each of the two new edges, using four distinct indices. Left and right invertible transformations preserving the span between two instances must therefore be monomial with matched permutations. Modulo diagonal matrices the adjacency slices correspond up to scalar, so their off-diagonal support identifies the enlarged graphs, and the two extra components cancel. Conversely a graph isomorphism gives permutation changes in all modes. All permutation determinants equal one in characteristic two. Different graph orders give a fixed negative pair. This proves the strict comparisons with GI outside the lower cone.

## One bit of advice and arbitrary fixed formats

**For every fixed first-order formula in the language of fields**, deciding its truth on an input tuple of parameters from this presentation is in $\mathrm P/1$, with one common advice bit per total input length. Uniformly one can use a single query to $B_a$. In particular the comparison and complete lower-cone conclusions for item 2 hold for each fixed format with all three sides at least two, and also for each entire family $m\times b\times c$ with $b,c\ge2$ fixed and $m$ arbitrary.

Given length $s$, replay the padding subroutines up to that cutoff. If $i$ is the greatest level with $N_i\le s$, take the single bit of $B_a$ at this prefix, or use zero if there is no such level. This suffices for every coefficient on the input. A smaller level's bit is already available. Inactive levels have no formal variable.

Use quantifier elimination for separably closed fields in the language of coordinate functions, as stated in [Martin-Pizarro and Ziegler, *Equational theories of fields*, Fact 4.1](https://arxiv.org/pdf/1702.05735#page=9), including infinite imperfection degree. The functions on inputs $x_0,\ldots,x_h$ give the entries of the unique solution of

$$
x_0=\sum_{\ell=1}^h y_\ell^2 x_\ell
$$

if unique, and zero otherwise. Only a fixed finite expression in such operations and ordinary field operations is needed for any fixed formula.

Here is the polynomial bound on these functions. At the highest input level $i$ work internally in $L=C_i(t_i)$ over $R_{i+1}$ after interpreting the formal variable. The squares $b_\ell^2$ of the current basis form another basis over $R_{i+1}$, since $L=L^2R_{i+1}$ by separability and $[L^2:R_{i+1}^2]=[L:R_{i+1}]$. Include the change of basis in the precomputed tables with the same padding rule. Write $x=\sum_\ell (A_\ell/D)b_\ell^2$, using the joint denominator and box bounds. Split each $A_\ell D$ by exponent parity as $\sum_e t^e P_{\ell e}^2$ to get

$$
x=\sum_{e\in\{0,1\}^{i+1}} t^e
 \left(\sum_\ell P_{\ell e} b_\ell/D\right)^2.
$$

All these coordinates have polynomial total size, including zero rows, by the padding bound. They are computed using the same box estimates. The displayed monomials are still independent over $C^2$. Applying this expansion to each $x_j$ and taking square roots of the coefficient identities gives an ordinary linear system over $L$ in $h$ unknowns. Uniqueness and consistency over $C$ are equivalent to uniqueness and consistency over $L$ by ranks. Test the minors of orders at most $h+1$ and recover a unique solution from $h$ independent rows. Since $h$ is fixed, the number of minors is polynomial and their evaluation has bounded field-operation depth. All returned entries stay in $L$ and need only internal coordinates. This proves the fixed-formula bound, including nested coordinate functions.

A tensor comparison of fixed dimensions is one fixed formula. For $m>bc$ keep an independent sublist of the $m$ matrix slices by scanning and testing bounded-size minors on original entries. Under the first general linear group the slice list is classified by its span since two surjections onto the same span differ by an invertible domain map. The same holds for the first special linear group here since the nonzero kernel allows an arbitrary determinant correction. Asking whether the remaining two changes of basis identify the two spans uses one of finitely many fixed formulas on the retained sublists. For $m\le bc$ there are only finitely many formats. All rank scans and formula tests can use the very same advice bit.

Conversely the square-test pair embeds into any fixed format with sides at least two by zero padding. Determinant-one solutions extend by identities. Any equivalence must identify the intrinsic support in each mode, the span of the contractions by functionals in the other modes. These supports are full two-dimensional spaces on the unpadded multiplication tensors by the presence of a unit. Restriction therefore gives an ordinary two-cube equivalence, sufficient to force the square condition. The larger families are restrictions of unrestricted TI, so the diagonal lower bounds and the positive translations apply. In particular these format families realize the entire universal preorder within $\mathrm P/1$.

## Symmetric witnesses in a single geometric orbit

There is a sharper restriction of the lower bound. Fix any even side $n=2r\ge2$ and any order $d\ge3$. On symmetric arrays of this format the same preorder and $\mathrm P/1$ conclusion hold for each of four comparisons, using independent GL or SL maps in all slots, or one simultaneous GL or SL map. The separating inputs are concise and remain indecomposable over the algebraic closure. All lie in one orbit there even for simultaneous SL.

Indeed, the upper bound follows from the fixed-formula result. For negative comparisons each such fixed-format problem in $b$ reduces in polynomial time to the polynomial-system problem there. Use the action equations, with determinant conditions or inverse variables. The size of the formula is fixed. Positive comparisons simply translate coefficients.

For the square test use the algebra and form

$$
R_x=C[T]/((T^2-x)^r),\qquad
S_x(v_1,\ldots,v_d)=[T^{n-1}]\,(v_1\cdots v_d)
$$

in the ordinary power basis, taking the coefficient in the reduced representative. The array is computed with a bounded number of field operations. The top-coefficient pairing is nonsingular since a polynomial of degree $j$ with nonzero leading coefficient pairs nontrivially with $T^{n-1-j}$. Inserting units in the other slots proves conciseness. These algebras are local over every extension since $T^2-x$ is irreducible or a square of a linear factor. If the form split into two nonzero direct summands, the complementary-space projections onto the first summand in slots one and two would obey $S_x(Pu,v,\ldots)=S_x(u,Qv,\ldots)$. By inserting units and using the pairing this yields $(Pu)v=u(Qv)$. Setting each argument in turn to the unit shows that $P,Q$ are multiplication by a common idempotent. Locality precludes a nontrivial such projection.

If $x$ is square, translating $T$ by its square root identifies $R_x$ with $R_0$, preserves the top coefficient and has triangular matrix of determinant one. This always works over an algebraic closure. If $x$ is nonsquare, every bilinear form obtained by fixing $d-2$ arguments of $S_x$ has even rank. Its rank is that of multiplication by the product of those arguments, by nonsingularity of the pairing. Every principal ideal in $R_x$ is generated by a power of the irreducible quadratic, hence has even dimension. In $S_0$ fixing one argument to $T$ and the rest of the fixed arguments to 1 gives rank $n-1$. Thus even independent general linear equivalence fails. For $n=2,d=3$ the entries at $112$ and its permutations are 1, the entry at $222$ is $x$, and all others vanish. A single variable entry suffices.


### Scalar centroid in every side at least three

The preceding conclusion extends to **every** side $n\ge3$ and order $d\ge3$, including odd sides, with a scalar centroid. Here the coefficient parameter occupies just one orbit of entries under permutations of slots.

Write $V=W\oplus Ce$ with $\dim W=n-1$. For a nonsingular symmetric form $B$ on $W$ and scalar $z$ take the symmetric form $T(B,z)$ specified by

$$
T(w,w',e,\ldots,e)=B(w,w'),\qquad T(e,\ldots,e)=z,
$$

vanishing on every other pattern of $W$ and $e$. It is concise by testing one or two $W$ arguments. The space of bilinear contractions in the first two slots contains every $E_{jn}+E_{nj}$ for $j<n$ by inserting one vector from $W$ in the other slots. It also contains $\operatorname{diag}(B,z)$ by inserting only $e$. A matrix $P$ with $AP$ symmetric for all these contractions $A$ is scalar. Indeed the off-diagonal tests force row $n$ to vanish off its diagonal, each row $j<n$ to be supported in positions $j,n$, and all diagonal entries to agree. The last test kills the remaining column by nonsingularity of $B$. The same holds over every extension.

This gives the scalar centroid since operators movable between any two slots coincide by symmetry and conciseness when movable among all slots. More explicitly, if a tuple of operators gives the same form by application in any one slot, swap two slots while using the operator in a third. The resulting equality for the first two operators and conciseness imply their equality. The common operator satisfies the matrix test. Thus there can be no nontrivial direct-sum projection tuple. Also an independent equivalence between two such symmetric forms is simultaneous up to scalar. Swapping slots $i,j$ on the source and using the same substitution $P_j$ as coordinate change in both slots shows that $P_iP_j^{-1}$ satisfies the matrix test on the target. Hence the substitutions are proportional.

For $d=3$, use $T(I,x)$ versus $T(I,0)$. A shift $e\mapsto e+u$ with $u\in W$ changes the last parameter by $\sum u_j^2$ and leaves all other patterns unchanged. Thus squares give simultaneous determinant-one equivalence. Conversely the determinant of the slice at $(w,b)$ is

$$
b^{n-2}\left(\sum_j w_j^2+xb^2\right).
$$

At zero parameter it splits into linear factors. At nonsquare parameter the quadratic factor is irreducible, seen by setting $b=1$ and using $\sum_j w_j$ as one coordinate. Splitting is preserved under independent substitutions.

For $d\ge4$ the span of the bilinear contractions consists exactly of matrices
$\left(\begin{smallmatrix}aB&u\\u^\top&c\end{smallmatrix}\right)$,
since inserting two $W$ arguments supplies $E_{nn}$. Its unique rank-one line is $CE_{nn}$ by $\dim W\ge2$. Thus any simultaneous equivalence up to scalar preserves $W$. Write its map as $w\mapsto Uw$, $e\mapsto v+ce$ with $c\ne0$. If the input form equals $\lambda$ times the target after this substitution, then

$$
B_{\rm in}=\lambda c^{d-2}U^\top B_{\rm tar}U,\qquad
z_{\rm in}=\lambda\left(c^d z_{\rm tar}+\binom d2 c^{d-2}B_{\rm tar}(v,v)\right).
$$

For even $d$ one also has $v=0$ by the zero pattern with one $W$ argument, since $d-1$ is odd.

* If $d\equiv3\bmod4$, again take $T(I,x)$ versus $T(I,0)$. The first equation forces $\lambda c^{d-2}$ to be square by evaluating on a coordinate vector. Thus the second forces $x$ square. Conversely shifting $e$ by a vector with self-pairing $x$ works, since $d-1$ is even and $\binom d2$ odd.
* Otherwise set $z=1$ on both sides and use
  $B_x=\left(\begin{smallmatrix}x&1\\1&0\end{smallmatrix}\right)\oplus I_{n-3}$
  versus $B_1$. We have either $v=0$ or $\binom d2$ even. Therefore $\lambda c^d=1$, and the first equation makes $x$ square since every self-pairing under $B_1$ is square. Conversely for $x=s^2\ne0$, scaling the first two basis vectors by $s,s^{-1}$ gives simultaneous determinant-one equivalence. Send a zero square-test input to the identical target pair.

Thus the separating pairs can always be chosen in a single geometric simultaneous special-linear orbit with scalar centroid, even for the independent comparison.
