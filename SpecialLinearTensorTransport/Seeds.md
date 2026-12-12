# Small matrix tuples inside large local multiplication tensors

Fix $k=\mathbb F_q$. Let $A$ be a split-residue commutative associative local algebra of dimension $N$, with unit. Write
$$
 J=\operatorname{rad} A,\qquad Q=J/J^2,\qquad W=J^2/J^3,\qquad
 W_j=J^j/J^{j+1}.
$$
Write $\mu:Q\times Q\to W$ for multiplication and define
$$
           V=\{v\in Q:v W=0\text{ in }W_3\},\qquad U=Q/V.
$$
Form the linear map
$$
          D:V\otimes U\longrightarrow W/\langle\mu(V,V)\rangle,
                  \qquad D(v\otimes \bar x)=[\mu(v,x)] .
          \tag{1}
$$
We use either of two matrix spaces
$$
      \mathcal L=\operatorname{im}D^*\subseteq\operatorname{Hom}(U,V^*)
      \quad\text{or}\quad
      \mathcal L=\ker D\subseteq\operatorname{Hom}(U^*,V).
      \tag{2}
$$
All these data are computed from the algebra. Their naturality follows directly from multiplication, and changing representatives in (1) changes nothing.

**Theorem.** Suppose $\mathcal L\subseteq \operatorname{Hom}(E,F)$ has dimension $c$. For an ordered list of $t$ elements $D_i$ in it put
$$
              B=\{(a,b)\in\operatorname{End}(E)\times\operatorname{End}(F):
                            bD_i=D_i a\ \forall i\},
             \quad d=\dim_k B/\operatorname{rad} B .
             \tag{3}
$$
If such a list exists with the indicated parameters, a deterministic algorithm **without an isomorphism oracle** gives all simultaneous comparison determinants, witnesses and exact counts on raw multiplication tensors in
$$
                         q^{O(tc+d)}\operatorname{poly}(N)
                         \tag{4}
$$
time. Only the source needs the hypothesis. The spaces and the witnessing list need not be given. In particular logarithmic $tc+d$ gives polynomial time, with no bound on $\dim W$, the socle dimension, ordinary tensor rank, higher relations, nilpotency index or the size of the radical in (3).

There is also a version with ordinary TI decisions in time $q^{O(c+b)}\operatorname{poly}(N)$, where $b$ is the largest dimension of a simple $B$-module over $k$ using **all** of $\mathcal L$ in (3). This permits arbitrarily many simple blocks. Section 5 gives further choices of the data, including linear syzygies of the relations.

**Example.** Section 6 gives distributions of algebras for every fixed field with $N=\Theta(n)$ where the first theorem applies with probability $1-q^{-\Omega_q(n)}$. With the same probability their multiplication has rank $\Omega(n^2)$, the socle has dimension $\Theta(n)$, $\dim W=\Theta(n)$, and every nonzero contraction in **every mode of $\mu$** has rank at least $n-O(\sqrt n)$. A version with $W$ of quadratic dimension still has all those contraction ranks linear. No random choices are used by the algorithm.

These are sufficient results for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). [LowProduct, Section 5](LowProduct.md) proceeds once the whole map on $W$ is prescribed. Here we orient a filtration of $Q$ first, then use products to orient $W$ and the higher layers. For context see the two filtrations in [Frobenius](Frobenius.md) and [OpenAI, Adelic comparison for tensors and Hodge filtrations](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026). The calculation below is exact over the ground field. The strategy of matching a matrix tuple and resolving residual orbit constraints is also related to [Sun on class-two groups](https://arxiv.org/abs/2611.05920). The tensor distribution in the example is different from independent entries of a cube and the full reduction problem remains open.

## 1. Reducing the tuple comparisons to flags

Apply [LowProduct, Section 1](LowProduct.md) to normalize independent bases, solve for unital comparisons and finally account for unit multiplications and return to the input bases. All product powers and displayed subspaces are computed by linear algebra. An arbitrary target failing necessary conditions can be rejected. The trivial algebra $k$ is handled directly.

Find a source tuple in (3) by trying the $q^{tc}$ choices. It suffices to consider independent lists of length at most $c$ since repetitions and linear combinations add no constraints. The estimates allow given parameter bounds. Alternatively try successively larger budgets for $tc+d$, retaining the first witness. Algebra radicals and split matrix presentations of semisimple quotients are computable deterministically in polynomial time for the fixed finite field, as used in [Pinned, Section 4](Pinned.md) and [Ivanyos and Qiao, Section 3](https://arxiv.org/pdf/1708.03495).

Try all target tuples of the same length. A comparison gives simultaneous invertible maps $P:E\to E'$, $R:F\to F'$ satisfying
$$
                            R D_i=D'_i P.
                            \tag{5}
$$
The solution space $M$ of pairs is a right $B$-module. If an invertible pair $L$ exists, $M=LB$. We recall how to find one. Put $I=\operatorname{rad} B$. Compare $M/MI$ with the regular right module over $B/I$. In a factor $M_a(K)$ the images under the first diagonal matrix unit must have $K$-dimension $a$. In that summand choose a $K$-basis $w_1,\ldots,w_a$ of the first-column space and take $\sum_i w_i e_{1i}$ with matrix units $e_{ij}$. It generates the summand by multiplying by matrix units. Add across factors and lift to $M$. This element generates since a quotient equal to its product with $I$ vanishes by nilpotence. When $M=LB$ any generator is invertible as a pair, because its coefficient in $B$ has a right inverse. Thus failure of the dimensions or the invertibility test discards the tuple, and otherwise we have $L$.

Enumerate all units of $B/I$ by testing its $q^d$ elements. Lift arbitrarily, obtaining units since $I$ is nilpotent. The pairs $L$ times these lifts represent all invertible solutions up to right multiplication by $1+I$. There is no need to enumerate $1+I$.

Choose bases of $E,F$ adapted to the filtrations by powers of $I$ acting on them, deeper spaces first. The group $1+I$ acts trivially on each successive quotient. Refine the flags to full flags arbitrarily. On a dual space use the reversed dual flag, so the inverse transpose of a unitriangular map is again unitriangular in the corresponding ordering. This supplies full flags on $V,U$ with chosen vectors on each one-dimensional quotient. Concatenate the flag of $V$ and the lifted flag of $U$ to a full flag of $Q$.

The source flag is the same for every candidate target tuple and every residue lift. Each representative induces maps on $V$ and $U$ by (2), using inverse transposes where appropriate. Choose any lift to $Q\to Q'$. The possible maps from genuine comparisons are contained in the union of the resulting right cosets of the **same full upper unitriangular group on $Q$**. Indeed the uncertainty in $1+I$ and all choices of the lift from the two subquotients preserve the flag and act as identity on its lines. Cosets need not consist entirely of valid comparisons. Discard duplicate cosets by testing the quotient of representatives for upper unitriangularity. From this point on forget the tuple constraints. Each comparison belongs to exactly one of the retained cosets on $Q$.

## 2. Propagation by products

For a retained coset choose bases of $Q,Q'$ so that its maps are exactly upper unitriangular. We now force the same condition on all higher graded maps. Proceed by increasing $j\ge2$. The products of the basis of $Q$ and the constructed basis of $W_{j-1}$ form an ordered spanning list of $W_j$. Use lexicographic order on the pair of indices and the corresponding target order. If the maps on the two inputs are upper unitriangular then the image of each listed product is its target product plus a combination of strictly earlier target products. This holds even when products in the list are zero or repeated.

Compare the dimensions of all prefix spans and reject this coset on a mismatch. Keep the products at which the dimension increases, obtaining bases with upper unitriangular comparison on $W_j$. This procedure only uses pairs of basis vectors, not a list of all monomials of degree $j$. Lift the resulting bases to an ordered basis of $J$ with deeper powers first, and do likewise on the target. Every sought radical map is now upper unitriangular. Conversely any such map preserving the entire radical multiplication extends by the unit to an algebra isomorphism in the given coset on $Q$. Thus unrestricted triangular matching of the two radical products suffices.

In these ordered bases all those isomorphisms have determinant one. Restore the changes of bases separately for each coset. Adding counts across cosets is legitimate by their disjointness on $Q$.

## 3. A polynomial algorithm inside a unitriangular group

Here are details over all characteristics. In the adapted bases identify the radicals with $H=k^m$. The full upper unitriangular group $G$ acts on
$$
                        H^*\otimes H^*\otimes H
$$
by inverse transpose on each dual and naturally on $H$. Use reversed dual bases and a lexicographic order. The action is upper unitriangular, and all matrix entries are computable in polynomial time. Thus we seek a transporter between two vectors $v,w$ in a polynomial-dimensional triangular representation. This same argument permits additional tensor marks of bounded order if needed.

Start with $G$, generated by elementary transvections with coefficients from a prime-field basis above the diagonal. Work through the representation coordinates from last to first. The current candidates are $gK$, where $K$ is the subgroup of $G$ fixing $v$ on the coordinates already treated. For the next coordinate $j$ the function
$$
                       u\longmapsto (u v-v)_j
$$
on $K$ is a homomorphism to the additive group of $k$ (here a group element acts through the representation). This follows by triangularity because $u v-v$ vanishes on all later coordinates.
To progress we require the value $(g^{-1}w-v)_j$. Find the image and a representative for each value using the generators and additive search in $k$. If impossible discard the coset. Otherwise multiply $g$ on the right by a representative with the required value. Replace $K$ by the kernel. If $t_a$ is the representative for image value $a$, with $t_0=1$, the kernel is generated by
$$
                   t_a s\,t_{a+\phi(s)}^{-1}
$$
for generators and inverse generators $s$ and the homomorphism $\phi$ just computed. Indeed insert these representatives between consecutive letters in any word of total value zero. At the end $g$ gives the witness and the final group order is the number of witnesses in this coset. It can be obtained by dividing $q^{m(m-1)/2}$ by the product of the successive image sizes.

For a polynomial bound one must compress each new generating set. Order the strictly upper entries by increasing superdiagonal distance, in arbitrary order on each superdiagonal, refining entries by additive prime-field coordinates. Matrices vanishing in all earlier positions form a group whose current position is additive, and conjugation in $G$ fixes that coordinate. This follows directly by matrix multiplication. Keep one pivot matrix per used position, having first nonzero coefficient one there. Sift a generator by cancelling the first nonzero coefficient using powers of a pivot on the left. If no pivot exists, insert the residual there after raising to a power normalizing its coefficient. This preserves the generated group since all element orders are powers of the characteristic $p$ and the normalizing exponent is prime to $p$.

Sift also all pivot $p$th powers and pairwise commutators, restarting these checks whenever a pivot is added. There are only $[k: \mathbb F_p]\binom m2$ possible additions. At termination the pivots generate the required subgroup. In fact ordered products of pivot powers with exponents $0,\ldots,p-1$ already form that subgroup. Working backwards, the later pivots form a group normalized by the next earlier pivot because the commutators sift into still later positions, and the pivot's $p$th power belongs to that group. This proves the assertion by induction. All sifting and orbit steps take polynomial time. Together with Sections 1–2 and normalization, this proves (4).

## 4. Many simple blocks with a TI oracle

Use the whole matrix space in (3), in any basis, and now permit ordinary TI decisions as in [LowProduct](LowProduct.md). The algebra $B$ is independent of the basis. First determine the linear map on $\mathcal L$ by successive images of these $c$ basis elements with $q^c$ choices per step. Pinning vectors of $\mathcal L$ uses maps or bilinear forms on intrinsic subquotients, which can be imposed in ordinary TI. A list may be given as one tensor using a fixed indexing space marked by a shift and first vector. This avoids dependence of the number of tensor types on $c$.

Once the basis images are fixed, compute a reference solution $L$ to (5) by Section 1. Its uncertainty is now all of $B^\times$. Refine the filtrations by powers of $I$ on $E,F$ by composition series on the semisimple layers. These are computed by taking simple submodules for each matrix factor, for instance by extending a field basis of a diagonal matrix-unit image by the other matrix units. The resulting flags are preserved by $B^\times$ and each graded dimension over $k$ is at most $b$. Use dual flags as required and concatenate on $Q$ as before. The reference determines the transported flags.

Prescribe basis vector images on these pieces by testing at most $q^b$ possibilities per step. Complete the actual map on $Q$ by refining images modulo the previously fixed subspace along a full flag there, with $q$ trials per refinement. Each trial uses ordinary TI with previous data fixed. Feasible choices extend greedily. In the self case, to get the subgroup order and its generators on $Q$, fix all previous marks and complete a representative for each possible next image. This is a stabilizer chain, since the marked pieces are preserved when the earlier data are fixed. Their orbit sizes multiply to the order on $Q$, as the map on $Q$ determines all the earlier marks including the action on (2). For cross comparisons find one feasible completion. In implementing the chain it suffices to pin a list of exact images at completed stages, a list modulo the currently fixed subspace on a graded piece, or one class during a refinement. The spaces used in these marks are known on both sides. Use the compilation of [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4).

For each completed $Q$ map determine the higher graded maps by products. Apply Section 3 with the subgroup of upper unitriangular matrices inducing the identity on each graded space, using just the elementary generators between different layers. This gives a lift and the exact fiber size. Every such lift of a fixed graded action has the same determinant. Hence the lifted representatives determine the determinant subgroup, with witnesses by multiplying representatives in $k^\times$ and the actual maps in parallel. Multiply the order on $Q$ by the identity fiber size and divide by the size of the determinant subgroup for the multiplicity of each determinant. Translate by the cross witness. The marked chains have polynomial length and the number of trials has the claimed bound.

## 5. Other choices of matrices

The proof of (4) uses only the following property. The two vertices of the matrix space are functorial vector spaces, meaning every algebra comparison induces invertible maps on them carrying the space to the target space by left-right equivalence. Either the two vertices give $V$ and $Q/V$, allowing duals, for any such intrinsically transported $V$, or just one of the vertices gives $Q$ or its dual. In the latter case a complete flag with specified maps on that one vertex suffices in Section 1. If the other vertex has a large unused summand, one can replace $B$ when enumerating residue units by its image on the vertex giving $Q$. Use the original $B$ for finding a reference pair. The projected group of possibilities is contained in the units of the image algebra, and this containment suffices because the algorithm checks actual comparisons after dropping the tuple restrictions.

Here are examples using the ordinary symmetric algebra, without division by factorials.

* Take $R=\ker(S^2Q\to W)$. One can use the quadrics of $R$ as maps $Q^*\to Q$ by polarization, with the square terms lost in characteristic two. Alternatively use the symmetric bilinear forms in $\operatorname{im}\mu^*$ as maps $Q\to Q^*$.
* Use the linear syzygies
$$
             \ker(Q\otimes R\longrightarrow S^3 Q)
$$
as maps $Q^*\to R$. These are computed by ordinary polynomial multiplication in a basis of $Q$. They transport before any choices of lifts in the algebra. Thus even when both the whole relation space and the second layer are large, a small syzygy space can be tested directly by (3). This is a sufficient test, with no probabilistic assertion about the syzygies.
* The map $D$ of (1) works with any intrinsic subspace $V$ of $Q$. For example take the kernel of $Q\to\operatorname{Hom}(W_i,W_{i+1})$ for any $i\ge2$, or the image in $Q$ of $\operatorname{Ann}_J(J^i)$.

The first two tests use constant-degree spaces of polynomials, so their construction is polynomial-time. For (2) itself, if at most $d$ dimensions of semisimple algebra remain after fixing all $c$ matrices, the form (4) with $t=c$ is subexponential in $\dim W$ in its parameter factor whenever $c^2+d=o(\dim W)$. With TI decisions the analogous condition is $c+b=o(\dim W)$. Neither condition follows just from the size of $W$.

## 6. Dense high-rank examples with large socle

Take independent copies $V,U$ of $k^n$, spaces $P,S,C_0$ of dimensions $a,s,c$ and $B_0=\operatorname{Hom}(U,S)$. Use
$$
     n\le a\le n^2/32,\qquad 1\le s\le n/32,\qquad
                 20\le c\le C_1\log_q n
$$
with $C_1$ fixed. Give the algebra the positive degrees
$$
                 Q=V\oplus U,\qquad W=P\oplus B_0\oplus C_0,
                 \qquad W_3=S ,
$$
and adjoin a unit. Choose a uniform symmetric trilinear map $\theta:U^3\to S$, with independent uniform entries indexed by unordered triples with repetitions. Define a symmetric bilinear product $\mu$ on $Q$ by these components.

1. On $V\times V$ use an independent uniform symmetric product into $P$.
2. On $V\times U$ use $c$ independent uniform matrices for the $C_0$ component and zero $B_0$ component.
3. On $U\times U$ use $\theta(u,u',-)$ for the $B_0$ component.

The $P$ component in 2 and the $P,C_0$ components in 3 can be arbitrary bilinear maps respecting symmetry, even chosen after the others. The remaining positive product is evaluation $U\times B_0\to S$. It is associative because triple products equal $\theta$ on $U$ and vanish on triples using $V$. Higher products vanish. One may add arbitrary symmetric $S$-valued corrections to products of degree-one vectors, without changing these properties or the associated graded data.

We verify the claimed events. A uniform symmetric $n$-by-$n$ matrix has corank at least $j$ with probability at most $C_q q^{-j(j+1)/2}$ by counting $j$-spaces in its kernel. On each fixed such space the vanishing condition costs $jn-j(j-1)/2$ independent coefficients. For unrestricted matrices the corresponding bound is $C_q q^{-j^2}$. Here and below $C_q$ can absorb the standard Gaussian coefficient factor $\prod_{i\ge1}(1-q^{-i})^{-1}$.

Every nonzero $P^*$ test on the first product gives a uniform symmetric matrix on $V$. Every nonzero $B_0^*$ test on the third gives a uniform symmetric matrix on $U$ too. Indeed in at least one independent scalar trilinear form this is contraction at a nonzero vector. By basis change that vector may be made the first basis element, when the entries are independent. The other components are independent of it. These arguments use actual symmetric forms in all characteristics. Thus by a union bound over $q^a+q^{ns}$ choices, with exponentially small failure each such contraction has rank at least
$$
                        n-\left\lceil 2\sqrt{a+ns+n}\right\rceil .
$$
In particular this lower bound is linear and the two product components are onto in linear span. Also every nonzero combination of the $c$ unrestricted matrices has rank at least $n-\lceil2\sqrt n\rceil$ except with exponentially small failure.

These estimates imply that $\mu$ spans $W$. Indeed its first block spans $P$, the mixed block spans $C_0$ modulo $P$, and the last block spans $B_0$ modulo the former spaces. Hence the displayed layers are the radical layers. They also give the stated rank bound for every nonzero $W^*$ contraction by testing first the $V,V$ block, then the mixed block when the $P^*$ component is zero, then the $U,U$ block.

For a nonzero input in $Q$, if the $U$ component is nonzero, restrict the other input to $U$ and read the $B_0$ output using one fixed nonzero element of $S^*$. This gives a uniform symmetric matrix for each fixed nonzero $U$ argument. Otherwise restrict the other input to $V$ and read the $P$ output. For each fixed nonzero $V$ argument this is a uniform $a$-by-$n$ matrix. A union bound over the two lists of at most $q^n$ possibilities gives minimum rank at least $n-\lceil3\sqrt n\rceil$ with exponentially small failure. The two inputs of $\mu$ are symmetric.

In particular no nonzero first-degree element can occur as the initial term of an element of the socle. The socle is exactly $P\oplus C_0\oplus S$ by evaluation, and the kernel in the definition of $V$ at the start of the paper is precisely this example's $V$. The space $\operatorname{im}D^*$ of (2) consists of the $c$ mixed matrices in linear span. The algebra might be presented without any of these coordinates. The tests recover the relevant subquotients regardless.

Finally the first 20 of the mixed matrices have only common scalar endomorphisms except with probability $q^{-\Omega(n)}$. Here is a direct proof. Put $e(B)=\min_{\lambda\in k}\operatorname{rank}(B-\lambda I)$. For fixed $A,B$ the linear operator
$$
                          M\longmapsto BM-MA
$$
on all matrices has rank at least $n\max(e(A),e(B))/3$ when $n\ge3$. Take a maximal independent list of pairs $v_i,B^t v_i$, all vectors together independent. If the quotient by their span has dimension at least two, each vector outside the span is mapped into its own line modulo the span, by maximality. Adding members of the span to representatives of two independent quotient vectors proves the span invariant. The quotient map is then scalar. Thus the number of pairs is at least $e(B)/2$, or at least $(n-1)/2$ if the quotient dimension is at most one. For these pairs the rows
$$
                   (B^t v_i)^t M-v_i^t M A
$$
can be assigned independently by choosing the rows at $B^t v_i$ freely and the rows at $v_i$ zero. Transposing gives the other bound.

At maximum distance $j>0$ there are at most $q^{4nj+2}$ pairs of matrices, by factoring the differences from scalars, and the chance of satisfying all equations for a fixed pair is at most $q^{-20nj/3}$. Sum over $j$ and exclude distinct scalar pairs by the existence of a nonzero mixed matrix. This proves the assertion. Hence $t=20,d=1$ works, and the search for such a tuple costs polynomial time since $c=O(\log n)$.

For $a=n,s=1$ the algebra dimension is $4n+c+2$ and all the minimum contraction estimates above are $n-O(\sqrt n)$. Restricting multiplication to $V\times V$ and projecting to $P$ gives a tensor with $n\binom{n+1}2$ independent uniform entries. At most $q^{3nj}$ tensors in this format are sums of $j$ rank-one terms, so its rank, hence that of the whole algebra, is $\Omega(n^2)$ with exponentially high probability. Taking $s$ proportional to $n$ within the given range gives quadratic $\dim W$ and still linear minimum ranks.

This proves the example. More generally the algorithm accepts every higher extension for which (1)–(3) give the same small parameters. It does not identify a small matrix space with these properties on unrestricted algebras.
