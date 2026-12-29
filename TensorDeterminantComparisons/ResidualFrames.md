# A signed code comparison for matrix lists with a small residual span

Fix a finite field $F$ of order $q$. The signed slice problem and signed permutation code problem $C$ are as in *Signed code equivalence from high-rank movable slices*. We use permutation parity as a bit, including in characteristic two. In odd characteristic the determinant-interval interpretation follows as in Section 5 of that note.

The matrix list consists of maps $B_j:X\to Y$ with movable indices $j\in J$. Comparisons require
$$
 Q B_j=B'_{\pi j}P
$$
with invertible $P,Q$. For monomial slices, as in the preceding note, expand each index by the $q-1$ nonzero scalar multiples of its map and retain the projection and scalar action on the resulting labels. We may require additional bounded-arity relations on indices. Any signs refer to the same original permutation.

Use the small combinations from Section 2 of the preceding note, namely all combinations of bounded support and rank at most a fixed multiple of the logarithm of the combined explicit length $L$, with the same cutoff on both sides. Put
$$
 V=X/K,\qquad p:X\to V,\qquad d:D\hookrightarrow Y ,
$$
where $K$ is the intersection of their kernels and $D$ is the sum of their images. Measure the dimension
$$
 t=\dim\operatorname{span}\{[B_j]:j\in J\}
 \quad\text{in}\quad
 \operatorname{Hom}(X,Y)/d\operatorname{Hom}(V,D)p.
 \tag{1}
$$

**Theorem.** For each fixed $c>0$, signed slice comparison on
$$
 t^2\le c\log_q(L+2)
$$
is equivalent by deterministic polynomial-time many-one reductions to $C$. The reductions preserve the entire sign profile for any number of marks. In particular one can leave an unbounded number of independent high-rank directions modulo all maps factoring through the two displayed boundary spaces.

The same upper reduction works if, instead of the numerical condition, one is given polynomial-size nonempty lists of ordered bases of the residual spaces in (1) transported **as lists of frames** by every permissible comparison. Here order within a frame matters, and the collection of frames is unordered, without repetitions. Thus the method also applies when the residual directions have distinguishing data. One sufficient example is a specified list of fixed labels whose classes form a basis.

The reason for the two separate parts of the proof is that the boundary data detect extensions of morphisms, while a summand with zero boundary contributions may be invisible to every such test. We detect that summand independently.

## 1. Tests for extension

For a moment identify the index sets, comparing fixed-index lists. Allow prescribed isomorphisms $a:V\to V'$ and $b:D\to D'$. A boundary morphism consists of linear maps $P,Q$, possibly singular, with
$$
 QB_j=B'_jP,\qquad p'P=ap,\qquad Qd=d'b .
 \tag{2}
$$
For any tuple of probes $R_j:E\to H$ define a linear subspace
$$
 \mathcal F_R(B)=
 \left\{(h,(k_j)_j):
 \begin{array}{l}
 h:E\to V,\ k_j:E\to D,\ \exists f:E\to X,\ g:H\to Y,\\
 pf=h,\quad B_j f=gR_j+d k_j\quad\text{for all }j
 \end{array}\right\}.
$$
All spaces here are computed by solving and projecting linear equations. A boundary morphism carries this subspace into $\mathcal F_R(B')$ by $(h,k_j)\mapsto(ah,bk_j)$, using $Pf,Qg$.

For the converse, one probe suffices for inclusion. Take
$$
 E=X,\quad H=Y/dD,\quad R_j=\rho B_j
$$
with $\rho:Y\to H$ the quotient. Choose a section $s$ of $\rho$ and write $B_j=sR_j+d k_j$. Then $(p,(k_j)_j)$ lies in $\mathcal F_R(B)$. If its image lies in $\mathcal F_R(B')$, let $P,g$ be witnesses there and set
$$
 Q(su+dv)=g u+d'bv .
$$
This gives (2). Hence matching the subspaces for the probes from both sides gives boundary morphisms in both directions, with inverse actions on the boundary spaces.

## 2. Removing the part with zero boundary contributions

A direct summand of the list means a simultaneous direct summand of the two spaces with every arrow block diagonal for the splitting. Call such a summand **invisible** if $p$ vanishes on its source and $dD$ lies in the complementary target. This notion uses the chosen splitting. On removing such a summand the complement still has a surjective $p$ and injective $d$. The zero-dimensional pair is the zero summand.

We use the following elementary procedure. The algebra
$$
 I=\{(u,v): vB_j=B_j u\ \forall j,\quad p u=0,\quad v d=0\}
$$
need not have a unit. Its nonzero idempotents are precisely projections onto nonzero invisible summands with the indicated complements. A basis is found by linear equations. If any basis element is not nilpotent, its decomposition into stable image and stable kernel gives a nonzero invisible summand, namely the stable image. Indeed take powers at least $\dim X+\dim Y$ on both spaces. The decomposition is respected by every arrow, and the conditions on $p,d$ remain true for the stable image and complementary projection.

Conversely, if every element of the chosen basis is nilpotent, $I$ contains no nonzero idempotent. To see this, extend scalars to an algebraic closure and adjoin a unit. In every simple matrix component modulo the Jacobson radical, the image of $I$ is a two-sided ideal. If nonzero it is the whole matrix algebra. The basis images have trace zero by nilpotence, contradicting the presence of a matrix unit of trace one. Thus $I$ lies in the nilpotent radical, by the finite-dimensional structure theorem for algebras. This argument uses scalar extension only in the proof. Repeated removal of nonzero invisible summands takes at most $\dim X+\dim Y$ steps. Write the resulting decomposition
$$
 B=B^0\oplus B^1
$$
where $B^0$ is the accumulated invisible part, and $B^1$ has no nonzero invisible summand.

Suppose boundary morphisms exist both ways with inverse boundary maps. Include and project to the two remaining parts $B^1,B'^1$ to give such morphisms there. Their composites act as the identity on the boundaries. Any such endomorphism on a remaining part is invertible. Indeed its stable kernel is an invisible summand, since the boundary projection is unchanged by every power and the boundary inclusion is fixed pointwise. Thus the remaining parts are isomorphic with the specified boundary actions. It follows that a boundary isomorphism on the original lists exists if and only if
$$
 B^0\simeq B'^0
 \tag{3}
$$
as bare fixed-index lists. Sufficiency is by direct sum. For necessity cancel the isomorphic remaining parts by Krull–Schmidt for the finite-dimensional representations of the two-vertex quiver with one arrow per index. This also proves independence up to fixed-index isomorphism of the accumulated invisible part.

A key point is that (3) ignores any changes $B_j\mapsto B_j+d C_j p$. Such changes leave $I$ exactly unchanged, and on any invisible summand the added maps vanish. Thus one can use the same sequence of splittings there, with the same invisible matrices.

**Polynomial test for (3).** This is an instance of the module isomorphism problem, as in Brooksbank and Luks, [Testing isomorphism of modules](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). Here is a direct test to specify the algorithmic input. For two bare lists $A,B$ compute bases of morphisms in both directions by linear equations. If the lists are isomorphic and nonzero, the products $g f$ of basis maps $f:A\to B$, $g:B\to A$ span the full endomorphism algebra of $A$ by composing with an isomorphism. They cannot all be nilpotent by the same matrix-component trace argument. For any nonnilpotent product, the stable images of $gf$ on $A$ and $fg$ on $B$ are nonzero isomorphic summands. Indeed $f,g$ map the respective stable images into one another and their composites there are invertible. Remove these summands by taking the stable kernels. Cancellation shows that the answer is unchanged. With no such product reject unless both lists are zero. This is deterministic polynomial time by the bound on successive dimension drops.

## 3. All comparisons at once

We now encode the tests before the index permutation is known. Use the synchronization method of Sections 1–2 of *Signed code equivalence from high-rank movable slices*. In brief, record all vectors in the image and row space of every short low-rank combination, tagged by that combination. The combination tags are tied to the given labels and coefficients. Two kernel codes of linear dependencies present $D$ and $V^*$ as quotients of permutation spaces. Thus $V$ is also represented as a subspace of a permutation space. Any eligible code comparison induces $a,b$ on $V,D$, and every true list comparison induces such permutations with the required actions. Including the small pairing tables of the earlier construction is permissible. Codes on direct sums, subquotients and products of coordinate lists with moving index sets are combined using copies tied by position relations and taking preimages in subspace presentations.

Both sides must have the same residual dimension $t$. Introduce one label for every ordered basis $\beta$ of the residual span, or for each frame in the supplied families. The empty frame at $t=0$ is permitted. Record the color
$$
 c_\beta(j)\in F^t
$$
of the pair $(\beta,j)$, the coefficient vector of $[B_j]$ in that basis. The colors force the matching of frames to follow exactly the induced action of the index comparison on the residual span, since the classes span it. They can be written as one relation per observed color, naming the tuples identically over the two inputs. There are at most $q^{t^2}$ frames in the unrestricted family. This is polynomial under the stated bound.

For each frame choose representatives $L_1,\ldots,L_t$ of its basis vectors by linear combinations of the $B_j$. Then
$$
 B_j=\sum_i c_\beta(j)_i L_i+d C_j p
$$
for suitable $C_j$. We do not require the chosen representatives to be carried to the target representatives. Instead use two constructions unaffected by the discrepancies.

**Subspace tests.** Form a fixed common library of probes by taking, for every frame on **both** inputs, the list
$$
 R=(\rho L_1,\ldots,\rho L_t)
$$
in any chosen bases of the source space $E=X$ and quotient $H=Y/dD$ for that input. Keep its spaces and dimensions even when the list is empty. Each library entry has a fixed individual name shared by the two sides. It does not move under comparison. For each moving frame $\gamma$ and each fixed library entry form the tuple
$$
 R(\gamma)_j=\sum_i c_\gamma(j)_i R_i\quad (j\in J).
$$
Record the subspace $\mathcal F_{R(\gamma)}(B)$ from Section 1. The $h$ coordinates have only the action on $V$ and the $k$ coordinates additionally move with the labels $j$, carrying the action on $D$. Tensoring either space with the fixed dual of $E$ amounts to taking fixed coordinate copies. Direct sums over the moving frames therefore give linear codes of the allowed kind.

Whenever $\gamma$ matches $\gamma'$ the coefficients are identical in the corresponding positions. Hence a genuine comparison matches every one of these subspaces, including those built from the other input's probes. Conversely, once frames and labels are matched, the library includes the entry from $\gamma$ itself. Its expansion recovers precisely the tuple $(\rho B_j)_j$ since $\rho d=0$. The same holds on the other side with the entry from $\gamma'$. Section 1 therefore supplies boundary morphisms in both directions.

**Invisible parts.** Remove the invisible part once per input by Section 2. In its source and target summands take the restrictions of $L_1,\ldots,L_t$. These are well-defined as maps between the indicated summands because the $L_i$ are linear combinations of the list. Their restrictions are independent of the choices of representatives among such combinations, since $p$ vanishes on that source summand. Give each frame a color for the bare isomorphism type of this ordered list of restrictions, retaining the two dimensions also at $t=0$. This needs no canonical form. Use the polynomial test of Section 2 pairwise on the combined family and name the equivalence classes.

Equality of those colors for matched frames gives exactly (3) on the invisible parts after reindexing, since the $B_j$ there have the displayed expansions with no residual terms. Conversely a true comparison gives an isomorphism on the invisible parts by Section 2, and the coefficient vectors span $F^t$. It therefore identifies the ordered restrictions for the matched frames. Both conditions are now encoded, proving sufficiency as well as necessity.

All tests have polynomial dimensions and there are polynomially many tests. The reverse reduction uses the line or column families in the preceding note, where $t=0$. This proves the theorem without selecting an image for any individual moving index.

## 4. Further domains

With the support cutoff at least two, form the graph joining two original labels whose maps differ by rank at most the small-rank cutoff, allowing first multiplication of one map by an admissible nonzero scalar in the monomial version. Each connected component contributes at most one dimension to (1). Thus the theorem permits $O(\sqrt{\log L})$ components, including isolated arbitrary maps.

There is no such component bound if the residual directions can be identified intrinsically. For example, suppose the multiplicities of the nonzero residual vectors distinguish a spanning subset one by one. Order those uniquely occurring multiplicity classes by their multiplicities, and take the first independent vectors greedily until a basis is reached. This supplies a transported singleton frame without knowing any transporter. The test is made on the actually occurring vectors, so the number of all possible vectors is irrelevant.

The general signed slice problem has neither a residual dimension bound nor a supplied small family of frames. Equivalence to $C$ on that full domain is not asserted.
