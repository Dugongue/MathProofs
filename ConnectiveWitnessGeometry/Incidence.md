# How much does a passing test determine?

A family of proposed answers can fail a generic test and still pass many special ones. Even when a generic test passes, the possible answers may carry very different amounts of information about a parameter shared with a second problem. We measure both effects and give an exact law for combining tests over a common parameter.

The main quantities are the codimension of the closure of passing tests, the dimension of the answer family left by a generic passing test, and the dimensions of its projections. In particular a dimension count on the answer space alone need not predict which tests pass.

## 1. Setup and the incidence law

Work over an algebraically closed field $K$ of arbitrary characteristic. Use varieties of finite type and Zariski dimension. A generic point in a statement about tests means all points of some nonempty open subset of the specified irreducible test closure. Dimension statements concern underlying varieties and do not assert smoothness or reduced scheme structure.

Let $X$ be a nonempty irreducible quasiprojective variety of dimension $d$. For each of finitely many indices $i$, a proposed answer $x\in X$ determines a subspace $L_i(x)\subseteq V_i$ of codimension $r_i$, varying regularly in a Grassmannian. For example $L_i(x)=\ker R_i(x)$ for a matrix of regular functions of constant rank $r_i$. A test chooses $k_i$ vectors in $V_i$ for each $i$ and requires all of them to lie in their assigned subspaces at a **single** $x$. Write
$$
 T=\prod_i V_i^{k_i},\qquad N=\dim T,\qquad e=\sum_i k_i r_i .
$$
Write $X_t$ for the answers passing $t$, and $D\subseteq T$ for the closure of the tests with $X_t\ne\varnothing$. A calibration is a regular map $f:X\to Z$ to a projective variety. For a quasiprojective output space, embed it into a projective closure. Examples include a parameter shared by two answer families, the output table itself, and a subcollection of its entries.

On a dense open chart split $V_i=W_i\oplus U_i$ so that $L_i(x)$ is the graph of $F_i(x):W_i\to U_i$, where $\dim U_i=r_i$. Take $x$ generic in $X$ and independent indeterminate vectors $w_{ij}\in W_i$ for $1\le j\le k_i$. Denote their coordinates collectively by $w$, and the coordinates of all $F_i(x)w_{ij}$ by $u$. Put $z=f(x)$ and let $K(z)$ denote the function field of the output closure viewed inside $K(X)$. Define
$$
 p=\operatorname{trdeg}_{K(w)}K(w,u),\qquad
 p_z=\operatorname{trdeg}_{K(z,w)}K(z,w,u),\qquad
 b=\dim\overline{f(X)}.
$$

**Theorem 1.** The test closure is irreducible. For a generic $t$ in $D$,
$$
 \boxed{\quad
 \operatorname{codim}_T D=e-p,\qquad
 \dim X_t=d-p,\qquad
 \dim\overline{f(X_t)}=b-p+p_z.
 \quad}
$$
In particular $p$ measures how many dimensions of the answer family the test removes, and $p-p_z$ measures how many dimensions of the output it removes. These numbers are independent of the chart. A generic test in the full space passes precisely when $p=e$.

*Proof.* The incidence of passing pairs $(x,t)$ is the total space of the vector bundle with fiber $\bigoplus_i L_i(x)^{k_i}$. It is irreducible of dimension $d+N-e$. Its generic test has coordinates $(w,u)$, giving $\dim D=N-e+p$. The dimension theorem for fibers gives the answer dimension. The closure of the joint image $(t,f(x))$ has dimension $b+N-e+p_z$. Subtracting $\dim D$ gives the output dimension.

Here and below the same fiber dimension applies to the actual constructible image. Indeed such an image contains a dense open subset of its irreducible closure by Chevalley's theorem. That open subset still dominates the test closure and has the same generic fiber dimension. Applying this argument to both maps also proves that a generic test in $D$ actually passes. $\square$

For finitely many irreducible locally closed pieces with possibly different ranks, take the union of the resulting closed test images. On a fixed irreducible component of this union, a generic test avoids all pieces whose image closure does not contain that component. Its surviving answer dimension and projected dimension are the respective maxima over the remaining pieces. This applies to polynomial matrices on constructible parameter sets by stratifying by ranks. No differential rank test is used. For example in characteristic $\ell>0$ the line $L(x)=K(1,x^\ell)$ gives $p=1$ although its slope has zero differential.

## 2. A numerical formula on a compactification

Take a projective closure $M$ of the graph of all the subspace maps and the calibration together with a quasiprojective embedding of $X$. Thus $X$ is identified with a dense open subset, and the maps extend to $M$. Denote the extended calibration by $f$ as well. Write $\mathcal L_i$ for the tautological subbundles pulled back to $M$ and set
$$
 \mathcal E=\bigoplus_i\left((V_i\otimes\mathcal O_M)/\mathcal L_i\right)^{\oplus k_i}.
$$
Let $H$ be a very ample divisor class on $M$ and $A$ a very ample class on $Z$. We use Chern classes acting on the fundamental cycle and write $\int_M$ for the degree in dimension zero. The standard projective bundle formula and projection formula for Chow groups suffice. Smoothness of $M$ is unnecessary.

**Theorem 2.** The indices in Theorem 1 are detected by intersection numbers.
$$
 p=\max\left\{0\le i\le\min(d,e):
 \int_M c_i(\mathcal E)H^{d-i}>0\right\}.
$$
For generic $t\in D$,
$$
 \dim\overline{f(X_t)}
 =\max\left\{0\le j\le d-p:
 \int_M c_p(\mathcal E)(f^*A)^j H^{d-p-j}>0\right\}.
$$
In particular, when $e\le d$, generic passage in the full test space is equivalent to
$$
 \int_M \left(\prod_i c_{r_i}((V_i\otimes\mathcal O_M)/\mathcal L_i)^{k_i}\right)H^{d-e}>0 .
$$
When $e>d$ generic passage is impossible. The maxima are intrinsic even though individual degrees can depend on the chosen embeddings.

*Proof.* Include one homogenizing coordinate so even the zero test has a projective representative. Let
$$
 \mathcal B=\mathcal O_M\oplus\bigoplus_i\mathcal L_i^{\oplus k_i},\qquad
 I=\mathbb P_M(\mathcal B)\subseteq M\times\mathbb P(K\oplus T)
$$
with projective spaces parametrizing lines. Let $\pi:I\to M$ be the projection and $\xi$ the hyperplane class from the projective test factor. Then $\dim I=d+N-e$. The affine incidence over $X$ is dense in $I$, so its projective test image closure has dimension $q=N-e+p$ by Theorem 1. Similarly let $q+j_*$ be the dimension of the joint image in the projective test space times $Z$. Then $j_*=\dim\overline{f(X_t)}$ for generic $t\in D$.

The bundle $\mathcal B$ has rank $N-e+1$ and quotient $\mathcal E$ in the trivial bundle with fiber $K\oplus T$. Consequently
$$
 \pi_*\big(\xi^{N-e+i}\cap[I]\big)=c_i(\mathcal E)\cap[M].
$$
Indeed the projective bundle relation for lines has coefficients $1,c_1(\mathcal B),\ldots,c_{N-e+1}(\mathcal B)$ in descending powers of $\xi$. Powers below $N-e$ push forward to zero and the power $N-e$ to $[M]$. The recursion gives the coefficients of $1/c(\mathcal B)=c(\mathcal E)$.

Powers $\xi^a$ above $q$ vanish on the fundamental cycle since a general linear section of that codimension misses the image. At $q$ general hyperplanes cut the image in a nonempty finite set of points. Their inverse image is a nonempty effective cycle of dimension $\dim I-q$ by the generic fiber dimension theorem and proper intersection with hyperplanes. Its degree against $(\xi+\pi^*H)^{\dim I-q}$ is positive since $\xi+\pi^*H$ is very ample. Terms with additional $\xi$ vanish. Pushing forward gives the first formula.

After these $q$ test hyperplanes the output image has dimension $j_*$ since the selected test points can be taken in the open set of the generic dimension. More than $j_*$ additional general output hyperplanes miss it. Exactly $j_*$ give a nonempty inverse image of dimension $\dim I-q-j_*$ by the same argument, equivalently by first intersecting the joint image with the two groups of hyperplanes. Taking degree with $\xi+\pi^*H$ again leaves only the pure $\pi^*H$ term. Push forward to get the second formula. The top-class identity follows from multiplicativity of total Chern classes. $\square$

**Finite fibers.** If $p=d$, let $\widehat D$ be the projective test image. With $I$ as above,
$$
 \int_M c_d(\mathcal E)=\deg(\widehat D)\,[K(I):K(\widehat D)].
$$
Indeed the generically finite projection pushes the fundamental cycle to the field degree times the image cycle. Thus in the full-dimensional case $p=d=e$ the integral is the generic number of answers counted with scheme multiplicity. The proper boundary has smaller image dimension and therefore contributes none for generic $t$. The generically finite map is finite and flat over a dense open by properness and generic flatness. For separable function field extension one can further restrict to an étale open, so the degree counts distinct answers there. In the characteristic-$\ell$ line example it is $\ell$, with just one distinct answer for a general test. The distinction is essential even for polynomial residuals of rank one.

## 3. How far is generic passage from universal passage?

For the compactified family all tests in $D$ pass, since the closed incidence in $M\times T$ has proper projection to $T$. For the original family one may have lost answers at the boundary. Let $B=M\setminus X$ and write $B_t$ for the part of the compactified answer fiber lying there. The following bound is uniform even for nongeneric tests.

**Theorem 3.** If $t\in D$ and $\dim B_t<d-p$, then $t$ actually passes. In particular $\dim B<d-p$ implies that the exact passing set is closed. More generally the dimension of the locus of points of $D$ that do not pass is at most
$$
 \dim D-\operatorname{codim}_M B
$$
when the boundary is nonempty. An upper bound below zero means the locus is empty.

*Proof.* The affine test incidence over $M$ is irreducible of dimension $d+N-e$ and projects onto $D$. Every nonempty fiber has dimension at least $d+N-e-\dim D=d-p$. A smaller boundary fiber cannot contain it. The incidence over the boundary has dimension $\dim B+N-e$. Over every missed point its fiber has dimension at least $d-p$. Subtracting this minimum proves the dimension bound by stratifying the constructible missed locus. $\square$

Both estimates are sharp. Let the parameter be a point of $\mathbb P^a$ together with an arbitrary point of $\mathbb P^c$, for $a\ge1$. Ask $a$ homogeneous linear equations of the first point. These equations are probes against its associated hyperplane kernel. Here $p=e=a$ and $d=a+c$. Delete the product of a projective linear subspace of codimension $b$ in $\mathbb P^a$ with $\mathbb P^c$, for $1\le b\le a$. On the full-row-rank open set, the missed tests are precisely those for which the unique first point lies in that deleted subspace. This has codimension $b$, since the map sending a full-rank matrix to its kernel line has constant fiber dimension and is locally trivial in the usual Grassmannian charts. When $b=a$ the missing boundary has dimension $c=d-p$ and some tests still fail.

When the parameter dimension is inflated by irrelevant variables, the same reasoning can be applied directly to the kernel image. If the realized subspace tuples have projective closure $Y$ and contain a dense open subset $Y^\circ$, use $Y^\circ$ in place of $X$ and its boundary in $Y$. This does not change $D$ or $p$. If every test in $D$ passes already on $Y^\circ$, it certainly passes on the original family.

## 4. Several systems sharing a calibration

For each $i$ let $X_i$ be an irreducible answer family as above, with its own test space $T_i$, total codimension $e_i$ of the test equations at one point and index $p_i$ of Theorem 1. Hence its passing-test closure $D_i$ has dimension $\dim T_i-e_i+p_i$. Each family may have multiple blocks. Let $f_i:X_i\to Z$ be calibrations to the same variety. Joint answers form the fiber product
$$
 X_*=\{(x_i): f_i(x_i)=f_j(x_j)\text{ for all }i,j\}.
$$
Use the reduced support for existence and dimension. The questions for distinct families can be chosen independently. A joint answer must satisfy their simultaneous test at one common calibration value.

**Theorem 4.** Suppose $X_*$ is nonempty. For each irreducible component $W$ compute $p_W$ for the combined test on $W$. The codimension of the closure of jointly passing tests inside $\prod_i D_i$ is exactly
$$
 \boxed{\quad \Delta=\sum_i p_i-\max_W p_W .\quad}
$$
Thus individually passing generic tests have a joint answer precisely when $\Delta=0$. If the families are projective, equality to zero is also equivalent to every individually passing tuple having a joint answer.

*Proof.* The joint closure is the finite union of the closed images obtained on the components, taking image closures if necessary. On $W$ its dimension is $\sum_i(\dim T_i-e_i)+p_W$. Compare with the dimension of the irreducible product of individual closures. Equality means some joint image is dense and contains a nonempty open subset. Under projectivity the joint incidence projects properly, so its image is closed. $\square$

The formula includes components over exceptional calibration values. Dropping them without checking dominance could change the answer. For example take two families $X_i=\mathbb A^2$ with coordinates $(a_i,b_i)$, calibration $(a_i,a_i b_i)$ and one probe against the line $K(1,b_i)\subset K^2$. The component obtained from nonzero $a_1=a_2$ requires $b_1=b_2$ and has joint test image of codimension one. The component $a_1=a_2=0$ allows independent $b_i$ and passes generic test pairs. Here $\Delta=0$ entirely because of the exceptional component.

## 5. The dimension of the common calibration after testing

There is a more detailed law when the systems have independent parameters given the calibration. Assume the $f_i$ are dominant onto an irreducible base $Z$ of dimension $b$. Fix a component $W$ that dominates each $X_i$ and satisfies
$$
 \dim W=b+\sum_i(\dim X_i-b).
$$
For example, this holds for the whole product when $X_i=Z\times Y_i$ with the natural projections and irreducible $Y_i$.

Take the generic point $(x_i)$ of $W$, write $z$ for its common calibration, and write $t_i$ for a generic test passing at $x_i$, using independent free chart coordinates for each test as in Theorem 1. For a set $J$ of systems put $t_J=(t_i)_{i\in J}$ and define
$$
 \lambda(J)=
 \operatorname{trdeg}_K K(t_J)-
 \operatorname{trdeg}_{K(z)} K(z,t_J).
$$
For a generic test tuple in the joint passing closure from $W$ at these indices, $\lambda(J)$ is the codimension in $Z$ of the surviving calibration values, taking their closure. The untested indices still have to admit a joint choice in $W$.

**Theorem 5.** The function $\lambda$ is integer valued, nondecreasing and submodular, with $\lambda(\varnothing)=0$ and $\lambda(J)\le b$. The extra codimension imposed by using the same calibration on $W$ is
$$
 \Delta_W(J)=\sum_{i\in J}\lambda(\{i\})-\lambda(J).
$$
For two systems, writing $c_i$ for the dimension of the individual surviving calibration and $c_{12}$ for the dimension for a generic jointly passing pair on $W$, this reads
$$
 c_{12}=c_1+c_2-b+\Delta_W(\{1,2\}).
$$
The last term corrects the dimension count even when generic independently passing tests cannot be combined.

*Proof.* The output assertion is the dimension formula in Theorem 1, equivalently the tower identity
$$
 b-\lambda(J)=\operatorname{trdeg}_{K(t_J)}K(t_J,z).
$$
This proves the bounds and monotonicity. Over $K(z)$ the tuples consisting of $x_i$ and their free test coordinates have additive transcendence degrees by the assumed dimension of $W$. The same is true of the subtuples $t_i$ of rational functions in these respective fields. Indeed choose a transcendence basis of each test field and extend it to a basis of its full field over $K(z)$. Additivity forces the union of the extended bases to be algebraically independent. Thus the second rank in the definition of $\lambda$ is additive in the indices. The first is submodular by the exchange property of algebraic independence, giving submodularity. Subtracting the joint test dimension from the sum of individual test dimensions now gives the formula for $\Delta_W(J)$. The projections of $W$ are dominant onto the individual families, so their test dimensions here are indeed the original ones. $\square$

**Consequence.** Once two disjoint groups of individually passing systems exhibit positive codimension for combination, adding further independently chosen tests cannot remove that codimension on this component. In fact the increment in $\Delta_W$ on adjoining $i$ to $J$ is
$$
 \lambda(\{i\})-\big(\lambda(J\cup\{i\})-\lambda(J)\big)
$$
and is nonnegative and nondecreasing with $J$ by submodularity. This is a statement about choices of tests. A new variable or a new component of answers can change the problem.

**Every algebraic projection rank occurs.** Let $g_1,\ldots,g_n$ be regular functions on an irreducible variety $Z$, or rational functions after passing to a common dense open. Take each $X_i=Z$ with identity calibration and test the line $K(1,g_i(z))\subset K^2$ by one vector. In chart coordinates the test is $(w_i,w_i g_i(z))$. The free scalars cancel in the rank difference, giving
$$
 \lambda(J)=\operatorname{trdeg}_K K(g_i:i\in J).
$$
Thus this type of shared test realizes every finite family of algebraic dependencies of rational functions, in every characteristic. For instance on the affine plane with coordinates $a,b$ the three functions $a,b,a+b$ give no defect on any pair and defect one on the triple. Individually generic probes with nonzero first coordinates can be combined exactly when their slopes satisfy the same additive equation.

The independence hypothesis in Theorem 5 matters. On a single answer space with parameters $a,b$ take calibration $a+b$ and test the two lines with slopes $a$ and $b$. Each line alone leaves the whole calibration possible for a generic test, but together they fix it. The corresponding reductions in calibration dimension are $0,0,1$, violating submodularity. The common parameter description must retain the conditional dependence between the two slopes.
