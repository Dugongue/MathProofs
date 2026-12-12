# Determinant readings from unordered Pauli lines

**Scope.** Fix a finite field $k=\mathbb F_q$ and a prime $\ell$ dividing $q-1$. Let $n=\ell^r$, where $r\ge3$ for $\ell=2$ and $r\ge2$ otherwise. We consider a mode space $V$ of dimension $n$. A **Pauli frame** here is an unordered set $\mathcal P$ of $n^2$ projective lines of invertible matrices in $\operatorname{End}_k(V)$ forming an elementary abelian subgroup of $\mathrm{PGL}(V)$ of exponent $\ell$, with nondegenerate scalar commutator pairing. For representatives $U,V'$ this pairing is the scalar in $UV'U^{-1}V'^{-1}$. It is independent of the representatives. No correspondence between the source and target lines is given.

**Theorem.** From such a frame one can construct a nonzero tensor $u_{\mathcal P}$ of bounded degree $d$ on the mode and a nonzero scalar $a_{\mathcal P}\in k$. For every isomorphism $g$ carrying $\mathcal P$ to another frame $\mathcal Q$ by conjugation, one has
$$
 g^{\otimes d}u_{\mathcal P}=z u_{\mathcal Q},\qquad
 (\det g)^b=\frac{a_{\mathcal Q}}{a_{\mathcal P}}z^s,\qquad z\in k^\times ,
 \tag{1}
$$
with the following parameters. Determinants are in the original mode bases.

| Case | $d$ | $b$ | $s$ |
|---|---|---|---|
| $\ell=2$ | $8$ | $1$ | $n/8$ |
| $\ell\equiv1\bmod 4$ | $2\ell$ | $2$ | $n/\ell$ |
| $\ell\equiv3\bmod 4$ | $4\ell$ | $4$ | $n/\ell$ |

The construction takes deterministic polynomial time. Prescribing the indicated determinant powers simultaneously on any fixed number of such modes, together with the original tensor comparison and the frame matches, reduces to **one ordinary tensor isomorphism comparison over the same field**. If the frames are intrinsic to the tensors the frame predicates are redundant. In particular this gives full determinant control for binary Pauli frames over odd fields and odd-prime Pauli frames in characteristic two. The last two rows in odd characteristic control the entire odd part and can leave a factor of order two or four. Section 5 gives raw families over every indicated field with full simultaneous determinant decision by one query.

The argument uses the relation between Clifford groups and self-dual codes. Compare [Nebe, Rains and Sloane, The invariants of the Clifford groups](https://arxiv.org/abs/math/0001038). We give the tensor and the full multiplier calculation, including reduction in finite characteristic. No classification of Clifford invariants is needed.

## 1. Recognizing the projective group and choosing coordinates

Check the group, exponent and commutator conditions by matrix operations and the multiplication table. A primitive $\ell$-th root $\zeta\in k$ identifies the commutator pairing with a nondegenerate alternating form over $\mathbb F_\ell$. The group can be coordinatized by successively adjoining independent elements and listing their spans, never exceeding the given $n^2$ points. Find a symplectic basis by ordinary linear algebra.

In standard coordinates use basis vectors $e_x$ indexed by $x\in\mathbb F_\ell^r$ and the operators
$$
 X_a e_x=e_{x+a},\qquad Z_b e_x=\zeta^{b\cdot x}e_x .
$$
The standard frame consists of the lines of $X_a Z_b$. For any input frame choose symplectic generators with these commutation relations, and rescale their representatives to have $\ell$-th power one over $E=\mathbb F_{q^\ell}$. Every element of $k^\times$ is an $\ell$-th power there since $\ell$ divides $1+q+\cdots+q^{\ell-1}$. The field is of bounded size for the fixed parameters.

The commuting phase generators have a joint eigenvector, as they are diagonalizable with eigenvalues in the $\ell$-th roots of unity. Acting by translations shifts the eigenvalues through all $n$ distinct characters, so every joint eigenspace has dimension one, including the common fixed line. Start with a vector there and apply all translations. This gives a matrix $S_{\mathcal P}$ from standard coordinates to the given mode over $E$ identifying the frame with the standard frame. In particular the Pauli matrices span the entire matrix algebra, as can also be seen by summing the phases against characters to get the coordinate projections and applying translations to get matrix units.

## 2. The full projective normalizer

We work over the algebraic closure for the generator check. A line normalizer induces a symplectic automorphism on the elementary abelian group since conjugation preserves scalar commutators. The kernel of this action consists of the Pauli matrices times scalars. Indeed an element fixing the lines changes the representatives by a character of the group. Every such character is realized by conjugation by a Pauli matrix by nondegeneracy, and the residual commutant is scalar.

The following matrices, together with the Pauli matrices and the scalars, generate the whole normalizer.

* Linear permutations $e_x\mapsto e_{A x}$ for $A\in\mathrm{GL}_r(\mathbb F_\ell)$.
* For odd $\ell$, the diagonal matrices $e_x\mapsto\zeta^{x^{\mathsf T}B x/2}e_x$ for symmetric $B$ over $\mathbb F_\ell$. For $\ell=2$, the phases $i^{x_j}$ with $i^2=-1$ and the signs $(-1)^{x_j x_k}$ for $j\ne k$.
* The unnormalized Fourier matrix on any one coordinate, with entries $\zeta^{uv}$ for $u,v\in\mathbb F_\ell$, and identity on the others.

Indeed substitution in the Pauli relations shows that the linear permutations act by $(a,b)\mapsto(Aa,A^{-\mathsf T}b)$, the phases realize all shears $(a,b)\mapsto(a,b+Ba)$, and the Fourier matrices interchange the two coordinates of one symplectic pair up to sign. In the binary case the square root of $-1$ on a coordinate gives the diagonal elementary shear, since toggling the bit changes its phase by $i(-1)^{x_j}$. The two-coordinate signs supply the off-diagonal shears.

These operations act transitively on nonzero phase-space vectors. Make $a\ne0$ if needed, send it to the first coordinate vector, and then kill $b$ by a shear. An elementary diagonal shear is a symplectic transvection, and its powers give all coefficients, so conjugating gives all transvections. For completeness they suffice to reduce any symplectic basis to the standard one. After matching the first vector $e$, write its partner as $f+c e+w$, where $e,f$ are a standard pair and $w$ is orthogonal to it. A transvection along $e+w$ fixes $e$ and can subtract $e+w$ from the partner since the pairing is nonzero. A transvection along $e$ adjusts the remaining multiple of $e$. Continue in the orthogonal complement, where these operations fix the preceding pairs. The initial matching can also be performed by transvections alone, since two vectors with nonzero pairing are matched by a transvection along their difference, and otherwise one can pass through a vector pairing nontrivially with both. Such a vector exists outside the union of two proper hyperplanes. This proves the generator assertion.

## 3. A code tensor and its multiplier

Choose a self-dual code $C\subseteq\mathbb F_\ell^d$ for the ordinary dot product containing the all-ones vector. In the binary case require every weight divisible by four. Here are explicit existence arguments.

* For $d=8$, take the evaluation vectors of affine linear functions on $\mathbb F_2^3$. They have weights $0,4,8$, are mutually orthogonal and span a four-space containing the all-ones vector.
* If $\ell\equiv1\bmod4$, make a direct sum of length-two lines spanned by $(1,\sqrt{-1})$ over $\mathbb F_\ell$.
* If $\ell\equiv3\bmod4$, choose $a,b$ with $a^2+b^2=-1$ in $\mathbb F_\ell$. Such a pair exists since the squares and $-1$ minus the squares each have cardinality $(\ell+1)/2$. Use a direct sum of length-four planes with basis $(1,0,a,b),(0,1,-b,a)$.
* In the odd cases the resulting self-dual code $C_0$ need not contain the all-ones vector $v$. Since $v$ is isotropic, if $v\notin C_0$ replace $C_0$ by $(C_0\cap v^\perp)+\langle v\rangle$. This is totally isotropic of dimension $d/2$, as required.

Put
$$
 u=\sum_{x_1,\ldots,x_d}
    e_{x_1}\otimes\cdots\otimes e_{x_d},
$$
where the summation runs over the $r$-by-$d$ arrays with columns $x_1,\ldots,x_d$ and every row in $C$. All terms are distinct so $u\ne0$. Translation of the columns adds multiples of the all-ones row. Linear permutations of columns' values make invertible row combinations. The phase operators contribute one because row sums and row dot products vanish, with binary coordinate weights divisible by four. Thus all these generators fix $u$. A Fourier matrix acting on coordinate $j$ transforms the $j$-th row sum by the finite Fourier transform. The sum of the character given by an output row is $|C|=\ell^{d/2}$ on $C^\perp=C$ and zero elsewhere, by translation of the sum. Hence the multiplier is $\ell^{d/2}$ viewed in the coefficient field. A scalar $c$ has multiplier $c^d$.

Write $\chi(g)$ for the multiplier on this line. We claim
$$
 \det(g)^b=\chi(g)^s . \tag{2}
$$

For $\ell=2$ the coordinate permutations of $\mathbb F_2^r$ induced by linear maps are even, since elementary additions generate the linear group and exchange $2^{r-2}$ pairs. Nontrivial translations exchange $2^{r-1}$ pairs. The one-coordinate phase has determinant $i^{n/2}=1$, and a two-coordinate sign has determinant $(-1)^{n/4}=1$. The Fourier determinant is $(-2)^{n/2}=16^{n/8}$ as required.

For odd $\ell$ all permutation determinants have trivial $b$-th power. The phase determinants are one, since the sums of the linear, square and mixed quadratic monomials over $\mathbb F_\ell^r$ vanish modulo $\ell$ for $r\ge2$. The Fourier matrix on one coordinate squares to $\ell$ times the permutation negating that coordinate. The latter has sign $(-1)^{(\ell-1)\ell^{r-1}/2}$. Thus the squared determinant is $\ell^n$ when $\ell\equiv1\bmod4$, and the fourth power is always $\ell^{2n}$. Both agree with (2). Finally scalars satisfy (2) since $ds=nb$ in all three rows. Multiplicativity and Section 2 prove the claim over the algebraic closure.

## 4. Descent and comparison

The line of $S_{\mathcal P}^{\otimes d}u$ is independent of the standardization by Section 2 and is Frobenius stable because the given frame is rational. Normalize one nonzero coordinate to one, obtaining
$$
 u_{\mathcal P}=c_{\mathcal P} S_{\mathcal P}^{\otimes d}u\in V^{\otimes d},\qquad
 a_{\mathcal P}=\det(S_{\mathcal P})^b c_{\mathcal P}^{s}.
$$
The scalar $a_{\mathcal P}$ is independent of the standardization for the chosen $u_{\mathcal P}$ by (2), and thus lies in $k^\times$. Applying (2) to $S_{\mathcal Q}^{-1}gS_{\mathcal P}$ gives (1).

Here is how to impose a prescribed value of $(\det g)^b$ in one TI instance. The isomorphism of systems may include the unordered frame predicate by using the endomorphism space and its evaluation on the mode, forcing conjugation. Use the coordinate algebra $k^{n^2}$ with its multiplication and its action on the external sum of all matrix lines by the separate projections, together with the sum map to the endomorphism space. Algebra isomorphisms permute primitive coordinate idempotents, so this imposes exactly the unordered correspondence. The tensor word action is forced successively by the tensor product maps. The coefficient $z$ in (1) is forced on an auxiliary line by mapping the line to the word with image of its basis vector $u_{\mathcal P}$ on the source and $u_{\mathcal Q}$ on the target. To require $z^s$ to be a specified constant, use the corresponding tensor power of this line with a marked vector on each side, taking the exponent modulo $q-1$ with representatives $1,\ldots,q-1$. Thus the number of spaces and maps stays bounded. These are tensors of orders at most three, and the fixed-system reduction of [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) gives one ordinary TI instance of polynomial size.

Formula (1) can also be read as an extra relation in any bounded-word determinant calculation which records the action on this line. Its validity is on actual transporters preserving the frames. No assumption that arbitrary linear combinations of transporters respect tensor products is needed.

## 5. Raw tensors with no given frame or correspondence

Here is a class where the entire three-determinant question admits a single ordinary TI comparison, including for odd $\ell$ in odd characteristic. The construction is a sufficient condition. It does not remove the fourth-power or square ambiguity in an arbitrary single copy of that odd-dimensional representation.

Use the pencil convention $hA(v)g^{-1}=B(fv)$ with label space $L=V^{\oplus c}$, where $c=q-1+b$. In particular $\dim V=n$ can be read from the input format. We describe intrinsic subspace marks in $L$.

1. Take all coordinate copies $V_i$, ordered individually, and the graphs of the identity from $V_1$ to each other copy, also ordered, inside the corresponding pairwise direct sum.
2. Take the sum $L_*$ of the first $b$ copies, with codimension $d_*=(q-1)n$. If it repeats the first coordinate mark, use the existing mark. Otherwise include it separately among the ordered marks.
3. Take the unordered list of graphs, from the first copy to the second, of all nonzero representatives of the nonidentity lines of a Pauli frame. The identity line is unnecessary. This list has $(q-1)(n^2-1)$ distinct members, none an ordered mark.

After the ordered data identify the copies, every allowed label transporter has a common matrix $G$ from $V$ to the target first copy, repeated $c$ times. The graph list is then transported exactly when $G$ carries one projective frame to the other. If $D_A,D_B$ are the matrices whose columns are these adapted label bases in the original bases, then
$$
 \det f=\frac{\det D_B}{\det D_A}(\det G)^c
       =\frac{\det D_B}{\det D_A}(\det G)^b .
$$
Apply (1) on the first label subspace, with its given inclusion. Thus the indicated power is exactly the one needed.

Here are details of how to read the marks from ordinary tensor entries. For a proper subspace $U\subset L$ write $E_U(v):k\to L/U$ for $x\mapsto x(v\bmod U)$. Use direct sums on the two matrix spaces with a **common** label. Start with any extra data pencil $A_0$ whose matrix input has dimension $a$. If there are $j$ distinct ordered marks, put $i(a+1)$ copies of $E_U$ at ordered mark $i$ for $1\le i\le j$, and $(j+1)(a+1)$ copies at each unordered graph mark. Also add one transpose pencil $E_{L_*}^{\mathsf T}$, namely evaluation on $v\bmod L_*$ from the dual of $L/L_*$ to $k$. All summands can be hidden by arbitrary basis changes. The size is polynomial in the dimensions of the original data and $V$.

For completeness fix a label basis and view the arrows as an ordered tuple. Its endomorphism algebra consists of all pairs $(s,t)$ with $t A(v)=A(v)s$ identically. Take its radical quotient and matrix units in a semisimple section, using deterministic fixed-field finite algebra algorithms as in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). The diagonal matrix units give an indecomposable decomposition of the pencil. Indeed the corner of each diagonal unit modulo its radical is a field, so the corner has no nontrivial idempotent. The units of one simple factor give isomorphic summands by the off-diagonal units, and those from different factors cannot be isomorphic since mutually inverse corner maps would be zero modulo the radical. This also gives the intrinsic multiplicities. In any indecomposable decomposition the projections are primitive idempotents and stay primitive modulo the radical by lifting idempotents in their corners. The resulting rank-one idempotents in each factor are conjugate by units, which lift. Idempotents $e,f$ equal modulo the radical are conjugate by the intertwining unit $fe+(1-f)(1-e)$.

An elementary summand is recognized by input dimension one and outputs spanning its nonzero output space. In fact evaluation at a basis vector of the input gives the surjection with kernel $U$, and all its endomorphisms are scalar. Its isomorphism type is exactly $U$. The corresponding transpose summands are read in the dual tuple. In particular the added transpose of input dimension $d_*>1$ is indecomposable and contributes no elementary input type. Substituting an invertible label map preserves the decomposition and carries the kernels by that map. This proves the required covariance.

For the displayed family the most frequent $(q-1)(n^2-1)$ elementary types are exactly the unordered graph marks. The next $j$ in descending order are the ordered marks in reverse order. Indeed the extra data can add at most $a$ elementary copies altogether. For a test on raw inputs require the strict separations at the boundaries and between consecutive individual ordered types, the specified coordinate and graph conditions, the Pauli check and the presence of the stated transpose type. Require a positive multiplicity of $E_{L_*}$ itself. One can choose a basis in the first copy and carry it along the ordered graphs to identify all copies. For each remaining graph take its matrix line and check that the list includes precisely every nonzero representative on the resulting nonidentity lines. Adjoin the identity line for the Pauli test. These checks are invariant and do not need $a$. On any accepted source reject a target failing the tests.

The two other determinant conditions are free **after fixing any genuine label comparison**. A single copy of $E_{L_*}$ admits a self comparison scaling both its input and output by $z$ and fixing all labels. Its determinant pair is $(z,z^{d_*})=(z,1)$. The transpose gives $(1,z)$ independently. Extend by identities on a decomposition and use the resulting self comparisons to correct the two determinants of a genuine transporter. Thus the one-query label test on the original whole tensor is exact, even when a transporter mixes summands. A failed preliminary test on the target can be sent to a fixed negative instance. This proves the claimed raw application.

## 6. Full odd-prime readings with adaptive queries

If full determinants are wanted on framed modes even in the two odd-prime rows over an odd field, one can use a separate Turing reduction. Here assume all modes are framed, and impose the frame relations from Section 4. Ordered partial matches of the lines are enforced by pinning the corresponding coordinate idempotents individually. Polynomially many such pins can be collected as one linear map from a pinned coordinate index space, fixed pointwise by its first basis vector and forward shift.

Find one feasible full permutation by trying images of each successive line, retaining a yes answer to an ordinary TI comparison. On self comparisons use a stabilizer chain on the disjoint union of line sets. For every possible image of the next point under the stabilizer of previous points, complete any feasible choice to a permutation the same way. The resulting polynomially many permutations generate the image, by the successive orbit and stabilizer decompositions.

Given any full match on one mode, the conjugating matrix is determined up to scalars and a Pauli multiplier. Indeed with the standardizations of Section 1 one can form an intertwiner over the algebraic closure by matching the two ordered symplectic generator sets, rescaling both sets to have order $\ell$ and using the translation bases. All nonzero phase choices differ by characters, realized by the $n^2$ Pauli matrices. Enumerate these possibilities, returning to the original bases. A projective matrix is rational if and only if normalizing one nonzero entry to one makes the entire matrix rational. Test the $q-1$ scalar choices there. All computations here take place over $E$. Try the products of the three polynomial lists, verifying the full tensor equation. This recovers determinant triples over the identity permutation, over the generators and over a base match. The subgroup generated by the self triples is the whole self determinant image, since any two lifts of the same permutation differ by a kernel element. Translate by a base triple for the complete answer. This argument does not compile the adaptive odd-prime sign tests into one comparison.
