# Arbitrary involutions and rank strata of two-term vector discrepancy

Put a unit vector $u_j\in S^{r-1}$ on each column of a real matrix $M$ and let
$$
D_M(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2.
$$
Write $X_r(M)$ for the minimum space modulo simultaneous rotations $SO(r)$ with the quotient of the product topology. Its involution is given by any orientation-reversing orthogonal transformation.

**Theorem 1.** Fix $r\ge6$. The spaces $X_r(M)$ for finite or countable matrices with at most two nonzero entries in each row realize **every nonempty compact metrizable space with a continuous involution**, with no restriction on the fixed set. The realization can have all of the following properties.

* Every column has Euclidean norm one and bounded support. All entries belong to a fixed finite set of nonnegative rational numbers. The support bound and positive rational minimum are absolute.
* At each fixed point the vectors span dimension $r-1$, and elsewhere they span dimension $r$.
* Finite simplicial complexes with simplicial involutions have finite realizations.

The rank assertion also describes the matrix at one dimension lower. If the involution on $X$ has fixed set $F\ne\varnothing$, then the **same** minimum occurs in dimension $r-1$ and its space modulo all orthogonal transformations in that dimension is homeomorphic to $F$. If $F=\varnothing$, the minimum strictly increases in dimension $r-1$. Indeed a configuration of rank below $r$ admits a reflection fixing all its vectors, while a spanning configuration has trivial pointwise stabilizer. Embedding a configuration in one more dimension identifies its orthogonal orbit with the corresponding rotation orbit there. Compactness gives the assertions, including attainment by lower semicontinuity.

**Theorem 2.** The construction can simultaneously realize any diagram over a countable category of such involutive spaces and equivariant continuous maps. For an arrow $a:p\to q$ the map on minimum spaces is induced by a function $j_a$ from the columns at $q$ to the columns at $p$, by reading the corresponding vectors. These functions satisfy $j_{ba}=j_a j_b$ and the identity laws literally. For a finite category of finite simplicial complexes, simplicial involutions and equivariant simplicial maps all matrices can be finite.

Thus for any closed subset $F$ of a nonempty compact metric space $B$, the quotient by all orthogonal transformations can be $B$ with lower rank exactly over $F$. Use the double of $B$ obtained by gluing two copies along $F$ with its exchange involution. This is compact metrizable, for instance by taking distances between copies through $F$ when $F$ is nonempty. The construction is functorial for maps sending each specified closed subset into the next.

Width one makes all configurations minimizing. The free case of the first theorem was treated in *Every free involution at row width two*. That construction required an inequality ensuring at least one nonzero odd coordinate. At a fixed point all such coordinates must vanish. We replace the comparison and projection operations themselves so they remain unique on the fixed set. The diagram argument uses the indexing by arrows of *Persistent planar minima over finite categories*, here solely at the exact bound. For background on realization by geometric constraints see [Kapovich and Millson](https://arxiv.org/abs/math/9803150) and [King](https://arxiv.org/abs/math/9807023).

## 1. Comparing Gram entries without a nonvanishing assumption

Begin with pairwise inner product equalities and inequalities using only a fixed finite list of rational constants. Use an ordered orthonormal frame of $r-1$ units, five of which are called $e_0,e_1,e_2,P,Q$. Keep every new unit perpendicular to the remaining frame units. Fixing the frame at standard coordinates removes rotations uniquely and continuously by completing it to an oriented orthonormal basis. Write $H$ for the last axis. Reflection then negates the $H$ coordinate. Logical units lie in $\langle e_0,e_1,e_2,H\rangle$ by orthogonality to $P,Q$.

Given any logical units $u,v,w,z$, impose
$$
u\cdot v=w\cdot z
\tag{1}
$$
as follows. Introduce orthonormal $T,S$ perpendicular to $e_0,e_1,e_2$ and to these four inputs. Thus their only possible coordinates are along $P,Q,H$. Require $Q\cdot T\ge0$. Use the following three choices of $(A,B)$ in successive tests,
$$
(P,T),\quad (Q,S),\quad
\left((3P+4Q)/5,(3T+4S)/5\right).
$$
The indicated linear combinations are forced uniquely by prescribing their projections onto two orthonormal units. In each test introduce the units
$$
(3u+4A)/5,\quad(3v+4B)/5,\quad
(3w+4A)/5,\quad(3z+4B)/5
$$
in the same way. Impose orthogonality of the first pair and of the second pair. This gives
$$
A\cdot B=-\tfrac9{16}u\cdot v=-\tfrac9{16}w\cdot z=:c
$$
since both $A,B$ are perpendicular to the inputs. Thus (1) holds.

Conversely the three tests force
$$
P\cdot T=Q\cdot S=c,\qquad P\cdot S=-Q\cdot T .
$$
The projections of $T,S$ onto the $P,Q$ plane are orthogonal and have the same length. Their remaining components are in just one dimension, perpendicular to each other with equal lengths, so both vanish. The sign condition gives $Q\cdot T=\sqrt{1-c^2}$. Therefore (1) gives exactly one choice of all extra units, continuously, even when every input lies in the frame. These comparisons will be used on logical units only, never recursively on their own mixed auxiliaries.

## 2. Keeping arithmetic in the frame

We next force a logical unit $V$ to have zero $H$ component **without imposing this on the input variables**. The issue is that $H$ is an axis of the coordinate description and cannot be used as a fixed column.

For a coordinate $b=V_i$ on one of the first three axes we can form two units in the $e_1,e_2$ plane with inner product $2b^2-1$. Indeed take logical units $A,B$ with zero $e_0$ coordinate, require
$$
A_1=b,\qquad A_2\ge0,\qquad B_1=-A_2,\qquad B_2=A_1,\qquad A\perp B .
$$
Coordinate equalities are instances of (1), using opposite units for signs. As before the two projections have equal length and are orthogonal, so both hidden coordinates vanish. Introduce $A'$ with the first two planar coordinates $b,-A_2$ and zero $e_0$ coordinate. Its norm then forces its hidden coordinate zero too. We have $A\cdot A'=2b^2-1$. All choices are unique, even at $b=\pm1$.

Introduce two further logical units with respective first three coordinates
$$
(V_0,-V_1,-V_2),\qquad (-V_0,V_1,-V_2).
$$
The original unit and these two have hidden coordinates of equal absolute value. Any pair agrees in one displayed position and formally reverses the signs in the other two. For that position $i$ require the full inner product of the pair to equal $2V_i^2-1$ by the preceding construction and (1). If the hidden coordinates of a pair are $h,h'$, the actual inner product is $2V_i^2-1+h^2+hh'$. Thus when nonzero the two hidden coordinates must be opposite. This is impossible for three pairwise opposite nonzero real numbers. Hence $V$ has zero hidden coordinate. Conversely for every such $V$ these extra units exist uniquely. This argument makes no assumption that there is a nonzero hidden coordinate anywhere in the system.

## 3. Invariant arithmetic and the space of inputs

An even scalar in $[-1,1]$ can now be represented by the first planar coordinate of a unit in the $e_1,e_2$ plane with nonnegative second coordinate. Use Section 2 and zero $e_0$ coordinate. The same procedure represents any requested value of a logical inner product, by (1). Each representation is unique for the specified value. The terminology even means unchanged by reflection.

To multiply $p,q$, take the inner product of
$$
p e_1+\sqrt{1-p^2}\,e_2,\qquad q e_1+\sqrt{1-q^2}\,e_0 .
$$
These units are forced in the same way using the indicated axes. For averages take fixed $R_\pm=(3e_1\pm4e_2)/5$. Use additional units $V_p,V_q$ forced on $e_1,e_0$ as for the second factor above. Require a unit $U$ in the three fixed axes with $U_0\ge0$ and
$$
U\cdot R_+=V_p\cdot R_+,\qquad U\cdot R_-=V_q\cdot R_+ .
$$
Thus $U_1=(p+q)/2$ and $U_2=3(p-q)/8$. Existence and uniqueness follow from $U_1^2+U_2^2\le ((p+q)^2+(p-q)^2)/4\le1$ and the sign of $U_0$. Negatives use opposite units. The frame gives zero and one. So every rational polynomial sign test is possible. Compute the monomials by products and test the sign of their binary average with signed integer multiplicities after clearing denominators and padding by zeros to a power of two. Vanishing is likewise a sign test in both directions.

An odd input $x_i\in[-1,1]$ uses a logical unit $O_i$ with zero $e_1,e_2$ coordinates and nonnegative $e_0$ coordinate. In frame coordinates it is exactly $s_i e_0+x_i H$, where $s_i=\sqrt{1-x_i^2}$. Thus in any polynomial we can substitute
$$
x_i x_j=O_i\cdot O_j-s_i s_j.
$$
This permits testing every polynomial invariant under negation of all odd inputs simultaneously, since every monomial has even total degree in those inputs. The substitution is symbolic and the bounds apply to the individual factors before signed averaging.

For a compact metrizable space with involution choose a countable collection of continuous functions to $[-1,1]$ separating points. Include the even and odd parts of each. This gives an equivariant embedding into a product cube with even coordinates $a$ and odd coordinates $x$. The collection of all $a_i$ and all $x_i x_j$ determines a point of the cube up to the involution. Indeed any nonzero $x_i$ determines every other odd coordinate once its sign is fixed, and if all squares vanish the tuple is fixed. The image in these invariant coordinates is compact. Its complement is a countable union of open balls with rational data on finite coordinate sets. Require each corresponding squared distance to be at least the squared radius. These invariant polynomial tests describe precisely the desired subset, since the subset is invariant.

In the finite simplicial case use barycentric coordinates. For every pair of exchanged vertices take their total mass $a_i$ and their difference $x_i$, requiring $a_i\ge0$ and $a_i^2\ge x_i^2$. For each fixed vertex take its nonnegative mass as an even coordinate. Require the total mass to be one. Substitute the original masses $t_v$ as the corresponding even coordinates or $(a_i\pm x_i)/2$. For each nonface $F$ impose
$$
\prod_{v\in F}t_v+\prod_{v\in \tau F}t_v=0 .
$$
Both summands are nonnegative, so the support is exactly constrained to be a face. The displayed polynomial is invariant. This gives finitely many tests.

At a fixed point every odd coordinate is zero and every input and auxiliary unit lies in the frame by Sections 1 and 2. Conversely any nonzero odd coordinate supplies the final dimension. All auxiliary choices are continuous in the inputs.

## 4. Diagrams and physical columns

For an arrow of involutive spaces we can impose its graph as a condition on the source and target variables. In the countable model the graph is compact and invariant, so the same rational ball tests apply. For a simplicial map require each target barycentric coordinate to be the sum of those over its inverse image of vertices. Squaring the errors and summing gives one invariant polynomial condition because the involution permutes the equations.

For a diagram use at $p$ one block of input and test variables for every arrow $h:p\to q$, including the identity, using the space at $q$ as template. For every composable $a:q\to s$ impose the graph condition for $a$ on the blocks $h,ah$, placing all its extra variables in block $h$ under the label $a$. Use one frame at $p$, shared across all blocks. Keep templates even when two blocks in a test coincide. In particular do not identify distinct occurrences of any auxiliary operations. A redundant test comparing identical units may be omitted as a constraint, keeping its auxiliary units if it has any. All choices are then determined by the input at the identity block, by the composition law. Conversely every input there gives the corresponding full tuple.

In a map along $b:p'\to p$ read block $h$ at $p$ from block $hb$ at $p'$, preserving internal labels. The graph calculation on $h,ah$ is read from that on $hb,ahb$. The frames correspond by their fixed names. This reindexing gives the required map on solutions by uniqueness of all the extra units. The prescriptions compose literally, even when block labels merge.

We detail the physical conversion to preserve these exact maps. For an inner product constraint on $X,Y$ with rational threshold $|c|<1$, take rational $s$ close to $-c$ on either side and set
$$
b=-2(s+c)/(1+s^2+2sc),\qquad a=1+sb .
$$
Then $a^2+b^2+2cab=1$. We may take $a>0$ with $|a|,|b|\le2$ and either sign of $b$. Thus $\|aX+bY\|\le1$ gives either inequality and the pair gives equality. Opposite or identical units are enforced by $\|2X\pm Y\|\le1$. The set of coefficients is finite and absolute because the polynomial coefficients were handled by repetitions and averages. Include a singleton test of weight one.

Give **every** variable the same number of positive and negative copy pairs, indexed from one, using one pair per occurrence and leaving any others spare. For finite diagrams of finite tests take the maximum occurrence count over the entire diagram, at least one. In the countable case allow countably many pairs per variable. Force each pair to be opposite by the test $\|2X+Y\|\le1$. Use it also between the positive copy at one index and the negative copy at the next. Read each signed term by its absolute coefficient on the appropriate copy. Every column is in at most three rows. Express its deficit in squared norm from $16$ as a sum of four rational squares by clearing denominators and applying the four-square theorem. For every summand $h^2$ add sixteen private singleton rows of weight $|h|/4$, omitting zeros. These weights are at most one. There are only finitely many deficits, so fix one choice for each. Divide the matrix by four. This gives unit columns with at most $67$ nonzero entries. The minimum is $1/4$ by the original singleton and existence of solutions.

The column functions simply retain the copy index and sign under the reindexing of variables. At the minimum the copies are forced, so every such function acts as prescribed and all equations of column functions hold exactly. This statement concerns exact solutions only. It does not require row-by-row preservation at larger slack.

Finally fixing the ordered frame gives the stated continuous bijection from each original space to the corresponding rotation quotient. This is a homeomorphism by compactness and the Hausdorff property. It sends the prescribed involution to reflection, and the preceding block formula makes it natural for the entire diagram. This proves both theorems. $\square$
