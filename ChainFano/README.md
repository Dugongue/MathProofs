# Lines through a third point, reducible conics and trees of junctions

Let $Y=V(f)\subset\mathbf P^{n-1}$ be a smooth cubic in characteristic zero, with symmetric polarization $T$. A line between two points will mean a line contained in $Y$. We distinguish the full degree-two evaluation fibre from its boundary, and then treat trees of arbitrary size.

## 1. The complete degree-two fibre

Take two rational points $p,q$ over the ground field, distinct and not joined by a line. Write $L=\langle p,q\rangle$ and
$$
 Y\cap L=p+q+r
$$
as a divisor on $L$. The residual point $r$ is rational and may equal one of the two marks.

**Proposition.** There are natural isomorphisms over the ground field
$$
 \overline{\mathcal M}_{0,2}(Y,2)_{p,q}
 \simeq \{\text{lines on }Y\text{ through }r\}
 \simeq V(Q_r,C_r)\subset\mathbf P^{n-3}.
$$
The fibre is a scheme, and the locus of singular source curves is a quadric section isomorphic to the [common junction scheme](../JunctionFano/README.md). The last assertion about the locus is scheme-theoretic, using the nodal boundary.

In particular for $n\ge11$ and second fundamental rank at least six everywhere, the full fibre is a geometrically integral terminal Fano complete intersection of type $(2,3)$ with dimension $n-5$ and anticanonical class $(n-7)H$. Under the uniform full contraction rank bound $34$ of the junction theorem for two points and discrepancy bound two, the boundary is itself a geometrically integral terminal Fano complete intersection of type $(2,2,3)$, with dimension $n-6$ and anticanonical class $(n-9)H$.

### Proof by residual curves

Every geometric stable map in this fibre is an embedding of a plane conic. An irreducible map onto a line or two components with the same image line would join $p,q$. Two distinct image lines must meet, with one marking on each away from their intersection. Contracted tails would need both markings and would give equal values. A contracted bridge would need a mark and would put both values on one image line. More explicitly a contracted subtree with $a$ attachments and $b$ markings needs $a+b\ge3$ by stability, and here $a\le2$. Thus there are no contracted components. The irreducible case is a smooth plane conic by the complete linear series of degree two, and in the reducible case the node maps to the transverse intersection in the plane. There are no automorphisms.

These descriptions work in families. The map to the relative projective space is a closed immersion by properness, fibrewise closed immersion and Nakayama applied to the resulting finite morphism. The pushforward of the degree-two bundle is locally free of rank three by vanishing of first cohomology on both kinds of conic. The ambient linear forms surject onto it fibrewise, hence give a unique relative plane. In that plane the image is cut by a relative quadratic equation, as is seen by taking the kernel of restriction of quadrics to the conic, of rank one by base change, and applying Nakayama to its ideal. The two fixed sections determine the markings uniquely.

In any such plane the restriction of $f$ is nonzero on $L$ and factors as the conic equation times a linear equation. On $L$ the conic cuts out $p+q$, so the residual line passes through $r$. Conversely a line on $Y$ through $r$ spans a plane with $L$ because $L$ is not contained in $Y$. Dividing the plane cubic by the line gives a conic meeting $L$ in $p+q$. This conic is reduced and smooth at both marks, since its restriction to $L$ has simple roots. These operations are inverse over arbitrary test schemes. The divisions are divisions by local generators of relative Cartier ideals. On $L$ the relevant factors are fixed binary forms times units, so cancellation is valid even over nonreduced bases. The argument includes tangency of $L$ at either mark.

For the last presentation take a vector representative of $r$, also called $r$, and a complement $E$ to its span in the affine tangent hyperplane. A line through $r$ has direction $[y]\in\mathbf P(E)$ and lies on $Y$ exactly when
$$
 Q_r(y)=T(r,y,y)=0,\qquad C_r(y)=f(y)=0.
$$
The terminality and integrality follow from [one-point evaluation, §§1–2](../PointedCubicFibres/README.md). Indeed the incidence in the second vector is the product of an affine line with the affine cone of these directions, and the punctured cone is locally a multiplicative group bundle over the direction scheme. Alternatively this is the one-point degree-one stable-map fibre. Adjunction gives the stated class.

### The boundary equation

Use plane coordinates $up+vq+wy$ for a representative $y$ of the line direction just chosen. These are independent because $y$ is independent of $r$ and a line on $Y$ cannot be $L$. Write $f(up+vq)=uv(Au+Bv)$ with $(A,B)\ne(0,0)$. The residual line through $r$ and $y$ has equation $Au+Bv=0$. The plane equation therefore reads
$$
 (Au+Bv)\big(uv+\alpha uw+\beta vw+\gamma w^2\big)=0.
$$
Here $\alpha,\beta$ are linear in $y$ and $\gamma$ is quadratic, by comparing powers of $w$ and dividing by the fixed linear form. This holds in the homogeneous coordinate ring of the direction scheme. Completing the product gives
$$
 (u+\beta w)(v+\alpha w)+(\gamma-\alpha\beta)w^2=0 .
$$
Thus $\gamma-\alpha\beta$ is the nodal smoothing parameter in the chart $w=1$. Its zero scheme parametrizes the two lines with unique junction $[-\beta:-\alpha:1]$ in these plane coordinates. Conversely a junction gives the plane and the two lines scheme-theoretically, since it cannot lie on $L$ in any geometric fibre. Their union gives the inverse family. Under the full rank hypothesis the dimensions follow from the junction theorem, since the two tangent hyperplanes are independent. Indeed proportional gradients force both mixed coefficients on $L$ to vanish.

## 2. What the rational decision problem detects

On the [high-rank universal cubic](../HighRankUniversalCubic/README.md) over $\mathbb Q$, take full contraction rank at least $34$. For **every** rational pair as in §1 the full fibre has a rational point. The [rational three-line theorem](../LinesAndFieldsOnCubics/RationalCubic.md) supplies a rational line through $r$ by joining it to any different rational point and taking the first nonconstant step. The point $r$ and such a line can be taken of polynomial height in the endpoint heights. Indeed $r$ has a fixed rational formula from the binary cubic on $L$, and one can choose the auxiliary point from a fixed pair of distinct rational points. The residual conic also has polynomial height in plane and equation coordinates by the fixed-degree operations above on finitely many charts.

Under the integer-definition hypothesis in the [junction theorem](../JunctionFano/README.md), deciding whether this fibre has a rational point **on its nodal boundary** is computably enumerable complete on the prescribed family of marks. A rational reducible member splits rationally because the two distinct rational smooth marks lie on different components. For a negative instance every rational member is a smooth conic. Thus the ordered-field inequalities used to isolate rational junctions cannot force every rational conic to be reducible. In particular the two-point boundary obstruction does not yield an obstruction to existence of a rational degree-two stable map.

## 3. Arbitrary trees with one or two fixed vertices

A finite tree has vertices labelled by points of $Y$. For each edge require the two mixed coefficients of $f$ on its endpoints to vanish, allowing coincident labels. Prescribe one or two vertex values. In the two-vertex case assume the prescribed values are distinct and not joined by a line, and the prescribed vertices have graph distance at least two. Let $v$ be the number of free vertices, $e$ the number of edges and $d_i$ the valency of free vertex $i$. Denote by $H_i$ its hyperplane class.

**Tree theorem.** Suppose the rank of $T(z,-,-)$ is at least $88$ for every nonzero geometric vector $z$. The projective labelling scheme is a geometrically integral terminal complete intersection in $(\mathbf P^{n-1})^v$, of dimension and anticanonical class
$$
 (n-2)v-2e,\qquad \sum_{i\ \mathrm{free}}(n-3-3d_i)H_i.
$$
In particular it is Fano if $n>3(1+\max_i d_i)$ for nonempty free set. This includes paths of every length with the same rank hypothesis. With just one prescribed vertex, $n\ge11$ and second fundamental rank at least six suffice. The theorem concerns labellings, allowing collapsed edges. It does not identify an arbitrary tree of labellings with a space of stable maps.

### The path between two prescribed vertices

For one free interior vertex this is §1 and the junction theorem. Suppose there are $k\ge2$ free interior vertices in order. First impose the two endpoint linear equations, leaving vector spaces $W_i$ of dimension $n$ except for $W_1,W_k$ of dimension $n-1$. There remain $k$ vertex cubics, $2(k-1)$ mixed cubics between free neighbours and the two endpoint quadrics. We prove the affine complete intersection assertion for this system, including zero vectors.

Use the finite-field specialization of [the junction theorem, §§1–3](../JunctionFano/README.md), at a fixed length $N$, over $A=\mathbb F_q[t]/(t^N)$ with top-coefficient trace. Preserve all full contraction ranks by projective incidence. Put $R=86$, so restriction of any nonzero contraction to any $W_i$ has rank at least $R$. Give each equation a multiplier in $A$, of conductor $N$ minus its capped order. Group the cubic terms at index $i$ as
$$
 u_i f(x_i)+\sum_{j\sim i\ \mathrm{free}} u_{ij}T(x_i,x_i,x_j).
$$
Let $L_i$ be the maximum conductor in the group, $B=\sum_i L_i$ and $L=\max_i L_i$. For the two endpoint quadratic multipliers write $H_1,H_k$ for their conductors and $J=(H_1-L)_++(H_k-L)_+$. With these data fixed the number of multiplier choices is at most
$$
 q^{3B+2L+J}\le q^{5B+J}.
 \tag{1}
$$

For the normalized sum $S$ of the combined phase, two differences give
$$
 |S|\ll q^{-RB/12}.
 \tag{2}
$$
Here are details of the uniformity in path length of the exponent. As in the junction proof, $|S|^4$ is bounded by the probability that the polar matrix of the cubic phase at the first shift $y$ kills the second shift, using the perfect trace pairing. Select a residue class of indices modulo three carrying at least $B/3$ of the sum of conductors. The principal submatrix on those indices is block diagonal because only neighbours interact. Its $i$-th block, up to a unit scalar, is $T(z_i,-,-)|_{W_i}$ with
$$
 z_i=3u_i y_i+\sum_{j\sim i\ \mathrm{free}} u_{ij} y_j .
$$
The selected blocks involve disjoint sets of first-shift variables. For $L_i>0$ remove $t^{N-L_i}$ from $z_i$. The resulting vector modulo $t^{L_i}$ has at least one input with unit coefficient, varying over a space of dimension at least $n-1$. Hence order at least $a$ has probability at most $q^{-(n-1)a}$ for $0\le a\le L_i$, by conditioning on the other inputs. At order $a<L_i$ a unit minor of size $R$ after removing that order gives at least $R(L_i-a)$ scalar conditions on the second shift in this block. The same bound with zero conditions applies at the capped order. The full matrix has rank at least that of the principal submatrix over the ground field. Averaging the kernel probability thus costs a factor at most $(L_i+1)q^{-RL_i}$ per selected block, independently. This proves (2).

Shifts in $t^L$ kill the cubic part. The one-difference estimate of the junction proof on the two separate endpoint blocks gives
$$
 |S|\le q^{-RJ/2}.
$$
Combining the estimates with exponents $84/86$ and $2/86$ gives $|S|\ll q^{-7B-J}$. For $B>0$ the saving after (1) is at least two. When $B=0$ and the multipliers are nonzero use just the second estimate, with $J\ge1$.

By orthogonality the solution count is $q^{ND}+O(q^{ND-2})$ for affine expected dimension $D=\sum_i\dim W_i-3k$. The dimension, irreducibility, singular-centre subtraction and normality arguments of [the linear bound, §6](../LinearCubicBound/README.md) apply without change. In particular length two bounds the singular codimension at length one, and the count at each length gives codimension at least two over the singular locus. The affine scheme is integral and terminal.

The open where all vectors are nonzero is nonempty. For each index individually one may set the other vectors to zero and use the adjacent prescribed endpoint there, or any point of $Y$ for a strictly interior index. Irreducibility permits simultaneous nonvanishing. Passing to projective factors is locally removing a product of multiplicative groups, so the same singularity conclusions hold.

### Branches and the canonical class

For a single prescribed vertex start there. For two start with the path just proved. Attach every other vertex after its parent. Over the parent point the new projective fibre is the three-equation incidence of [the pointed theorem, §1](../PointedCubicFibres/README.md) with the zero vector removed before projectivizing. The fibre is nonempty integral of dimension $n-4$, and the family over $Y$ is flat by the equation count over a smooth base. Successive pullbacks preserve flatness and give integral total spaces by integral geometric fibres.

For every jet of the parent the three new rows cost at least $3N$ in the new affine vector, with a gain of two at a deficient centre, by the same pointed theorem. Passing to a projective chart preserves the costs by the smooth scaling factor. The full Jacobian is block triangular. A deficient centre requires deficiency on the starting path or at a subsequent step, so the gain of two persists at every length. This proves terminality by the same jet criterion. The number of equations gives the stated dimension. In each free factor the vertex equation contributes degree three and each incident edge contributes total degree three, even at a prescribed neighbour. Adjunction gives the formula and the positivity condition.

High valency genuinely matters for the Fano assertion. In a star with a fixed leaf, hold all other leaves at that same value. The centre then varies in a positive-dimensional projective incidence. On a curve there only the central hyperplane class has positive degree. The displayed class cannot be ample when its central coefficient is nonpositive.
