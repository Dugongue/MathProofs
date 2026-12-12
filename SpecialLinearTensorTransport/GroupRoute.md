# Quotient tensor transport controlled by the largest composition factor

## 1. Result and dependency

Use a fixed prime field $\mathbb F_p$. Let $H$ be a matrix group specified by generators on a list of modules $V_1,\ldots,V_s$, with the sum of these representations faithful. Allow arbitrarily many modules, and put
$$
 b=\max\{\dim_{\mathbb F_p} S:S\text{ is a simple composition factor of some }V_i\}
$$
with value one if all are zero. One may instead use the largest width of a supplied family of invariant flags. Write $Z$ for a direct sum of tensor products of at most three specified modules or their duals. Repetitions and empty products are allowed, with the summand indices fixed. Let $P\subseteq N\subseteq Z$ be invariant subspaces. Give the action on $Q=N/P$ an affine translation specified on the generators, promised to define a group action. The input includes two points $x,y\in Q$.

**Theorem.** Using [Qiao and Zhang, Definition 25 and Theorem 8.10, pp. 91–92](https://group-iso.github.io/main.pdf#page=95), the complete transporter from $x$ to $y$ is computable deterministically in
$$
                   p^{O(b)}\operatorname{poly}(L)
 \tag{1}
$$
for input length $L$. Without using that theorem there is a deterministic bound $p^{O(b^2)}\operatorname{poly}(L)$. In either case the output is emptiness or one witness and generators of the source stabilizer, with straight-line programs in the supplied generators. Exact counts are available.

In particular, for three-tensors over a fixed finite field with corresponding invariant flags in the three modes and layers of width $O(\log L)$, (1) gives a polynomial-time algorithm **without an oracle**. This includes determinant constraints, witnesses and separate counts for every simultaneous determinant tuple. The number of layers is unrestricted. Section 4 gives an application in which the flags are recovered from the tensors.

The dependence on the November 3 [Qiao–Zhang manuscript and updates](https://group-iso.github.io/) in (1) is explicit. We use the full affine quotient transporter with generator output, stronger than decision for multiplication tables. Their dimension parameter in Definition 25 includes all encoding representations, even if unused by a tensor. We first project to a different group for each successive comparison. The original large representation never enters that subroutine. The [Wang formalization project](https://github.com/wcgbg/group-iso) describes a decision theorem for groups with cited axioms. We do not use that headline as a verification of the affine theorem. See also [Zhang, Wang and Zhuang](https://arxiv.org/abs/2611.18084) for the related table-model consequences.

**Related bounds.** The [November 3 Qiao and Zhang manuscript, Theorems 1.2 and 1.3](https://group-iso.github.io/main.pdf#page=6) treats general tensor isomorphism and gives $2^{O(n)}\operatorname{poly}(n,m)$ for binary matrix tuple congruence and ordered quadratic form isometry. The [ordered quadratic argument](Quadratic.md) here uses the separate radical lifting method, with no dependence on that manuscript. It applies to ordered forms, whereas the unpinned output in a general tensor comparison is part of the difficulty. For a further perspective on the group theorem see [Zhang, Wang and Zhuang](https://arxiv.org/abs/2611.18084).

## 2. Group operations with many small layers

Find composition series if they were not given. Compute the associative algebra spanned by the matrices of $H$ on each module by closing under multiplication, then its radical and simple matrix components by the fixed-characteristic algorithms in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Refine the radical layers into simple modules. On an isotypic layer for $M_t(E)$ take an $E$-basis of the image of the first diagonal matrix unit. Each basis vector and its images under the first column of matrix units give one natural simple summand. These calculations use polynomial time. The simple modules for the generated algebra and for the group on these spaces coincide, as their submodules coincide. A subgroup keeps all flags, so no recomputation is needed.

We give details on the group calculations to avoid an exponential cost in the sum of the widths. Use bases adapted to the flags. For any subgroup $K\le H$ given by generators the following operations cost $p^{O(b)}\operatorname{poly}(L')$ in its current input length $L'$.

* Compute its order and replace the generators by a list of size polynomial in the matrix dimensions and $\log p$.
* Compute generators of the kernel of the projection to any specified collection of diagonal blocks.
* Given an additive homomorphism on $K$ to a binary or prime-field vector space in the matching characteristic, specified on the generators, compute the image with lifts and the kernel with generators.

For this, successively fix basis vectors in the diagonal blocks, using their whole vector spaces as point domains of sizes at most $p^b$. Fix the blocks of a desired projection first. At the end every block diagonal is identity. On the resulting block upper unitriangular matrices, kill successive strict block superdiagonals in order of increasing distance from the diagonal. When all earlier ones vanish, each entry of the next one is additive under multiplication and gives a translation action on $p$ points. Include all modules. The final group is trivial by faithfulness. For an additive homomorphism insert its coordinate translations before any diagonal steps.

Here is a stabilizer-chain implementation for these possibly different actions at successive levels. Keep a generating list for each level made from the stored elements fixing all preceding points. Compute orbits and word representatives in the current lists. For each orbit point and generator, multiply the word reaching the point by the next generator and remove the word reaching the resulting point. This gives a Schreier element fixing the current point. Sift from the next level by removing orbit representatives until reaching identity or a missing image. In the latter case store the remainder and rebuild the lists and orbits. The new element fixes all earlier points and strictly increases the orbit at the failure level. Orbits never shrink, so at most the sum of the domain sizes many such restarts occur. At termination Schreier's lemma, or telescoping orbit representatives in a word, proves that all successive stabilizers are generated by the indicated lists. The order is the product of orbit sizes. Only elements fixing the earlier points are used in any later action. This is why translations on superdiagonals suffice.

Compress a generating list by scanning it and keeping only elements outside the subgroup generated so far, testing membership by this same chain. Each kept generator at least doubles the order, so the final number is at most the binary logarithm of the order of the ambient product of general linear groups. Record all products by straight-line programs. An affine action or an additional homomorphism can be evaluated alongside every word. Reuse earlier programs by reference, retaining the actual matrices on the short lists as the inputs of later stages.

## 3. Eliminating all but three small blocks

Use the dual flags in reverse order on duals. Filter each tensor product by a linear extension of the coordinatewise order on tuples of layer indices. In adapted bases take the span of all tensor blocks up to the current tuple. These subspaces are invariant by triangularity. Concatenate over the direct sum to give
$$
 0=Z_0\subseteq Z_1\subseteq\cdots\subseteq Z_m=Z.
$$
Each increment $D_i=Z_i/Z_{i-1}$ is a tensor product of at most three diagonal blocks or duals. Filter $Q$ by
$$
             Q_i=((N\cap Z_i)+P)/P.
$$
Then $B_i=Q_i/Q_{i-1}$ is the quotient of the images of $N\cap Z_i$ and $P\cap Z_i$ in $D_i$. All these spaces and maps are computed by elimination. In particular $P$ may contain relations between different tensor summands.

Write the affine action as $\alpha_g$ with linear part $L_g$. Process the filtration from the largest index downwards. Suppose that exactly the elements of $gK$ satisfy $\alpha_{gk}(x)-y\in Q_i$, starting with $g=1,K=H$. In $B_i$ put
$$
 w=\alpha_{g^{-1}}(y)-x,\qquad d(k)=\alpha_k(x)-x\quad(k\in K)
$$
where the indicated vectors belong to $Q_i$ before reduction. The next equation is $d(k)=w$, and
$$
             d(kl)=d(k)+L_k d(l).
 \tag{2}
$$

Project $K$ to its matrices on the at most three blocks of $D_i$, obtaining $\bar K$ with kernel $U$ by Section 2. On $B_i$ the linear action of $U$ is trivial, so $d|_U$ is additive. Compute its image $C$ with lifts and its kernel $U_0$. Equation (2) gives $d(kuk^{-1})=L_kd(u)$ for $u\in U$. Thus $C$ is invariant and $d\bmod C$ descends to a cocycle on $\bar K$.

**Local call.** On $B_i/C$ use the linear part induced by the projected matrices and translation $\bar d=d\bmod C$. To express this as a subquotient of $D_i$, enlarge its denominator by the preimage of $C$ in the numerator. Both are invariant. The projected group is faithfully encoded by at most three matrices of widths at most $b$, and the translation on their generators is known. Apply [Qiao and Zhang, Theorem 8.10](https://group-iso.github.io/main.pdf#page=96) to transport $0$ to $w+C$. The parameter is at most $3b$ using the same representations for the encoding and tensor, with the dual convention of their definition. If the block is trivial, an additive calculation suffices. Alternatively enumerate $\bar K$ by closure from its generators. This uses at most $p^{3b^2}$ elements and proves the second bound independently of that manuscript.

A negative answer ends the algorithm. Otherwise lift the witness as a word to $k\in K$. Its error $w-d(k)$ lies in $C$. Find $u\in U$ with $d(u)=w-d(k)$, so $d(uk)=w$. Replace $g$ by $guk$. For every generator of the stabilizer of zero returned in the local call, lift the word and correct it on the left in the same way with $w=0$. These corrected generators together with $U_0$ generate exactly the subgroup of $K$ with $d=0$. Indeed they project onto the full projected stabilizer with the full intersection with $U$. Use this subgroup as the new $K$.

The maintained coset is therefore exact at the next level. After polynomially many levels it is the required transporter. The generator compression of Section 2 keeps each new local input polynomial in the original input size. Even if a local output list has length $p^{O(b)}\operatorname{poly}(L)$, the group calculations on that list take only $p^{O(b)}\operatorname{poly}(L)$ and the next list is short again. The straight-line programs can be appended with references to previous lists. Taking the final group order gives the count. This proves (1) and its elementary alternative.

## 4. Applications to tensor determinants

### Known flags and generated covers

For $k=\mathbb F_{p^e}$ fixed, use the underlying prime-field representations of the given $k$-linear maps. A scalar trilinear form is represented by its $e$ prime-field components on the restricted spaces. Transport of these components is exactly transport of the given form. A $k$-layer of width $b$ therefore contributes at most $eb$ to a local prime-field width. The resulting bound is $q^{O(b)}\operatorname{poly}(L)$.

More generally, suppose a known triple $g_0$ and generators of a matrix group $H$ on the three source modes are supplied, and every genuine comparison lies in $g_0 H$. Pull the target back by $g_0$ and use the algorithm on $H$ with the usual inverse action on trilinear forms. Every solution obtained is genuine. The same proof works for comparison explicitly restricted to that coset. For corresponding flags choose any flag alignment $g_0$, and as $H$ use the full product of the groups preserving the source flags. Generate it by elementary block operations on each diagonal with field-unit scalings and elementary upper block additions. Each operation needs only a field basis of coefficients for additions or the fixed list of units for scalings. The original flags give the required width bound.

From a nonempty transporter take the simultaneous determinants of the source generators and close them under multiplication in $(k^\times)^3$. Keep representative products for each tuple. Multiply by the witness and the initial alignment. This returns an actual comparison for every attained tuple. The count per tuple is the order of the source stabilizer divided by the order of its determinant image, since every fiber is a coset of the same kernel.

### Intrinsic flags on raw tensors

Here is one way of finding flags requiring no supplied cover. For each ordered pair of modes compute the adjoint algebra of [Operators, Section 1](Operators.md) by linear equations. In trilinear notation one such algebra consists of the pairs
$$
               T(a x,y,z)=T(x,b y,z)
$$
with the product on the second coordinate reversed. On each incident mode use the image algebra on that space, or its transpose algebra on the dual. Also one may use the algebra generated by the projected derivations in [Classical, Section 1](Classical.md). All these choices are transported by conjugation under every genuine comparison. Compute the radical $J$ of a chosen algebra $R$ on a mode $V$ and take the chain $V,JV,J^2V,\ldots,0$. For an algebra on the dual take the annihilators of that chain. The prescribed corresponding flags are then necessary for all comparisons. Reject any dimension mismatch. Different choices may be made for different modes.

These flags cover examples of unbounded dimension and full-rank slices. Let $D$ be any finite-dimensional unital associative $k$-algebra with $J=\operatorname{rad}D$, and take
$$
                T(x,y,\lambda)=\lambda(xy)
                \quad(x,y\in D,\ \lambda\in D^*).
$$
On the first two modes the indicated adjoints are exactly right and left multiplications by a common element of $D$. Indeed $(a x)y=x(b y)$ and setting each argument equal to the identity proves the claim. On the first and third modes the adjoints are left multiplication and its transpose, since $(a x)y=b^t(xy)$ gives $a=b^t$ by setting $y=1$, then $a(y)=a(1)y$. Thus the intrinsic procedure recovers the powers of $J$ on the first two modes and their annihilators on the third. The largest width is
$$
                      \max_{j\ge0}\dim_k J^j/J^{j+1},
                      \qquad J^0=D.
$$
For instance $M_t(k[z]/(z^m))$ has width $t^2$ and $m$ layers. No multiplication table in a distinguished basis is required to compute the flags from independently transformed tensors. If algebra isomorphisms themselves are wanted, take one common map on the first two spaces and the inverse transpose on the third in the supplied action, with the radical flags computed in the algebra coordinates.

For completely unrestricted tensors the trivial flags have width as large as the largest mode. The underlying $q^{O(n)}$ full-dimensional bound is already a consequence of the [Qiao–Zhang three-tensor result, Section 8](https://group-iso.github.io/main.pdf#page=81). The present reduction isolates a situation in which the exponential factor depends only on a single layer width. It gives no polynomial bound for a large irreducible action and does not resolve [the general special-linear reduction](https://arxiv.org/html/2306.03135v2#S1.SS5).
