# Comparing graph reductions in bounded-degree Polynomial Calculus

[Galesi, Grochow, Pitassi and She, Question 7.5](https://arxiv.org/pdf/2305.19320#page=33) list four routes from graph isomorphism to tensor isomorphism and ask which are equivalent under low-degree Polynomial Calculus (PC). The intermediate problems alone do not specify unique reductions. We give precise versions and prove mutual reductions of the resulting **equations on the same input pair**.

**Theorem.** Over every field of characteristic zero, all four routes below and the code tensor of [GGPS, §5](https://arxiv.org/pdf/2305.19320#page=13) are pairwise equivalent by constant-degree PC reductions, on arbitrary graph pairs, with the format and faithful-image conventions below. They are also equivalent to the original graph equations.

* The incidence code with three dedicated columns per edge, as a diagonal matrix Lie algebra.
* The edge representation of a direct sum of copies of $\mathfrak{sl}_2$, with the adjoint representation on both endpoints.
* The alternating space with one elementary alternating matrix per edge.
* The algebra with vertex idempotents and a square-zero radical of directed edges.

In the four routes use the identity links of §3 followed by the partition-removing construction of [Futorny, Grochow and Sergeichuk (FGS), Lemma 2.2](https://arxiv.org/pdf/1810.09219#page=17). Sections 4–8 first give the equivalence with a common elementary graph transformation. Section 9 removes that transformation by treating isolated vertices, leaves and equal neighborhoods. In the semisimple route we compare isolated counts and omit isolates from the faithful image algebra. We do not assert the result for every alternative coding of an intermediate problem or for arbitrary positive characteristics.

**Partition theorem.** Independently of the graph applications, the FGS removal of a partition admits a reverse constant-degree PC reduction in characteristic zero, for arbitrary arrays. This includes arrays containing copies of the very summands used for padding. Both directions have polynomial output dimensions for a constant number of blocks. The reverse reduction will use traces and a correction of the projected inverse maps.

## 1. Proof conventions

We use [GGPS, §2](https://arxiv.org/pdf/2305.19320#page=5). A reduction from equations $P$ to equations $Q$ substitutes bounded-degree polynomials in the variables of $P$ for the variables of $Q$, deriving the substituted equations from $P$ in bounded degree. Bounds called constant are absolute and independent of all graph and matrix dimensions. Both directions refer to this notion, including for satisfiable inputs. The reductions compose a constant number of times.

All linear maps that must be invertible have named inverses with both product identities imposed. A block partition requires each map and inverse to preserve the specified blocks. We can write tensor equivalence in input-output notation, for example

$$
H T(x,y)=T'(F x,G y),
$$

or as equivalence of a linear family of matrices $M(z):V\to U$,

$$
P M(z)=M'(Rz)Q.
$$

These conventions are interchanged with the three covariant tensor equations by transposing named inverses and canceling inverse pairs. The equations mean coefficient identities on basis vectors. The reverse identities follow by inserting the inverses. Each conversion uses only a bounded number of multiplications of matrices with linear entries.

Throughout, a fixed number of rounds of sums, products and substitutions of already derived bounded-degree identities costs constant PC degree. Expand a multiplier and multiply one variable at a time, then add the results. Arbitrarily many summands are allowed. In particular, the statement that a matrix with polynomial entries belongs to a fixed linear space means that all defining linear equations have been derived. One may then expand it in a fixed basis using constant linear functionals, by ordinary linear combinations of those equations. All multiplications below have bounded depth, even when the spaces have large dimension.

A useful device is a matrix $Z$ with zero products of distinct entries in each row or column, with a two-sided inverse $Z'$ having the same property. Then

$$
p_{ai}=Z_{ai}Z'_{ia}
$$

are permutation indicators. Both sets of sums equal one, distinct entries in each row or column annihilate one another, and multiplying a sum by a summand gives idempotence. Also $p_{ai}Z_{ai}=Z_{ai}$ and $p_{ai}Z'_{ia}=Z'_{ia}$. In a calculation multiplied by $p_{ai}$ the selected entry thus has inverse $Z'_{ia}$. One can use the same calculation for any fixed number of selections by multiplying their indicators. These are identities in PC, without branching on values.

## 2. Reversing a partition removal

Write $M(z):V\to U$ with $z\in W=\bigoplus_i W_i$, omitting empty blocks. Let $m=\dim U$, $n=\dim V$, $d=\min(m,n)$, and $w_i=2^{i-1}(d+1)$ for $i=1,2,\ldots$. The other two directions may still be partitioned. In the first blocks of $U,V$ adjoin $w_i$ copies of the pair of spaces $K,W_i^*$, with maps

$$
L_i(z):W_i^*\longrightarrow K,\qquad \lambda\longmapsto\lambda(z_i),
$$

where $K$ is the coefficient field. Take the block direct sum with $M(z)$ and drop the partition requirement on $R$. This is exactly the row of identity strips per block in [FGS, §2.4](https://arxiv.org/pdf/1810.09219#page=17), up to ordering. For a forward reduction, extend $P$ by identities and $Q$ by copies of $R_i^{-T}$, where $R_i$ is the map on $W_i$. The added equations are inverse identities. The reverse direction occupies the rest of this section.

### Detecting the added types

For an enlarged family $M_+$ form the finite-dimensional algebra

$$
E=\{(A,B): A M_+(z)=M_+(z) B\text{ for every }z,\quad
A,B\text{ respect the remaining partitions}\}.
$$

Conjugation by the two witness maps $P,Q$ induces inverse algebra maps between $E,E'$ for the two enlarged families. Indeed insert $R^{-1}z$ into the equivalence, use the defining equation for $(A,B)$ and cancel. On fixed bases these maps have quadratic entries. They preserve the two separate traces on the row and column spaces, by cyclicity.

We describe fixed linear coordinates for the argument, first over an algebraic closure. Decompose the two-space representation into indecomposables, respecting the remaining partitions. This means splitting by simultaneous block-preserving direct sums until no further such split exists. Intertwiners are pairs satisfying the same commuting equations, with source and target representations as appropriate. Group isomorphic summands into types $D$, of multiplicity $m_D$. There is a surjective algebra map

$$
E\longrightarrow \prod_D M_{m_D}(K)
$$

over the algebraically closed field, as follows. On an indecomposable the nonunits of its endomorphism algebra form an ideal with scalar quotient. Indeed the kernel and image of a sufficiently high power split the representation, so each endomorphism is either invertible or nilpotent. Products with a nonunit are nonunits on either side. If two nonunits added to a unit, multiplying by the inverse would express one as a sum of two nonunits, impossible since one minus a nilpotent is invertible. Subtracting an eigenvalue from an endomorphism gives a nonunit, proving the assertion about the quotient. A composite from an indecomposable through a different indecomposable type back to itself is a nonunit, since a unit would split off a copy of the first type in the second. Thus keeping the same-type blocks and reducing each entry to its scalar quotient is multiplicative. Ordinary matrices of scalar maps give surjectivity.

The kernel is precisely the null space of the pairing

$$
(x,y)\longmapsto\operatorname{tr}_U(xy)+\operatorname{tr}_V(xy),
$$

where the traces here include the added spaces. Indeed on each side the trace of an endomorphism equals the sum of the ordinary matrix traces in the quotient weighted by the respective dimensions of one indecomposable. The nonunit parts give zero trace by nilpotence. The combined weights are positive integers, and the ordinary trace pairing on a full matrix algebra is nondegenerate. This is one use of characteristic zero.

Consequently the conjugations descend to mutually inverse algebra maps on these products in bounded degree. For a kernel vector, pair its image against each target basis vector using the inverse conjugation and trace preservation. This derives the kernel equations. The descended maps, denoted by $\phi,\psi$, can be written using fixed linear sections and projections. They preserve the two traces and induce inverse maps on the centers by transporting commutation with every basis vector.

For the coordinate units $e_D$ of the center put $\phi(e_D)=\sum_J p_{JD}e'_J$. Images of orthogonal idempotents summing to one give orthogonal idempotents in each row, summing to one. The inverse center map has coefficients $q_{DJ}$. Multiplying the diagonal identity of the center map times its inverse by $p_{JD}$ gives $p_{JD}q_{DJ}=p_{JD}$, and the other product similarly gives $p_{JD}q_{DJ}=q_{DJ}$. This proves the column equations too, even if the two center dimensions were not known to coincide.

These indicators vanish unless the following three integers agree between $D$ and $J$.

$$
m_D^2,\qquad m_D\dim U_D,\qquad m_D\dim V_D.
$$

For the first, the trace of left multiplication by $e_D$ on the quotient algebra is $m_D^2$. It is preserved since the two left multiplications are intertwined by $\phi$ with inverse $\psi$. The other two are the traces on the original pair of spaces. For each trace multiply the resulting sum identity by $p_{JD}$ and use column orthogonality. No large minor, rank comparison or high power of a variable matrix occurs in these derivations.

Each $L_i$ has scalar endomorphisms and is indecomposable. Distinct $i$ give distinct types by the kernels in $W$. Its total multiplicity lies in $[w_i,w_i+d]$, since every copy in the original family uses at least one dimension on each side. These intervals are disjoint. Every other type supported on both sides has multiplicity at most $d$, and a type supported on just one side has a zero trace in one of the last two tests. Therefore $L_i$ corresponds only to $L_i$ in the target. If the multiplicities differ, the indicator sum yields a constant-degree refutation. In that case any substituted equations can be derived in bounded degree from one. Otherwise the projection $D_i$ onto all copies of $L_i$ is carried to the projection $D'_i$ modulo the trace kernel.

### Recovering the partition and canceling the padding

Inside the $L_i$-to-$L_i$ corner the trace kernel vanishes, since every intertwiner between copies is scalar. Thus the column-space corner on the target copies of $L_i$ of $Q D_{i,V}Q^{-1}$ is exactly the identity. For $z_i=0$,

$$
M'_+(Rz)\,Q D_{i,V} Q^{-1}=P M_+(z)D_{i,V}Q^{-1}=0.
$$

Restrict to target rows and columns of type $L_i$. The direct sum structure gives $L_i(Rz)=0$, proving $(Rz)_i=0$. Applying this to each block and also in reverse derives block preservation by $R,R^{-1}$.

Delete *all* the indicated types for the moment on both sides. Write $C,C'$ for the remaining families and $L,L'$ for the deleted families. The diagonal blocks $a:C\to C'$ and $b:C'\to C$ of the paired witnesses and their inverses intertwine the remaining families with the indicated parameter change. The off-diagonal paired maps are also intertwiners with that change. Identify the twisted target copies of $L_i$ with ordinary copies by the just-derived block maps, using the identity on their rows and $R_i^{-T}$ on their columns. Thus we may regard the two deleted families as copies of the same types, even when composing maps through $C$ or $C'$.

The errors $I-ba$ and $I-ab$ are composites through the deleted types by the two inverse laws. Both errors square to zero. Indeed the middle pair in such a square goes from a deleted type through a remaining family back to a deleted type. For distinct deleted types every such map is zero, since the two evaluation families use independent parameter blocks and their rows are spanned by evaluations. For identical types a nonzero composite would be a nonzero scalar and split off a deleted summand. The latter argument applies to constant intertwiners. To see the PC justification, when the middle family is $C$, identify the deleted target copies as above so the two factors lie in fixed linear spaces of intertwiners involving $C$. Expand both in fixed bases. All basis products vanish by the splitting argument. When the middle family is $C'$, use the inverse parameter change to make the fixed spaces involve $C'$ instead. This proves the zero identities at bounded degree.

Now $2b-bab$ is a two-sided inverse of $a$ by the two square-zero identities. This supplies the desired maps and inverses on the remaining spaces. Put back the original copies of each $L_i$, excluding just the $w_i$ new copies, using the explicit identity and inverse-transpose maps. The numbers to restore agree by the multiplicity tests. In the original coordinates we have recovered the partitioned equations.

For descent to the coefficient field one needs only the splitting of the indicated evaluation summands there. For a fixed $L_i$ the spaces of maps into and out of the family are given by linear equations. A copy splits off exactly if some pair has nonzero composite in $\operatorname{End}(L_i)=K$. This can be tested on bases and is unchanged by field extension. Split repeatedly over $K$ and retain a complement having none of these summands even over the closure. Thus the final substitutions use base-field coefficients. Bounded-degree PC derivability of a base-field polynomial also descends. In degree at most $D$, start with the linear span of the allowed input equations and repeatedly add the products of variables with the intersection of the current span and degree at most $D-1$. This stabilizes in finite dimension and all operations commute with field extension by linear algebra. This finishes the partition theorem. There are at most three partition deletions, one per direction, so the same conclusion holds for the full erasure.

## 3. Linking repeated maps

The following identity blocks specify the precise partitioned tensors used before applying §2. They use the device in [FGS, Corollary 3.3](https://arxiv.org/pdf/1810.09219#page=22). All summands in an input or output are separate parts before erasure. Unspecified products are zero.

* For a matrix Lie algebra given by a faithful linear family $M(z)$ acting on $V$, use the bilinear map $(z,t),v\mapsto M(z)v+t v$ from $(W\oplus K)\times V$ to $V$. If the maps on $W,K,V$ at the inputs are $R,\lambda,F$ and the output map is $H$, the identity block forces $H=\lambda F$. Hence $F M(z)=M'(Rz/\lambda)F$. Conversely use $\lambda=1$ to extend a conjugacy.
* For an alternating map $B:V\times V\to W$ use

$$
((x,s),(y,t))\longmapsto (B(x,y),t x+s y)\in W\oplus V.
$$

For the input maps $(F,\lambda),(G,\mu)$ the new output block map equals $\mu F=\lambda G$. Hence the old comparison with output $H$ gives $B'(F x,F y)=(\lambda/\mu)H B(x,y)$. An isometry extends by setting both scalars to one.
* For an algebra multiplication $B:V\times V\to V$, put the same links into the original output, using $B(x,y)+t x+s y$. Then $\mu F=\lambda G=H$, and $H B(x,y)=B'(H x,H y)/(\lambda\mu)$. Thus $H/(\lambda\mu)$ is an algebra isomorphism. Again use scalars one in the forward direction.

Division by a scalar here always uses its named inverse. The input blocks distinguish the different summands of the bilinear formulas even when the output block is shared. This proves both reductions for each linkage.

## 4. Graph equations and the common preprocessing

Use finite simple undirected graphs. Graph equations have permutation indicators $p_{ai}$, with $i$ a source vertex and $a$ a target vertex, and vanishing products for adjacency mismatches. This includes both edges sent to nonedges and the converse. Products for any fixed number of assignments sum to one over candidate images by multiplying the corresponding row or column sums. Collisions and mismatches kill incompatible tuples. In characteristic zero a difference in the numbers of vertices or edges is detected in constant degree by summing indicators in both ways, using ordered endpoints for edges. We use the usual format convention of returning a fixed no instance for such a difference. One may use the inconsistent constant equation, or a zero tensor compared with a nonzero tensor. Empty equal inputs may likewise be answered immediately.

For each original vertex attach two dedicated five-cycles meeting at that vertex, with all eight new vertices different. The resulting graph has minimum degree two. Each original vertex has at least four neighbors, each new vertex two. No distinct $i,j$ satisfy $N(i)\subseteq N(j)\cup\{j\}$. For an original $i$, its dedicated neighbors on the two different cycles preclude this inclusion. For a new $i$ the inclusion would give a triangle or a four-cycle through $i$, impossible.

To extend the graph indicators, transport the two cycles in fixed corresponding orders with their base vertex. Each new indicator is zero or an original indicator, and the equations follow directly. For the inverse direction an original vertex cannot map to a new one. Multiply that proposed assignment by the product of the sums for three distinct neighbors. No compatible tuple remains. The transpose excludes the reverse assignment. Restricting to the old vertices now recovers every original graph equation.

For each construction below the forward graph reduction assigns the indicated vertex permutation, its induced ordered or unordered edge permutation, or its signed version for oriented wedges. More explicitly the coefficient from an ordered tuple $(i,j)$ to $(a,b)$ is $p_{ai}p_{bj}$, with the two orientations added for unordered edges and subtracted for wedges in fixed orientations. For a tensor product of two labeled factors on an edge one uses the identity on the two factors in the matching order and the flip in the opposite order. Inverses use the transposed permutation assignments. The codes also use three labeled copies of the edge permutation, one per dedicated column position.

Here is a direct justification of the bounded-degree verifications with these substitutions. A comparison on basis inputs and its output coefficient involves only a bounded number of vertex labels in each tuple. Insert the sums for the images of the source labels or the preimages of the target labels whenever required. In each resulting term, sums over intermediate labels of a transported tuple collapse by the row and column collisions to the unique assigned labels. Terms with inconsistent equalities or adjacency vanish by graph axioms. The surviving computations on those fixed labels are ordinary relabeling, including inverse cancellation. This proves the inverse laws and the comparison equations for the local tables given below. In the Lie case the action on an edge tests just its two endpoints and one vertex label. In the code case each entry tests equality of edges or incidence with one vertex. The remaining tables test equality, incidence or adjacency on at most two input tuples and their output. Thus the number of summed assignments inserted per identity is bounded by an absolute constant. In particular the proof does not enumerate complete graph permutations.

## 5. Recovering vertices from the code

Use [Grochow, Lemma 2.4](https://arxiv.org/pdf/1112.2012#page=4) and the same matrix in [GGPS, §5](https://arxiv.org/pdf/2305.19320#page=13),

$$
M=[I_m\mid I_m\mid I_m\mid D],\qquad
D_{ei}=1_{i\in e},
$$

where $m$ is the number of edges. Each row has five nonzero entries. Write $M'$ for the target code matrix. Both graphs in this section have minimum degree at least two, and are nonempty.

### The diagonal Lie algebra

For $z\in K^m$ use the diagonal matrix $D_M(z)=\operatorname{diag}(M^T z)$. The comparison after §3 is

$$
F D_M(z) F^{-1}=D_{M'}(Rz).
$$

On an edge basis vector the original matrix is an idempotent of rank five. Thus each column $u$ of $R$ is entrywise idempotent, by the dedicated target coordinates. Every product of six distinct target diagonal entries is zero. Indeed each is a size-six minor of a product through a fixed five-dimensional space, so this follows by the determinant expansion in bounded degree. In particular $u_a^3 u_b^3=0$ for $a\ne b$, by the three dedicated positions of each edge. Idempotence gives $u_a u_b=0$. Apply this also to $R^{-1}$.

For clarity, column collisions in an invertible pair $Z,Z'$ in both directions suffice for the permutation-indicator argument in §1. The row sums of $p_{ai}=Z_{ai}Z'_{ia}$ are one by $ZZ'=I$ and the column sums by $Z'Z=I$. Each kind of collision uses the column collisions in one of the two matrices. Multiplying the column sum by $Z_{ai}$, or the row sum by $Z'_{ia}$, gives the support identities. These imply row collisions as well. Here idempotence implies $R_{ai}=p_{ai}$, since the selected entry is a unit on its indicator. Thus $R$ is an edge permutation.

### Monomial code equations

The same conclusion about edge supports follows from monomial code equivalence, written

$$
M'^T R=Z M^T,
$$

where $Z$ is monomial with inverse, and $R$ is invertible. A monomial matrix has zero row and column collisions, and the inverse can be taken with these equations too. If only the original collisions are given, multiplying $(ZZ')_{ab}=0$ for $a\ne b$ by $Z_{ai}$ gives $Z_{ai}^2 Z'_{ib}=0$. Multiplying the diagonal identity by $Z_{ai}$ gives $Z_{ai}^2 Z'_{ia}=Z_{ai}$ and hence $Z_{ai} Z'_{ib}=0$. The transposed argument gives the other mismatches. Expanding an inverse entry against the corresponding diagonal identity then shows it is supported on its indicator, giving inverse collisions.

On the right every product of six different coordinates of the image of an edge basis vector vanishes, since its initial support has size five. In the expansion two of the six positions must use the same old coordinate, a column collision. For the corresponding column $u$ of $R$, every degree-six monomial with each exponent at most three therefore vanishes, using distinct dedicated coordinates. In particular $(u_a u_b)^3=0$ for distinct $a,b$. To get ordinary collisions use also the two vertex entries of edge $a$. The product of the three dedicated entries for $a$, one dedicated entry for $b$ and those two vertex entries vanishes. Its expansion gives $u_a^5 u_b=0$ after the already known monomials are removed, **except possibly** terms of type $u_a^4 u_b u_c$. For those use the three dedicated entries for $a$, two dedicated entries for $b,c$ (distinct positions even if $b=c$), and one endpoint entry for $a$. All terms other than $u_a^4 u_b u_c$ have exponents at most three, since $b,c\ne a$. Hence these terms vanish as well. This handles every mixed degree-six monomial by choosing the index of largest exponent. Multiply $u_a u_b$ by the fourth power of the corresponding inverse row times $u$, equal to one. The expansion proves $u_a u_b=0$. The reverse equation gives the inverse collisions in exactly the same way.

Let $p$ be the edge indicators of $R$ and $q$ the position indicators of $Z$. For an edge $e$ assigned to $f$ and position $i$ assigned to $j$, multiply the comparison by $p_{fe}q_{ji}$. The two sides have the entries $M'_{fj},M_{ei}$ times selected units. Thus a support mismatch implies $p_{fe}q_{ji}=0$. Consequently

$$
M'^T p=q M^T.
$$

This follows by expanding with the two indicator sums for each source edge and target position.

### Reading vertices

For the diagonal Lie algebra use the preceding conjugacy with edge permutation $p=R$. For the monomial route the last identity gives that very conjugacy with $F=q$, by row and column orthogonality. Let $D_e$ denote the diagonal support matrix of an edge. At a position $i$, its joint eigenvalue list is the incidence column $(M_{ei})_e$. For any two edges $e,h$ and any selected images $f,g$, the product $p_{fe}p_{gh}$ forces

$$
F D_e D_h F^{-1}= D'_f D'_g
$$

after multiplication by that product. For distinct edges the product matrix is zero or the coordinate projector of their unique common vertex. Trace therefore forbids intersection mismatches. Choose for each vertex two distinct incident edges. Transporting the product of their projectors expresses the conjugate of its coordinate projector as a sum of target vertex projectors with quadratic indicator coefficients. The same holds in reverse. These coefficients are permutation indicators by the orthogonal projector argument of §2, applied to the algebra spanned by the vertex projectors, with its own identity.

If a vertex projector is multiplied by $D_e$, the result is itself or zero according to incidence. Conjugating that equality and selecting a target vertex and edge forbids every incidence mismatch. For adjacent vertices sum against the indicators of their common edge to rule out nonadjacent images. Use the inverse action for the converse. This recovers graph isomorphism in constant degree from either route.

### The small tensor of GGPS

The [§5 tensor](https://arxiv.org/pdf/2305.19320#page=15) of a matrix with $N$ columns is the bilinear map

$$
T_M(c,z)=(z_0 Mc,\ (c_i z_{ib})_{1\le i\le N,\ 1\le b\le2}).
$$

Graph permutations extend by permuting code positions, their two dedicated slots and the original edge outputs, keeping the $0$ slot fixed. Write an arbitrary tensor comparison as $H T_M(c,z)=T_{M'}(Yc,Gz)$.

At a position vector $c=e_j$ the map in $z$ has rank three, since $M e_j\ne0$. For $u=Y e_j$ all size-four minors of $T_{M'}(u,-)$ vanish by factoring through that fixed three-space. Four dedicated positions give all degree-four monomials in $u$ with exponents at most two. Using two dedicated positions for $a$, one for $b\ne a$ and a top row with $M'_{ha}=1$ gives

$$
u_a^2 u_b \sum_c M'_{hc}u_c=0.
$$

Only $u_a^3 u_b$ can survive. Multiplying $u_a u_b$ by the square of the inverse row times $u$ gives zero. Apply the same proof in reverse. Thus $Y$ and its inverse are monomial.

At a dedicated basis vector of $z$ the contraction in $c$ has rank one. Write its image under $G$ as $(v_0,(v_{ib}))$. Size-two minors at that image give $v_0^2=0$, using a nonsingular size-two submatrix of $M'$, and $v_0 v_{ib}=0$, using the dedicated row and an entry of $M'$ in a column other than $i$. The inverse row times this image equals one, so $v_0=0$. Applying the same argument to the inverse, the induced map on the first coordinate is a unit $\lambda$ with named inverse. Dedicated outputs are spanned by products with dedicated second inputs, hence $H$ also preserves the dedicated subspace in both directions. Writing $X$ for its induced map on the top quotient, the comparison gives

$$
X M=\lambda M'Y .
$$

Therefore $M'^T(\lambda X^{-T})=Y^{-T}M^T$, the monomial comparison just treated. All minors here have bounded size.

## 6. The semisimple Lie route

Use [Grochow, Lemma 3.5](https://arxiv.org/pdf/1112.2012#page=7). Put $\mathfrak l=\bigoplus_i\mathfrak{sl}_2$. On edge $\{i,j\}$ the action of $z$ is

$$
\operatorname{ad}(z_i)\otimes I_3+ I_3\otimes\operatorname{ad}(z_j).
$$

Take the direct sum over all edges. It is faithful since a zero tensor sum of this kind requires both endomorphisms scalar, the adjoints are traceless, and $\mathfrak{sl}_2$ has zero center. There are no isolated vertices. A comparison by conjugation therefore induces a Lie isomorphism $R$ on $\mathfrak l$ in bounded degree. Indeed conjugate the commutator identity and apply a fixed left inverse to the linear embedding of the target Lie algebra.

The endomorphisms commuting with all adjoints on $\mathfrak l$ are exactly the scalars on the individual summands. Off-diagonal components vanish since each summand is spanned by brackets, and on a single summand commutation with $\operatorname{ad} h$ for the usual diagonal basis element gives diagonality in the $e,h,f$ basis. Commutation with $\operatorname{ad} e,\operatorname{ad} f$ equates the diagonal entries. Conjugating by $R$ and its inverse transports these linear equations by bracket preservation. Hence the coordinate projections $D_i$ are conjugated according to vertex indicators $p_{ai}$, by the center calculation of §2.

On a selection $p_{ai}p_{bj}$ for distinct vertices with distinct images, the two Lie summands map onto the indicated summands. For nonadjacent $i,j$ every product of their action matrices is zero, by disjoint edge support. Conjugate these equations and use the inverse of $R$ to substitute preimages of fixed basis elements of summands $a,b$. The projector equations ensure these preimages are supported on $i,j$ after multiplication by the selection. If $a,b$ are adjacent, the product on their edge of the two actions of $h$ equals the nonzero constant matrix $\operatorname{ad} h\otimes\operatorname{ad} h$. Taking a nonzero entry kills the selection. The reverse comparison excludes the opposite mismatch. This gives the graph equations.

## 7. The alternating route

Use the [Grochow–Qiao alternating space](https://drops.dagstuhl.de/storage/00lipics/lipics-vol200-ccc2021/LIPIcs.CCC.2021.16/LIPIcs.CCC.2021.16.pdf#page=17). In bilinear notation

$$
B(x,y)_{\{i,j\}}=x_i y_j-x_j y_i
$$

in fixed edge orientations. Its comparison is $H B(x,y)=B'(F x,F y)$, with a change of edge coordinates $H$.

Consider the linear space of matrices $A$ for which there exists a matrix $D$ with

$$
B(Ax,y)+B(x,Ay)=D B(x,y).
$$

Every diagonal $A$ is in this space. An entry $A_{ij}$ for $i\ne j$ is zero if $i$ has a neighbor $k\ne j$ not adjacent to $j$. Indeed take $x=e_j,y=e_k$ and examine the edge $ik$. Only the indicated entry contributes, up to sign. Under the hypothesis in §4 this proves the space is precisely the diagonal algebra.

Conjugation by $F$ transports this space by the displayed comparison, taking $D$ to $H D H^{-1}$. The inverse does the same, so the coordinate projectors again give permutation indicators. The identity $F E_{ii}=(\sum_a p_{ai} E_{aa})F$ shows that on a selection the image of each specified basis vector has only its selected coordinate. That coordinate is a unit on the selection by the inverse identity. Thus a nonedge cannot go to an edge, by applying the comparison to the two basis vectors. The inverse comparison gives the other direction.

## 8. The algebra route

Use the square-zero-radical construction in the setting of [Grigor’ev, *On the complexity of the “wild” matrix problems and of the isomorphism of algebras and of graphs*](https://www.mathnet.ru/php/archive.phtml?jrnid=znsl&option_lang=eng&paperid=3395&wshow=paper). Take a basis of vertex idempotents $e_i$ and directed edges $u_{ij}$ in both orientations of each edge. The only nonzero basis products are

$$
e_i^2=e_i,\qquad e_i u_{ij}=u_{ij}=u_{ij}e_j .
$$

This is the path algebra with paths of length two killed. Its edge ideal $J$ has square zero and quotient $K^n$.

The ideal $J$ is the span of commutators. The quotient is commutative and $[e_i,u_{ij}]=u_{ij}$. Hence the algebra isomorphism and its inverse preserve $J$ by bounded-degree identities. On the quotient they give the vertex permutation indicators as in §2. The subspace $e_i J e_j$ is zero for a nonedge and one-dimensional for an edge. For a nonedge transport the zero products with an arbitrary basis element of $J$ in the middle. Use the inverse to substitute the preimage of a target edge. The radical parts of the images of the two idempotents disappear since $J^2=0$. On a selection sending $i,j$ to adjacent $a,b$ the middle element $u_{ab}$ would therefore equal zero times the selection, forcing the selection to vanish. The reverse argument completes the proof.

Each route now has a reduction from the original graph equations and a bounded-degree recovery of those equations. Composition proves the pairwise assertion. The reverse partition argument uses the large multiplicities only through scalar trace tests, which is why its degree is independent of the padding dimensions and its field hypothesis matters.

## 9. Removing the degree and neighborhood assumptions

In fact no auxiliary cycles are needed. We now prove the assertion for the direct constructions on arbitrary graphs. As in §4, use a fixed no instance for a format mismatch. The semisimple route drops isolated vertices before taking its faithful image algebra and compares their counts separately. All other routes can keep the isolated vertices. If the common number of edges is at most one, graphs with equal vertex and edge counts are isomorphic by a fixed bijection, so constant witnesses suffice in either direction.

### Isolated vertices and leaves in the code and Lie routes

In the graph equations, an isolated vertex cannot map to a nonisolated one. Multiply such a proposed assignment by the sum for a preimage of any one neighbor of the target vertex. All terms vanish. Apply this also in reverse. Consequently unequal isolated counts give a constant-degree contradiction by summing, and for equal counts restriction and extension by a fixed bijection on isolated vertices give both PC reductions to the isolate-free graphs. This justifies the faithful-image convention for §6.

In §5 the diagonal Lie argument and the comparison from monomial code equations use only the three dedicated positions per edge and its two endpoints. They apply unchanged to any simple graph. To read vertices, the products $D_e D_h$ for distinct edges span exactly the coordinate projectors of vertices of degree at least two. The comparison preserves these spaces in both directions even if some vertices have lower degree. Conjugation sends the identity $J$ of this subalgebra, the sum of those vertex projectors, to its target counterpart. Indeed the image acts as the identity on the target subalgebra by the inverse map, and lies in that subalgebra. This reasoning also works for the zero space, with $J=0$. Thus we recover vertex indicators and incidence for the degree-at-least-two vertices as before.

For each edge $e$ the number of its endpoints of degree at least two is $\operatorname{tr}(D_e J)$. Hence a proposed edge assignment preserves this integer by trace, or its indicator vanishes. This also preserves the number of degree-one endpoints. Fix an ordering of the leaves on each edge. Map the leaf of index $s$ on $e$ to the leaf of index $s$ on its assigned edge, using the edge indicator for that entry and zero for all other entries. These are permutation indicators on leaves since each belongs to exactly one edge. They preserve incidence. The sums in the two vertex permutations show that the numbers of remaining isolated vertices agree, or give a constant contradiction. A fixed bijection on isolates now finishes the graph assignment. The proof by common edges still gives both adjacency conditions.

For the small tensor of §5 there is one further issue. A code column can vanish exactly at an isolated vertex. We show that the map $Y$ preserves the space of these coordinates in both directions. For a zero column $j$ the contraction in $z$ at $e_j$ has rank two. Put $u=Y e_j$. Three dedicated slots give every degree-three monomial with exponents at most two as a zero minor. For a nonzero target column $a$, use the two dedicated slots for $a$ and a row $h$ with $M'_{ha}=1$ to get $u_a^2\sum_c M'_{hc}u_c=0$. This gives $u_a^3=0$ as well. Multiply $u_a$ by the square of the inverse row times $u$ to deduce $u_a=0$. The inverse argument proves preservation in both directions. The quotient map on nonzero columns therefore has a named inverse. If the quotient dimensions differ, taking traces of the two inverse identities gives a contradiction. The earlier size-four minors and the inverse-row argument on this quotient prove that the quotient map is monomial. Recovery of $X$ and $\lambda$ is unchanged since $m\ge2$. The equation $XM=\lambda M'Y$ descends to the code matrices with the zero columns removed, and the projection and leaf argument just given applies there. Isolates are again matched by a fixed bijection if their counts agree, with a constant contradiction otherwise.

### Arbitrary neighborhoods in the alternating route

Define a relation $i\preceq j$ by $N(i)\subseteq N(j)\cup\{j\}$. This is a preorder. To check transitivity take distinct $i\preceq j\preceq k$. For a neighbor of $i$ other than $j,k$ the assertion follows by applying both inclusions. If $j$ is a neighbor of $i$, then $i$ is a neighbor of $k$ by the second inclusion, so $k$ is a neighbor of $j$ by the first. Cases with repeated indices are immediate. Mutual comparability in both directions gives classes of vertices whose transpositions are automorphisms. Edges between distinct classes are therefore all or none, and each class internally is a clique or an independent set.

The linear space of §7 is exactly the algebra $E$ of matrices supported on $i\preceq j$ in position $ij$. Necessity was proved there. For sufficiency view $B$ as the quotient of the exterior square by the span of the nonedge wedges. The action

$$
x\wedge y\longmapsto Ax\wedge y+x\wedge Ay
$$

of each allowed matrix unit preserves that span. In fact replacing $j$ by $i$ in a nonedge involving $j$ either gives zero or another nonedge by $i\preceq j$. The induced endomorphism on the edge quotient is the unique $D$ of §7, denoted $\delta(A)$. The formula is linear in $A$, and comparison gives $\delta'(F A F^{-1})=H\delta(A)H^{-1}$.

Order the classes by a linear extension of the induced partial order. The algebra is block upper triangular with full diagonal blocks. Its strictly upper block part is exactly the kernel of the pairing $\operatorname{tr}(A B)$ for $A,B\in E$, by nondegeneracy of the pairing on each diagonal block. Hence as in §2, conjugation by $F$ induces mutually inverse algebra maps on the products of the diagonal matrix algebras. The center argument gives permutation indicators $p_{JC}$ on classes, and the original vertex traces show that an assignment between different class sizes vanishes.

For a class $C$ let $D_C$ be its coordinate projector on the vertex space. The diagonal entries of $\delta(D_C)$ count endpoints of an edge in $C$. The action $\delta$ of a strictly upper block matrix is strictly triangular on edges ordered by the sum of the indices of their endpoint classes, since every nonzero replacement strictly lowers this sum. Thus $\delta'(F D_C F^{-1})$ is triangular with the same diagonal as $\sum_J p_{JC}\delta'(D'_J)$. Taking traces of products derives preservation on selections of

$$
\operatorname{tr}\big(\delta(D_C)\delta(D_B)\big)\quad(C\ne B),\qquad
\operatorname{tr}\big(\delta(D_C)^2-\delta(D_C)\big).
$$

For the first use $p_{JC}p_{LB}$ and for the second $p_{JC}$. These integers count respectively the edges between the two classes and twice the number of internal edges. Characteristic zero detects every mismatch. Order the vertices of each class arbitrarily and use its class indicator for entries matching the same positions in equal-sized classes, with zero elsewhere. The sums and collisions follow from the class equations. The edge counts and the all-or-none descriptions forbid the two adjacency mismatches, also for vertices within the same class. This recovers the graph equations without a neighborhood assumption.

Thus the direct constructions, with the usual format and faithful-image conventions, are already equivalent on arbitrary graph pairs in characteristic zero.

## 10. A range of positive characteristics

For each instance let $N\ge 5$ bound the orders and edge counts of both graphs at every stage and every individual vector space dimension of the arrays, including all intermediate and final padding. The same reductions work in characteristic $p>4N^2$. For the partition theorem alone use just the array dimensions, again with $N\ge 5$.

Indeed, in §2 the combined trace weights lie between one and $2N$. The multiplicities are at most $2N$, so their squares are at most $4N^2$ and are still separated by the field. The two individual weighted dimensions used in the tests are at most $N$. The splitting over the algebraic closure and descent use no further restriction. In the graph arguments the traces distinguishing sizes, incidences, ordered edge counts and twice the internal edge counts are all at most $2N$. The adjoint calculation for $\mathfrak{sl}_2$ uses distinct weights $0,2,-2$ and invertibility of two and three. All remaining identities use sums, products and linear algebra valid under this hypothesis. This bound on $p$ grows with the instance and gives no conclusion for a fixed prime across unbounded dimensions.
