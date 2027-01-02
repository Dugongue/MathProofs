# Forcing a classical grid from one dimension of rank loss

We build finite constraints on involutions. When one designated idempotent has rank one, they recover a Cartesian power of a cyclic interval, with one basis vector per point. One additional coordinate forces arbitrary witness tables to be classical, even for nonsymmetric idempotents in positive characteristic. The construction will be used for [Boolean spectra](Spectra.md) and for [real feasibility](Real.md).

The starting obstruction is the cyclic construction of [Finite-rank oscillations, §2](../MeasurementExtremaAndRankProfiles/rank.md), abbreviated FR. The point here is to certify all the individual sites and to eliminate superpositions of assignments at those sites.

## 1. The constraints

Work over a field of characteristic different from two, in a nonzero finite-dimensional space. A sign squares to the identity. Write an idempotent $B$ by its sign $2B-I$. For the orthogonal version use self-adjoint signs. Impose the following conditions for each of $d\ge2$ axes. Use invertible $V_i,U_i$ that are each products of two signs, a sign $W_i$ and an idempotent $B_i$.
$$
 U_i V_i U_i^{-1}=V_i^2,\qquad
 U_i B_i U_i^{-1}=B_i,\qquad
 W_i B_i=B_i W_i=B_i,\qquad
 V_i W_i V_i^{-1} W_i=2B_i-I . \tag{1}
$$
The four operators on one axis commute with the four on any different axis. Require an idempotent $D_{ij}$ for every distinct unordered pair with
$$
 [D_{ij},V_i V_j]=0,\qquad
 D_{ij}B_i=B_iD_{ij}=D_{ij}B_j=B_jD_{ij}=B_iB_j. \tag{2}
$$
Require $D_{ij}$ to commute with shifts on all other axes. Set $B=\prod_i B_i$.

Products of commuting idempotents are imposed by Boolean tables. Every conjugacy of a projection can use its sign instead, and word identities can use a word equal to the identity. Thus the constraints use only the language of FR §3. The factors of the invertibles need not satisfy any cross-axis relations individually.

**Grid theorem.** The loss $\operatorname{rank} B$ is positive. If it is one, there is an odd integer $t\ge1$ and a basis indexed by $[t]^d$, where $[t]=\{0,\ldots,t-1\}$, with
* $V_i$ the forward cyclic shift on coordinate $i$ and $U_i$ doubling that coordinate modulo $t$ up to a nonzero scalar,
* $B_i$ the indicator of coordinate zero and $W_i$ the sign $(-1)^{x_i}$,
* $D_{ij}$ the indicator of $x_i=x_j$.

In the orthogonal case one may take the basis orthonormal over the reals or complexes. Conversely every odd $t$ has a rational orthogonal witness, using permutations and coordinate signs.

## 2. Proof

In one axis the finite nonzero spectrum of $V_i$ over an algebraic closure is permuted by squaring. Hence no two eigenvalues are negatives. If $B_i=0$, (1) would conjugate $V_i$ to $-V_i$. This is impossible. Restriction to the image of a product of earlier $B_j$ preserves the displayed one-axis equations for the next axis. Thus $B$ is nonzero.

We need a spanning observation. On one axis the span of $V_i^a\operatorname{im}B_i$, $a\in\mathbb Z$, is invariant under $V_i^{\pm1}$ and $W_i$. Indeed $W_i V_i=(2B_i-I)V_i W_i$, and the span using nonnegative powers already equals the whole orbit span by invertibility in finite dimension. On the quotient $W_i$ would conjugate the induced shift to its negative. Its spectrum lies in the original spectrum, so the quotient is zero. Applying this argument in succession on the earlier zero-coordinate spaces shows that all joint translates of $\operatorname{im}B$ span.

Take $v\ne0$ spanning $\operatorname{im}B$. Define scalars by
$$
 B V_i^a v=B_i V_i^a v=c_i(a)v .
$$
For each axis there exists a positive $a$ with $c_i(a)\ne0$ because positive powers applied to $v$ span a space containing $v$. Fix another axis $j$. Equation (2) gives two expressions
$$
 D_{ij}V_i^a v=c_i(a)v
 =(V_i V_j)^a D_{ij}V_j^{-a}v
 =c_j(-a)(V_iV_j)^a v . \tag{3}
$$
If $c_i(a)\ne0$, the last vector before its coefficient is proportional to $v$. Applying $B_i$ and cancelling $V_j^a$ shows $V_i^a v\in\operatorname{im}B_i$, hence in $\operatorname{im}B$. Likewise $V_j^a v$ is proportional to $v$. Conversely any projective return gives a nonzero coefficient. Consequently the return times form the same subgroup $t\mathbb Z$ on every axis. Since $U_i$ preserves the root line, $V_i^{2a}v$ returns if and only if $V_i^a v$ returns. Thus $t$ is odd. Writing $V_i^t v=\lambda v$ and conjugating by $U_i$ gives $\lambda=\lambda^2$, hence $\lambda=1$.

The translates indexed by $[t]^d$ now span. They are independent because applying $B$ after the inverse translation for a given point returns $v$ there and zero on all other translates. Indeed the compression factors as the product of the $c_i$ by cross commutation. This also gives the asserted zero-coordinate actions. The shifts and doublings have the stated actions by construction. For $1\le a<t$, the equation for $W_i V_i$ changes the sign at each step from the zero coordinate, giving precisely the parity signs. Translating the two coordinates together reduces the action of $D_{ij}$ to (2) on a point with one coordinate zero. In the orthogonal case all translates of a unit $v$ are orthonormal by the same coefficient test. For the converse use the displayed grid, choosing pure doubling. The odd cycle has exactly one parity failure, at the wrap, giving (1). Each permutation is a product of two involutions by reflecting each cycle twice.

## 3. Reading tables with one extra axis

Reserve axis $d$. Require each table $L$ to commute with
$$
 V_d,\quad B_d,\quad D_{id}\quad(1\le i<d).
$$
In the grid basis, the first two generate all matrix units on axis $d$ by shifting $B_d$ separately on both sides. Thus $L=M\otimes I$. Restricting the remaining commutations to each slice $x_d=a$ shows that $M$ commutes with every coordinate indicator $1_{x_i=a}$. Hence $M$ is diagonal. Finally, commutation with $V_i$ makes the entries independent of $x_i$ whenever this is desired.

For a Boolean table take $L$ idempotent. Its entries are now bits, and all gate relations can use commuting truth tables. For a real table in the complex orthogonal model take $L=(Z+Z^*)/16$ for a unitary $Z$. The entries are real and in $[-1/8,1/8]$. Every table in that interval occurs, by taking a diagonal unitary with prescribed real parts. Only the Hermitian part needs to pass the commutation tests. Products, sums and equalities of real tables, including equalities multiplied by Boolean indicators, are rational noncommutative star-polynomial tests on unitaries.

Here is a precise consequence. Fix a finite relational signature and a first-order sentence, with ordinary order allowed. One can choose $d$ and add finitely many sign constraints so that loss one occurs exactly in dimensions $t^d$ with $t$ odd and the sentence having a model on the ordered set $[t]$. The same holds with additional bounded real function symbols subject to universally quantified polynomial equations guarded by relations in the complex version.

* Allocate separate axes for variable names after renaming bound variables apart. Give each relation its own block of argument axes for a master table. Use commutation with the unused shifts to enforce dependencies. To read a relation on any tuple of variables, even with repetitions, introduce a table depending only on the variables used. Impose equality with the master table on the intersection of the $D$ tests identifying its argument axes with that tuple. Every assignment extends to such a match, forcing the read everywhere. The same procedure works with real tables, using the matching indicator times the difference.
* Equality between distinct variables uses $D$ directly. Zero and last use $B_i$ and $V_i^{-1}B_i V_i$. To form a prefix OR of a table $Z$ along coordinate $i$, impose $Y=Z$ at zero and $Y=Z\lor(V_i Y V_i^{-1})$ elsewhere. These equations determine the prefix by induction. Use a new idempotent for the conjugate, enforcing the corresponding sign identity. Taking the prefix of equality with another coordinate gives weak order. Equality of a variable to itself is constant.
* Evaluate Boolean connectives pointwise. To bind an existential variable, require a table independent of that variable to agree with the prefix OR at the last site. Universal quantification follows by negation. Force the final sentence table to be the identity. A test excluding $t=1$, when desired, is the sentence that two distinct points exist.

Each condition is necessary in the grid basis and each has a simultaneous lift by the stated diagonal assignments. In the Boolean version the witnesses use only rational orthogonal signs.

## 4. Which predicates can be read?

Any fixed nondeterministic machine on unary input of length $t\ge 3$ with a polynomial time bound in $t$ admits such a presentation for acceptance. Choose $p$ so that $t^p$ exceeds the time and tape requirements including initialization. Use $p$-tuples in lexicographic order for both times and cells. Endpoints and successive tuples are first-order definable by the finite disjunction over the coordinate which increments, resetting the trailing coordinates. Single-coordinate successor uses strict order with no intermediate point.

Use relations for the finitely many possible tape symbols, augmenting one symbol per row by a head state. Require exactly one symbol per cell and exactly one head per row. Initialize the first $t$ cells (all but the last address digit zero) with unary input, the rest blank and the head at the beginning. Choose a transition by a finite partition of the nonfinal times, require legality at the head, and prescribe the next symbol at each cell by its three-cell neighbourhood and that common transition. Endpoints use boundary symbols and outward moves are forbidden. Use absorbing halting states and require final acceptance. The initial conditions and local rules give a run by induction and any accepting run supplies the relations.

For a deterministic machine deciding a relation on a fixed tuple of elements of $[t]$, put extra marks on separate input tracks at the corresponding positions among the first $t$ cells. Add the tuple as leading arguments of every tableau relation and require, for every tuple, that the output relation equal the final acceptance bit. This forces the unique intended output simultaneously at all tuples. In particular one can read incidence relations of exponentially long lists described by short strings encoded in the binary digits of $t$. Converting unary to binary takes polynomial time in $t$. The number of axes in this construction depends only on the fixed programs and formulas.
