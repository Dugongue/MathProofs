# Removing a finite group of comparison ambiguities by commutants

Work over $k=\mathbb F_3$ with based diagrams of named spaces, pins, linear arrows and bilinear arrows. A comparison is a tuple of bijective linear maps preserving all these data. All groups on the input act by rational comparisons. Call a diagram rigid if its only rational automorphism is the identity.

[The earlier commutant construction for a noncentral three-group](../DeterminantRecoveryInTensorComparison/nineteen-arithmetic.md) used locality twice. Below the two replacements are a tensor-product recognition criterion for a regular module and a rank identity for an invertible twist. The resulting comparison quotient works for arbitrary finite groups, including groups of order divisible by three with several simple modules. A separate determinant argument concerns abelian residual groups.

## 1. An exact quotient without matching elements

Let $D,D'$ be diagrams, with subgroups $K\le\operatorname{Aut}(D)$ and $K'\le\operatorname{Aut}(D')$ given by their generating matrices. Supply subgroups carried to each other by conjugation under every comparison. Reject dimension or signature mismatches before proceeding, using the same exponent $d$ on both sides. Use $V$ for the sum of the vertices and a distinguished unit line with a pinned generator. On each side require that
$$
                   U=V^{\otimes d}
$$
with diagonal action contain the regular group module as a direct summand for some fixed $d\ge1$. This hypothesis concerns the actual representation. The summand need not be specified. It implies $|K|\le(\dim V)^d$.

**Theorem 1.** In deterministic polynomial time one can build new diagrams whose comparison set is naturally
$$
                  \operatorname{Iso}(D,D')/K
$$
for right composition by $K$. There are no additional choices in a lift to the new diagram from an old comparison. The construction respects composition, including comparisons of an object with itself, under the conjugation hypothesis. In particular if the full automorphism groups are used the new diagrams are rigid.

For self-comparisons the hypothesis requires normality of the chosen subgroup. For a single pair, the comparison assertion alone uses the conjugation hypothesis just on that pair. This theorem concerns the comparison sets. To carry a determinant through the quotient one must also exhibit suitable measured spaces, as in Section 4.

### The diagram

Set $A=kK$ and
$$
 W=\bigoplus_{i=0}^3 U^{\otimes i},\qquad B=\operatorname{End}_A(W).
$$
Include $B$ as a unital algebra with its degree projections, its corners
$B_{ji}=\operatorname{Hom}_A(U^{\otimes i},U^{\otimes j})$
by inclusions and the bilinear tensor-product maps
$$
 B_{ji}\times B_{ls}\longrightarrow B_{j+l,i+s}
$$
whenever both sums are at most three. Mark the flip on $U^{\otimes2}$. The group algebra itself need not be marked.

For each designated stable subspace $L\subseteq W$, include the subspace of $B$ consisting of maps with image in $L$, using an inclusion arrow. These images span $L$, since one can map a regular generator to any chosen vector in $L$. Thus conjugation by a map on $W$ respects such markings exactly when the map carries the subspaces as required.

Use the unit to pad copies of $V^{\otimes i}$ inside $U$ for $1\le i\le d$. Mark those subspaces, the original summands in the padded $V$, the unit by its graph from degree zero, and the graphs of tensor concatenation from the padded $V^{\otimes i}\otimes V$ to the padded $V^{\otimes(i+1)}$. Include all original vector and map data by their graphs. A linear map within degree one can use its input tensored with the pinned unit in degree two. A bilinear arrow uses its linearized graph from degree two. Finally mark
$$
 \{(x,w)\in U\oplus U^{\otimes3}:\ [w]=\Phi(x)\in S^3U\},
$$
where $\Phi$ is the **linear** map sending each basis vector to its cube. This graph preimage is stable under every ternary group element. The moving vertices in the new diagram consist solely of $B$ and the indicated subspaces of $B$.

Commutation with supplied generators, subspace conditions and corner maps use linear algebra. All dimensions are polynomial for fixed $d$. Every original rational comparison gives the indicated conjugation by its tensor powers, and all inclusion arrows then have forced maps. Right composition by $K$ leaves this conjugation unchanged.

## 2. Recognizing the regular summand after transport

Extend scalars to an algebraic closure, writing modules and algebras with the same letters. Commutation equations and the specified spaces commute with this extension. Let $\beta:B\to B'$ be an algebra comparison preserving the marked tensors. Choose $e\in B_{11}$ projecting onto one regular summand $R$ of $U$ and set $R'=\beta(e)U'$. We prove that $R'$ is regular for $K'$.

For a finite group $J$, its regular module tensored with any module $M$ with diagonal action is a sum of $\dim M$ copies of the regular module. The basis change on group positions is $g\otimes v\mapsto g\otimes g^{-1}v$. In particular
$$
 R\otimes U\simeq R^{\oplus n},\qquad n=\dim U=\dim U'.
$$
This assertion is expressed by maps in the corners, namely $n$ pairs of inclusions and projections whose composites are the matrix-unit relations for a direct sum with idempotents $e\otimes1$ and $e$. Applying $\beta$ gives
$$
                 R'\otimes U'\simeq (R')^{\oplus n}.                    \tag{1}
$$

Let $m'=|K'|$. Decompose $R'=P\oplus T$ with $P$ projective and $T$ having no projective indecomposable summand. Tensoring a projective with any module is projective by the regular-module identity. Since $U'$ contains a regular summand, the total dimension of the nonprojective indecomposable summands on the left of (1) is at most $(n-m')\dim T$. On the right it is $n\dim T$. Krull–Schmidt gives $\dim T=0$.

Take one representative of each indecomposable projective and form the matrix of tensoring with $U'$ on their multiplicity vectors. Every entry is strictly positive. Indeed tensoring any such representative with the regular summand already supplies copies of every indecomposable projective. The multiplicity vectors of $R'$ and the regular module are nonzero nonnegative eigenvectors with eigenvalue $n$, hence positive and proportional. To see proportionality, subtract the largest multiple of one leaving the other nonnegative. A nonzero remainder would be taken to a strictly positive vector despite having a zero coordinate.

Over the algebraic closure the trivial module is a simple top of exactly one indecomposable projective, its projective cover. In the regular module that projective has multiplicity one, as can also be seen by mapping to the trivial module. Moreover $\dim\operatorname{Hom}_{K'}(R',k)=1$ since the corresponding corner maps under $\beta$ and $\dim\operatorname{Hom}_{K}(R,k)=1$. Thus the proportionality factor is one. This completes the recognition argument.

For clarity the module facts used here follow from the decomposition of a finite-dimensional algebra modulo its nilpotent radical into matrix blocks and lifting primitive idempotents. The regular module is the sum of the left ideals from a complete set of primitive orthogonal idempotents. Each has simple top given by its column modulo the radical, which determines the indecomposable projective up to isomorphism. Alternatively, for proportionality alone one can apply the additive functional $\dim\operatorname{Hom}_{K'}(-,k)$ directly, without identifying any of the summands.

Evaluation at a regular generator identifies $Be$ with $W$ as a left $B$-module and similarly on the target. Hence $\beta$ is conjugation by some $g:W\to W'$. The degree pins give components $g_i$, with $g_0$ normalized to one by a common scalar.

## 3. Untwisting in arbitrary characteristic

For a module containing the regular summand, the commutant of its module endomorphism algebra is the group algebra acting on it, faithfully. Indeed restriction to the regular summand must commute with all right multiplications and hence is left multiplication by some $a$. Maps from the regular module to arbitrary vectors force the same $a$ everywhere. This applies to $U$, $U^{\otimes2}$ and $W$.

The product arrows on the endomorphism corners imply
$$
                  g_2=(g_1\otimes g_1)c,\qquad c\in(A\otimes A)^\times .
$$
Indeed the discrepancy commutes with both independent module endomorphism algebras. Expanding in a basis of one matrix factor at a time gives their joint commutant. Compatibility with the flip makes $c$ symmetric. Compatibility with tensoring the identity by a map from the trivial line gives $(1\otimes\epsilon)c=1$, where $\epsilon$ is augmentation.

For the discrepancy between $g_3$ and $g_2\otimes g_1$, the same commutant argument applies to the two blocks $U^{\otimes2},U$. It gives an element of $A\otimes A$ acting with the diagonal action on the first block. This element is $c$ itself. Indeed compare on the tensor of a split inclusion $U\to U^{\otimes2}$ with the identity. The tensor-product arrow on that corner identifies the restricted discrepancy with $c$ on $U\otimes U$, which is faithful for $A\otimes A$. The other grouping gives the same result. With $\Delta(g)=g\otimes g$ on group elements, this yields
$$
 (c\otimes1)(\Delta\otimes1)c=(1\otimes c)(1\otimes\Delta)c .
$$
Consequently $x\mapsto c\Delta(x)$ is a counital, coassociative, cocommutative coproduct. The dual commutative unital algebra has a character over the algebraic closure, yielding $a\in A$ with
$$
                \epsilon(a)=1,\qquad c\Delta(a)=a\otimes a .
$$
For $m=|K|$ let $s$ be the rank of $a$ acting on the regular module. On the tensor square of that module, $\Delta(a)$ has rank $ms$ by the regular tensor identity. Invertibility of $c$ thus gives $ms=s^2$. Since $a$ has augmentation one, $s>0$, so $s=m$ and $a$ is a unit.

Precompose $g$ by the action of $a$ on $W$. This leaves $\beta$ unchanged, preserves the normalization and makes the degree-two component the square of the new degree-one component. The degree-three component likewise becomes its cube by applying $\Delta\otimes1$ to $c\Delta(a)=a\otimes a$ and multiplying by $c\otimes1$ on the left. The marked Frobenius graph now forces the entries of the new degree-one map to satisfy $x^3=x$, so this map is rational. All marked graphs give the original comparison and its actual tensor powers.

Two such normalized tensor lifts differ by the action of a unit $b\in A$ on $W$, by the commutant property. Then $\epsilon(b)=1$ and $\Delta(b)=b\otimes b$ by tensor faithfulness, so comparison of coefficients in the group basis makes $b$ a group element. This proves Theorem 1. $\square$

## 4. Determinants through odd central ambiguity

We give a consequence for the fixed-sign problem. This asks for the value of a product of designated determinants on some comparison, under the promise that it has the same value on all comparisons. We first test ordinary comparison and discuss only nonempty fibres. Ordinary diagram tests can be packed into ordinary three-tensor comparison by the bounded-signature reduction of [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). For a long list of arrows use a direct sum of the vertex spaces, pointwise marked index spaces with shift and first vector, and the indexed family of vertex projections. Each linear arrow is extended by zero to the direct sum and encoded by an indexed linear family. For bilinear arrows, pack the outputs in the direct sum tensored with a fixed index space and enforce this tensor product by its spanning product map. Indexed pins use linear maps out of a fixed space. These use constantly many types and arity at most three.

**Theorem 2.** Suppose explicit polynomial-size lists of the rational automorphism groups are given. Write $K$ for the center on each side and assume the regular-summand hypothesis of Theorem 1 for these centers. Suppose the prime-to-three part of their exponent divides a fixed odd integer $e$ prime to three. Then fixed-sign comparison reduces deterministically to polynomially many ordinary TI decisions and a single determinant comparison on a rigid diagram. The ranks of the centers, orders of their three-parts and lengths of radical filtrations need no constant bounds.

First greedily match a generating list of source automorphisms. For each generator try all target list elements as its image, requiring this intertwining and all previous matches by extra linear arrows. Some choice succeeds since the preceding comparison was nonempty. When done, the rational automorphisms of each marked object are precisely its center. The remaining comparisons induce a specified identification of the centers and still have the desired sign.

Write $K=P\times C$ with $P$ the three-part and $C$ of exponent dividing $e$. For any measured vertex $X$ use the filtration $J^iX$ for $J$ the augmentation ideal of $kP$. It is obtained by repeatedly summing the images of generator differences. The ideal is nilpotent. One may induct on $|P|$ by killing a central element of order three whose difference from one has cube zero. The nonzero layers $Y_i=J^iX/J^{i+1}X$ carry only the action of $C$. Mark these subspaces and quotient maps with their natural vertices. They have unique induced maps. The triangular determinant formula reduces the desired sign to the layer determinants and known frame corrections.

For a layer $Y$ put
$$
           Z(Y)=\bigoplus_{\substack{1\le j\le e\\ j\ {\rm odd}}}
               \left(\bigwedge^jY\otimes S^{e-j}Y\right)^C .
$$
Use standard monomial and wedge bases and choose bases of fixed subspaces by linear equations. The displayed operations, up to the fixed degree $e$, are obtained by spanning product arrows and quotient maps. The fixed spaces use inclusion arrows and are preserved by every remaining comparison, since comparisons identify the groups. They introduce no new choices. The enlarged direct sum still contains the original representation as a direct summand, so the regular-summand condition persists. Apply Theorem 1 to the enlarged marked diagram with its full automorphism groups $K,K'$. Inside the corner $\operatorname{Hom}_K(k,U)$ keep the subspaces corresponding to $Z(Y)$ by evaluation at one. All their maps are determined by the commutant comparison. Thus we can measure determinants on a rigid diagram.

Here is the determinant calculation, extending [the odd central character argument](../RigidComparisonAndExactScalarAmbiguity/seventeen-arithmetic.md) by projection onto the trivial weight. For a rational endomorphism $t\in\operatorname{GL}(Y)$ commuting with $C$, triangularize on each character block over the algebraic closure. Write $x_i$ for formal diagonal entries and $\chi_i$ for the corresponding characters of $C$. In the polynomial ring over the integral group ring of the character group, put $u_i=x_i[\chi_i]$. The elementary and complete symmetric polynomials satisfy
$$
 \sum_i u_i^e=\sum_{j=1}^e (-1)^{j-1} j\,e_j(u)h_{e-j}(u).
$$
Indeed expand the logarithmic derivative of $\prod_i(1-u_i z)$ as a formal power series. Each monomial on the right records an eigenvalue monomial with its $C$-weight for an exterior times a symmetric power. Projection to the coefficient of the trivial group element retains exactly the weights of the fixed subspace. On the left every weight is trivial by the exponent hypothesis. Differentiate in $x_i$, evaluate all $x$ at one and reduce the resulting integer identity modulo two. The exponent of every $x_i$ in the determinant of $Z(Y)$ is odd. Exponents are constant within each character block and across its Frobenius orbit, by symmetry of the monomials and invariance of the trivial weight. The product of the actual diagonal entries in any such orbit is rational. Since rational nonzero scalars square to one, we have
$$
                  \det Z(t)=\det t .
$$
Here the equality concerns automorphisms of one based object.

For a comparison $Y\to Y'$ choose a rational reference intertwiner $r$ for the identified $C$ actions, with no requirement on the remaining diagram. To find it, simultaneously split the commuting matrices in a fixed extension containing the $e$-th roots of unity. Successive eigenspace decompositions need only the nonempty blocks. For one character per Frobenius orbit use echelon bases over its field of definition and match those bases, using the Frobenius conjugates on the remaining blocks. This gives the desired rational map. The splitting extension has bounded degree since $e$ is fixed. Applying the determinant identity to the ratio of a true comparison and $r$ shows that the required sign is the induced comparison sign on $Z(Y)$ times the computable factor $\det r/\det Z(r)$. Collect the measured spaces by direct sum with the usual filtration frame corrections. A zero-dimensional measured space contributes one. This proves Theorem 2. $\square$

## 5. The unavoidable signs of an ordinary three-tensor

The center of a plain three-tensor always contains a subgroup of even order on positive-dimensional modes, so one cannot use Theorem 2 on the unmodified input. First remove
$$
       Z=\{(s_1 I,s_2 I,s_3 I):s_i=\pm1,\ s_1s_2s_3=1\}
$$
by Theorem 1. In this application $d=1$ already suffices since the unit line and the three input spaces together contain every character of this split group of order four. They thus contain a regular summand. Encode the tensor as a pin on the product vertex with spanning product arrows. All additional induced maps are determined by the three input maps.

Before removing $Z$, include the symmetric squares of the three modes. They and the product vertex are fixed pointwise by $Z$. Retain them in the new diagram through the corresponding subspaces of the degree-zero to degree-one corner. Each even-dimensional mode $X$ has
$$
       \det S^2 g_X=(\det g_X)^{\dim X+1}=\det g_X
$$
in the standard monomial bases. A determinant product trivial on $Z$ selects either no odd-dimensional modes or all three modes with all three dimensions odd. In the latter case the determinant on the product vertex gives precisely the requested sign. Thus the quotient retains every needed fixed product. This also recovers the scalar removal in [the projective rigidity argument](../RigidComparisonAndExactScalarAmbiguity/seventeen-algebra.md).

Given complete polynomial-size automorphism lists on both tensors one computes the induced lists on these quotient diagrams by applying the construction to each listed map. The new groups are the old groups modulo $Z$. Assume **these quotient groups** have centers meeting the regular-summand and exponent hypotheses of Theorem 2 in their representations on the new diagrams. The original sign vectors are binary triples. The attainable comparison vectors form an affine translate of the subspace of source automorphism sign vectors, which is known from the list. Membership of zero uses the fixed products from any basis of the annihilator of that subspace, each necessarily trivial on $Z$. Thus at most three rigid queries and polynomially many ordinary decisions suffice for the all-special-linear decision in this family.

The construction separates two tasks. Removing a known ambiguity can be possible even in the presence of a nonlocal group algebra. Reading the sign of a unique remaining comparison is a further problem. Ordinary decisions alone have not been shown to solve it here. The list hypothesis and the bounded tensor power containing a regular summand are also substantive. In particular the criterion cannot address groups larger than polynomial size in the supplied representation.
