# Exact round complexity of quadratic solubility on one computable subring and its fraction field

Write $W$ for the ordinary halting set in a standard padded numbering. The input is a $k$-tuple of positive indices, with $k\ge1$ fixed. The unknown bits are the $k$ membership bits in $W$. A question asks whether **one** polynomial of degree at most two with integer coefficients has a zero in the domain. The number of variables is arbitrary. Neither a presentation of the domain nor its identity is supplied. One algorithm must be correct outside a finite set of tuples for each domain. If desired one can restrict all lower-bound examples to tuples of pairwise distinct indices tending to infinity in every position.

For a Boolean function $f$ on $k$ bits let $r$ be the largest number of output changes on an increasing chain of bit vectors, ordered coordinatewise. This number is called its alternation. A round permits a simultaneous batch of questions chosen using all previous answers. Its budget $q_i$ is a fixed upper bound on the number asked in round $i$. We distinguish total trees, generated computably from the input including all answer rules on hypothetical transcripts, and partial procedures, required to terminate correctly only on the promised inputs. The latter may run forever on inconsistent answers. The bounds hold even if procedures misbehave on the finite exceptional sets.

**Theorem.** There is a computable totally real algebraic extension $K/\mathbb Q$ of infinite degree and a **single computable subring** $R\subseteq\mathcal O_K$ of fraction field $K$ with the following sharp bounds. The same pair works for every $k,f$ and every budget vector.

1. Computing $f$ from quadratic solubility uniformly on $\{R,K\}$ with $h$ rounds is possible exactly when
$$
 \prod_{i=1}^h(q_i+1)\ \ge\ 2r+1+(r\bmod 2).
$$
This holds in both models. In particular the exact simultaneous cost is $2r+(r\bmod 2)$, and for $r>0$ the fully adaptive cost is $1+\lceil\log_2(r+1)\rceil$. No nonconstant $f$ has a monotone simultaneous reduction even with a computable input-dependent finite number of questions. Monotonicity here means that changing no answers to yes cannot change the output from yes to no.
2. Recovering the **entire bit vector** by a partial procedure is possible exactly when the same product is at least $2k+2$. The simultaneous cost is $2k+1$ even for total trees. The optimal fully adaptive depth for total trees is $k+1$, while partial procedures need only $1+\lceil\log_2(k+1)\rceil$.
3. All matching algorithms work on the larger class of every unital subring of $FK$ whose fraction field has infinite degree over $\mathbb Q$, as $F$ ranges over all number fields. The matching upper bounds use at most three variables per quadratic. Each $FK$ has effective Northcott.

Computability of the rings means decidable membership in the effective algebraic closure of $\mathbb Q$. For comparison, [T. Zhu, Conics over subfields of infinite degree, Theorem 3.1(ii)](https://hexagonmath.org/pdf/2612.09357v1#page=2) already supplies a single quartic query for one bit throughout the larger class. We do not settle degree three. The lower construction below works for any effective totally real tower of unbounded degree with decidable union. It does not require Zhu's theorem.

## 1. Two ordered copies of a threshold test

Use Zhu's Theorem 3.1 and its construction in §§3.1–3.3 as an external input. We specify exactly what is needed. There is a $K$ as above, the effective union of ascending number fields, and conics
$$
 X^2-r_iY^2=b_i,\qquad b_i=p_iq_i ,
$$
where $p_i,q_i,r_i$ are computably given distinct odd primes without repetitions, $r_i\equiv1\bmod 8$ and $r_i$ is a nonsquare modulo $p_i$. For every $F$ and each infinite-degree subfield $L$ of $FK$, eventually in $i$ a positive instance $i\in W$ gives a point over $L$, and in a negative instance $FK$ embeds into $\mathbb Q_{p_i}$. The latter follows by complete splitting in the construction, first in $F$ and the earlier factors and then in every later factor for an index never enumerated. Thus in a negative instance the conic has no point over $L$ by parity of norm valuations, and $r_i$ has no square root there.

Let $d_i$ be the product of primes at most $i$ other than $p_i,q_i,r_i$. Omitting subscripts define two tests
$$
 T_i: \quad X^2-rY^2=b(1+dZ)^2,\qquad
 A_i: \quad d^2(X^2-rY^2)=b.
$$
For each domain in part 3 these give eventually the following answers, with $w$ the bit of $i$.
$$
\begin{array}{c|cc}
 &T_i&A_i\\\hline
 \text{nonfield}&w&0\\
 \text{field}&1&w
\end{array}
$$
In a field use the vertex of the first cone and rescale the second equation. In a nonfield some rational prime is a nonunit, since an algebraic domain containing $\mathbb Q$ is a field. Eventually $d$ is a nonunit. Then $A_i$ is impossible by coprimality, and the vertex of $T_i$ is excluded. Any solution off the vertex gives the conic or a square root of $r$.

To prove the remaining positive direction in a nonfield $S$ take a number field $E$ inside $L=\operatorname{Frac}(S)$ carrying a conic point. Some $m>0$ satisfies $\mathbb Z+m\mathcal O_E\subset S$ (allow equality). Indeed clear each integral basis element's denominator in $S$, then use a polynomial relation with nonzero integer constant term for the denominator to replace it by a rational integer multiple in its principal ideal.

At primes $l\mid d$, take a $\mathbb Z_l$-point with $Z=0$. At odd $l$ lift a smooth solution using surjectivity of the split or nonsplit residue norm on units. At two take $X=(b+1)/2$, $Y=(b-1)/(2\sqrt r)$. At primes of $m$ away from $d$ take the vertex. Approximate these targets simultaneously at all places of $E$ over $dm$ by a nonvertex point over $E$. Indeed in coordinates $X,Y,1+dZ$ the conic point splits a hyperbolic plane, giving $st=cw^2$ with $c\ne0$. Its chart $s\ne0$ is rational and locally dense even at zero (at $s=w=0$ and $t\ne0$ take $s=cw^2/t$ with small nonzero $w$). Apply weak approximation. Require integrality at these places and congruence to the chosen targets modulo $m$. For a positive integer $a\equiv1\bmod dm$ clearing the other denominators, replace the point by
$$
 (aX,aY,aZ+(a-1)/d).
$$
It is now integral and has the same prescribed congruences. The rational Chinese remainder theorem places its coordinates in $\mathbb Z+m\mathcal O_E$.

## 2. Ordered search

For a bit vector $x$ let $a(x)$ be the largest number of changes on a chain from zero to $x$. Then $a$ is monotone by appending a larger endpoint, takes values in $[0,r]$, and $f(x)$ is $f(0)$ toggled $a(x)$ times. For each $j=1,\ldots,r$ the predicate $a(x)\ge j$ is computably enumerable on the input tuples by simulating the $k$ programs. Produce a halting index for it, padded to exceed the input code. Thus all instances are sufficiently late except on finitely many tuples per domain.

Ask for the $T$ tests in increasing threshold order, followed when $r$ is odd by the selector $dZ=1$ at a padded index, then the $A$ tests in increasing threshold order. The answers consist of an initial string of yes answers followed by no answers. The length of that string is $a(x)$ on a nonfield and $r+(r\bmod 2)+a(x)$ on a field. Its parity suffices. For the constant case no tests are used.

For full recovery use the weight $|x|$ instead of $a(x)$ and always include the selector. Now the count encodes both type of domain and weight. Once the weight is known, simulate until that many programs halt to recover the vector. This last procedure may diverge on inconsistent transcripts. For total trees one can instead ask all $k$ original bits via padded copies, using the selector then the appropriate batch, or both batches simultaneously with the selector.

For an ordered list with $N$ possible initial-string lengths, a budget $q$ permits partition into at most $q+1$ consecutive intervals by testing the boundaries. Thus any budgets with product of capacities at least $N$ suffice, recursively dividing into intervals each fitting the remaining capacity. This proves the upper bounds including fully adaptive depths.

## 3. An effective restriction at a finite level

Write $K=\bigcup_j K_j$ for an effective ascending tower of totally real number fields with unbounded degree. For a finite list of questions we can decide their answers over $K_j$. Moreover, for each negative answer we can either certify insolubility over $K$ by a real obstruction or impose a computable subring condition on $\mathcal O_K$ which excludes all its solutions but includes $\mathcal O_{K_j}$ and $m\mathcal O_K$ for some $m>0$.

Here are details. Diagonalization and completion of squares over $\mathbb Q$ give a trivial linear variable, a constant, a homogeneous equation with the zero solution or a nondegenerate diagonal quadratic form representing a nonzero constant. In the last case homogenize. A nontrivial isotropic vector at infinity suffices because an isotropic nondegenerate form splits a hyperbolic plane. By Hasse–Minkowski, insolubility is witnessed by a real or finite completion. Search in parallel for a point and for a local obstruction. Test signatures and enumerate finite places and precisions for which the homogeneous form has no primitive zero modulo the corresponding prime power after clearing denominators. Compactness of the primitive vectors over the local integers gives termination on finite obstructions. See J.-P. Serre, *A Course in Arithmetic*, and O. T. O'Meara, *Introduction to Quadratic Forms*. Real obstructions persist by total reality.

In the finite case take the rational prime $p$ below the obstruction and search for absence of **affine** zeros of the original equation modulo increasing powers of the obstruction prime. Compactness and field insolubility guarantee eventual absence. Use that affine precision for $a$. Impose
$$
 S\subseteq\mathcal O_{K_j}+p^a\mathcal O_K.
$$
Any solution in this ring would reduce to one over $\mathcal O_{K_j}$ modulo $p^a$, since $p^a\mathcal O_K\cap K_j=p^a\mathcal O_{K_j}$. Membership in the right side is decidable by finite residue representatives and integrality. Take intersections for finitely many tests.

One may reuse the **same prime** at arbitrarily many stages. What protects previously accepted elements is that the new condition includes the entire integer ring at the current level. It is not necessary to find fresh obstruction primes.

## 4. Building a single computable ring

We describe a priority construction with only finitely many actions per requirement. For each program claiming a given round budget and target, allocate infinitely many separate trials of finite priority, ordered as the natural numbers. Include all $k,f$ and budgets, the full-vector targets, monotone simultaneous algorithms of arbitrary computable finite batch size, and the total-tree tests below. For each nonconstant Boolean target choose a chain
$$
 x_0=0<x_1<\cdots<x_r
$$
on which the values alternate (extend a maximizing chain to start at zero and remove repetitions of colors). For the full-vector target use a chain from zero to all ones turning on one bit at a time and put $r=k$.

Each trial has its own tuple of fresh distinct halting indices. Initially its vector is $x_0$. The construction can change the vector to the next $x_t$ by signaling the required programs to halt. This convention is justified by the recursion theorem with padding. Explicitly, given a proposed index for the enumeration of signals, assign to each trial and coordinate a distinct padded program waiting for that signal, with indices increasing past preceding assignments. The resulting stage construction enumerates signals effectively using these indices. Take a fixed point for that enumeration. No external computation of the true answers in $K$ or the final ring is used. A signal makes a bit positive in the final halting set, while a bit never signaled remains negative.

At stage $j$ the current ring $S$ is the intersection inside $\mathcal O_K$ of all restrictions imposed earlier, initially $\mathcal O_K$. For any finite list of questions consider two answer vectors:

* $A_j$ is solubility over $K_j$.
* For $B_j$, take the first $j$ elements of a fixed effective enumeration of $\mathcal O_K$, retain those in $S\cap K_j$, and test all tuples drawn from the retained finite set.

They satisfy $B_j\le A_j$. For each of the first $j$ trials currently at $x_t$, $t<r$, simulate its procedure separately with each of these answer functions. Allow $j$ machine steps, counting oracle replies as single steps since we can compute them separately. Require the claimed budgets. The trial is eligible if both simulations terminate with the requested output at $x_t$. The machine receives its fixed tuple, not the current target vector.

Act on the least eligible trial if any. On its **first** advance, take all questions asked along the $A_j$ computation, and impose the conditions of §3 for the negative answers. Then advance the trial one step, signaling the new bits. Later advances of this trial need no new restrictions. A finished trial requires no further action. For simultaneous monotonicity trials we use the stated batch without a fixed size bound.

Include a separate type of trial for full-vector total trees of depth at most $k$. Before starting the ordinary rule, wait for generation of the complete finite tree. If any possible output vector is missing, the trial is eligible to signal that vector directly from zero and finish, defeating this tree on every domain. A tree containing every output instead uses the ordinary rule. The generator simulation also has the increasing step bound. This extra type is used only for total trees.

The construction is effective. Its intersection $R$ has decidable membership. Indeed for an integral element of $K$ find a level containing it and run the construction through that stage. No later condition can remove it. The fraction field is $K$ because for each fixed level the finitely many restrictions before that level contain a common positive integer multiple of its integer ring, and every later restriction contains the whole integer ring. This also proves that $B_j$ increases pointwise to the answers $C$ over $R$: every witness used remains protected, and every eventual witness occurs on a finite list. The vectors $A_j$ increase to the answers $D$ over $K$.

## 5. Counting transcripts

Assume a procedure is eventually correct on the pair. Take any one of its trials outside both finite exceptional sets. It cannot use a missing-vector action. It must reach the end of the chain. Otherwise it stalls at $x_t$, making that the true vector. Both limiting computations then terminate with the target at $x_t$. Their finitely many answers stabilize, so eventually the stage simulations do too. The trial stays eligible until it advances, since each higher priority trial acts only finitely often.

Let $j_0<\cdots<j_{r-1}$ be its advance stages. Consider in order the terminating runs
$$
 B_{j_0},\ldots,B_{j_{r-1}},C,\ A_{j_0},\ldots,A_{j_{r-1}},D .
$$
At the first differing batch of any consecutive pair, their answer vectors in that batch are coordinatewise ordered. Within each half this follows from pointwise ordering. At the middle comparison it follows because every negative answer used on the $A_{j_0}$ path was forced negative for $R$, and the questions are identical until the first different answers. This is why the first advance alone imposes conditions.

Code each run by the sequence of its numbers of yes answers per batch, padding after termination by zeros. These codes are lexicographically nondecreasing, strictly increasing whenever outputs differ. Indeed the first distinct batch answers along a common prefix are comparable and so have different counts. Deterministic computation cannot terminate differently after identical replies.

The outputs through each half run through the entire chain. For Boolean targets this gives at least $2r$ changes, and one more precisely for odd $r$ at the middle. For full recovery there are $2k+1$ changes. Since there are at most $\prod_i(q_i+1)$ distinct codes, the product bounds follow. For one simultaneous batch the sequence of answer vectors is itself ordered. Its outputs include a downward step for any nonconstant Boolean target, ruling out monotonicity regardless of batch size.

Finally a depth-$k$ binary tree with all $2^k$ vector outputs must have exactly one leaf per vector. The two runs $B_{j_0}, A_{j_0}$ both return zero, hence use the same leaf. But $C$ between them returns all ones, contradicting the ordering of the codes. Thus $k+1$ is necessary for total trees. This completes the proof.

