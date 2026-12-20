# Exact resource comparison on two affine families of spheres

## One decision problem and one total recovery problem

Can a resource diagram describe the full order of computational reductions, even if the instances all live on the same space? We give a realization on a single smooth open five-manifold. One family records power in the **set of attainable degrees**. A second family records exactly the same power in a **unique spherical cohomology class**, while the answer to every degree test in that family is always yes.

Let $E_s$ be the set enumerated by program $s$, with $s$ ranging over all natural numbers. Think of its members as enabled operations. Repetitions and different descriptions of identical sets are allowed. Identify sets of integers and integer sequences with oracles using the usual computable codings. For a sequence we allow queries for a coordinate value, equivalently membership in its graph under Turing reductions.

**Theorem 1.** There are a simply connected one-ended smooth open five-manifold $U$ with $H_3(U;\mathbb Z)=\mathbb Q$, a computable exhaustion by finite homotopy models with a computably indexed free second homology basis, and two affine families of primitive sphere classes
$$
             A_s=P+sQ,\qquad B_s=P'+sQ'
$$
represented in a single compact stage, with the following properties.

* Let $D_s$ be the set of degrees on $A_s$ of maps $U\to S^2$. The sets are uniformly computably enumerable. Every one has density one, realizes every residue at every modulus, and misses both units.
* Exactly one spherical integral cohomology class $b_s$ evaluates to one on $B_s$. We ask for its entire sequence of evaluations on the basis. The attainable degrees on $B_s$ are all integers. The assertion of uniqueness is about cohomology classes, not maps.
* Uniformly in $s$, the characteristic function of $D_s$ and the sequence $b_s$ compute each other. For all $s,t$,
$$
 E_s\subseteq E_t
 \quad\Longleftrightarrow\quad D_s\le_m D_t
 \quad\Longleftrightarrow\quad D_s\le_T D_t
 \quad\Longleftrightarrow\quad b_s\le_T b_t.                     \tag{1}
$$
Here $\le_m$ means computable many-one reduction, and $\le_T$ permits arbitrary adaptive oracle computations. The forward direction uses a single partial computable translator total on every promised pair and every query. It requires no certificate that the inclusion holds.
* Every compact subset containing the sphere permits every degree, in either family. The comparisons in (1) cannot be recovered from such local attainable-degree tests.

In particular every uniformly computably enumerable preorder, modulo mutual comparability, embeds in this order by taking indices for principal lower sets. No noncomputable information streams are additional inputs to the geometric decision problem.

## 1. Independent enumerable columns

We recall the finite-injury argument explicitly. There are uniformly enumerable sets $W_i$ such that
$$
                   W_i\not\le_T\bigoplus_{j\ne i}W_j
                   \quad\text{for every }i .
$$
The join is the set of tagged pairs in the indicated columns, with column $i$ empty. Order requirements by a computable listing of pairs $(i,e)$, each charged with making oracle machine $e$ fail to compute the characteristic function of $W_i$ from that join.

At stage $s$ visit the first $s$ requirements in priority order. A requirement with no witness takes a globally fresh integer $x$ for its own column, with tagged address larger than every higher restraint. Never reuse abandoned witnesses. A waiting requirement tests for convergence on $x$ within $s$ steps using the current other columns. Upon convergence, if the output is zero enumerate $x$ into $W_i$, and otherwise leave it out forever. Restrain the other columns through the largest queried address, declare the requirement satisfied, and cancel all lower priority strategies and restraints. The new enumeration respects higher restraints, since any intervening higher action would already have canceled the witness. Changes to its own column do not affect its test oracle.

After the last higher action a requirement can act at most once. If it waits forever and a true computation converged, its finitely many queried bits would stabilize, so the test would eventually detect convergence. If it acts, the preserved computation disagrees with the final answer. Induction on priority proves the assertion. This is the classical Friedberg–Muchnik method, included to specify the simultaneous independence needed here.

## 2. Preventing the description of the stock from adding power

A direct tagged union of columns selected by $E_s$ could reveal $E_s$ itself. An arbitrary enumerable set might already compute a missing column. Instead use *first entry times*. With a fixed computable bijective coding $j=\langle i,n,h\rangle$ put
$$
 j\in L_s\quad\Longleftrightarrow\quad
 i\text{ first enters }E_s\text{ at stage }h
 \quad\text{and}\quad n\in W_i.                                \tag{2}
$$
The first condition is a finite test. These languages are uniformly enumerable. For any fixed enabled $i$, its first stage gives a copy of $W_i$ in $L_s$. If $i$ is missing from $E_t$, then $L_t$ is computable using the join of all columns except $i$. Test the stage field first, and on a valid field ask the indicated column. This proves order reflection even against Turing reductions.

For inclusion, reject an invalid source stage and otherwise search for the first target stage of the same $i$. Replace the stage and keep $i,n$ unchanged. The search halts on every valid source tag under inclusion. A rejection can use a fixed false output by reserving a separate negative symbol. These maps compose literally on valid tags. With a negative symbol fixed by every translation they also compose on invalid tags after the common normalization sending invalid tags to that symbol. This is a computable construction with a promise, not a decision procedure for inclusion.

## 3. One geometric realization

We use the proved constructions in the accompanying chapters [Open five-manifolds](OpenFiveManifolds.md), [Analytic spectra](AnalyticSpectra.md) and [Unique fibres](UniqueFibres.md). The common realization takes a computable countable list of integral homogeneous quadratics, each of finite support, and makes its integral solutions exactly the evaluations of spherical classes on a free homology basis. The classes are determined by these evaluations by simple connectivity and universal coefficients. The compact stages are wedges up to homotopy and the basis generators persist under inclusion. This uses no Diophantine definition over the rationals.

For the first block, use the two-coordinate homogeneous system of the analytic spectrum construction with projection
$$
 (C\times\{0\})\ \cup\
 \bigcup_{j\in L_i,\ i\ge0}\mathbb Z\,p_j(1-3i,3),
 \qquad C=\{0\}\cup\{n:|n|\text{ is composite}\}.
$$
Here $p_j$ is the prime of index $j$, starting at two. This input is enumerable and closed under integral scaling. Use just the system for this projection. As in [Prime degrees](PrimeDegrees.md), take the two basis marks $P,Q$ for the coordinates. The degree on $A_s$ contributed by a line is $kp_j(1+3(s-i))$. An absolute prime requires $k=\pm1$ and $1+3(s-i)=\pm1$, hence $i=s$ by reduction modulo three. Thus
$$
                    D_s=C\cup\{\pm p_j:j\in L_s\}.
$$
Every residue modulo $m>0$ contains a composite $a(1+m)$ for some representative $a>1$, and the primes have density zero. To translate arbitrary degree queries send members of $C$ to zero, units or invalid tags to one, and valid prime queries to the corresponding positive target prime by §2. The canonical outputs zero and one are fixed by this translation.

For the second block consider the single sequence
$$
 v_s(j)=
 \begin{cases}
  h+1&\text{if }j\text{ first enters }L_s\text{ at stage }h,\\
  0&\text{if it never enters}.
 \end{cases}
$$
Its singleton is uniformly effectively closed in integer sequence space. Forbid negative coordinates. A proposed positive value is checked by a finite simulation, and a proposed zero is excluded as soon as an entry occurs. Each violation can be listed by forbidden prefixes. The sequence computes $L_s$ by positivity. Conversely a membership oracle allows the search for a first stage exactly when that search will terminate.

Use the construction in Unique fibres with the forbidden-prefix enumerations for these singletons indexed directly by $s$. Its mark is $(1+3s)e_h-3e_a$ with the homogeneous equation $hl=a^2$, where $h,a,l$ now denote new coordinate variables. Degree one forces $h=1,a=s$. The remaining coordinates consist of $v_s$ and its unique computably recoverable auxiliary coordinates. The construction uses deterministic binary remainders and a chain impossible over the integers on a forbidden prefix. It is essential to use unique certificates here. A second independently variable solution block would also destroy uniqueness.

Combine both systems, adding $xy=0$ for every variable $x$ in the first and $y$ in the second. This is still a computable countable list. Both systems have the all-zero solution by homogeneity. Since the integers have no zero divisors, a nonzero coordinate in either system forces the entire other system to be zero. Thus the first projection is unchanged and the second degree-one class is still unique. Put the finitely many mark coordinates into the initial stage. The primitive marks have embedded representatives by tubes joining signed parallel cores. On any later stage arbitrary degrees on the original basis are possible, hence every prescribed degree on any one mark is possible. Restriction proves the compact assertion. Postcomposition of the global degree-one map on $B_s$ gives every degree there. This proves Theorem 1. $\square$

## 4. Phase diagrams, substitution and feedback

**Theorem 2.** Let $F(x)$ be a uniformly enumerable family of sets of capabilities, indexed by finite resource inventories $x\in\mathbb N^d$. Assume $x\le y$ implies $F(x)\subseteq F(y)$. On the same two affine families choose a computable index $s_F(x)$ enumerating $F(x)$. No oracle for membership in $F(x)$ is needed.

For another such family $K$ and any computable stock conversion $u$, the following are equivalent.

1. $F(x)\subseteq K(u(x))$ for all $x$.
2. There is one computable query translation, taking $x$ as a public argument, reducing membership at $A_{s_F(x)}$ to a single degree query at $A_{s_K(u(x))}$.
3. For every $x$ separately there exists an arbitrary Turing reduction for these two decision problems.
4. For every $x$ separately the unique sequence at $B_{s_F(x)}$ is computable from the unique sequence at $B_{s_K(u(x))}$.

In (4) one uniform procedure then suffices too. This is immediate from (1) of Theorem 1, including the stage search. In particular arbitrary nested enumerable resource thresholds are allowed. One represents the successive thresholds by separate labels. The grades in this assertion are ordered by inclusion of information, without identifying them with particular running-time classes.

There is a useful preservation statement for countably many parallel problems. If $s_j$ is computable and $s$ enumerates $\bigcup_j E_{s_j}$, then
$$
                   D_s\equiv_m\bigoplus_j D_{s_j},
        \qquad b_s\equiv_T\bigoplus_j b_{s_j}.
$$
The direction into the union uses uniform inclusion. Conversely, given a valid tag for the union, dovetail the component enumerations until one exhibits the requested capability. Use its index and first stage in the target query. The two constant answers can be asked of component zero. The sequence statement follows by uniformity. This is equivalence with a tagged join. It is not an assertion of a least upper bound for arbitrary countable families in the Turing degrees.

More generally consider finitely many ports with enumerable rules. Each rule emits a capability at a stock from finitely many premises at specified ports, capabilities and stocks. Allow enumerable side conditions on the stocks, including splitting the stock among children, sharing it, and installing additional coordinates. Enforce upward closure by a rule passing a capability to larger stocks. Interpret recursion by the least solution.

The resulting diagram is uniformly enumerable. Enumerate finite derivation trees together with finite witnesses for all rule and side-condition enumerations. Every such tree belongs to any solution by induction. Conversely the set of all conclusions so obtained is a solution since a rule has only finitely many premises. Thus one can first compose the rules, including feedback, and then realize the exact comparison theorem without deciding stabilization. Replacing one subdiagram by a pointwise larger one in any positive rule context preserves all old finite derivations and hence induces uniform reductions. Conversely comparison in every such context forces inclusion by the identity context. Parallel composition has the stronger direct join interpretation just proved. Conjunction of premises is implemented at the level of rules, with no claim about meets of Turing degrees.

**Minimal inventories.** For a fixed capability the enabling set is upward closed, so has a finite minimal basis by Dickson's lemma. These bases need not be computable from arbitrary enumerations. A rule emitting a capability at zero stock only when a given program halts already prevents uniform recovery. For a pair of diagrams and a common reserve $z$, the exact condition for simulating $F(x)$ by $K(x+z)$ is
$$
 \forall i\ \forall a\in\min\{x:i\in F(x)\}\quad
 \exists b\in\min\{x:i\in K(x)\}\quad b\le a+z.
$$
Necessity tests the minimal stocks. Sufficiency uses monotonicity. Reserves add under serial composition. This is a statement about actual oracle reductions on the two families of spheres, since all four tests above agree.

**Complexity of the compiler question.** On these indexed families, existence of a reduction in (1) of Theorem 1 is $\Pi^0_2$-complete. Inclusion says every observed enumeration event on the left eventually has a matching event on the right. Conversely for any computable predicate $R(n,i,h)$ compare the full set of natural numbers with the set of $i$ for which some $h$ satisfies $R(n,i,h)$. Thus inclusion tests exactly $\forall i\exists h\,R(n,i,h)$. The same bound holds for pointwise comparison in Theorem 2 with identity conversion, since another universal quantifier over stocks merges with the first block and constant families suffice for hardness.

A single uniform positive compiler therefore coexists with a noncomputable test of whether that compiler contract can be met. This is a distinction between executing a promised translation and recognizing its domain of validity.

