# Four subspaces admit finite dimension tests, five encode every linear rank cone

A term in subspaces is built using sum and intersection. For a list $\mathcal T$ of such terms write
$$
 \mathcal P_k(\mathcal T)
 =\{(\dim t)_{t\in\mathcal T}\mid
  \text{all assignments in a common finite-dimensional space over }k\}.
$$
These vectors form an additive monoid by direct sum. Denote by $\mathcal R_k(n)$ the special case consisting of the dimensions of the sums on all nonempty subsets of $n$ subspaces. All cones below are closed conical hulls.

**Theorem 1.** Fix any field $k$.

1. On at most four variables the monoid $\mathcal P_k(\mathcal T)$ has a computable generating list of linear cardinality. The generators have realizations in ambient dimension linear in the total length of the terms, written as trees. The list is computable in polynomial time.
2. On five variables, for each $n$ there is a fixed list $\mathcal T_n$ with integral linear maps
$$
 \mathcal R_k(n)\ \xrightarrow{\ J\ }\ \mathcal P_k(\mathcal T_n)\
 \xrightarrow{\ L\ }\ \mathcal R_k(n),\qquad LJ=I .
$$
The same lists and maps work over all fields. The retraction holds both for individual profiles and for their cones.

Consequently validity of a homogeneous integer inequality in dimensions of terms is polynomial-time decidable on four variables and co-r.e. complete on five. In the latter case even the list of terms can be fixed, varying only the coefficients.

**Theorem 2.** One can replace the middle monoid in part 2 by the ranks of just the vertices and edges of a graph. Here each vertex gets a subspace, and each edge records the dimension of the sum of its endpoints. The graph can be bipartite of maximum degree at most three, of arbitrarily prescribed minimum girth, and of **pathwidth at most six**, independently of $n$ and the girth.

On adjoining an anchor to those edges the retraction also works for projected log discrepancies in characteristic zero, with balanced rows of $L$. It works over all characteristics for orders given by weights one and two in linearly changed coordinates. Section 7 specifies this version, including the behavior at the zero vector.

The lower bound for validity uses [Ruiyang Chen, Corollary 7](https://arxiv.org/abs/2612.24918). The retractions are independent of that result. Their main difficulty is that a sum of intersections generally differs from the intersection of a sum. We use a linear shift with separate chains meeting at a common endpoint, and measure the failure of independence away from that endpoint.

**Correction.** The terminal copy in Section 3 is the image of the longest shift. The kernel alone cannot select it because different chains may cancel just before arrival. The backward computation in Sections 3–6 accounts for those cancellations.

## 1. The four-variable calculation

Work first over an algebraically closed field. Regard the four inclusions as a representation $V$ of the quiver with four arrows into a central vertex. Use the indecomposable classification and Hom formulas of [Mróz, *The dimensions of the homomorphism spaces to indecomposable modules over the four subspace algebra*, Sections 1 and 2](https://arxiv.org/abs/1207.2081). We give details of the uniform bound extracted from these tables.

A term dimension is a difference
$$
 [M,V]-[M',V],\qquad [M,V]=\dim\operatorname{Hom}(M,V).
 \tag{1}
$$
Take as central space of $M$ the space on one formal vector per node of the term tree, modulo the following relations. At a sum the parent vector is the sum of the two child vectors. At an intersection all three vectors agree. At each outer vertex take one basis vector per leaf of that label, mapping to its formal vector. For $M'$ impose also that the root vector is zero. A morphism to $V$ specifies compatible vectors in the ambient space, with the leaves belonging to the indicated subspaces. The possible root values form exactly the evaluated term by induction. The kernel of evaluation is the second Hom space. Both source representations have total dimension at most twice the number of nodes.

Here are the features of the cited tables used below.

* The homogeneous regular family consists of the two axes, diagonal and graph of a Jordan block with parameter different from zero and one, up to coordinate conventions. Each pair is complementary. Every term evaluates to zero, the whole, or a named space by the same rules as for four distinct lines in a plane.
* The remaining rows are finitely many isolated cases and finitely many sequences indexed by an integer $j$ starting at zero or one. Use the parity splits of the tables, in particular on the outer preprojective and preinjective rows and the exceptional regular rows. In each sequence one step adds $(2,1,1,1,1)$ to the dimension vector, central dimension first. The representatives are defined over the prime field. Ignore outer simples, which cannot occur as summands of inclusions. In fact a kernel at an outer vertex splits off copies of that simple.
* In each sequence the Hom dimension for fixed source $M$ is a corank of one of the block matrices $\mathcal M_1,\mathcal M_2,\mathcal M_3$ in Section 1 of the reference. The number of repeated blocks is $j$ up to a fixed shift. Their row and column sizes are bounded by an absolute constant times the total dimension of $M$, since the blocks use a bounded number of its arrow matrices. The corank convention does not affect eventual affinity because both matrix dimensions are affine.

For clarity, these matrices have a distinguished initial diagonal block, followed by repeated diagonal blocks $Z$ with a constant adjacent block $F$ immediately below or above the diagonal. The link to the initial block can be different. In the third type there is one extra final block column, continuing the upper diagonal. We prove that the kernel dimension is affine after linearly many steps, with a bound independent of the entries.

For the upper types write the repeated equations on column vectors as
$$
 Z v_i+F v_{i+1}=0 .
$$
The right boundary value is zero in the square block pattern and unrestricted in the pattern with one extra column. Starting with that boundary space, the possible values at the next position to the left are obtained by iteration of
$$
 U\longmapsto\{v\mid Zv\in F U\}.
$$
Starting at zero the spaces increase, and starting at the whole they decrease. They stabilize within the dimension of a repeated variable space. For a suffix of solutions with first-value space $U$, extending by one position increases its dimension by
$$
 \dim\ker Z-\operatorname{codim}_{U}\{u\in U\mid Fu\in\operatorname{im} Z\}.
$$
Thus the increment is constant after stabilization. Adding the distinguished initial equation produces a fixed final correction by the same formula. For the lower type take the transpose first, adjusting nullity by the difference in matrix dimensions. This proves the assertion with an effective bound, for instance by using the maximum block row or column size and allowing two extra steps for indexing.

By (1) all term dimensions, as well as those of the six pair intersections, are therefore affine along each sequence after $O(N)$ steps for $N$ total input nodes plus one. The bound is computable from the block sizes for the two sources per term and the pair intersections.

## 2. Actual generators over the given field

In a sequence as above every pair intersection has eventual slope zero or one. The dimension is nonnegative and bounded by the individual dimension, whose slope is one. Use the subspace distance
$$
 d(U,V)=\dim U+\dim V-2\dim(U\cap V).
$$
It is the shortest path length along inclusions of codimension one. Indeed a step changes distance to a fixed target by at most one, and passing through the intersection attains the bound. Thus both sum and intersection with a fixed subspace are nonexpansive, since they preserve inclusion and cannot increase a step. Distance also bounds absolute dimension difference.

Declare two labels equivalent when the pair intersection has slope one, that is, when their subspaces remain a bounded distance apart. This is an equivalence relation. For inequivalent labels the intersection stays a bounded distance from zero and the sum a bounded distance from the ambient space. Hence by nonexpansion each term stays a bounded distance from the result of applying the rules for lines in a plane, using one distinct line per class. In this comparison zero and the whole are represented by zero and the ambient space, and a line by any representative of its class. Induction through the term tree justifies the comparison, including operations involving zero and the whole. The vector of slopes is therefore exactly the dimension profile $g$ of these lines.

Over any field $2g$ is realizable. Four distinct lines suffice over fields larger than the binary field. Over the binary field use the lines over the field of four elements and restrict scalars. Thus a sequence after its affine threshold needs only its first two tail values and $2g$ as generators, in addition to its finite prefix. All its individual values are realizable over the original field by the prime-field matrices of the classification.

The homogeneous rows contribute multiples of the four-distinct-line profile $g_0$. For $k\ne\mathbb F_2$ use $g_0$ itself. Over $\mathbb F_2$ use $2g_0$ and $3g_0$, realized by restriction from the fields of four and eight elements. The total homogeneous multiplicity, counting a Jordan block by its size, cannot be one after scalar extension from $\mathbb F_2$ to its algebraic closure. Frobenius preserves the multiset of indecomposables by uniqueness of decomposition. A lone size-one parameter would be fixed by squaring, impossible outside zero and one. Every integer at least two is generated by two and three.

Extending scalars preserves term dimensions, and direct sums add the profiles. Applying this decomposition to the scalar extension of any assignment proves that the displayed generators suffice over $k$. They have the asserted linear counts and dimension bounds. For computation one may take both possible parity starts of each tail by using a common upper bound on the stabilization times. Slopes are obtained by subtraction. The profile calculations on finite representatives use linear systems of polynomial size, directly imposing the tree equations before taking any quotient. The matrices have bounded integer entries from the tree and the classification, so rank computation over the prime field has polynomial bit complexity also in characteristic zero. This proves part 1.

## 3. A computation with five subspaces

Fix $n\ge1$. The five variables are $A,X,Y,B,C$. Introduce the operation
$$
 T(V)=X\cap\big(C+(Y\cap(B+V))\big).
$$
For each nonempty $Q\subseteq[n]$, start $R=A$. For $i=\max Q-1,\ldots,1$ replace $R$ by $T(R)$, then add $A$ if $i\in Q$. Denote the final space by $R_Q$. To read the result use the reverse operation
$$
 U(V)=X\cap\big(B+(Y\cap(C+V))\big).
$$
Put $m=n-1$, $O=X\cap Y$, and record the numbers
$$
 z_Q=\dim U^m(R_Q)-\dim U^m(O),\qquad w_Q=\dim R_Q-z_Q .
$$
We first show how arbitrary ranks are encoded, then ensure that the output is always a rank vector even for five arbitrary inputs.

Take $U_1,\ldots,U_n$ spanning $W$, with rank vector $h$. Make $X$ the direct sum of one terminal copy of $W$ and, for every $j\ge2$, a private chain of $j-1$ copies of $W$. Let $S$ shift the copies on each chain one step toward the terminal copy, send the closest one there, and kill the terminal copy. Let $Y$ be another copy of $X$, working in $X\oplus Y$. Use as $B$ the graph of $S$ into $Y$ and as $C$ the graph of the identification. Place $U_1$ at the terminal and each $U_j$ at the farthest position of its chain, taking their direct sum as $A$. On subspaces of $X$, $T(V)=SV$ and $U(V)=S^{-1}(V)$, where the latter denotes the full inverse image. In particular
$$
 R_Q=\sum_{i\in Q}S^{i-1} A,\qquad
 z_Q=h(Q),\qquad
 w_Q=\sum_{i\in Q}\sum_{j>i}h(\{j\}).
 \tag{2}
$$
Indeed $O=0$ and $\operatorname{im} S^m$ is precisely the terminal copy, also for $n=1$. The inverse image dimension drops by $\dim\ker S^m$ on subtracting the baseline, leaving $\dim(R_Q\cap\operatorname{im} S^m)$. In the $i$-th summand only $U_i$ arrives there, and all nonterminal contributions across all $i$ occupy distinct private positions.

## 4. Controlling arbitrary inputs

Use the additional quantities
$$
 D=X\cap\big(B+(Y\cap(C+X))\big),\qquad
 a=\dim(A+X)-\dim X,\qquad b=\dim X-\dim D .
$$
On $X$ the operation $T$ is an image under a linear relation. Its pairs $(x,x')$ in $X\times X$ are those admitting $y\in Y$ with $y-x\in B$ and $x'-y\in C$. The domain is $D$ by eliminating $y$, and the multivalued part is $K=T(0)$. Choose a linear selection on $D$ and extend it to a map $F:X\to X$. Then
$$
 T(V)=K+F(V\cap D),\qquad T^*(V)=K+F(V)
 \quad(V\subseteq X).
$$
In particular $d(T(V),T^*(V))\le b$, and $T^*$ preserves nonempty sums.

Use $A^*=A\cap X$ and $T^*$ in the same computation, giving
$$
 Z_i=(T^*)^{i-1}(A^*),\qquad R_Q^*=\sum_{i\in Q} Z_i .
$$
The actual operations $T$ and addition of $A$ are nonexpansive on all inputs. Since $d(A,A^*)=a$, comparison one step at a time yields $d(R_Q,R_Q^*)\le n(a+b)$.

Let $I$ and $K_m$ be the image and multivalued part of the $m$-fold composite of the original relation on $X$ (the identity for $m=0$). Thus $I=T^m(X)$ and $K_m=T^m(0)$. On subspaces of $X$, $U$ is the action of the converse relation, by eliminating the intermediate $y$. For $V\subseteq X$,
$$
 \dim U^m(V)-\dim U^m(0)=\dim(V\cap I)-\dim(V\cap K_m).
$$
Indeed the space of pairs in the composite with second entry in $V$ projects onto $V\cap I$ with kernel dimension $\dim U^m(0)$, and onto $U^m(V)$ with kernel dimension $\dim(V\cap K_m)$.

Set $e=\dim O+\dim T^m(O)$. This bounds the sum of $\dim K_m$ and the change in the baseline from $U^m(0)$ to $U^m(O)$, by monotonicity and nonexpansion. Apply the displayed identity to $V=R_Q^*$. Although $R_Q$ need not lie in $X$, every operation defining $U$ is nonexpansive on the entire ambient space. Hence $z_Q$ differs from $\dim(R_Q^*\cap I)$ by at most $n(a+b)+e$. Subtracting from the dimension of $R_Q$ gives an error at most $2n(a+b)+e$ for $w_Q$ relative to the image dimension of $R_Q^*$ modulo $I$.

More generally, suppose we have reported linear readings $\widehat z_Q,\widehat w_Q$ and a nonnegative integral linear quantity $M$ with these errors bounded by $M$. For terms use the exact $z_Q,w_Q$ and $M=2n(a+b)+e$. Put
$$
 H=M+\sum_i \widehat w_{\{i\}}-\widehat w_{[n]}+(n+1)M .
 \tag{3}
$$
Write $\overline Z_i$ for the image modulo $I$. The kernel dimension of addition from $\bigoplus_i\overline Z_i$ is at most $H-M$. This also bounds the kernel on any sublist. That latter kernel maps onto
$$
 \frac{(\sum_{i\in Q} Z_i)\cap I}{\sum_{i\in Q}(Z_i\cap I)}
$$
by lifting each entry and adding, since the ambiguity in each lift is precisely the corresponding intersection. Hence for the genuine rank vector $r$ of the spaces $Z_i\cap I$ we have
$$
 |\widehat z_Q-r(Q)|\le H .
$$

For nonempty $J\subseteq[n]$ let $v_J(Q)$ be one if $Q\cap J\ne\varnothing$ and zero otherwise. It is the rank vector of one line shared by exactly the labels of $J$. These vectors form an integral basis. Indeed the coordinates of $u=\sum_J c_J v_J$ satisfy
$$
 \sum_{\varnothing\ne J\subseteq I}c_J=u([n])-u([n]\setminus I),
$$
taking $u(\varnothing)=0$. Boolean inversion gives uniqueness and existence and bounds $|c_J|\le 2^{n+1}H$ if $|u(Q)|\le H$. Apply this to $u=\widehat z-r$. Then
$$
 L=\widehat z+2^{n+1}H\sum_J v_J
 \tag{4}
$$
is always an actual rank vector by adding nonnegative integer multiples of the one-line arrangements to $r$.

For the inputs of (2) $a,b,e$ vanish and $\sum_i w_{\{i\}}=w_{[n]}$, so $H=0$. Take as terms $R_Q$, $U^m(R_Q)$, $U^m(O)$, $O$, $T^m(O)$, $X$, $A+X$ and $D$. All their dimensions in (2) are integral linear in $h$ since $\dim X=(1+\binom n2)h([n])$ and $\dim\ker S^m=\dim X-h([n])$. This gives $J$ and proves part 2 on individual profiles. By continuity and the section the maps also retract the cones, and $LJ=I$ as a linear identity since the $v_J$ span.

For the complexity conclusion, apply Chen's fixed-variable rank inequality theorem to (4). Conversely a violation of a term inequality is enumerable over each fixed field. Extension to the algebraic closure preserves dimensions. Existence in given dimensions is described by finite polynomial rank conditions using the tree equations. Thus any violation over an algebraically closed field descends to the algebraic closure of the prime field and uses only a finite extension of the prime field. Restricting scalars multiplies all dimensions by a positive integer, after which one may extend to the given field. Enumeration over algebraic numbers or finite fields of the fixed characteristic therefore suffices. This also applies to the pair rank tests below.

## 5. Keeping the graph narrow

We implement the same computation by pair observations. First retain five permanent names for the inputs. Each sum or intersection gate makes a fresh name $Z$ from two inputs $U,V$ and queries the three pairs between them. Use this for computing $D$ from $X$, computing $T^m(O)$ and $U^m(O)$ each from a fresh computation of $O$, and computing each $R_Q$ from $A$ followed immediately by $U^m(R_Q)$. Expand one operation at a time. Retain dimension readings in the linear formulas without retaining the temporary names for any further operations. Also query $(A,X)$. If $m=0$ the zeroth powers use the source name directly.

Order the queries chronologically. When a gate replaces a temporary $U$, first query $(U,V)$, then $(U,Z)$, then $(V,Z)$. Here $V$ is permanent. Initial gates use two permanent inputs. There are no simultaneously needed temporaries from different computations.

Give each query two fresh vertices, one for each endpoint name, with an edge between them. Link consecutive occurrences of each name in order by paths with new interior vertices of the same name. Give the query endpoints opposite colors, choosing the lengths of the links with matching parity and at least the prescribed girth and at least two. Unqueried permanent names can be represented by isolated vertices. This gives a bipartite subcubic graph. Every cycle must traverse an entire link because the queries are a matching and link interiors have degree two.

In each gap between queries at most six names have an occurrence on both sides. Indeed besides the five permanent names only one temporary crosses a gap, since the dying temporary ends at the query introducing its replacement. At any query at most seven names have occurrence intervals containing it, counting endpoints. Keep one vertex for each continuing name. Between queries move it along its link one edge at a time, retaining both endpoints of that step in a bag and keeping all other continuing vertices. This needs at most seven vertices. At each query use its two endpoints and the other continuing vertices, starting or dropping names there as appropriate. These bags form a path decomposition since every vertex occurs on a consecutive interval and every edge is covered. Isolates use separate bags. Thus the pathwidth is at most six.

## 6. Error bounds for the graph

We give the argument also for a version with a single extra anchor space $P$. In that version observe all nonempty subsets of $\{P,i,j\}$ at edges and of $\{P,i\}$ at vertices. A vertex with assigned subspace $V_i$ stores $F_i=V_i\cap P$. In the ordinary pair version store $F_i=V_i$. Individual stored dimensions are measured exactly. In the anchored version use
$$
 x_i=r(i)+r(P)-r(Pi)
$$
with $r$ denoting the observed ranks. For each edge the intersection of the two stored spaces has estimate
$$
 t_{ij}=r(i)+r(j)-r(ij)-p_{ij},\qquad
 p_{ij}=r(Pi)+r(Pj)-r(P)-r(Pij).
$$
Here $p_{ij}$ is the intersection dimension of the images modulo $P$. Projecting $V_i\cap V_j$ modulo $P$ shows that $t_{ij}$ underestimates $\dim(F_i\cap F_j)$ by between zero and $p_{ij}$. In the ordinary version take $p_{ij}=0$ and $x_i=r(i)$. In either version estimate the sum by $x_i+x_j-t_{ij}$. In the anchored version every form so far is balanced, meaning it kills all modular vectors $r(S)=\sum_{i\in S}c_i$.

Choose one representative stored space for each name, always using its true dimension when reading a single name. Put
$$
 E=\sum_{\text{queries }ij}p_{ij}+
 \sum_{\text{link edges }ij}(x_i+x_j-2t_{ij}).
$$
Each stored space is within $E$ of its representative by the distance inequality along its link path. Hence each queried sum or intersection differs from that of the representatives by at most $3E$. In the following formulas use the representative spaces and write $s(U,V)=\dim(U+V)$ and $f(U,V)=\dim(U\cap V)$, with hats indicating the corresponding query estimates.

For a gate with output $Z$ use the following charge.
$$
\begin{aligned}
 Z\text{ intended as }U+V\quad&
 2\widehat s(U,Z)+2\widehat s(V,Z)-\widehat s(U,V)-3\dim Z+15E,\\
 Z\text{ intended as }U\cap V\quad&
 -2\widehat f(U,Z)-2\widehat f(V,Z)+\widehat f(U,V)+3\dim Z+15E .
\end{aligned}
$$
This bounds the distance to the intended result. For the first formula remove hats and the allowance and use
$\dim(U+V+Z)\le s(U,Z)+s(V,Z)-\dim Z$.
For the second apply the first exact inequality to annihilators. The five units of absolute query coefficients cost at most $15E$.

Let $G$ be the sum of all gate charges. With permanent representatives fixed, any intermediate or final representative differs from its exact computed space by distance at most $G$, by nonexpansion and the single chain of dependencies in each computation. Use primes on entire computed expressions for these representatives, taking $O'$ from the computation of $T^m(O)$. Put
$$
 a'=\widehat s(A,X)-\dim X+3E,\qquad
 b'=\dim X-\dim D'+G,\qquad
 e'=\dim O'+\dim(T^m(O))'+2G .
$$
These dominate $a,b,e$ respectively. Read $\widehat z_Q$ as $\dim(U^m(R_Q))'-\dim(U^m(O))'$ and $\widehat w_Q$ as $\dim R_Q'-\widehat z_Q$. The additional error over the exact computation is at most $2G$ and $3G$ respectively. Thus
$$
 M=3G+2n(a'+b')+e'
$$
suffices in Section 4. Equations (3) and (4) now give an integral rank-valued linear map on the observed data, balanced in the anchored version.

For the section use (2), giving every occurrence of a name the same exact subspace, including along links. In the anchored case use $P=X\oplus Y$. Every charge and $M,H$ vanish. To see linearity of the entire section, every partial computation between complete shifts or additions is a sum of distinct powers of $S$ applied to $A$. Formula (2) applies with the corresponding set of exponents incremented by one, also after a shift. For such an input $R$ to a shift put $w=\dim SR$, read by the same rule for the incremented exponents. The dimensions of the four successive results
$$
 B+R,\quad Y\cap(B+R),\quad C+(Y\cap(B+R)),\quad T(R)
$$
are $\dim X+w,w,\dim X+w,w$. The computation of $D$ gives in succession the whole space, $Y$, the whole space and $X$. The computation of $T^m(O)$ starts at zero and each forward shift returns zero.

For a reverse step on $V\subseteq X$ the four successive results have dimensions $\dim X+\dim V,\dim V,\dim X+\dim V,\dim S^{-1}(V)$ because both graphs meet $Y$ trivially and $C$ is the graph of the identification. For $0\le a\le m$ and initial input $R$ equal to $R_Q$ or zero,
$$
 \dim (S^a)^{-1}(R)=\dim\ker S^a+\dim(R\cap\operatorname{im} S^a).
$$
Each $\operatorname{im} S^a$ is a coordinate sum of copies of $W$, containing the terminal one. In $R_Q$ that slot contributes $h(Q)$ and every retained private position contributes just one singleton rank. Thus all these dimensions are integral linear in $h$.

For an exact gate the three queried sums follow from the input and output dimensions by containment and the dimension formula. The extra query is covered by $A\subseteq X$. This gives integral linear sections on profiles and cones, just as in Section 4.

## 7. Projected discrepancies

Let $k$ be algebraically closed and use nonempty coordinate blocks of arbitrary sizes $b_i$, one per label in the anchored version. For a normalized prime divisorial valuation centered at the origin of affine space, record the log discrepancies $A(S)$ of the restrictions to the indicated coordinate projections. Retain the given scale, multiplying the primitive discrepancy by the restriction index. Write $b(S)=\sum_{i\in S} b_i$.

In characteristic zero, the negative of the balanced rank map of Section 6 takes these discrepancy profiles exactly onto $\mathcal R_k(n)$, and retracts the closed cones with an integral linear section. The same holds in every characteristic when testing only monomial orders with weights in $\{1,2\}$ after invertible linear changes. Here is a proof of both directions.

For an arbitrary characteristic-zero divisor, there is an integer $N$ such that $Nb(S)-A(S)$ is a rank profile. First, each nonempty restriction has positive values on coordinates and residue transcendence degree $b(S)-1$. Omitting coordinates lowers the residue transcendence degree by at most their number, as lifts of independent residues over the smaller residue field are independent over the smaller function field by dividing a relation by a coefficient of least value and reducing. Conversely a uniformizer together with independent residue lifts gives algebraically independent elements by least orders. Normalizing the affine model on these elements in the finite function field extension gives a discrete valuation ring above the generic parameter divisor dominated by, hence equal to, the restricted valuation ring. Original coordinates are regular there and graph closure gives a model over the projection.

Use the logarithmic differential lattice at the full divisor, with basis $dt/t$ for a uniformizer $t$ and differentials of residue transcendence basis lifts. This follows from smoothness near the generic point in characteristic zero. In this basis form the matrix of coordinate differentials. For a selection of columns the minimum order of its maximal minors equals $A(S)$. Indeed the selected volume has logarithmic order downstairs equal to its discrepancy in the prescribed scale, since passing to a logarithmic parameter adds one in primitive scale. The downstairs logarithmic basis wedge remains primitive upstairs. Its parameter is a unit times $t^e$ so its logarithmic differential has nonzero coefficient $e$ on $dt/t$ modulo $t$, and the other residue differentials remain independent by separability.

Complete the valuation ring as $K[[t]]$ with residue field $K$ by the equicharacteristic coefficient field theorem. Take $N$ larger than all Smith orders of all selections. The block column images modulo $t^N$, viewed as $K$-spaces, have ranks $Nb(S)-A(S)$ since each Smith entry of order $a$ contributes $N-a$. These finite rank conditions descend to $k$ by algebraic closedness applied to their minor equations and inequations. The balanced map kills the modular part.

For the converse take the anchored rank section of Section 6 for $h\ne0$, represented in the space $P$. Use equal block sizes $\dim P$. Map each block of coordinate linear forms onto its assigned subspace, mapping the anchor block onto $P$. In an adapted basis put weight two on the combined kernel and one on a complement. This is primitive. On any selection of blocks take a basis beginning with its intersection with the kernel. The remaining vectors have independent weight-one parts. Hence the initial forms are algebraically independent and the restricted order is monomial in that basis. Its discrepancy is
$$
 A(S)=2b(S)-r(S)
$$
for the section ranks $r$. The same formula applies to every order of this type by quotienting the space of linear forms by its weight-two subspace. The calculation is characteristic-free. Indeed positive integral monomial weights give scaled discrepancy their sum. After dividing by their gcd complete the primitive weight column to a unimodular matrix and use its rows as exponents of a birational monomial substitution with the first variable a parameter and the others units. Equal-weight terms have distinct remaining exponents. The logarithmic volume changes by a unit determinant, giving the claimed formula.

This supplies a linear section at every nonzero rank profile, extending to the cone with zero mapped to its origin. For an individual lift of zero take an all-one order, whose discrepancy profile is modular. Thus the same bounded pathwidth of the graph left after deleting the anchor permits co-r.e. complete balanced validity even on the restricted orders.
