# Every affine scheme in the idempotent packings of one cubic graph

Fix an integer $g\ge3$. There is a connected simple cubic graph $G$ of girth at least $g$ and a fixed labelling $a_v\in\{1,4\}$ of its vertices with the following property.

Write $\mathcal P_n$ for the packing scheme on the free module of rank $5n$ over $\mathbb Z$. At vertex $v$ put an idempotent of rank $a_v n$, with **both** ordered products zero across every edge. Rank is the locally constant rank of the image. These rank conditions pick open and closed parts of the idempotent schemes. There is one uniform recipe for open subschemes $U_n\subseteq\mathcal P_n$ such that for every finitely presented affine $\mathbb Z$-scheme $S$ one can choose arbitrarily large $n$ with
$$
                    U_n\simeq S\times E_n . \tag{1}
$$
Here $E_n$ is an explicit principal open in affine space over $\mathbb Z$ with an integral point. The graph, ranks as proportions, and rules for the open sets are independent of $S$. The equation list is encoded entirely by $n$.

Thus the assertion is over arbitrary commutative rings, including rings of characteristic two and rings with nilpotents. The graph is fixed once the girth bound is chosen. The theorem concerns an open locus with prescribed ranks, without any condition of optimal total rank. No adjoint or positivity is imposed.

The input is the integral grid of [A fixed integral matrix pencil with universal minimum-rank schemes, §§1–2](../CubicTensorTransfers/Integral.md). The construction below explains how to pass from matrix equations to a graph without imposing a second, potentially singular, set of transpose constraints.

## 1. The matrix input

Use the fixed noncommutative integral equations there, including a variable $P$ equal to the root idempotent. They have two properties.

* In every positive size over every field the root is nonzero.
* For the indicated sizes $n$ the solution scheme with root of rank one is $\operatorname{PGL}_n\times S$. The root is conjugate by the first coordinate to the projector on the first coordinate axis. Indeed put the origin first in the grid basis.

The input allows padding the description, giving the assertion about sizes. We use only these two properties. Require the lower right $(n-1)$-minor of $I-P$ to be invertible. This is an open condition imposing rank at most one on the idempotent $P$ at all residue fields, hence exactly one by nonvanishing. This suffices over rings because an idempotent splits. On the displayed product the minor is the $(1,1)$-entry of $P$ by the adjugate formula for a conjugated coordinate projector. Its invertibility is an open condition on the group factor alone. The resulting open $J_n$ in $\operatorname{PGL}_n$ is a principal open of affine space. Indeed the $(1,1)$-entry of a local frame and that of its inverse have invertible product, so normalizing the former to one gives a unique global representative. Require its determinant and first principal cofactor to be units. The identity is an integral point. Empty minors mean one.

Introduce intermediate variables to express the fixed matrix equations by zero, identity, equality, addition and ordered multiplication. Negatives can be introduced by requiring a sum to be zero. Each introduction has a unique inverse by evaluation, also on nonreduced rings. Hence our target for now is $J_n\times S$.

## 2. Incidences with free frames

In a free module $V$ of rank $3n$, use point columns $A_i$ of size $3n\times n$ and line rows $B_j$ of size $n\times3n$. The only closed conditions will be specified incidences $B_j A_i=0$. Invertibility requirements below are open.

Three named point columns $e_0,e_1,e_2$ placed side by side give a basis, meaning the resulting square matrix is invertible. A further point $F$ has three invertible components in that basis. By multiplying each basis block by the respective component, take coordinates in which $F=(I,I,I)^t$. In block columns the superscript here means stacking, without transposing the blocks. The old $e_i$ now occupy just their own coordinate with an invertible block. The original basis and three components are free general linear factors.

At every subsequent point or line normalize one specified invertible block to $I$, by multiplication on the right for a point or on the left for a line. The original pivot blocks are further free general linear factors. The following list specifies the incidences. Each displayed normalized expression is forced by them.

* The line at infinity $(I,0,0)$ contains $e_1,e_2$. The two axes $(0,I,0)$ and $(0,0,I)$ contain $e_0,e_2$ and $e_0,e_1$ respectively. The diagonal $(0,-I,I)$ contains $e_0,F$. Use the last block as pivot for the diagonal. Its point at infinity is $(0,I,I)^t$, pivoting in the middle and incident with both lines.
* A variable $T$ is a point $(I,T,T)^t$ on the diagonal. Its vertical line $(-T,I,0)$ contains this point and $e_2$, and its horizontal line $(-T,0,I)$ contains this point and $e_1$. Use $e_0,F$ in place of variable points for zero and identity. Equality is incidence of one variable point with the vertical line of the other.
* For each required pair $(X,Z)$ introduce the point $(I,X,Z)^t$ on the vertical of $X$ and horizontal of $Z$. For $Z=X+Y$ put it on the line through $(I,0,Y)^t$ and the diagonal point at infinity. This is $(-Y,-I,I)$.
* For $Z=YX$ put $(I,X,Z)^t$ on the line through $e_0$ and $(I,I,Y)^t$. This is $(0,-Y,I)$. In both operations the line pivots in the last block, and the auxiliary points are made by the same vertical and horizontal rule.

All ordinary affine points pivot in the first block. The vertical and horizontal lines pivot in the middle and last blocks respectively. Use separate labels even when values coincide. The formulas verify both the uniqueness of all normalized auxiliaries and the order of multiplication. Every point is split injective with a specified free complement and every line split surjective with a specified free kernel basis, by the indicated coordinates. This includes the original basis points and $F$. Imposing the open condition of §1 on the normalized root leaves exactly the target times the listed frame factors.

## 3. Two-sided annihilation without an extra singularity

Build a graph with three mutually adjacent anchors defining a decomposition
$$
                         V\oplus U\oplus W
$$
of ranks $3n,n,n$. Annihilating idempotents of these ranks summing in rank to $5n$ automatically give a decomposition, since the sum is an idempotent with complement of rank zero. Use the open chart in which each image projects isomorphically to its standard coordinate summand. This supplies bases and contributes a principal open factor, the invertibility of the full block matrix with diagonal blocks identity. Use the same coordinate convention for each of $U,W$.

Give each point and each line its own vertex of rank $n$. Join each point to the $W$ anchor and each line to the $U$ anchor. For every incidence join the point and line. Also give each line three new private point neighbours, subject to the same anchor condition as all points and no other incidences.

On the open chart where both the image and the row space of a point project isomorphically to the $U$ and $U^*$ coordinates, the point idempotent is
$$
  C(I+RA)^{-1}D,\qquad C=(A,I,0)^t,\quad D=(R,I,0).
$$
Here $A:U\to V$ and $R:V\to U$. The parameter $I+RA$ must be invertible. These coordinates are unique since the pairing of the row space and image of an idempotent is perfect. Conversely the formula gives the idempotent from its image and row space. For lines use $W,W^*$ in the same way, with column $(Q,0,I)^t$, row $(B,0,I)$ and invertible $I+BQ$. Thus an edge imposes exactly
$$
                         BA=0,\qquad RQ=0,
$$
since the outer factors in the products are split injections or split surjections.

For each line require the stack of its three private $R$ matrices to be invertible. The reverse equations force $Q=0$ identically, with no residual equations on any $R$. This is the reason for the private neighbours. It remains to verify that the freedom just added splits off as a product.

* At an ordinary point, write $V$ in the basis consisting of the columns of $A$ and the specified complement from §2. Then $R$ on this basis is an arbitrary block $H$ with $I+H$ invertible and a free rectangular matrix.
* At each line use the kernel basis from §2 completed by a section for $B$, so $B$ becomes $(0,I)$. Transform all three private $A$ matrices into these coordinates and their $R$ matrices contragrediently. The private columns have free first $2n$ rows and zero last $n$ rows. The three private rows are free subject to invertibility of their stack and of the three matrices $I+RA$. These conditions are independent of all ordinary point and line data. They admit integral solutions by choosing zero private columns and identity stack.

All changes of coordinates and inverses are regular on the indicated opens, and involved only invertible pivots. The anchor chart and all the additional factors are principal opens of affine spaces with integral points. Together with the frame factors and $J_n$ they give $E_n$. This proves (1) for a connected graph with unrestricted degrees and a fixed rank labelling by $n$ and $3n$.

Replace the $V$ anchor by three mutually adjacent anchors of rank $n$ with its same outside neighbours. Their sum recovers the old anchor. In its specified basis use the open chart of decompositions into three rank-$n$ summands projecting isomorphically to the corresponding standard summands. This only adds another block determinant factor of the same kind. Now all vertices have rank $n$.

## 4. Cubicity with no auxiliary moduli

Here is a graph operation preserving the **entire** prescribed-rank scheme from the last paragraph. It differs from an optimization transfer such as [Cubic graphs preserving every idempotent packing order](../FieldProfilesAndQuantumLists/Cubic.md). It uses a cycle and matching construction as in the degree completion there, but with multiple ports and a complementary rank prescription.

For a vertex of degree $d\ge1$ we need a connected bipartite piece of girth at least $g$, cubic except for $3d$ degree-two ports in one part, with different ports at distance at least $g$.

First take an arbitrarily long even cycle with a matching of opposite parities added to make it cubic of girth at least $g+2$. For clarity, put $h=g+2$ and take each parity class larger than twice the maximum size of a radius-$(h+1)$ ball of a degree-three graph. Start with the cycle alone. For unmatched opposite sites $u,v$ choose a site $i$ of the parity of $u$ outside both such balls. If free, match it to $v$. Otherwise drop its matching edge $ij$ and add $iv,uj$. A cycle using one new edge is long enough by the distances. A cycle using both either contains old paths between $i,u$ and $v,j$, or contains an old path between $i,j$ avoiding the dropped edge. The latter has length at least $h-1$. Thus each step preserves simplicity and girth and increases the matching size.

Delete one vertex. Its three neighbours are ports at pairwise distance at least $g$, and the remaining cycle path keeps the graph connected. If $d>1$, take $d$ such copies and remove from each one surviving matching edge with both ends at distance at least $g$ from all three ports. Such edges exist by taking the original cycle sufficiently long, since the excluded balls have bounded size. Join the left end in each copy to the right end in the next cyclically. Each copy is still internally connected. Every cycle using new edges traverses a copy between the two ends of its removed edge, at distance at least $h-1$. Paths using new edges to travel between ports have length at least $g$ as well. This gives the required piece.

Assign three ports to each old incidence and replace each old edge by three disjoint matching edges between its assigned port triples. Every new cycle leaving a piece must traverse distinct ports in some piece, so girth and cubicity hold. Assign rank $n$ throughout the port side of each piece and $4n$ on the other side. Every internal edge forces complementary idempotents, since the sum has full rank. By connectedness all port-side vertices carry the same idempotent and the other side its complement. Thus the construction and restriction are mutually inverse morphisms over $\mathbb Z$. The extra matching edges simply repeat the original equations. This proves the theorem.

## 5. Consequences

At the chosen integral point of $E_n$, the projection in (1) has a section over every base. For each commutative ring $R$, $U_n(R)$ is nonempty exactly when $S(R)$ is. The same holds for lifting a **specified** point through a nilpotent extension, because the extra coordinates in a principal open lift arbitrarily. Over a finite local ring $R$ with residue field $k$, maximal ideal $\mathfrak m$, and $E_n$ open in affine $D_n$-space, each point of $U_n(k)$ above $s$ has exactly
$$
 |\mathfrak m|^{D_n}\,\#\{x\in S(R):x\bmod\mathfrak m=s\}
$$
lifts. At a $k$-rational point the completed local ring of the packing scheme after base change to $k$ is the corresponding completed local ring of $S_k$ with $D_n$ formal variables. The chart is open, so this is also a statement about the unrestricted local singularity of the prescribed-rank scheme at that point.

For instance, for any prime $p$ and any integer $r\ge2$, take $S=\operatorname{Spec}\mathbb F_p[z]/(z^r)$. The same graph in a suitable order then has a packing with completed local ring over $\mathbb F_p$ isomorphic to
$$
               \mathbb F_p[[z,t_1,\ldots,t_{D_n}]]/(z^r).
$$
This distinguishes arbitrary orders of nilpotence without changing the degree, girth or proportional ranks.

Taking the integral family of [Everywhere-local attainment](../CubicTensorTransfers/Attainment.md) gives a further consequence. For this one graph, as $n$ varies, integral solvability **on the indicated open** is undecidable even with points over $\mathbb Q$ and every $\mathbb Z_p$. Indeed the choice of $n$ from the equations is effective, and both directions on points follow from (1). Integral membership in the open requires units in $\mathbb Z$, not merely nonzero determinants. Neither this conclusion nor the singularity assertion describes the maximum total rank or the self-adjoint projection model.
