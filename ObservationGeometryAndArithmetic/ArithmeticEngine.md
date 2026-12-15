# Exact costs of revising Boolean answers in integral dynamics

## Result

There is one smooth affine correspondence over the integers, given by equations of degree at most two, with a binary observation and a hidden binary answer on each integral step. Vary just the initial integer. In the resulting family

* every infinite binary stream occurs, and determines its required answer uniquely;
* the finite-ring point functors of the entire history towers agree naturally, with observations and answers marked;
* at every finite horizon the integral history trees are computably isomorphic, preserving all observation and answer bits and all truncations.

Nevertheless the minimum ordinal budget for revising an answer takes **every recursive ordinal**. The existence of any convergent observer, even without an effectiveness requirement, is $\Pi^1_1$-complete. All positive instances have computable predictors. The set of streams requiring answer 1 is always an effective countable union of closed sets.

There is an exact composition rule. Given any finite Boolean gate, the sharp universal bound on revisions needed to compute its output from independent tasks depends just on their starting answers and revision budgets. The same arithmetic family attains the bound simultaneously for every gate at recursive ordinal budgets. In particular computing a single parity bit can cost the full natural sum required to recover all component answers. We give the formula for every gate, including a criterion when some inputs admit no convergent observer at all.

These are informal mathematical proofs. The revision cost extends the finite decision tree model. It counts changes of a provisional answer, with unrestricted finite observation between changes. It does not price the time taken before a change. The precise relation to finite decision trees is given below.

## 1. Observations and the cost formula

Worlds have binary observations indexed by the natural numbers, and one required bit. We consider tasks for which every binary stream is possible and its bit is uniquely determined. For several tasks take all combinations of worlds. An observer starts with a provisional answer and at each round may inspect finitely many stream positions, adaptively, before announcing its next guess. It must eventually give the correct answer permanently on every input. A counter starts at an ordinal, never increases and strictly decreases whenever the guess changes. Unless specified, observers and counter assignments need not be effective. They depend only on the transcript and round, never on unobserved data.

Any convergent observer admits some countable starting counter. Consider the tree of feasible finite transcripts ending in a change, ordered by successive changes, with a root for the initial state. An infinite chain would fix consistent bits on a subset of the positions. Extend them arbitrarily to full streams. Determinism reproduces the chain, contradicting convergence. Thus the countable tree has ordinal ranks, which give counters by retaining the last rank until another change. This argument uses the full input space.

Let $F$ map $k$ bits into a finite answer set. For current guess vector $p$ and ordinal vector $\alpha$, write $p^i$ for flipping bit $i$ and $\alpha[i\gets\beta]$ for replacing coordinate $i$. Define
$$
 V_F(p,\alpha)=
 \sup_{i,\,\beta<\alpha_i}
 \left(V_F(p^i,\alpha[i\gets\beta])+[F(p^i)\ne F(p)]\right).
 \tag{1}
$$
Here the supremum of the empty set is zero and the increment is on the **right**. Recursion is legitimate because an infinite sequence of such moves would decrease one coordinate infinitely often. For fixed $p$ the result is nondecreasing in each budget. To see this, compare two componentwise ordered vectors by induction on the larger one. Each move for the smaller can be copied for the larger with the same new coordinate, leaving ordered successors below the old larger vector.

**Sharp composition theorem.** Suppose the component predictors start at $p_i$ with budgets $\alpha_i$. A joint predictor starting at $F(p)$ needs at most $V_F(p,\alpha)$. For any countable budgets there are tasks attaining this bound for all $F$, even against joint predictors with arbitrary starting answers, adaptive schedules and arbitrary finite lookahead. For recursive budgets the tasks can come from the fixed arithmetic correspondence below.

*Upper bound.* Run the component predictors fairly, updating one at a time. Output $F$ of their current guesses and use (1) on their current counters. Monotonicity handles counter decreases without flips. Equation (1) handles each flip, including those invisible at the output. Fairness and convergence of finitely many components ensure correctness.

## 2. Extremal tasks and the lower bound

Let $T$ be a prefix-closed tree of finite strings of natural numbers containing the empty string. Start at its root with a bit $p$. Parse a binary stream in successive blocks
$$
 0^j1\,0^i1,\qquad j,i\ge0.
$$
The delay $j$ is arbitrary. A completed block attempts child $i$. If this child exists, move to it and flip the bit. A missing child freezes the current bit forever. An incomplete final block causes no move. When infinitely many moves succeed the required answer is 0. Otherwise the required answer is the last bit. Denote this task by $H(T,p)$.

For a well-founded tree write $h(s)=\sup_{t\text{ child of }s}(h(t)+1)$. Guessing the current bit and keeping this counter succeeds. For a product of such tasks we now prove the matching lower bound against arbitrary predictors.

**Delay argument.** At a tuple of block boundaries let $s$ be the tuple of reached nodes, $u$ their current bits and $h$ their ranks. Suppose the past has fixed the streams through these boundaries, with at most finitely many extra positions queried beyond each boundary, all answered zero. Any correct predictor which now gives $F(u)$ must have remaining counter at least $V_F(u,h)$.

Prove this simultaneously for all such histories by well-founded induction on the node tuple. Choose a component and any child. Realize this move with a delay long enough to start the first 1 beyond every extra query. Complete all streams with zeros. On this input the predictor must eventually be giving the new correct answer. Stop then. Every query beyond the new boundaries again has answer zero. If the answer differs, the counter has strictly decreased at least once. By induction the old counter is at least the new value of (1) plus this possible unit increment. For each $\beta<h_i$ some actual child has rank at least $\beta$. Monotonicity therefore supplies every term of the supremum in (1), even for a tree missing many possible child ranks. For the initial state, first wait on the all-zero streams until the answer is $F(p)$. This proves the lower bound for any initial guess.

A well-order of type $\alpha$ gives a tree of rank $\alpha$ by taking all finite strictly decreasing strings, including the empty string. For recursive ordinals a recursive presentation suffices. Even primitive recursive tree tests suffice. To see this, attach to each entry the exact halting times certifying membership in the recursive domain and, after the first entry, the comparison with the preceding one. Check by bounded simulation. Each genuine string has exactly one lift and prefix relations are preserved.

**Two calculations.** For parity, every single flip changes the answer, just as for the identity map returning the whole vector. Formula (1) gives the Hessenberg natural sum of the budgets. Indeed, in common Cantor normal form add the coefficients at each exponent. Decreasing any coordinate strictly decreases this sum. Given an ordinal smaller than the sum, at the largest differing exponent choose a coordinate contributing there. Reduce its coefficient by one and replace its lower terms by the lower tail of the proposed smaller ordinal. The resulting sum is at least that smaller ordinal. This gives the recursion, including at limit exponents.


For conjunction with budgets $\omega,\omega$, initial $(0,0)$ costs only $\omega$. Until both bits have moved there is no visible change, and afterwards both budgets are finite. A counter may stay at $\omega$ until both have moved and then use their finite sum. Arbitrarily many visible flips are possible by first setting one bit to 1 and then moving the other. With at least one initial 1, the price becomes $\omega\cdot2$. Hold one 1 fixed while flipping the other bit any prescribed positive number $m$ of times ending at 1, choosing the finite budget $m-1$ after the first flip. All $m$ changes are visible and the untouched bit can still cost $\omega$. Thus (1) is at least $\omega+m$ for unbounded $m$, and the parity bound suffices.

**Ill-founded factors.** An ill-founded $T$ defeats every convergent predictor. Fix an infinite branch. At each node continue tentatively with zeros until the predictor gives the bit for stopping there. Extend down the fixed branch with a delay clearing all queries, allowing at least one further round between stops. The resulting single stream forces infinitely many changes.

For a product, freeze the coordinates whose roots have no children at their starting bits. A convergent predictor exists exactly when the resulting gate ignores every ill-founded coordinate. Indeed each other unfrozen input bit can be fixed at either value by stopping at depth zero or one. If a designated ill-founded bit matters for some setting, those fixed streams reduce prediction to the impossible single-coordinate problem. If none matters, discard them and apply (1) to the rest. A predictor on the full product cannot improve this remaining bound since the discarded streams can be fixed. This also settles arbitrary finite output alphabets.

## 3. One arithmetic system for these tasks

The following realization uses the unit equations of *Arithmetic spectra, tensor witnesses and integral solvability* and the finite-horizon matching argument of *Finite observations and infinite integral trajectories*. We include the constructions. The additional requirements are preservation of both kinds of marks at every finite horizon, total stream support and a unique bit on each infinite observation fibre.

Take a uniform listing of primitive recursive tree tests, imposing prefix closure by checking every prefix and always admitting the root. An initial integer encodes the tree index and $p$. There is **one** computably enumerable relation on integer quadruples $(u,v,x,b)$ giving a transition from state $u$ to state $v$ with visible bit $x$ and answer bit $b$. The root states use a reserved computable set of codes. Other states use disjoint codes. A transition from a root chooses $b$, and subsequent transitions retain it.

Here are the ordinary, or live, transitions. They implement a nondeterministic verifier of the statement that $H(T,p)$ on the incoming bits is $b$. With the first bit choose one of these modes.

1. Guess a finite number $k$ of successes and a finite time $m$ by which they have all occurred. Require $p$ flipped $k$ times to equal $b$. Check that there are exactly $k$ successes by time $m$ and never more thereafter.
2. Require $b=0$. Guess a finite deadline for the first success, then a new strictly later deadline for the next success whenever the previous one occurs. Reject at a missed deadline.

Use positive times starting at 1, with the first deadline checked even on the initial transition. At each step record the finite data and stream prefix needed for the test. A failed check gives no live step. The bits on an infinite live run therefore satisfy the contract. Conversely every stream has a live run with the correct bit, by choosing the actual finite count and an adequate time, or the actual successive success times. In particular answer 1 is a countable union of closed conditions from mode 1, effectively so.

Add countdown states $(b,j)$ for all $j\ge0$. From the root or any live state allow any next visible bit and any countdown value, respecting the answer convention. From a countdown allow either visible bit and any strictly smaller countdown with the same answer. These steps give no extra infinite runs. Every finite word and either answer occur at every positive horizon.

### Algebraic implementation

By the Davis–Putnam–Robinson–Matiyasevich theorem there is a fixed integer polynomial $G(u,v,x,b,z)$ whose zeros in auxiliary integers $z$ express this relation. Use sums of four squares for any nonnegative variables and a sum of squares to combine equations. Define
$$
 c=6G,\qquad d=2y+c,\qquad
 a,y,a+d\text{ units},\qquad A(a-c)+Bd=1.
$$
Use inverse variables for units. Every integral point has $|c|\le4$ because the units are signs. Thus $G=0$. Every zero lifts by $a=1$, $y=-1$, $B$ arbitrary, $A=1+2B$. Each allowed marked transition has countably infinitely many certified lifts. Arithmetic gates with unique outputs reduce all equation degrees to two over every ring.

Over $(u,v,x,b,z,a,y)$ the last equation is an affine-line bundle where $a-c,d$ generate the unit ideal and the three units are imposed. On each of the two principal opens solve for one coefficient. Over every geometric $(u,v,x,b)$ the open is dense in affine space, as $a,y,a+d,a-c$ are nonzero polynomials even in characteristics two and three. The joint map is smooth surjective with geometrically integral rational fibres. For a finite history pin the first state and identify successive targets and sources. Leave the new states and marks free. The same open-set argument in independent blocks gives smooth affine history schemes with geometrically integral rational fibres over the integers. Truncation is smooth surjective by base change from the source map.

A purely bilinear form of the equations is also available. For all variables $w_i$ use left and right copies $L_i,R_i$ and anchors $l,r$ with $lr=1$, $L_i r=lR_i$. Substitute $L_iR_j$ for $w_iw_j$ and $L_i r$ for $w_i$. Use $lr$ for constant terms so the only nonzero right side needed is 1. The inverse is $w_i=L_i r$, with $L_i=lw_i$, $R_i=rw_i$. This gives the original scheme times a free multiplicative group per step. State comparisons, the initial pin and marks use the decoded bilinear expressions. This uses ordinary scalar multiplication. No assertion about arbitrary bilinear maps preserving these functors is needed.

### Matching all finite diagrams

Over a nonzero local ring keep $u,v,x,b,z$ arbitrary, take a unit $y$ and any $h$. If 2 is a nonunit take any unit $r$. Otherwise take $r,1-r$ both units. The remaining coordinates are given bijectively by

| Condition | Free choice in the chart | Last coordinate |
|---|---|---|
| 2 nonunit | $a=r$, $B=h$ | $A=(1-hd)/(a-c)$ |
| 2 and $d$ units | $a=-dr$, $A=h$ | $B=(1-h(a-c))/d$ |
| 2 unit and $d$ nonunit | $a=cr$, $B=h$ | $A=(1-hd)/(a-c)$ |

In the first case $c,d$ lie in the maximal ideal. In the last $c$ must be a unit and $a-c$ must be a unit by the equation. These facts give the inverses and explain why the parameter sets are independent of $G$. The formulas are natural under local maps. Finite commutative rings split into local factors. Maps to a nonzero local factor select one source component by idempotents and are then local because finite local nonunits are nilpotent. The zero ring contributes a singleton. Thus keeping the free parameters, next state and marks at every step gives isomorphisms natural over all finite rings, commuting with truncations and independent of the initial pin. The optional free units are copied.

For the integral diagrams fix a horizon. At remaining depth $m$ assign type $m$ to live states and roots and type $\min(j,m)$ to countdown $j$. A state of type $i$ has countably many certified children of each type $0,\ldots,i-1$ for **each** allowed mark pair, and no others. This follows from countdowns alone, with live children adding only to the highest possible type. For a root either answer is allowed. Else the preceding answer is retained. At matched nodes match the children by type, marks and position in an effective enumeration of all coordinate tuples without repetitions, filtered by direct equation checks. Both directions are computable because every requested list is infinite. Recurse until the horizon. The isomorphisms preserve the exact integer marks, hence all their residues simultaneously. No compatibility with reductions of hidden certificates or with a change of the chosen horizon is claimed. Finite histories here include histories with no infinite extension.

## 4. The complexity jump and finite observations

For a single stream, existence of a convergent observer is now precisely well-foundedness of the input tree. This is $\Pi^1_1$-complete under computable many-one reductions. For clarity, the complement asks for a function whose every prefix passes a recursive test. Conversely, for an existential function quantifier with an arithmetical matrix, put its number quantifiers in prenex form, and combine the witness and Skolem functions for existential numbers into one function. Enumerate the remaining universal checks. On a length-$m$ prefix reject if any of the first $m$ checks fails within $m$ computation steps using only available entries. The bounded tests are primitive recursive and every eventual failure is detected. This proves hardness. On all well-founded inputs the simple current-bit predictor is computable, with no need to compute ordinal ranks. Thus even the existence test for computable predictors has the same complexity within this family.

For every fixed finite $k$ the budget-at-most-$k$ test is $\Pi^0_1$-complete. It asks that no node have length $k+1$. For hardness allow an edge from the root with index $s$ just if a chosen program halts within $s$ steps, and after it permit a chain reaching length $k+1$. In the well-founded cases the optimal ranks are recursive ordinals, since the Kleene–Brouwer order of a recursive well-founded tree is a computable well-order bounding its rank. Indeed each subtree is the ordered sum of its child subtrees followed by its root. This also proves the upper bound without any finite branching requirement.

Every finite sample of actual infinite worlds can be solved by a finite tree. Distinguish each pair with different labels at one differing stream position. Yet whenever the root has a child, no observer can even halt correctly on every stream. On the all-zero stream it would halt after finitely many queries. A single valid block delayed beyond those queries, then zeros, reverses the answer. Thus even among instances having both answers, identical finite marked diagrams and the same failure of finite-tree coverage, the revision price ranges through all nonzero recursive ordinals and failure of convergence. Adding a leaf at a fresh root child ensures both answers without altering well-foundedness.

## 5. Scope and comparison

Wadge's theory of guessing and Samuel Alexander's [*Guessing, Mind-changing, and the Second Ambiguous Class*](https://arxiv.org/abs/1401.1894) give the descriptive-set-theoretic context for ordinal counters. The classical Diophantine input can also be approached through James P. Jones, [*Universal Diophantine Equation*](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/universal-diophantine-equation/113EBF3D928DFC6011C52BECAE81A087). The finite observation framework is that of *When can the available observations solve a problem?* and *When does local solvability give one finite strategy?* The points at issue here are the sharp all-gates composition formula against unrestricted joint prediction and its arithmetic realization while preserving marked finite diagrams. No priority claim is intended.
