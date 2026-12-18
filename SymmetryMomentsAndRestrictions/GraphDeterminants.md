# Hidden graph tensors and exact joint determinant counts

*Research note with informal proofs*

Over $k=\mathbb F_q$ of odd characteristic $p$ we give a family of concise trilinear forms with three labeled arguments and independent basis changes. Membership is recognizable in hidden bases in deterministic time polynomial in the input length and $p$. Comparing members with three prescribed determinants, producing a witness and counting all such maps reduce in that time to ordinary graph isomorphism by polynomially many queries. Conversely graph isomorphism reduces to determinant-one decision on this family. These are polynomial reductions for every fixed odd characteristic.

A single graph bijection must act on all three indices of an arbitrary array. Its parity disappears from the count for every prescribed determinant triple. The remaining information consists of shared scalar choices and one common orthogonal factor. This result concerns the family defined below. For general graph encodings and tensor isomorphism see [Grochow and Qiao](https://arxiv.org/abs/1907.00309). We use the derivation perspective of [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/2005.04046).

## 1. Model and formula

Take a connected simple graph $G$ on $a\ge3$ vertices with $e$ edges and a multiplicity $u\ge3$. Each argument is a copy of $Q\oplus L$, where $Q=k^a$ and $L$ has a copy of $k^u$ per vertex and a line per edge. Write $n=(u+1)a+e$. Define the symmetric pencil $B_G(x)$ on $L$ by blocks $x_v I_u$ at vertices and $x_v+x_w$ at edges $vw$, with zeros between blocks. Use identical labeled coordinates on all three copies. For an arbitrary trilinear array $C$ on the quotient spaces define
$$
 T_{G,C}((x_i,y_i)_{i=1}^3)=C(x_1,x_2,x_3)+\sum_{i=1}^3 B_G(x_i)(y_j,y_l),
$$
where $j,l$ are the two remaining indices. The tensor is concise because $B_G$ is injective with zero common radical. Use the convention $T=T'(F_1,F_2,F_3)$.

Suppose first that both tensors are in model bases with matching sizes and multiplicity. Let $g(D)$ count graph bijections $\pi:G\to G'$ satisfying
$$
 C'(\pi x_1,\pi x_2,\pi x_3)=D^2 C(x_1,x_2,x_3).
$$
For prescribed nonzero determinants $\delta_i$, let $m(D)$ count $(d_1,d_2,d_3,\eta)$ with $d_i\in k^\times$, $\eta\in\{1,-1\}$ satisfying
$$
 d_1d_2d_3=D,\qquad \delta_i=\eta D^{-a}d_i^n\quad(1\le i\le3).
$$
**The joint count is**
$$
 \boxed{\frac{|O(I_u,k)|^a 2^e}{4}\sum_{D\in k^\times} g(D)m(D)}. \tag{1}
$$

For either sign solve $D^{n-3a}=(\prod\delta_i)/\eta^3$. The exponent $(u-2)a+e$ is positive. For each candidate use the first two degree-$n$ equations for $d_1,d_2$, recover $d_3$ by the product and check the last equation. Deduplicate the $D$ list before summing. Zero determinants give no witnesses.

## 2. Recovering the graph

Solve for derivation triples satisfying
$$
 T(D_1x,y,z)+T(x,D_2y,z)+T(x,y,D_3z)=0 .
$$
Let $\mathfrak h$ be the span of their componentwise commutators. Compute
$$
 W_i=\sum_{H\in\mathfrak h}H_i X_i,\qquad L_i=\{x\in X_i:T(x,W_j,W_l)=0\}
$$
on the given spaces $X_i$, with the arguments in their labeled slots. These spaces are intrinsic by conjugacy. In model coordinates $W_i$ is precisely the sum of vertex blocks and $L_i$ is the displayed $L$.

Indeed every derivation preserves $L$. Test a basis vector in $L_i$ against matching standard vectors in the other slots at a vertex coordinate where the first vector has zero entry. This kills the other two derivative terms and tests the corresponding quotient coordinate of the first derivative. Vary the vertex and use linearity. Write $A_i$ for the induced quotient derivative, $E_i$ for the restriction to $L_i$, and $b_i$ for the quotient-to-large block. Testing one quotient and two matching standard vectors of a block labeled by a functional $f$ shows $fA_i$ proportional to $f$. The coordinates and edge sums force $A_i=\alpha_i I$ by connectedness. Testing two quotient arguments and a standard vector at position $s$ gives
$$
 f(v)b_i(x)_s+f(x)b_j(v)_s=0.
$$
Thus the three coordinate maps are multiples of $f$ with coefficients summing to zero in pairs. They vanish in odd characteristic.

Choose scalars with $\beta_j+\beta_l=-\alpha_i$ cyclically. The one-quotient equations on $R_i=E_i-\beta_i I$ become $R_j^{\mathsf T}B_G(x)+B_G(x)R_l=0$ for every ordered pair. The generic pencil is invertible over the rational function field, so subtraction makes all $R_i$ identical. Distinct block labels are nonproportional, forcing off-block entries zero. Only independent skew matrices on vertex blocks remain. Conversely all these simultaneous skews are derivations for any core. Scalar parts commute with them and each skew algebra equals its commutator span by taking elementary skew pairs through a third index. This gives $W_i$. Contracting two such spaces recovers all quotient coordinate covectors, proving the assertion about $L_i$.

The commutant of $\mathfrak h$ on $W_i$ is precisely the block scalars. The images of skews on one block span it, and products of elementary skews give off-diagonal matrix units within it. The joint eigenspaces recover the vertex blocks. Blocks in two different modes match exactly when contracting them gives a nonzero covector on the third. This aligns all three vertex sets and gives quotient coordinate covectors up to scaling. Take their dual lines.

For quotient representatives $x_v,x_w$ the rank of the slice restricted to the other two large spaces at $x_v+t x_w$ for $t\ne0$ varies exactly for edges. The minimum there is unique by cancellation of the shared edge. Recover the graph, then rescale representatives along a spanning tree so the minimum occurs at $-1$. In model coordinates they are now standard up to one common multiplier per mode. Check the other edges too.

## 3. Certifying membership

Reject incompatible dimensions, failed eigenspace splittings, inconsistent matchings, unequal or disconnected recovered graphs, or failure of the coordinate lines to form bases. Require vanishing on the product of the three $L_i$. Seek linear sections of the quotient maps such that terms with two section inputs and one large-space input vanish. Changes of preliminary sections by maps into the large spaces give linear equations since the quadratic terms vanish on the large-space product. In the model the successful sections are unique: any difference obeys the same pair equations as the blocks $b_i$ in §2. Reject if there is no unique solution. Let $C_0$ be the resulting core in the normalized quotient bases.

Try the two templates with recovered graph and cores $\lambda C_0$ for $\lambda=1,\nu$, with $\nu$ a nonsquare. For the comparison from template to input fix the quotient maps in normalized coordinates to be scalars $(\lambda,1,1)$. On a genuine model whose normalized quotient coordinates map to $b_i'$ times the standard ones, pick $\lambda$ so $\lambda\prod b_i'$ is square. Indeed quotient multipliers $c_i$ can be balanced by scaling the three large spaces when $\prod c_i$ is square: choose $D^2=(\prod c_i)^{-1}$ and use large-space scalars $Dc_i$. This proves that one trial works even when the core vanishes.

For each trial solve the remaining three families of bilinear equations with common large-space maps by simultaneous alternating-form isometry. On the direct sum of the large spaces and two private dual copies per space, include the six alternating evaluation pairings of each space with its two copies. Add one form per pencil basis slice using its matrix and negative transpose on the indicated pair, and use the fixed quotient images on the input side. The sum of the two private radicals for a given space is the sum of all other summands. Any simultaneous isometry thus induces the required maps on the three quotients by these sums. Conversely extend a solution by inverse transposes. Apply [Ivanyos and Qiao, Theorem 7(1)](https://arxiv.org/pdf/1708.03495). Check the assembled invertible comparison on all entries. Such a comparison certifies membership on arbitrary input. Keep its matrices $U_i$ from template to input. If the other template maps to its input by $U'_i$, use $\delta_i\det U_i/\det U'_i$ as the requested template determinants, by conjugating the comparison as $(U'_i)^{-1}F_iU_i$.

## 4. All comparisons and the disappearance of parity

By §2 the same vertex bijection $\pi$ acts in all modes and is a graph isomorphism. The quotient maps are $c_i\pi$ by the edge normalizations. Section uniqueness removes the shears. Remove the induced graph permutation $\pi_L$ on vertex blocks and edge lines from the large-space maps, leaving $P_i$. They satisfy
$$
 c_i P_j^{\mathsf T} B_G(x)P_l=B_G(x).
$$
Each $P_l$ commutes with $B_G(x)^{-1} B_G(y)$ by comparing the equations for two independent indeterminate vectors. The ratios of distinct labels are different rational functions. Thus each block is preserved. On any one edge line the three scalars $d_i$ of these maps satisfy $c_i d_j d_l=1$. Set $D=\prod d_i$. Then $c_i=d_i/D$ and after dividing $P_i$ by $d_i$, the restrictions on each block obey $R_j^{\mathsf T}R_l=I$ for all pairs. Hence all three are a single common
$$
 R\in O(I_u,k)^a\times\{\pm1\}^e.
$$
Conversely the quotient maps $(d_i/D)\pi$ and large-space maps $d_i\pi_L R$ give a comparison exactly when the core condition of §1 holds. Allowing all $R$ gives exactly two descriptions per map: the scalar ratios between two descriptions are common across modes, and orthogonality makes the ratio $\pm1$. Simultaneous negation of the $d_i$ and $R$ realizes the second description.

Let $\sigma=\det\pi\det\pi_L$ in fixed orders. The determinant in mode $i$ is $\sigma(\det R)D^{-a}d_i^n$. Each sign occurs equally often as $\det R$ by a single edge reflection. Therefore $\eta=\sigma\det R$ has equal fibers for every graph bijection regardless of parity. Dividing by two for the sign and two for duplication proves (1) after summing over all $D$. For a witness choose the required sign by a single reflection if needed.

For clarity the orthogonal order can also be computed without a group algorithm. At dimension $j$ the unit vectors form one orbit with stabilizer $O(I_{j-1},k)$. Reflection in the difference from a fixed unit vector works when that difference is anisotropic. Otherwise the sum is anisotropic and its reflection followed by negation works. Put $N_j(t)=\#\{x\mid\sum x_i^2=t\}$. Start with $N_0(0)=1$ and other values zero. If $N_j(t)=A+B\mathbf1_{t=0}+C\chi(t)$ for the quadratic character extended by zero, then
$$
 N_{j+1}(t)=qA+B(1+\chi(t))+C\chi(-1)(q\mathbf1_{t=0}-1).
$$
Indeed $\sum_x\chi(x^2-t)$ follows by counting $(x-y)(x+y)=t$. This three-number recursion gives the order as $\prod_{j=1}^u N_j(1)$.

## 5. Cost and converse

All root lists of polynomial degree are obtained by taking the gcd with $t^q-t$ by modular powering and splitting the multiplication-by-$t$ operator of the resulting square-free quotient. For simultaneous eigenspaces of a basis of matrices $A$ use, for each prime-field basis element $e'$ of $k$, the matrices
$$
 \sum_{j=0}^{f-1}(e'A)^{p^j},\qquad q=p^f.
$$
Intersect current parts with the kernels at the $p$ prime-field eigenvalues using repeated powering. Trace nondegeneracy separates all eigenvalues in $k$. Require the resulting parts to span and every original matrix to act as a scalar on each. This works also as a test on nonsplit inputs. A nonsquare is obtained from $-1$ by repeatedly taking a square root while possible. The order doubles at each step so at most $\log_2 q$ steps occur. For rank scans, compute a nonzero maximal minor of the generic pencil by elimination over $k(t)$, using reduced fractions whose degrees are bounded by minor formulas. Only its roots can drop rank. Evaluate at nonzero roots and account for the remaining parameters at generic rank. A zero pencil gives constant rank. These steps and the form algorithm are polynomial in input length and $p$.

For each needed $D$ compare the graphs decorated by the ordered triple arrays $D^2 C$ and $C'$. Attach a vertex for each ordered triple colored by its coefficient and link its three positions through separately colored intermediate vertices to the corresponding original vertices. Distinguish original vertices by color and retain graph edges. Each vertex bijection has exactly one extension when compatible. Colors can be encoded by attaching distinct numbers of pendant leaves, at least two per original gadget vertex, in disjoint degree intervals. A graph decision oracle gives a witness by individualizing successive vertices and testing candidate images. It gives the number of vertex bijections by multiplying the counts of feasible next images along one successful branch, since all those branches are cosets of the same pointwise stabilizer. This proves the oracle bound. When marking a fixed number of vertices makes ordinary color refinement discrete on the graph, one can instead enumerate their ordered images and check the forced bijections. Paths need just an endpoint.

Conversely reduce graphs of the same size to connected ones by adjoining a universal vertex. Deleting any universal vertex gives the same isomorphism class since such vertices are interchangeable. Handle small sizes and unequal edge counts directly. Use multiplicity three and zero core. Every graph isomorphism gives a determinant-one comparison by taking $d_i=1$ and choosing $\det R=\sigma$. Every comparison supplies the graph isomorphism by §2. This proves the converse even with a fixed odd field.
