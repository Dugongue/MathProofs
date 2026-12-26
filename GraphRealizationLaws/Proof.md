# Undecidable stability with a unique optimal graph representation at every size

A representation of a finite graph $H$ of multiplicity $m\ge1$ consists of rank-$m$ orthogonal projections $P_v$ in $\mathbb F^{3m}$ with $P_vP_w=0$ on edges. Here $\mathbb F$ is $\mathbb R$ or $\mathbb C$. Nonedges carry no requirements. We compare representations up to common orthogonal or unitary conjugacy.

For **any** family $N$ of unitarily invariant norms, one per ambient dimension, normalized by $N(I)=1$, put
$$
 e_N(P)=\max_{vw\in E(H)} N(P_vP_w),\qquad
 d_N(P)=\min_{Q\ \mathrm{exact}}\max_v N(P_v-Q_v).
$$
Over the reals use invariance under left and right orthogonal multiplication. Stability means that $e_N(P)\to0$ implies $d_N(P)\to0$ for arbitrary sequences of such projection tuples, allowing varying $m$. This compares with exact projections at the same multiplicity. Examples include operator norm and every normalized Schatten norm.

**Theorem.** There is a computable family of graphs of bounded degree and bounded pathwidth with a triangle and a supplied rational multiplicity-one representation such that the following hold.

* In both fields every exact representation at every multiplicity is a sum of copies of the supplied one up to conjugacy. In real coordinates with one frame fixed, even infinitesimal deformations over local Artin real algebras are trivial.
* There are two cases. In the stable case a constant $C_H$ works in
$$
 d_N(P)\le C_H e_N(P)
$$
for **all** multiplicities, fields above, norms above and tuples. In the unstable case there are real tuples with $e_{\rm op}(P)\to0$ and $d_N(P)\ge1/3$ simultaneously for every such norm, even allowing complex exact representations.
* On the family, deciding stability is complete for computably enumerable sets under computable many-one reductions. Even on stable members no computable positive error tolerance in terms of graph order suffices for distance below $1/4$, for any one of the indicated norm families.

The family can be taken decidable as a set of finite graphs. The triangle ensures dimension $3m$ is optimal, and the complement always has independence number, Shannon capacity and Lovász number three. In particular the exact orbit spaces, all singletons here, do not determine stability. This contrasts with the cohomological test on the particular graph construction in *Finite graphs realizing compact real algebraic sets, their infinitesimal equations and a cohomological stability test*.

We prove the result with a word test in unitary matrices and a linear error estimate for graph arithmetic. The word test draws on amenable quasi-representations and the squaring obstruction used in *Undecidable attainment of fractional Haemers bound four*. The coordinates develop the frame of *Optimal graph representations at ratio three realize groups, compact diagrams and probability measures*. The details are given below.

## 1. Words and matrix equations

Fix a finitely presented solvable group $\Gamma=\langle s_1,\ldots,s_k\mid R\rangle$ whose trivial words form a complete computably enumerable set. We use the machine simulation of [Kharlampovich, Myasnikov and Sapir, §§2–4](https://arxiv.org/abs/1204.6506), as in [*One extra symbol in linear index coding*, Lemma 7.7](https://hexagonmath.org/pdf/2612.03015v1).

Here is how the completeness quantifier follows. Use a fixed deterministic two-counter machine for a complete computably enumerable set with computable starting configurations. Arrange to empty the counters on acceptance and enter a two-step increment and decrement cycle at a designated state with both counters zero, leaving the formal stop state unused. In the simulation semigroup a full configuration word is $q_i a_1^u a_2^v A_1 A_2$. Apart from commutations between different counters, the command relations on these words are machine steps in either direction. A zero test needs the marker next to the state letter, precisely when that counter is empty. A decrement needs the counter letter there. These moves preserve the full format and no forbidden-pair or stop relation can be the first move leaving it. Undirected connectivity to the specified cycle configuration is equivalent to reaching it, since adjacent configurations have intersecting forward orbits and this property is transitive for a deterministic transition. Theorem 4.3(a),(b) of the cited simulation gives a fixed finitely presented solvable group with a computable translation of these full-word equalities into group equalities, using both markers. Taking the quotient of the two words gives the reduction. Triviality is enumerable by the relators.

For an input word $w$, use unitary variables $S_1,\ldots,S_k$ and put $W=w(S)$. Add unitaries $Z,X,Y,B$ and $A_j,V_j,T_j$ for $1\le j\le4$. Impose the relators $r(S)=I$ for $r\in R$ and
$$
 \begin{gathered}
 Z^2=I,\qquad ZU=UZ,\qquad (I+Z)(U-I)=0\quad\text{for every other variable }U,\\
 XYX^{-1}=Y^2,\qquad YBY^{-1}=ZB,\\
 I-Z=\sum_{j=1}^4 A_j(W-I)(V_j+T_j).
 \end{gathered}                                                    \tag{1}
$$
The all-identity tuple solves these equations.

**Exact solutions.** On the negative eigenspace of $Z$, all the variables restrict to unitaries. There $Y$ is unitarily conjugate to its square, so squaring permutes its finite spectrum. Every eigenvalue has odd order, being fixed by some positive iterate of squaring. But $YB=-BY$ forces the spectrum to be closed under negation. Thus this eigenspace vanishes. This reasoning also works by complexifying real solutions. Hence $Z=I$ and every other variable equals identity.

**Trivial words.** For a tuple of unitaries let $\rho$ be the maximum norm of the equation residuals, using any unitarily invariant norm. If $w=1$ in $\Gamma$, fix a product of $L$ conjugates of relators or their inverses representing the word in the free group. Telescoping gives $\|W-I\|\le L\rho$. By the last equation and the identity
$$
 2(U-I)=(I+Z)(U-I)+(I-Z)(U-I)
$$
one gets
$$
 \|I-Z\|\le(1+8L)\rho,\qquad
 2\|U-I\|\le \rho+2\|I-Z\| .
$$
Here and below we use the ideal inequality $\|ATB\|\le\|A\|_{\rm op}\|T\|\|B\|_{\rm op}$. It follows by expressing square contractions as averages of unitaries using singular value decomposition and diagonal signs.

**Nontrivial words.** We produce operator-norm approximate solutions with $Z=-I$ exactly. The group is countable and amenable by solvability. By [Tikuisis, White and Winter, Theorem A and the proof of Corollary C](https://arxiv.org/abs/1509.08318) the canonical trace of its reduced group $C^*$-algebra is quasidiagonal. Indeed this algebra is separable, nuclear and in the UCT class, and the canonical trace is faithful. Thus we have unital completely positive maps to matrices asymptotically multiplicative in operator norm whose normalized traces tend pointwise to that trace. On the generators use the images of the canonical unitaries, correcting their singular values to one. Both unitary defects tend to zero, so this change tends to zero in operator norm. The relators tend to identity and the normalized trace of $W$ tends to zero since $w\ne1$.

Repeat each tuple by direct sum so its dimension $m$ is divisible by four and tends to infinity. Eventually
$$
 \frac1m\operatorname{Tr}((W-I)^*(W-I))\ge7/4.
$$
Since every singular value of $W-I$ is at most two, at least a quarter are at least one. On an $m/4$-dimensional spectral subspace $E$ for these values, $W-I$ has an inverse of norm at most one. Split the space into four equal pieces with projections $Q_j$ and take $A_j$ carrying $E$ onto the $j$th piece. Then
$$
 D_j=((W-I)|_E)^{-1} A_j^* Q_j
$$
is a contraction with $A_j(W-I)D_j=Q_j$. Every complex square contraction is the average of two unitaries. In its singular value decomposition replace each diagonal entry $s$ by $s\pm i\sqrt{1-s^2}$. Using these two unitaries for $V_j,T_j$ gives the last equation of (1) exactly.

On indices $0\le j<m$ set $Y$ diagonal with entries $\exp(2\pi ij/m)$, and let $B$ exchange the two halves. Then $YBY^{-1}=-B$. Take $X$ to send the basis vectors at $2r,2r+1$ respectively to those at $r,r+m/2$ for $0\le r<m/2$. This gives $\|XYX^{-1}-Y^2\|_{\rm op}\le2\pi/m$. The equations involving $I+Z$ are automatic. Finally replace complex entries by their real two-by-two multiplication matrices throughout. This preserves products, adjoints, identities and operator norms, giving the asserted real tuples.

## 2. A linear error bound for graph coordinates

We now implement the unitary equations by ordinary graph edges. Use a single unitarily invariant norm $N$ on $3m$ dimensions, padding smaller or rectangular matrices by zeros, and write $O(e)$ for a matrix of norm at most a fixed constant times $e=e_N(P)$. The constant may depend on the finite construction, never on $m$ or the norm. All parameter matrices occurring as factors in error estimates have bounded **operator** norm independently of $m$. No small operator-norm assumption is made on the errors.

We use three elementary facts.

1. For a matrix $T$ with at least as many rows as columns there is an isometry $S$ with $N(T-S)\le N(T^*T-I)$ by singular value decomposition and $|s-1|\le|s^2-1|$. Diagonal contraction of singular values cannot increase the norm by the ideal inequality. Isometries differing by $O(e)$ have range projections differing by $O(e)$.
2. For equal-rank projections $P,Q$, $N(P-Q)\le2N((I-Q)P)$. Indeed $(I-Q)P$ and $(I-P)Q$ have the same singular values by taking orthonormal frame columns for the two ranges and using the singular values of their cross Gram matrix. Expand $P-Q=(I-Q)P-Q(I-P)$.
3. Suppose a new vertex is required perpendicular to two vertices already within $O(e)$ of prescribed planes. Let $T$ concatenate isometries onto those two prescribed planes, with least singular value at least a fixed $\gamma>0$. For the new projection $P$ we have $T^*P=O(e)$ by its edges. If $Q$ is the projection onto the complement of the combined planes then
$$
 (I-Q)P=T(T^*T)^{-1}T^*P=O(e).
$$
Thus $P=Q+O(e)$. In particular at zero error this determines the new plane. By adjoining this normal we can also impose membership in the sum of the two planes.

### The frame

Use the thirteen directions of [Yu and Oh](https://arxiv.org/abs/1109.4396). Start with a triangle of axes $E_i$, $1\le i\le3$. For each $i<j$ take an orthogonal pair $D_{ij}^\pm$ perpendicular to the remaining axis. For each of the four sign triples $s$ with $s_1s_2s_3=1$, use a vertex $B_s$ perpendicular to $D_{ij}^{-s_i s_j}$ for every pair. All these requirements are edges.

Concatenate isometries onto the three approximate axes. Their joint Gram matrix is identity up to $O(e)$ since the off-diagonal blocks are bounded by the edge errors. Correct by fact 1 to orthogonal axes. Likewise project the columns for each pair onto the corresponding sum of two corrected axes, changing them by $O(e)$, then correct their concatenation there to a unitary. Retain the corrected axes and pairs. Write $R_{ij}$ for the reflection with sign spaces $D_{ij}^\pm$ on those two axes and $\pi_{ij}$ for projection onto their sum.

For isometries $b_s$ onto $B_s$ choose $m$-by-$m$ blocks $c_s$ with $\sum b_sc_s=0$, $\sum c_s^*c_s=I$. Indeed the concatenation of the four columns has kernel dimension at least $m$. Put
$$
 w_i=\sum_s s_i b_sc_s .
$$
For distinct $i,j,k$ we have $R_{ij}\pi_{ij}b_s=s_k\pi_{ij}b_s+O(e)$ by the edges to the opposite sign. It follows that $R_{ij}\pi_{ij}w_k=O(e)$, so $w_k$ is supported on its own axis up to $O(e)$. Also $R_{ij}\pi_{ij}w_i=w_j+O(e)$ since $s_i s_k=s_j$. Orthogonality of the constant and three sign characters gives
$$
 b_sc_s=\tfrac14\sum_i s_i w_i,\qquad \sum_i w_i^*w_i=4I.
$$
The three terms in the last sum agree up to $O(e)$ by the reflection identities. Thus $w_i^*w_i=(4/3)I+O(e)$. Project $\sqrt3\,w_i/2$ to its own axis and correct it to an isometry by fact 1. Use these three isometries as coordinates.

In them each reflection exchanges the axes up to $O(e)$ by its action on the corrected columns, so its sign projections are within $O(e)$ of the diagonals $(h,\pm h)$. The formula for $b_sc_s$ gives twice this column product within $O(e)$ of the isometry with blocks $s_i I/\sqrt3$. Since the former has range inside $B_s$, fact 2 gives the same error for the projection onto $B_s$. The frame is now standard up to $O(e)$. The exact standard coordinates satisfy all edges. Its remaining basis freedom is simultaneous identical basis change on the axes by preservation of the diagonals.

### Arithmetic and comparison

Whenever a vertex is required to lie in a coordinate pair use an edge to the unused axis. An approximate such plane is within $O(e)$ of an actual one in that pair by projecting its isometry and applying fact 1. We describe the exact calculations and check their error bounds. In particular every operation works before dividing by conjugation.

* Transfer $(u,v,0)$ in a pair to $(u,0,\pm v)$ by adding the plane $(0,h,\mp h)$ and intersecting the sum with the first and third axes together. Form the perpendicular to the two summands, then the perpendicular to that normal and the second axis. In the first step the two isometries have overlap of operator norm at most $1/\sqrt2$. For the second step a unit on the second axis projects onto the diagonal with length $1/\sqrt2$, so projects onto the normal with length at most $1/\sqrt2$. Both concatenations have least singular value bounded below, as needed in fact 3. Thus one can transfer between pairs, interchange entries via the spare position and change signs independently.
* A unitary input has its plane in the first pair, perpendicular to its sign-changed copy $(u,-v,0)$. For an isometric column $(a,b,0)$ of the plane corrected into that pair the edge gives $a^*a-b^*b=O(e)$. Since $a^*a+b^*b=I$, correct $\sqrt2\,a,\sqrt2\,b$ to unitaries $A,B$ by fact 1. The plane is within $O(e)$ of the graph $[U]=(h,Uh,0)$ for $U=BA^*$. Its auxiliary transfers are also within $O(e)$ of the exact ones for this graph, by reapplying fact 3. At zero error this realizes every unitary uniquely as a plane, and interchange gives the inverse.
* Identity is the positive diagonal. To multiply graphs $[X],[Y]$, sum the planes $(h,Xh,0)$ and $(0,z,Yz)$ and intersect with the first and third axes together. This gives $(h,0,-YXh)$, yielding $[YX]$ by transfer. For addition sum $(h,Xh,0)$ and $(0,Yz,z)$ and intersect with the perpendicular of $(h,0,-h)$. This gives $(h,(X+Y)h,h)$. Add the last axis and intersect with the first pair to obtain $[X+Y]$.

All arithmetic operations have the conditioning required by fact 3 on operator-bounded inputs. In forming each sum, its two parameters have bounded linear recovery maps. Read the first coordinate and subtract $Xh$ from the second for a product, read the two outer coordinates for addition, and subtract the first from the last when adding the last axis. Passing to isometric columns changes these bounds only by factors controlled by the input norms. To intersect, use the perpendicular to the normal of the sum and the normal of the constraint. Restricted to the sum the three constraints read respectively $Xh+z$, $h-z$ up to normalization, and the last coordinate. They have uniformly bounded right inverses by varying the free parameter. Thus by taking adjoints, a unit vector in the constraint normal has projection onto the sum bounded below in length. Its projection onto the normal of the sum has length bounded away from one. This proves the lower singular value bound for the intersection step.

Compare two graphs in one pair by a common perpendicular within that pair, using the spare axis. The perpendicular is forced by the first graph and the axis. The other graph must be within $O(e)$ of the first by fact 3. Closeness of the graph projections of $X,Y$ implies closeness of $X,Y$ with operator bounds fixed. Apply $(-Y,I,0)$ to the graph column $(I,X,0)$, inserting the difference of the two projections since the second range is killed. Conversely a change in matrix by $O(e)$ gives a graph projection change of $O(e)$ by projecting its column off the old graph and using fact 2. These estimates also allow comparison of a computed expression to another at the last step. In particular, if we build every operation exactly on given unitary inputs and their equation residuals are at most $\rho$, the final comparison edges have errors $O(\rho)$ by using the perpendicular determined by the first side.

It follows by finite induction that approximate graph data recover actual unitary inputs with all equation residuals $O(e)$, and every computed vertex is within $O(e)$ of its exact construction on these inputs. For comparison vertices always use the first side. The forward construction also changes by $O(e)$ when the inputs do, by the same perpendicular estimates. Intermediate operator bounds exist because every expression is fixed and the inputs are unitary.

## 3. Building the graphs and proving the dichotomy

Apply the preceding arithmetic to (1) and the relators. Only $w$ varies. For each letter use a new layer of bounded size, carrying forward all generator input planes by comparison to fresh occurrences and updating one partial product. Use fixed initial and final layers for initialization and all remaining operations. Place the input $Z$ in the final layer with a marked positive diagonal in its frame. They are distinct vertices. Use a new frame per layer and match successive frames by edges from each axis to the differently indexed axes in the other, and each pair diagonal to the opposite diagonal. These edges force agreement. Indeed each new axis is perpendicular to the other two axes of the preceding frame, and each new diagonal to the spare axis and the opposite old diagonal. The remaining sign vertices agree by frame rigidity. The same argument by facts 2 and 3 and the frame estimates gives agreement up to $O(e)$ after finitely many steps.

This gives only edges inside layers and between consecutive layers. Thus degree and pathwidth are bounded by absolute constants, using consecutive pairs of layers as bags of a path decomposition. There are linearly many vertices in $1+|w|$, with at least one per letter. The graph family is decidable by enumerating words only up to the input graph order and testing finite isomorphism.

Every exact solution in frame coordinates is obtained from the all-identity tuple by Section 1 and uniqueness of every operation. At multiplicity one all resulting projections are rational, since the planes and normals are rational and orthogonal projection onto a rational subspace is rational by the Gram formula. At every multiplicity this simply amplifies by the identity. The triangle forces dimension at least $3m$. Unit vectors $u_v$ on the real multiplicity-one lines yield the unit vectors $u_v\otimes u_v$ orthogonal on nonedges of the complement with common overlap $1/\sqrt3$ against the vectorized identity divided by $\sqrt3$. This proves the Lovász upper bound three, hence also the Shannon upper bound. The triangle gives the corresponding independence lower bound.

For clarity, fix the first frame to its standard projections over a commutative local Artin real algebra with residue field $\mathbb R$. Use symmetric idempotents of residue rank $m$ with zero edge products. Their images have orthonormal bases by lifting projected residue bases and applying the finite inverse square root series to a Gram matrix congruent to identity. All independent sums in Section 2 remain independent with invertible Gram matrix by reduction. Thus a common perpendicular is still uniquely determined, since its columns span the complementary module after reduction and therefore over the local ring. Matched axes and diagonals are forced, and the sign spaces $B_s$ are forced by the pairwise sign equations on their coordinates. The unitary input calculation now gives orthogonal matrices exactly by the two Gram identities. Graph arithmetic and comparisons work unchanged by the explicit formulas. The reduction of $Z$ is identity, so $I+Z$ is invertible. The relations force $Z=I$ and then $U=I$ for every other input. All projections therefore equal their constant lifts.

If $w=1$, Section 2 recovers unitary inputs of residual $O(e)$ and Section 1 puts every one within $O(e)$ of identity. The forward estimates now place every vertex within $O(e)$ of the exact all-identity construction in the aligned coordinates. This proves the simultaneous linear bound.

If $w\ne1$, use the real tuples of Section 1 and build all vertices as in Section 2. The edge errors tend to zero in operator norm. The two marked projections for $Z$ and the positive diagonal are the opposite diagonals, whereas they agree in every exact solution. Their difference has $2m$ singular values equal to one and the rest zero. For any normalized unitarily invariant norm we have
$$
 \operatorname{Tr}|T|/(3m)\le N(T)\le\|T\|_{\rm op}.
$$
The lower bound follows by averaging all permutations of the diagonal of singular values, the upper by contraction. Thus in every norm the marked projections are at distance at least $2/3$, giving the asserted distance from exact solutions by the triangle inequality.

Trivial words are precisely the stable instances. Enumerating their graphs and allowing relabelling gives the enumeration upper bound. Hardness follows by the word reduction. Finally suppose there were a computable positive rational tolerance by graph order guaranteeing $d_N(P)<1/4$ on stable graphs whenever $e_N(P)$ is below the tolerance. One could enumerate the unstable instances by testing successive multiplicities for real tuples with operator-norm error below that tolerance and marked projections at normalized trace-norm distance greater than $1/2$. These are finite real closed field tests, using a singular value decomposition for the norm constraints. Such a tuple contradicts the guarantee on stable instances even for a noncomputable norm family, by the two bounds just proved. Unstable instances always give one. This would decide the word problem. The same argument applies to a positive computable real tolerance by taking a smaller rational one.
