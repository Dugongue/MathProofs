# One smooth quartic with analytically complete geodesic rays over both the reals and the rationals

**Theorem.** There is a smooth Fano quartic hypersurface $X$ over $\mathbb Q$ containing a smooth plane conic $B$ with a rational parametrization $p$ having the following properties.

* On $B(\mathbb R)$ the set of points from which a geodesic ray of real lines on $X$ starts is complete analytic under continuous reductions from Baire space. In particular it is not Borel.
* On the computable sequence of rational marks $p(2^{-e-2})$, existence of a rational geodesic ray is $\Sigma^1_1$-complete under computable many-one reductions. Existence of a real geodesic ray gives exactly the same answer. In fact the two tests agree at every rational point of the conic.
* The same assertions hold for infinite simple chains. At some rational mark rays exist but there is no hyperarithmetic infinite simple chain even using real points and lines.
* Over either field any two distinct points of $B$ are disconnected by lines. From each of the specified dyadic marks there are geodesic segments of arbitrarily large finite length over both fields, including when no ray exists.

The ambient dimensions may be arbitrarily large. The argument uses no Diophantine definition of the integers over the rationals. The essential issue is infinite branching. Even though each bounded real reachability test is semialgebraic, the infinite question attains the full complexity of projection of a Borel set.

Distance counts lines of the chosen field, with junctions over that field. A ray has successive vertices $v_j$ with $d(v_i,v_j)=|i-j|$. An infinite simple chain has pairwise distinct vertices, with successive joining lines distinct from one another at each junction. In particular, subdividing one line indefinitely is excluded.

## 1. A compact relation that chooses an integer

We build a finite-dimensional compact space of states in a real cube with directed edges specified by a finite union of systems of polynomial equations and weak inequalities over $\mathbb Q$. Rational states and edges are interpreted by the same formulas. Edges may be traversed in either direction.

A naive loop choosing whether to stop at each step would also give an infinite path that never commits to a number. Use a choice state carrying all prior data $d$. It has an edge to a validation state $(d,r,t)$ for every $0\le r\le1$, with $t=r$. Validation states satisfy $0\le r\le t\le1$. While $t\le1/2$ allow the step
$$
 (d,r,t)\ \longrightarrow\ (d,r,2t).
$$
Only at $t=1$ allow transfer to a counting state with the saved value $r$ as a new counter. At $r=0$ the reachable validation state has only a self-loop besides its incoming edge. For $r>0$ the path can reach the transfer precisely for $r=2^{-j}$ with $j\in\mathbb N$. All other positive choices reach a dead end in finitely many steps. The transfer recovers its unique predecessor by reinstating $t=1$. A doubling step has its unique possible predecessor given by halving, and cannot enter a positive initial state $t=r$ since halving would violate $r\le t$. At $r=t=0$ ignore the self-loop when considering simple vertex paths.

In the counting state double the new counter while it is at most $1/2$, recording a unary symbol for each doubling. When the counter equals one, exit, appending a delimiter and clearing the counter. Thus precisely $j$ symbols are recorded. The count runs only after validation. The self-loop in validation records no history and pushes no symbols.

## 2. Finite control, stacks and direction of travel

Use finitely many control tags, stack registers and bounded real registers. Unused temporary registers are set to zero. Every ordinary step pushes its own instruction tag on a separate history stack. The only steps exempt from this rule are entry into validation and doubling inside validation. In particular the transfer to counting records its tag. Incoming steps to a validation state are exactly the two possibilities in Section 1.

A stack with symbols $1,\ldots,l$ has empty code zero. Push symbol $i$ by $z\mapsto(i+z)/b$ with integer $b>l+1$, on the interval $0\le z\le l/(b-1)$. The top-symbol ranges are disjoint closed intervals separated from zero. A pop has the affine inverse on the corresponding interval. The same implementation works for the history. Instructions are split according to any symbol read or removed and according to the old and new control tags. Thus the last history symbol specifies the instruction, and every ordinary step is injective on its domain with an explicit inverse. In particular, doubling has an inverse and a counter is cleared only at a specified value. Branches on empty stacks keep their empty code. Transfers into and within counting are distinguished by the history tag. These inverse statements hold even for real register values outside the finite stack encodings. No arbitrary register is erased.

Two ordinary stacks suffice to simulate a Turing tape by storing the two sides at the head, using blank symbols beyond either end. Additional tapes can be used to retain data and scratch work. Computations use individual push and pop steps, with symbols in finite control as needed. Scratch stacks may be emptied by recorded pops. Thus any fixed terminating algorithm on finite words can be run on valid codes. There is no edge into the initial control tag. Give each use of validation its own control tag for its choice instruction. All edge conditions use closed intervals, equalities and finitely many alternatives. After removal of self-loops every state has at most one incoming edge, even in the enlarged real state space. Consequently every finite simple path from an initial vertex follows the forward edges. Its component is a rooted tree. A directed cycle accessible from the root would give a second predecessor at its first vertex, or enter the root.

## 3. A single machine for two types of input

Take the initial state vector to be $(u,0,\ldots,0)$ with $0\le u\le1$, control tag zero, and retain $u$ unchanged throughout. The same machine handles two disjoint closed intervals.

* For $0\le u\le1/4$, use the validation and counting procedure with fixed initial value $r=4u$, in its own control states. On $u=2^{-e-2}$ it produces the integer $e$. Use a fixed evaluator for a uniformly computable family of rooted trees $T_e$ on $\mathbb N$ with $\Sigma^1_1$-complete ill-foundedness set. One may take all primitive recursive tests on nonempty prefixes, adjoining the empty root, by Kleene's normal form. Include also a fixed computable tree with an infinite branch but no hyperarithmetic branch. See [the tree reduction in §4 of *Polynomial equations at the top of the analytical hierarchy*](https://hexagonmath.org/pdf/2612.00734v1) and [Kleene's tree as recalled in the proof of Corollary 9.6 here](https://www.cs.uky.edu/~marek/papers.dir/97.dir/recRest.pdf#page=39).
* For $1/2\le u\le1$, take $w=2u-1$ as an oracle. At the start of each finite query initialize a temporary register with $w$. On $[0,1/3]$ read bit zero and multiply the register by three. On $[2/3,1]$ read bit one and multiply by three then subtract two. In the gap stop. After reading the required prefix, undo the operations using bits saved on an ordinary stack, then clear the restored register subject to equality to $w$. Each instruction, including each restoration, has its own recorded tag. A Cantor point $w=\sum_{j\ge0}2b_j3^{-j-1}$ thus gives the bits of an arbitrary tree, using a fixed computable enumeration of all finite strings. Require the bits for all prefixes, including the empty one, to be one when testing a proposed nonempty node.

There are no outgoing steps in the intervening open interval. Once initialized, repeatedly choose a natural number as in Section 1, append it to the current node and test membership. Stop on failure. All checks finish or halt on the reachable states. In particular, each query uses only finitely many bits. Thus an infinite simple path is equivalent to a branch on either type of valid input. For a rational initial state any infinite simple path has only rational state coordinates, since every successful choice is dyadic and the other instructions preserve rationality. Even when a tree has no branch, the first free choice can take arbitrarily long to validate. Every such initial segment is geodesic in the rooted tree.

## 4. From closed transitions to equations on spheres

For a state vector $v$ use the rational unit vector
$$
 A(v)=\left(\frac{1-\|v\|^2}{1+\|v\|^2},\frac{2v}{1+\|v\|^2}\right).
$$
The map is injective. The transitions have an exact encoding over either $\mathbb Q$ or $\mathbb R$ by unit vectors $z$ satisfying affine quadratic equations, with first coordinate a fixed nonzero rational $\kappa$. Two fixed rational linear maps $S,T$ send each such witness to the two unit vectors encoding its endpoints. We give the details because a compactification could otherwise add transitions.

Take a finite list of variables for an edge and the two unit endpoint vectors, with the displayed map enforced by clearing its positive denominators. Use zero-one selectors summing to one, multiplying each equality or weak inequality by its selector. Replace each polynomial inequality $f\ge0$ by $f=\sum_{i=1}^4 d_i^2$. This is exact also over $\mathbb Q$ by clearing a squared denominator and applying the four-square theorem. Use auxiliary variables for successive products, so all equations have degree at most two. All required coordinates are bounded by fixed rational constants, using the original cube, the unit vectors, and bounds on polynomials on the cube. Choose a small rational scaling factor so the scaled vector has squared norm at most $1/4$. Prepend $\kappa=1/2$ and use four further coordinates to fill the remaining squared norm to one. Again four squares suffice. The equations on the unscaled variables can be written on these coordinates, and extracting the two endpoint blocks and undoing the scaling gives $S,T$. All original cube constraints are included. Conversely every permitted witness gives an actual transition, even on the boundary.

## 5. From witnesses to all the lines of a smooth quartic

We recall the construction from *Every computably enumerable graph as rational lines on a smooth Fano quartic* and *Explicit smooth coefficients for both quartic incidence constructions*. Only their elementary geometric construction is used.

Use left unit vectors $(a,b)$ and right unit vectors $((3/5)z,(4/5)z')$. The block $b$ has the size of $z$. Write $\lambda=b_0/\kappa$ and impose
$$
 b=\lambda z,\qquad b\wedge z'=0,\qquad
 a=(1-\lambda)((S+T)z+(S-T)z')/2.
$$
For every witness equation $Q(z)=0$ impose $\lambda Q(z)=0$, replacing $\lambda z_i z_j$ with $b_i z_j$. These constraints are affine in each of the two vectors separately.

A right vertex has at most one left neighbour with $\lambda=0$. It has $b=0$ and $a$ determined. If there is a neighbour with $\lambda\ne0$, then $z$ is a valid unit witness, $z'=\pm z$ by the wedge equation and the right norm, and $a$ equals $1-\lambda$ times one of the two unit endpoints. The left norm gives $(1-\lambda)^2+\lambda^2=1$, so $\lambda=1$. Thus each witness contributes a four-edge path
$$
 (Sz,0),\quad ((3/5)z,(4/5)z),\quad (0,z),\quad
 ((3/5)z,-(4/5)z),\quad (Tz,0).
$$
Its interior vertices are private. Any remaining right neighbours of states are leaves. A self-loop contributes a finite circuit returning to the same state.

For completeness write $x,y$ for the left and right vectors enlarged by extra blocks, respectively. Pad each extra block to at least the length of its original block. Add the individual equations setting each extra coordinate to zero. Homogenize all constraints to bidegree $(1,1)$ in $(s,x),(t,y)$, clearing denominators, and call the resulting bilinear list $L$. For $x=(c,u')$ with extra block $u'$ put
$$
 P(x)=\|x\|^4+5^{-4}\left(\sum_i u'_i c_i^3+\sum_j (u'_j)^4\right)
$$
and use the identical formula for $Q(y)$. With $M\ge1$ an integer bounding the sum of absolute coefficients of $L$, take $\varepsilon=5/(1+10M)^2$. The quartic is
$$
 P(x)+Q(y)+\tfrac12(s^2\|x\|^2+t^2\|y\|^2)
 +\varepsilon\|L((s,x),(t,y))\|^2=\tfrac32(s^4+t^4).
$$
It is geometrically smooth. After replacing $x,y$ by $5x,5y$, reduction at five leaves the two disjoint perturbation forms and the pure fourth powers of $s,t$ with nonzero coefficients. The derivatives $3u'_i c_i^2$ and $c_i^3+4(u'_i)^3$ force both entries to vanish, and all other coordinates are forced zero as well. Properness of the projective singular locus then gives smoothness in characteristic zero. The dimension can be made arbitrarily large by padding, so adjunction gives the Fano property.

Each pure block form exceeds or equals half the fourth power of its norm. Its mixed coefficient on $sA+tB$ is nonnegative, since the norm contributes at least $2\|A\|^2\|B\|^2$ and the signed perturbation costs at most $6\|A\|^2\|B\|^2/625$ by expansion and Cauchy–Schwarz. Hence $s,t$ are independent on every real line, as their common zero locus has no real point. Write $x=sA+tB$, $y=sC+tD$. Endpoint estimates give $\|A\|,\|D\|\le2$. In the mixed coefficient of $\|L\|^2$ the only possibly negative term is
$$
 2\langle L((1,A),(0,C)),L((0,B),(1,D))\rangle
 \ \ge\ -10M^2\|B\|\|C\|.
$$
Thus the full coefficient of $s^2t^2$ on the left is at least
$$
 (1/2-5\varepsilon M^2)(\|B\|^2+\|C\|^2).
$$
It must vanish, forcing $B=C=0$. The remaining mixed coefficient forces all constraints at the endpoints. Their extra blocks are zero and their norms one by the pure coefficients. The converse is immediate by substitution. The lines over either field are therefore exactly the straight joins for the bipartite graph just described. The two coordinate blocks are disjoint, so distinct such lines meet only at common endpoints.

## 6. Reading the rays

The initial states give the conic $p(u)$ in the left chart with $s=1$ and $a=A((u,0,\ldots,0))$, all other coordinates zero. Homogenizing the three varying coordinates gives the standard parametrization by $[v^2+u^2:v^2-u^2:2uv]$. The conic is contained in $X$ by the unit norm condition. Its extra points outside the allowed initial interval cannot participate in a transition, since every noninitial control tag is nonzero and the limiting point of the parametrization at infinity is outside the stereographic image.

Any chain between state vertices can be shortened to a graph walk of no greater length by removing consecutive repetitions of a line. Every remaining junction lies at an endpoint. Thus distance between states is four times their distance in the transition graph. In particular distinct initial states are disconnected, also directly from the preserved input register.

An infinite simple chain starting at a root cannot use leaves or return circuits. It must traverse entire four-edge paths, and the resulting states give an infinite simple path in the rooted tree. Conversely choose one witness for each step of such a path. The chain is geodesic since a shortcut between intermediate vertices would shorten a segment between state vertices. This works for arbitrarily long finite validation paths as well. Rational witnesses exist at each step of an infinite state path from a rational input. At the Kleene input a hyperarithmetic chain would give a hyperarithmetic branch. Read every fourth vertex, invert the state parametrization, and decode the control tags in their fixed finite separated set. Count the unary steps between successive successful validations and exits. This works from fast Cauchy names of real coordinates by terminating searches along the chain.

For the real lower bound, represent any analytic subset of Baire space as the projection of paths through a tree on pairs of finite strings of equal length. Taking the section of this tree along the input is continuous in the bits of the resulting tree. Membership means exactly that this section has an infinite branch. The Cantor coding followed by $u=(1+w)/2$ and $p$ is continuous. For the effective lower bound use the dyadic marks.

Finally, for each fixed $n$ the relation of real line distance at most $n$ is semialgebraic by real quantifier elimination, since line containment is given by finitely many coefficient equations. Thus geodesic and simple-chain conditions on sequences are Borel and their projections are analytic. For a rational input the tests on real sequences are arithmetical in their Cauchy names by effective quantifier elimination. For rational chains one can just quantify sequences of rational codes, with absence of shortcuts arithmetical as well. This proves the upper bounds.

*Verification status.* Written proof. The machine is specified by the instruction construction and a computable tree evaluator. No machine-sized expansion of the quartic or formal verification is claimed.

