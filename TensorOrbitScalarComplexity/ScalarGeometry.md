# Every stabilizer period in logarithmic dimension

For a complex tensor cube $T$ of side $N$ put
$$
 \chi(A,B,C)=\det A\det B\det C,\qquad
 P(T)=\chi(\operatorname{Stab}_{\mathrm{GL}_N^3}(T)).
$$
The factors are labelled. The order of $P(T)$ is the stabilizer period in the terminology of [Bürgisser and Ikenmeyer, §4](https://arxiv.org/abs/1511.02927).

**Theorem.** Every integer $m\ge2$ occurs as the exact stabilizer period of a zero-one tensor cube of side $N=O(\log m)$ with closed special-linear orbit. Each coordinate slice in every direction has two or three nonzero entries. The support is connected and no two entries share two indices. The tensors can be constructed deterministically with polynomial bit cost in $\log m$.

The dimension order is optimal by the [general upper bound](ScalarCompression.md). The result improves the quadratic side length in the [earlier construction by products of pencils](../ComplexSpecialLinearTensorOrbits/ComplexStructure.md). Closedness and the exact period concern a single tensor with no extra structure marking its support.

The group $\{t:tT\in\mathrm{SL}_N^3 T\}$ is exactly $\mu_{Nm}$. Dividing a stabilizing triple by determinant roots gives the inverse character as the $N$th power of the resulting scalar. The centers give all choices of root, and the converse follows by correcting a special linear transformation by a scalar. Thus any homogeneous invariant nonzero at $T$ has degree divisible by $Nm$. More generally, if two homogeneous polynomials of different degrees restrict to the same nonzero function on this special linear orbit, the degree gap is at least $Nm$. Evaluate at a point of nonvanishing and all its scalar translates in the orbit. This obstructs bounded-degree constructions of the scalar by such coincidences. It gives no lower bound against general arithmetic circuits.

## 1. Prescribing a denominator

Use a strictly increasing addition chain $1=k_1<\cdots<k_s=m$ obtained by reading binary digits, doubling and optionally adding one. Introduce variables $x_i$ for $i<s$. For each step $k_i=k_j+k_h$ with $1<i<s$ impose
$$
 x_j+x_h+y_i=1,\qquad x_i+y_i=1.
$$
For the last step impose $x_j+x_h=1$. The unique real solution has $x_i=k_i/m$ and $y_i=1-k_i/m$, all strictly between zero and one. Every variable occurs. Repetitions count as separate occurrences. We allow one further equation $x_1+y_*=1$ with a fresh variable, as specified below.

Turn these equations into a tripartite hypergraph. Its vertices are equations of three colors, and its hyperedges will be called entries. An entry meets one vertex of each color. A weighting sums to one at each vertex.

Make three copies of each equation, one per color. For a variable with $d$ occurrences create $3d$ entries $t_{ij}$, where $i\in\mathbb Z/3$ is the copy color and $j\in\mathbb Z/d$ indexes occurrences. At the external equation of color $i$ place $t_{ij}$ in its assigned occurrence. Introduce $2d$ further entries $u_j,v_j$. Add separate degree-two vertices imposing
$$
 t_{ij}+u_j=1\quad\text{in color }i+1,\qquad
 t_{ij}+v_{j+\delta_i}=1\quad\text{in color }i+2,
$$
where $\delta_0=1$ and $\delta_1=\delta_2=0$. Here entries also denote their weights. Each entry has one incidence per color. The internal degree-two vertices connect all entries for this variable, since they link $u_j$ to both $v_j$ and $v_{j+1}$. They force all $t$ weights to equal the variable and all $u,v$ weights to equal its complement. Thus the weighting is unique and positive, with least common denominator $m$. Each color has the same number of vertices, namely the number of external equations before copying plus twice the total number of occurrences.

For odd $m$, require an odd number of entries of weight $1/m$. Adding the optional equation toggles this parity. It adds three such entries for the new occurrence of $x_1$ and two for the complementary entries of $y_*$. The other new entries have weight $1-1/m$. Choose whether to include that equation accordingly.

## 2. Removing short cycles while keeping the equations

The incidence graph has one node per entry and one per vertex, with an edge for each incidence. It is simple, bipartite and of maximum degree three. We pass to a cover of bounded odd degree with girth greater than twelve. Crucially, the internal connected graph for each variable must stay connected over that variable.

Start with girth at least four. In each of two rounds use a fixed odd prime $p>2^{14}$. Orient edges arbitrarily and give each a label in $\mathbb Z/p$, negated on reverse traversal. Require nonzero signed sum on every simple cycle of length at most twelve and on one selected simple cycle in each variable's internal graph. Such an internal cycle exists since that graph is finite with minimum degree two. The selected cycles for different variables are disjoint. The number of constraints through any edge is less than $p$, by counting paths after that edge with at most eleven further steps and two forward choices at each step, plus the one selected cycle. Assign labels greedily. Each constraint whose last edge is being assigned excludes just one value.

Lift each node to $p$ copies, with an oriented edge labelled $a$ joining copy $j$ to copy $j+a$ at its other end. Every internal graph remains connected since the selected cycle generates all sheet translations. In the new graph a simple cycle projects to a cyclically nonbacktracking closed walk. At length less than twice the previous girth this must be a simple cycle, since a repeated vertex splits the walk into two nonempty closed walks each containing a cycle. A simple cycle of length at most twelve cannot lift with the same length by the label constraints. Thus the first round gives girth at least eight and the second gives girth greater than twelve.

Keep all colors and incidences in the cover. Within each variable, connectedness still forces all terminal entries to have one common weight and all complementary entries the opposite weight summing with it to one. The lifted external equations therefore give precisely the same system. The number of entries of each weight is multiplied by an odd integer. The graph stays connected, since the addition chain connects all variables through its equations. Its size is linear in the original chain length. The fixed constants are large, but the two lifts, bounded-length cycle enumeration and internal cycle selections all have polynomial bit cost.

## 3. Closed orbit and the diagonal character

Let $Q$ be the vertex-by-entry incidence matrix of this final support. Write $w$ for the unique positive weighting. The columns of $Q$ are linearly independent, since a real kernel vector would allow small perturbations of the strictly positive solution to $Qw=\mathbf1$.

Take the tensor $T$ with ones on the support and zeros elsewhere. By applying positive diagonal matrices we can replace its entries by $\sqrt{w_e}$, since $Q^t$ is surjective on real vectors and we may solve for the logarithms. Call this tensor $T_0$. The character image is unchanged under conjugation of the stabilizer. Closedness of the special linear orbit is also unchanged by a general linear basis change, by normality.

The three Gram matrices of the flattenings of $T_0$ are identity matrices. The diagonal entries are the prescribed sums. Off-diagonal entries vanish since sharing two indices would give an incidence cycle of length four. The Kempf–Ness theorem now gives closedness.

On the diagonal stabilizer the order of the determinant character is the least positive integer $k$ with $k\mathbf1\in Q\mathbb Z^{\mathrm{entries}}$. Indeed the stabilizer is the kernel of the torus map with exponent matrix $Q^t$, and the characters trivial on the kernel are precisely the integer span of the columns, by Smith normal form. By uniqueness the only rational candidate for the coefficient vector is $kw$. Hence the diagonal image is exactly $\mu_m$.

## 4. Recovering the coordinate lines

We show that every unitary stabilizer of $T_0$ is monomial. Fix any color, say the first. A contraction by a covector gives a matrix on the two other colors. The covector lines giving rank two are precisely the coordinate lines of degree-two vertices.

In fact each single slice is a matching in the bipartite graph on the other colors, and different slices are edge-disjoint. Two different slices share at most one endpoint in total. Two shared endpoints would give two distinct paths of length four in the incidence graph between the first-color vertices, producing a cycle of length at most eight. Thus the union of any two slices contains a matching of size three, since each has at least two edges. The bipartite graph on the other colors has no cycles of length four or six, as these would give incidence cycles of length eight or twelve. Consequently the three matched rows and columns have a unique perfect matching on their induced subgraph. In any contraction using both slices with nonzero coefficients the corresponding three-by-three minor is nonzero, even in the presence of further slices. This proves the assertion about rank two.

A unitary stabilizer therefore permutes the degree-two coordinate lines in each color and preserves their orthogonal complement. Each entry meets at most one degree-three vertex because all internal vertices have degree two. For a degree-three line choose an incident entry and contract the two other modes at its two degree-two coordinates. The output is a nonzero vector on that line, since no pair of indices repeats. Equivariance and the already established permutations on degree-two lines imply that the image of this vector is again on a coordinate line. Orthogonality makes that line degree three. This proves monomiality.

It suffices to control unitary stabilizers. To see this directly, write a stabilizing triple in polar form $U\exp H$, with $H$ a triple of Hermitian matrices. The function $s\mapsto\|\exp(sH)T_0\|^2$ is convex by diagonalization and has equal values at zero and one. Its derivative at zero is twice the sum of the three traces, by the identity Gram matrices. Thus $\log|\chi(U\exp H)|\le0$. Applying the same reasoning to the inverse gives equality. The convex function is constant on the interval, and the second derivative at zero shows that $H$ acts infinitesimally by zero on $T_0$. Hence $U$ itself stabilizes $T_0$ and has the same determinant character.

## 5. Excluding the extra sign

A unitary monomial symmetry induces a color-preserving permutation of the support preserving all weights by absolute values. Its permutation matrices alone fix $T_0$, so its character belongs to $\mu_m$ up to the product of their signs. For even $m$ this is sufficient.

Suppose $m$ is odd. The finite color-preserving weight symmetry group has no nonidentity involution. Indeed an involution fixes at least one entry of weight $1/m$ by odd cardinality. A fixed entry fixes each of its three incident vertices because colors are labelled. Through a degree-two vertex this fixes the other entry as well. Thus one fixed entry fixes its entire variable's internal graph pointwise.

Every entry of weight $1/m$ belongs to the variable $x_1$ or to a variable connected to it through degree-two equations. The only other possibilities are an $x_i$ with $k_i=m-1$ via a complementary entry, its $y_i$, or the optional $y_*$. For the binary chain with odd $m$ the penultimate value is $m-1$ and the last equation is $x_{s-1}+x_1=1$. The equation $x_{s-1}+y_{s-1}=1$ connects the remaining variable.

It follows that all entries for $x_1$ are fixed. Induct along the chain. In every lifted copy of a ternary addition equation both input entries are already fixed, even when the input variable occurs twice. The third entry is therefore fixed. Propagating through its internal graph and the complementary degree-two equation fixes the new output variable in full. This fixes every entry and hence every incident vertex. The putative involution is the identity.

By Cauchy's theorem the permutation group has odd order. Its sign character is trivial, so the full stabilizer image is exactly $\mu_m$ also for odd $m$. This completes the proof.
