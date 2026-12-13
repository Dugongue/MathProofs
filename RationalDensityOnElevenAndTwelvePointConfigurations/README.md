# Rational points on all eleven- and twelve-point cubic configuration spaces

## Statement

An $n_3$ configuration consists of $n$ labelled points and $n$ labelled three-element lines. Each point occurs three times and no pair occurs twice. Work in the projective plane over $\mathbb Q$. Require distinct point labels, distinct line labels, and incidence exactly on the prescribed point-line flags. Call this the **flag space**. The **point space** also forbids every collinear point triple outside the list. Since each line is determined by two of its points, the latter is equivalent to an ordinary rank-three matroid realization space before quotienting. One may also exclude all unprescribed concurrent triples of lines.

**Theorem.** For $n=11,12$ the point space of every $n_3$ configuration is geometrically irreducible of dimension $n$. Its rational points are Zariski dense. Both statements hold if all extra line concurrences are forbidden as well. Modulo projectivities the corresponding dimensions are $3$ and $4$.

There are 31 types for $n=11$ and 229 for $n=12$, up to permutations respecting the two sorts of label. For 259 of the 260 types even the flag space is geometrically irreducible. Their spaces modulo projectivities are birational over $\mathbb Q$ to elliptic fibrations over rational bases of dimension $n-9$ with a section of infinite order. For the remaining twelve-point type the point space modulo projectivities is rational. Its flag space has **two** geometric components, each of dimension 12 with dense rational points.

There is also a real consequence. In every case the closure of the rational points contains a nonempty Euclidean open subset of the smooth real point space. The proof does not establish density in every real open set.

These are statements about labelled varieties, with the reduced structure understood. The proof uses exact finite computations. All combinatorial data and arithmetic checks for the 260 types are given below.

## Relation to previous work

The classical rational-realizability results of [Sturmfels and White](https://doi.org/10.1007/BF01833153) concern existence of rational coordinates. [Grünbaum, §2.3](https://faculty.washington.edu/moishe/branko/CfsPts%26LinesFinal%20pdf%20files/Ch.%202%20files/Section%202.3%20Enumeration%2C%20n%E2%89%A511.pdf) describes the later discovery and rational realization of a missing twelfth-order type. [Corey and Luber, Proposition 4.4](https://arxiv.org/abs/2307.11915) prove smoothness for complex rank-three matroid realization spaces through eleven points. [Kocay](https://doi.org/10.26493/1855-3974.1059.4be) uses a ternary cubic and chords for one-point extensions. His [subsequent paper, §2](https://doi.org/10.26493/2590-9770.1327.9ea) discusses large numbers of rational coordinatizations and treats all 2036 thirteen-point configurations. [Sink](https://arxiv.org/abs/2312.07542) studies rational points via elliptic fibrations for ten-point configurations. The exterior construction here is closely related to the elimination of low-degree vertices in [Roy](https://arxiv.org/abs/2612.08355). We give its proof for the specific data needed.

## A three-path reduction

Let $G$ be the bipartite incidence graph, with points first. Except for the type treated separately below, the data specify three paths between the same two endpoints $U,V$, with $U$ a point. The paths meet only at those endpoints. Their union is induced, meaning it contains all edges between its vertices. Call this union a theta. Each internal vertex has exactly one neighbour outside the theta. We call the remaining graph the exterior.

The exterior is constructed by putting down its vertices in an order in which each new vertex has at most two earlier neighbours. The checker finds four exterior point labels, none of their triples prescribed collinear, which can be put down first. It repeatedly deletes a vertex outside these four of current degree at most two, then reverses the deletion order. Before normalization the four initial points can vary freely subject to open restrictions. Every subsequent step is a choice in a projective plane, a pencil or a singleton, according to the number of earlier neighbours. With two earlier neighbours the join or meet exists uniquely by distinctness. All unwanted incidences and equalities are open exclusions. These constructions are projective bundles or open subsets thereof, so the exterior is smooth, geometrically irreducible and rational if nonempty. Existence will follow from the arithmetic witnesses.

With $t$ vertices the theta contains $t+1$ edges and meets $t-2$ exterior edges. Consequently the exterior has dimension

$$
 2(2n-t)-(3n-2t+1)=n-1.
$$

The four initial labels form a frame in every realization in the point space. On the corresponding open of the exterior we can fix their coordinates at the standard projective frame. This leaves a rational base of dimension $n-9$. For the flag space we work before normalization, since the four labels need not always be a frame.

Fix a legal exterior, by which we mean one extending to a flag realization. Starting at $U$, take successive cross products with the coordinates of the exterior neighbours along each path, stopping one vertex before $V$. These are precisely the necessary joins and meets. Write the three resulting last objects as rows $m_i(U)$, linear in the coordinates of $U$. The first step is projection from an exterior point $A_i$, of rank two and kernel $A_i$ projectively. Each later step is an isomorphism on the preceding two-dimensional image. Indeed the consecutive exterior neighbours, a point and a line, cannot be incident, since that would complete a four-cycle in the flag graph. Thus every $m_i$ has rank two with kernel $A_i$.

The last three objects must be incident with $V$. Equivalently, on the distinctness open,

$$
 F(U)=\det(m_1(U),m_2(U),m_3(U))=0.
$$

Any two last objects determine $V$ uniquely. Hence the flag fibre is an open subset of this plane cubic locus, including the possibility of identically zero $F$ until ruled out below. All three $A_i$ lie on the determinant locus. They are distinct, since otherwise two initial joins would coincide. The three exterior neighbours at the final steps are also distinct, by reading the paths in reverse.

## No component lies over a proper subset of the exterior

The following cases use only prescribed flags and their exactness. They apply to every legal exterior in characteristic zero. The checker verifies the required conditions after a permutation of paths.

**Lengths $3,3,3$.** The last objects are points

$$
 p_i(U)=UA_i\cap B_i
$$

on three distinct exterior lines $B_i$, with $A_i$ off $B_i$. Suppose $F$ vanishes identically. At a general $U$ on $B_1$ we have $p_1(U)=U$, and neither other point equals $U$. Collinearity forces $U,A_2,A_3$ collinear, even if the two other points agree. Thus $B_1=A_2A_3$. Cyclically all the $B_i$ are opposite sides of the triangle of the $A_i$. In coordinates with those vertices the coordinate points, $U=(1,1,1)$ gives determinant $\pm2$ up to nonzero scaling, a contradiction.

**Lengths $3,3,m$ with $m=5$ or $7$.** Keep the notation $p_i$ for the two short paths. The last point $p_3(U)$ is a rank-two linear projection of kernel $A_3$ onto $B_3$. A determinant identity, restricted to $B_1$, would give

$$
 p_3(U)=A_2U\cap B_3
$$

for general $U$ there, since $p_1(U)=U$ and $p_2(U)\ne U$. One of the following tests applies.

1. If $A_2$ lies on $B_1$ and $A_3$ does not, the right side is constant and the left varies.
2. If $A_3$ lies on $B_1$ and $A_2$ lies on neither $B_1$ nor $B_3$, the left side is constant and the right varies.
3. Suppose $A_3$ lies on $B_3$ and on neither short carrier, while $A_1,A_2$ are off $B_3$. Then $p_3$ is constant on $B_3$ away from $A_3$, with value $Q$. Substituting $U=B_1\cap B_3$ in the displayed equality gives $Q=B_1\cap B_3$, since both sides are defined there. Exchanging the short paths gives $Q=B_2\cap B_3$. For a general $U$ on $B_3$, both $p_1,p_2$ vary on the distinct lines $B_1,B_2$ through $Q$, so neither equals $Q$ and their join misses $Q$. This contradicts the identity.

**Lengths $2,4,4$.** Now the rows are lines. The short row is $UA_1$. Each long row, for $i=2,3$, is

$$
 \ell_i(U)=B_i(UA_i\cap C_i)
$$

with exterior points $A_i,B_i$ off the exterior line $C_i$. The checker ensures $C_2\ne C_3$, $A_3\ne B_3$ and at least one of $A_3,B_3$ off $C_2$. On $C_2$ the second row is $UB_2$. Since $B_2\ne A_1$ and $B_2$ is off $C_2$, the first two rows meet at $U$ for general $U$ there. A determinant identity would force $\ell_3(U)$ through $U$. But $UA_3\cap C_3$ differs from $U$ generically, forcing $U,A_3,B_3$ collinear for general $U$ on $C_2$. This contradicts the test.

Thus each nonempty fibre has dimension at most one. Every geometric component of the flag space has dimension at least $n$ because only $3n$ equations are imposed on an open of a smooth $4n$-dimensional ambient space. The exterior has dimension $n-1$. Every component therefore dominates the exterior, even before any frame normalization. In particular, a smooth geometric generic cubic meeting the required open will prove geometric irreducibility and exact dimension, since a smooth plane cubic is geometrically integral.

## Smoothness, legal realizations and positive rank

The witnesses work at the prime $p=1000003$. Each gives the coordinates of all exterior objects over $\mathbb F_p$. The checker expands the determinant by trilinearity. To certify smoothness it multiplies the three partial derivatives by the six monomials of degree two. The resulting eighteen quartics span the entire fifteen-dimensional space of quartics, ruling out a common projective zero even over an algebraic closure.

Take two distinct kernel points $O,P$ with $O$ the elliptic origin. The checker tries the three unordered pairs in path order. If $R(X,Y)$ denotes the residual intersection on the chord or tangent, addition is

$$
 X+Y=R(O,R(X,Y)).
$$

Indeed the two line sections are linearly equivalent. For the chord through distinct $X,Y$ the residual vector is

$$
 (\nabla F(Y)\cdot X)X-(\nabla F(X)\cdot Y)Y .
$$

For the tangent at $X$ choose an independent vector $W$ on that tangent and take
$F(W)X-(\nabla F(W)\cdot X)W$. These formulas follow by restricting the cubic to the line.

For each witness the checker finds a pair such that $0,P,\ldots,16P$ are distinct and a multiple among them reconstructs a realization satisfying all conditions. It tests every point-line flag, distinctness within each sort and the complete lists of collinear point triples and concurrent line triples. In particular these tests also certify the exterior coordinates used in the calculation.

The exterior data lift to rational coordinates integral locally at $p$. Follow the construction order above. Lift free vectors arbitrarily with the required reduction. With one earlier neighbour solve its linear equation for a coordinate with unit coefficient, and with two take their cross product. Agreement of projective reductions suffices throughout. All open tests persist, including the frame condition. The resulting cubic is smooth with good reduction. Its $O,P$ reduce to the specified kernel points. The group law on the smooth proper cubic with section commutes with reduction. Thus the rational lift of $P$ has order greater than 16 or infinite. By [Mazur's torsion theorem](https://doi.org/10.1007/BF02684339) it has infinite order. The successful legal multiple also lifts, since the reconstruction and all exclusions hold on opens.

Over the smooth-cubic open of the exterior we have an elliptic family with these same kernel sections. A torsion identity at the generic point would hold everywhere there by separatedness, contradicting the rational lift. The legal multiple gives a section meeting the legal open generically. The conclusions of the previous section now apply. Normalization transports the family and the kernel sections equivariantly under projectivities, so the same conclusions on the generic fibre hold over the rational normalized base.

The multiples of the infinite-order section are Zariski dense on the generic curve. Every nonempty open of the total space thus meets a multiple over a nonempty base open, which has rational points by rationality of the base. This proves rational density. For the real assertion, shrink a rational chart of the base to keep the smooth family and a legal multiple, and exclude the finitely many closed conditions $kP=O$ for $1\le k\le16$. On every rational fibre in this chart the section has infinite order. Even multiples are dense in the identity circle of its real points. Their translates by the legal multiple are dense in the component containing that multiple. In a small real product neighbourhood of this section the fibres vary smoothly, and rational base points are dense. Such a neighbourhood therefore lies in the closure of the rational realizations.

## The exceptional twelve-point type

Use three carrier lines $L,M,N$ containing in order the triples

$$
 (1,3,5),\qquad (2,4,6),\qquad (7,10,11).
$$

The remaining labels $P=0$, $Q=8$, $R=9$ are centres of projections $L\to M$, $L\to N$, $M\to N$ respectively. Each projection matches the three entries in order. This specifies the other nine lines. Since the centres are off the carriers, all projections are projectivities. The two projectivities from $L$ to $N$ agree on three distinct points and hence agree everywhere.

If the carriers form a triangle, normalize them to $x=0$, $y=0$, $z=0$ respectively, and $P$ to $(1,1,1)$. This determines the projective coordinates uniquely. Write $R=(a,b,1)$ and $Q=(c,d,1)$. A point $(0,s,t)$ projects first to $(s,0,s-t)$ and then to $(s-a(s-t),-b(s-t),0)$. The direct projection is $(-ct,s-dt,0)$. Proportionality of these two matrices gives $a=d=1$ and $bc=1$. Thus, writing $q=c$, we have

$$
 P=(1,1,1),\quad Q=(q,1,1),\quad R=(q,1,q),
$$

and three freely chosen parameters $t$ give corresponding points

$$
 (0,1,t),\qquad(1,0,1-t),\qquad(-qt,1-t,0).
$$

The chart $s=1$ is forced because $(0,0,1)$ belongs to two carriers. The checker verifies $q=3$ with parameters $5,7,11$ even with both kinds of extra triples forbidden. Hence this open modulo projectivities is a nonempty open in affine four-space.

If the carriers are concurrent, take homogeneous coordinates $[x:y:z]$ in which the carriers have equations $x=0$, $x=z$, $x=2z$. The marked points on the carriers are finite since the only point of each on $z=0$ is the common unmarked intersection. The centres of projection may be infinite. Normalize their homogeneous coordinates to
$$
 P=(1,A,\lambda),\qquad R=(1+\mu,B,\mu),\qquad Q=(2,C,\nu).
$$
This is possible since $P,Q$ are off the first carrier and $R$ is off the second. For a point $(0,t,1)$ the first two projections in sequence give affine ordinates $(1-\lambda)t+A$ and $(1-\mu)((1-\lambda)t+A)+B$. The direct projection gives $(1-\nu)t+C$. Equality of these maps yields
$$
 Q=(1-\mu)P+R .
$$
There is no need to divide by any last coordinate. In particular $P,Q,R$ are collinear, excluding the concurrent case from the point space.

In the flag space this is a genuine second component. The ordered concurrent carriers vary in an irreducible rational family of dimension five, by choosing their intersection and three lines through it. Once they are fixed, choose $P,R$ and three inputs on $L$ freely. The preceding formula determines $Q$ and the three projections give the other labels. Coordinates as above can be chosen rationally on charts. Express $N$ in the span of the forms for $L,M$, then rescale the latter two so that the form for $N$ equals twice the form for $M$ minus the form for $L$. Taking the difference of the $L,M$ forms as the homogenizing coordinate gives $x=0,1,2$. A third independent form supplies the other affine coordinate. The description covers the locus on opens, and the construction and inverse are intrinsic since a centre of projection is recovered from any two of its distinct joining lines. Thus this locus is isomorphic to an open in the irreducible parameter family of dimension $5+4+3=12$. It is nonempty by the checked affine example $P=(3,11)$, $R=(5,17)$ with inputs $19,23,29$. It is closed within the flag space by concurrence. The triangle locus is irreducible of the same dimension and open, so its closure and the concurrent locus are exactly the two components. Both have dense rational points.

## Reproducing the finite proof

The companion Checks.md includes the complete certificate list and a self-contained Python verifier. Save the Python block as check_incidence.py and run

```text
python check_incidence.py --enumerate
```

with Python 3.9 or later and assertions enabled. Skipping the enumeration option checks the witnesses and pairwise nonisomorphism, relying on the counts for exhaustiveness. The full run independently enumerates and compares the two ordered lists. Each record gives the list of triples on labels $0,\ldots,n-1$. Line vertices are labelled $n,\ldots,2n-1$ in list order. Except for the explicitly treated case, a record also lists paths and exterior vectors. No random choices are needed for verification.

| $n$ | $3,3,3$ | $3,3,5$ | $3,3,7$ | $2,4,4$ | Exceptional | Total |
|---|---:|---:|---:|---:|---:|---:|
| 11 | 21 | 4 | 1 | 5 | 0 | 31 |
| 12 | 183 | 3 | 4 | 38 | 1 | 229 |

Among successful kernel pairs selected by the checker, the first legal multiple is $2P,3P,4P$ in respectively $20,8,3$ cases at eleven points and $203,16,9$ at twelve points.

Here is why the enumeration suffices. The graph is connected because each component needs at least seven distinct points, counting any point and the six others on its lines. Label the first three triples $012,034,056$. At each least unfinished point $i$ finish its incident triples. Every remaining pair there consists of labels larger than $i$, and pairs at $i$ are disjoint. List pairs with already known labels first in increasing order of their least known label, assigning fresh labels consecutively to unknown partners. Then label any pairs of two unknowns consecutively. This gives increasing lexicographic pair order and always uses the next unused label on first encounter. Connectivity prevents reaching an unlabelled least unfinished point before finishing the system. Recursing under these conventions visits some representative of every isomorphism class. Reused pairs and degrees over three are excluded.

For deduplication, the initial vertex colour is the number of distinct endpoints of three-step walks plus $n$ on line vertices. Each count lies between $1$ and $n$, so the two sorts remain separate. Three rounds of refinement retain the previous colour and the multiset of neighbours' colours. These signatures are used only to restrict the search. Actual equivalence requires a full bijection preserving adjacency and nonadjacency, checked by backtracking. This completes the finite verification.
