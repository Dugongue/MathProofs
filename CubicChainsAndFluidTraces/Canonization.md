# A three-harmonic threshold for canonizing a Navier–Stokes observation

Consider a fixed sequence of smooth orthogonal horizontal initial velocities on $\mathbb R^3$. Excite a nonempty finite set $S$ of them, with equal positive amplitudes $|S|^{-1/2}$. Run the unforced incompressible Navier–Stokes equations with viscosity one and measure just $u_3(t,0)$. Declare two sets equivalent when

$$
\int_1^\infty t^{1/2}|u_{S,3}(t,0)-u_{T,3}(t,0)|\,dt<\infty .
\tag{1}
$$

A canonical form must return an equivalent set and return exactly the same set for equivalent inputs.

Each field contributes one harmonic of logarithmic time in each of several disjoint frequency groups. Two groups with positive incidences admit polynomial-time canonization by integral flows. With three groups a single fixed positive system has a polynomial-time canonical form **if and only if** $\mathsf P=\mathsf{NP}$. Even an approximation factor of $h^{1-\epsilon}$ for the minimum number of fields, with $h$ the input cardinality and any fixed $0<\epsilon<1$, gives the same implication. All finite sets are admissible. The signals add at leading order without any interference terms, all radial initial energy spectra agree, and every equivalence class is finite.

A signed three-group version holds relative to every decision oracle, using one sequence of fields and deleting one from each of specified pairs according to the oracle. Even requiring every excitation of at most a prescribed number of fields to be uniquely determined by the observation leaves this version intact. It places the canonization equivalence arbitrarily close to the polynomial bound on relative lengths, where the relativized statement is known to fail.

## 1. Data, names and theorems

Use a countable list of rows, divided into $k$ colors. Each column $i$ has a single entry $+1$ or $-1$ in each color and zero elsewhere. Write $a_i$ for the column. Each row has finite support. Columns with the same entries can have different names. In the fluid they are different orthogonal fields.

Names are finite binary strings. A set is given by its sorted list of distinct names, each encoded as $1^{|v|}0v$. Its bit length is $m$, its cardinality $h$. We require polynomial-time recognition of admissible names and recovery of their signed row names and colors, and the following access to parallel columns. Given a signed tuple of rows and a positive integer $b$ in unary, one can list the first $b$ columns with those entries in length-then-lexicographic order, or all of them if fewer, in polynomial time. Thus an implicit supply of duplicates cannot hide a search problem. All our constructions meet these requirements. In the oracle version the requirements are relative to the oracle.

Use [the velocity realization theorem, §§1–4](../OneCubicAndOneSensor/Sensor.md) on the diagonal quadratics

$$
Q_j(x)=\sum_i (a_i)_j x_i^2 .
$$

For $x_i=h^{-1/2}\mathbf1_{i\in S}$ it gives a global regular solution with

$$
u_{S,3}(t,0)=t^{-13/10}\sum_{j\ge1}c_j I_j(S)\cos(j\omega\log t)+O(t^{-2}),
\qquad I(S)=\frac1h\sum_{i\in S}a_i ,
\tag{2}
$$

where $c_j,\omega>0$ are fixed. Hence (1) is equivalent to equality of the rational vectors $I$. Indeed a nonzero periodic difference in log time stays bounded away from zero on recurring intervals, and the remainder is integrable with the weight. The sparse vector $I$ is a polynomial-time complete invariant. This uses exact field names and the definition of the observation. No access to a real-valued evaluation oracle is required.

The fields are band limited and may all be made arbitrarily small in $H^4$ with the same small bound for every normalized excitation. The linear heat observation vanishes. All excitations have the same radial initial spectrum and the same leading fractional Sobolev energy hierarchy by [§10 of the realization theorem](../OneCubicAndOneSensor/Sensor.md).

**Theorem 1.** For positive columns with $k=2$, every such system has a polynomial-time canonical form of minimum cardinality. For $k=3$ there is a fixed positive system for which all of the following are equivalent.

1. $\mathsf P=\mathsf{NP}$.
2. There is a polynomial-time canonical form.
3. There is a polynomial-time procedure returning an equivalent set of minimum cardinality.
4. For some fixed $0<\epsilon<1$ there is a polynomial-time procedure returning an equivalent set of cardinality at most $h^{1-\epsilon}$ times the minimum.

In 3 and 4 the procedure may depend on the input even within a class.

**Theorem 2.** There is a fixed signed three-color system with pairs of columns labeled by binary strings $q$, allowing multiple pairs per string. Keep just the member labeled $A(q)$ in every such pair and all unpaired columns. For **every** decision oracle $A$, Theorem 1's four assertions are equivalent with $\mathsf P^A,\mathsf{NP}^A$ and algorithms relative to $A$.

For either hard system one can prescribe in advance any nondecreasing unbounded integer function $g\ge1$ evaluable in polynomial time on unary input. With the system chosen accordingly, for every sufficiently long input of bit length $m$, **all** equivalent sets have bit length at most

$$
(m+2)^{g(m+2)} .
\tag{3}
$$

The fields in Theorem 2 are fixed before $A$ is specified. In particular all rows of the full system are finite and can be listed effectively for computable $g$, so the effective choices in [§8 of the realization theorem](../OneCubicAndOneSensor/Sensor.md) are available. We prove the theorems by constructing incidence tables. The construction leaves a gap between observable multiplicities $1$ and $D$. An unconditional realization exists at $D$, while realizability at $1$ encodes acceptance of an input.

## 2. Two colors

Fix the target $I$. For a candidate size $b$, demand $b I_j$ incidences at row $j$, rejecting nonintegral demands. Positivity restricts both endpoints to the observed supports. Take the first $b$ names for every pair of supported endpoints, discarding any excess. This preserves feasibility since parallel columns are interchangeable. Feasibility is integral bipartite flow with the required degrees on the two sides and unit capacities on the listed edges. Connect the source to the first color and the second color to the sink with the demanded capacities. The total on each side is $b$. Augmenting along residual paths gives an integral solution after at most $b$ augmentations if feasible, since if no path remains the reachable set gives a saturating cut.

Try $b=1,\ldots,h$. At the first feasible size fix the edges in a deterministic order depending just on $I,b$, successively excluding an edge if feasibility remains and including it otherwise, subtracting its two demands. The first feasible size and all decisions are class invariants. The work is polynomial in the input by the access hypothesis.

## 3. A gap in integer multiplicities

For a fixed language in $\mathsf{NP}$ with a polynomial-time verifier, build a polynomial-size Boolean formula in conjunctive normal form $F_n(X,Y)$ for each input length $n\ge1$, so that

$$
x\text{ is accepted}\quad\Longleftrightarrow\quad \exists Y\ F_n(x,Y).
$$

All clauses can be taken nonempty and of bounded size. One description uses a polynomial clock, Boolean variables for the tape symbols, head positions and states at each step, and gates checking successive configurations, initialization and acceptance. Each bounded fan-in gate is enforced by a clause excluding each forbidden truth-table row. The witness bits are free. This is a uniform polynomial-time construction. We take a single complete language, for example acceptance of a nondeterministic machine within a unary time bound, complete by inserting the fixed machine description and its polynomial clock. The oracle modification is in §5.

Fix also $d\ge1$ and put

$$
L=d\lceil\log_2(n+2)\rceil,\qquad D=2^L .
$$

We construct equations with nonnegative integer variables of capacity $D$, except one variable of capacity one. Each equation says that the sum of its listed variables equals the common positive integer $\lambda$. The equations depend on $n,d$ only. Later the observed vector will specify $x$.

* For each Boolean variable $v$ introduce $v_0+v_1=\lambda$. The demand attached to input $x$ is $X_{i,x_i}=\lambda$ for each input bit.
* Use $a+z_0=\lambda$ with $a$ of capacity one. For $1\le j\le L$ impose

$$
z_j+b_j=\lambda,\qquad z'_j+b_j=\lambda,\qquad
z_j+z'_j+b_{j-1}=\lambda ,
\qquad b_0=a .
$$

Subtracting the equations gives $z_j=z'_j$ and $z_{j-1}=2z_j$. Thus $z_0=D z_L$. Either $\lambda=1$ with $z_0=0$, or $\lambda\ge D$.
* For each clause $C$ introduce a selector $t_e$ for every literal occurrence $e$ and put

$$
z_0+\sum_{e\in C} t_e=\lambda,\qquad
v_{\mathrm{false}(e)}+t_e+s_e=\lambda\quad(e\in C),
$$

where the indicated bit of the variable $v$ makes that literal false.

At $\lambda=1$ this is exactly Boolean satisfiability with input $x$. Each clause chooses one true literal. At $\lambda=D$ there is an unconditional solution. Take $z_j=D/2^j$, the corresponding primed and complementary values, $a=0$, and take the Boolean pairs concentrated at one bit each with the prescribed input. Set every selector to zero and fill the slacks. This solution can be written without knowing whether the input is accepted.

## 4. Exactly three positive entries

Here is the conversion to three colors. Let $N$ be the number of variable occurrences in the sum equations, counting each use separately. Cyclically order the occurrences of each variable. Give each occurrence $o$ a separate row $B_o$ of color two and $C_o$ of color three. For an equation with $r$ occurrences introduce a main row and $r-1$ auxiliary rows, all of color one.

For every occurrence $o$ in that equation provide the following columns, using cyclic predecessor and successor within the occurrences of its variable.

* A column on its main row, $B_o$ and $C_{\mathrm{prev}(o)}$, repeated up to the capacity of its variable.
* For each of the $r-1$ auxiliary rows, a column on that row, $B_o$ and $C_o$, with $D$ copies.

All nonzero entries are positive. For the special equation $X_{i,0}+X_{i,1}=\lambda$ split the main row into two, each receiving just the corresponding occurrence. Give the row of bit $x_i$ target one and the other zero. Give all unsplit and auxiliary rows and all $B,C$ rows target one. Call this zero-one vector $b(x)$. Its sum on each color is $N$.

For a set of columns with sum $\lambda b(x)$, let $u_o$ count selected main copies and $w_o$ count all selected auxiliary copies at $o$. The two link rows give

$$
u_o+w_o=\lambda,\qquad w_o+u_{\mathrm{next}(o)}=\lambda .
$$

So $u_o$ is a single value for each variable, satisfying the sum equations, capacities and input demands.

Conversely for either $\lambda=1$ or $\lambda=D$ every solution lifts. Take the required main copies. Within each equation distribute the deficits $\lambda-u_o$ over the $r-1$ auxiliary rows so that each receives $\lambda$. The total deficit is $(r-1)\lambda$, and each deficit is at most $\lambda\le D$. Simply fill successive rows to capacity from successive deficits. These choices meet both link rows and respect the copy bounds. This also works when a variable occurs just once.

The observed vector in this block is to be $b(x)/N$. Any equivalent nonempty set has cardinality $N\lambda$ with an integer $\lambda\ge1$, since a row of target one must have integer multiplicity. In particular the unconditional solution gives an explicit set of $ND$ fields. The minimum is **exactly** $N$ for accepted inputs and **exactly** $ND$ for rejected inputs.

## 5. An oracle without a change of fields

Now use the bounded-time universal nondeterministic acceptance language relative to $A$, with the oracle query itself as a machine operation. A polynomial bound for the universal simulation is fixed independently of $A$. The formula construction has a polynomial list of query slots, each with a polynomial number of bits and one answer bit. For example introduce a slot at every step, constrain its bits to encode the query tape at a query step, and constrain the next configuration to use the answer then. Nonquery steps have a dummy query. For a common width $q_0\ge1$ encode a query string $q$ as $q10^{q_0-1-|q|}$, choosing width to fit the tape. Reserve the all-zero word for a dummy with answer zero. The coding, dummy tests and transition checks use ordinary Boolean gates. The only missing conditions are that each answer really agrees with the oracle on its slot. Use distinct variables for all slot bits and answers, separate from the input bits.

Apply §§3–4, with one modification for every slot. For each of its $q_0+1$ bits including the answer, split the main row of the Boolean pair into two as before, but give **both** split rows target zero. We supply their missing negative entries by a path.

Use the full binary prefix tree of depth $q_0$ for the slot. Add a terminal vertex after the leaves, with one possible final edge for each answer at a nondummy leaf and just the zero edge at the dummy leaf. Color vertices alternately two and three by depth, with the terminal at depth $q_0+1$. Use separate new rows for these vertices. The root and terminal have target one, other new vertices target zero. For each directed edge provide $D$ copies of a column with three entries.

* At the parent put $+1$ if the parent is the root and $-1$ otherwise.
* At the child put $+1$.
* At the split row of this step's chosen bit put $-1$.

Pair the two answer options copy by copy at each nondummy leaf. Keep just the one corresponding to $A(q)$. No other permission depends on the oracle. All rows, including the terminal, have finite support since the tree for each slot is finite.

Denote the modified target by $b_A(x)$, whose entries in fact do not depend on $A$. If the column sum is $\lambda b_A(x)$, the new rows enforce a nonnegative integral flow of value $\lambda$ down the tree and through the terminal. At each step the two split rows match the chosen bit counts to the original Boolean pair. In particular the original pair sums to $\lambda$, so the proof of §4 still applies. At $\lambda=1$ one path is selected and gives exactly an honest answer. Conversely an honest accepting tableau gives all paths and therefore a lift. At $\lambda=D$ choose all dummy words with zero answers and send $D$ copies along each dummy path. This works regardless of the tableau clauses because their selectors are all zero. The same gap in feasible multiplicities persists.

Specifically, let $N'$ be $N$ plus the sum over slots of $q_0+1$. The old columns number $N\lambda$ by the old color-two rows, and the paths add $(N'-N)\lambda$. The normalized target is $b_A(x)/N'$. An equivalent set necessarily has size $N'\lambda$ for integral $\lambda$, again by any old link row. Hence the two exact minima are $N'$ and $N'D$.

## 6. Names, finiteness and the size of a class

Take the disjoint union of blocks $(n,d)$ with

$$
n,d\ge1,\qquad 4d\le g(n).
$$

Rows belong to a single block. Use unary $n,d$ in names and row identifiers. Use local equation and occurrence numbers, tree prefixes where applicable, and binary copy ranks of fixed width $L+1$, with ordinary self-delimiting encodings. Sort names first by length then lexicographically. The tables of §4 up to multiplicities are polynomial in $n+d$. The trees need only a slot number, a prefix and a bit to name an edge. Consequently labels and row identifiers have length polynomial in $n+d$, with exponent independent of $d$. For any tuple of rows the old column types are found by scanning the polynomial table. In a path column the parent prefix and the bit row specify the edge, including on the final step. One membership query suffices there. For each matching type enumerate up to the requested number of ranks and merge the resulting lists. These rules verify the access requirements even for inconsistent tuples by first checking syntax and block agreement. One may index the rows by positive integers using their binary codes with a leading one, giving unused numbers zero equations.

All blocks are finite, even though many of them are much larger than any single field name. Every nonempty set in a block has a nonzero column sum in that block. In the signed system any old column contributes positively to an old color-two row untouched by paths. With paths alone, take a selected edge at the earliest selected step of one slot. Its parent has nonzero sum since no selected edge enters there. Thus equivalent sets meet exactly the same blocks and their classes are finite.

For (3), a set of bit length $m$ meets only blocks with $n,d\le m$. In any one such block containing an old column, take an old color-two row it touches. That row has at most $D$ times a polynomial in $n+d$ available columns. If the block has only paths use the earliest parent just considered, with at most $4D$ incident copies. In either case the absolute entry of the observed vector is at least $1/h$. Consequently an equivalent set has cardinality at most

$$
h\,\mathrm{poly}(m)D
\le h\,\mathrm{poly}(m)(m+2)^{g(m+2)/2},
$$

using $D\le(n+2)^{2d}$ for that block. All its names have polynomial length in $m$ since the active blocks agree. Now $h\le m$ and $g$ tends to infinity, giving (3).

## 7. From an arbitrary representative to a witness

Write $P$ for $N$ or $N'$ as appropriate. For fixed $d$ and input $x$ of length $n$ with $4d\le g(n)$, the unconditional set of $PD$ fields can be written in polynomial time in $n$. This uses only the direct filling rules, since $D$ is polynomial for fixed $d$. On accepted inputs a set in the very same class has $P$ fields with total bit length at most $(n+d+2)^c$ for an absolute constant $c$ of the construction. Crucially this exponent does not depend on $d$.

Suppose a polynomial-time canonical form exists. Its output length on an input of length $m$ is bounded by $C(m+1)^k$ for fixed $C,k$. Choose a **fixed** $d>ck+1$. For all sufficiently large $n$ this block exists and the output on a short accepting set has length less than $D$. By canonicity the output on the unconditional set is identical. In the rejecting case every output must contain at least $PD$ names. Thus testing for fewer than $PD$ names decides the complete language. In the accepting case the returned set even supplies an accepting assignment by §§3–5. The finitely many short inputs excluded by the choice of $d$ can be handled by exhaustive witness search. This argument also works relative to $A$.

For assertion 4 choose $d$ instead large enough that $D^\epsilon>P^{1-\epsilon}$ eventually, possible by the same uniform polynomial bound on $P$. Then on an accepted input the returned set has at most

$$
(PD)^{1-\epsilon}P < PD
$$

members. This suffices for the identical decision test, without canonicity.

Conversely, suppose $\mathsf P=\mathsf{NP}$, with relativization throughout if applicable. In the class of a given set of size $h$ search for the minimum cardinality up to $h$, then the minimum encoding length at that cardinality, then the first encoding of that length. All relevant lengths at cardinality at most $h$ are polynomial in the input length by the active-block argument of §6. With size and length written in unary, existence at a prescribed size, length and prefix is a nondeterministic polynomial-time predicate by (2). Deterministic prefix queries therefore suffice. The outcome depends only on the class and is of minimum cardinality. This proves both theorems.

## 8. Distinct individual responses and local uniqueness

In Theorem 2 one may in addition prescribe any constant $r\ge1$ and require that **every set of at most $r$ fields be alone in its class**. More generally distinct equivalent sets must differ in more than $r$ names. In particular one can dispense entirely with parallel columns, keeping just three signed entries per column.

To see this, replace each column $(a,b,c)$, writing the entries as signed unit vectors in their color spaces, by three columns

$$
(a,u,v),\qquad (w,b,-v),\qquad (-w,-u,c),
$$

where $w,u,v$ are fresh private unit rows in colors one, two and three. Repeat for a fixed number $l$ of levels with $J=3^l>r$. The $J$ descendants sum to the original column on the old rows and to zero on all private rows. For an oracle pair apply its permission separately at corresponding descendants. All descendants of an original column are therefore available together or absent together.

The kernel on the private rows of one descendant group consists exactly of constant vectors on that group. Indeed the last split forces three equal coefficients, reducing to the preceding split by summation of the three columns. Moreover each private row retains just two opposite nonzero entries, since an inherited entry passes to only one child. Thus if any private observation is nonzero its absolute value is $1/h$. Equivalent sets then have the same size, and taking differences shows they coincide on every partially selected group. Any discrepancies exchange whole groups. If all private observations vanish both sets consist of whole groups. This proves the separation and singleton assertions.

On sets made of whole groups the observable is exactly the old one divided by $J$, with zero private entries. Every equivalent set must also consist of whole groups. Thus the two exact minima are multiplied by $J$, and the arguments of §7 apply with $JP$ in place of $P$. The name of each new row records the parent and split, so a tuple containing a last-level private row has at most two candidates to check, and every column contains such rows. Include the old name verbatim and the split choices in each new name. The bound (3) persists. For whole groups use the cardinality estimate of §6 before multiplying by $J$, and for partial groups the size is already fixed. In either case no new blocks can enter, since a partial group is visible on private rows and a nonempty collection of whole groups in a block is visible on old rows.

## 9. Consequences for canonical forms

A complete invariant assigns equal strings exactly on equivalent inputs. Add malformed and forbidden inputs as singleton classes using a separate tag in the invariant. The preceding theorems show that for every $g$ as above and every decision oracle $A$, the following are equivalent.

* $\mathsf P^A=\mathsf{NP}^A$.
* Every relation with a polynomial-time complete invariant relative to $A$ and the eventual length bound (3) has a polynomial-time canonical form relative to $A$.
* The single three-color relation of Theorem 2 for $g,A$ has such a form.

For the first implication one can even drop the length bound. The shortest member is no longer than the input, and testing a prescribed length and prefix is in $\mathsf{NP}^A$. The reverse implication is §7. For comparison, [Fortnow and Grochow, Theorem 5.5(2)](https://arxiv.org/abs/0907.4775) give an oracle separating $\mathsf P$ and $\mathsf{NP}$ relative to which every **polynomially bounded** relation with a polynomial-time complete invariant has a polynomial-time canonical form. Thus no fixed polynomial in (3) can give our all-oracle equivalence. The arbitrary unbounded exponent matters.

There are exact randomized versions for the same single relation. A zero-error algorithm for a fixed canonical form in expected polynomial time on each input exists exactly when $\mathsf{NP}^A=\mathsf{ZPP}^A$. Indeed expected time still bounds the length of its fixed output, so the first argument of §7 gives a zero-error decision procedure. Conversely use zero-error prefix tests with polynomial expected total time. A worst-case polynomial-time randomized algorithm computing a fixed canonical form with probability at least $2/3$ on each input exists exactly when $\mathsf{NP}^A=\mathsf{RP}^A$. The correct answer on a short accepting set still fits the polynomial clock. On the unconditional set accept only after checking equivalence and that the output has fewer than $PD$ fields. This gives one-sided error. In reverse, amplify the one-sided prefix tests so the sum of their conditional error bounds over a polynomial number of adaptive queries is below $1/3$. The standard inclusions of both randomized classes in $\mathsf{NP}^A$ follow by guessing successful random bits, truncating at twice the expected bound in the zero-error case.

The complexity assertions concern finite names of excitations in a fixed analytic family. They establish no separation of complexity classes and require no time bound for preparing the fields or measuring their late-time traces.
