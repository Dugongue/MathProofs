# One code comparison for simultaneous determinant constraints

*Research note with an informal proof*

Fix $k=\mathbb F_q$, $q>2$, and $m=q-1$. Use the class in *Local ranks, linear dependencies and graph comparison of tensors* with private flattening spaces and dependency kernels all of dimension $O(\log N)$ over $k$, where $N$ is input length. The number of pieces and dimensions of their quotients are unrestricted.

**Theorem.** Prescribed determinant comparison here reduces many-one to permutation equivalence of free row codes over $\mathbb Z/m$. If $m$ is a power of a prime $\ell$, it also reduces many-one to permutation equivalence of linear codes over $\mathbb F_\ell$, and hence to ordinary tensor isomorphism over $\mathbb F_\ell$ by the rank-one pencil reduction of the cited note. This changes characteristic. For $q=2$ all determinant conditions are vacuous.

## 1. Joint determinant bookkeeping

The finite relational presentation in the cited note includes factor and field data, private spaces with their duals and operations, restriction values, kernel elements and their projections. Its matches are exactly the normalized comparisons. For each original mode $X$ there is an exact sequence
$$
 0\longrightarrow K\longrightarrow L\longrightarrow X^*\longrightarrow0 .
$$
Here $L$ sums the private spaces, duplicated once per removed pair of matrix row indices. The summands of $K$ are the dependency kernels with the same duplications. On each piece the arrow adds private covectors, and the copies restore the coordinate rows. Use the actual input dual bases. Record types and copy indices to force the induced maps. All individual summands are small.

Choose ordered summand bases and orders of summands. Put $u_X$ equal to the determinant in the ordered basis of $L$ of the included $K$ basis followed by arbitrary lifts of the input dual basis. Write $u'_X$ for the target counterpart. The quotient map for an original comparison $F_X$ is $F_X^{-\mathsf T}$. Taking determinants gives
$$
 \det F_X=(u'_X/u_X)\det(K\to K')/\det(L\to L').
$$
Let $H\le(k^\times)^3$ be the determinant triples of products of target pair units, computed by radical layers and norms as in *Cancelling matrix multiplication in tensor isomorphism with determinant constraints*. These units normalize any full match and can be applied freely afterward. Hence for demand $\delta$ the three determinant ratios must belong jointly to $\delta (u_X/u'_X)_X H$.

## 2. Translations

Use exponents modulo $m$ relative to a generator of $k^\times$. For each small summand take all its projective lines as sites with the nonzero vectors of each line as a fiber. Normalize a representative by making its first nonzero coordinate one. A linear map takes a vector with exponent label $j$ to one labeled $j+c_i$ in the matched fiber. Labels are computational coordinates and are omitted from the matching colors.

The sum of these translations on a summand is its determinant exponent. Identifying both spaces with $k^b$ using bases, the product of the line multipliers is a homomorphism on $\mathrm{GL}_b(k)$. It kills transvections by their characteristic order. On $\operatorname{diag}(\lambda,1,\ldots,1)$ it gives $\lambda^{q^{b-1}}=\lambda$. These matrices generate the group. This uses only $q^{O(b)}$ records.

The remaining permutation sign is the parity of inversions among odd-dimensional summands. In odd characteristic include one site per unordered pair of such summands with the two orders as its fiber. Label the increasing order zero and its reverse $m/2$. Reversal adds $m/2$ to both labels. Omit these sites in characteristic two. All sites and fibers are forced by incidence records on the original data. Use the weight $w_i=\epsilon_i e_{r(i)}$ for a site in mode $r(i)$, with $\epsilon_i=1$ for $K$ and $-1$ for $L$, and $e_r$ the coordinate vectors. For a record match the condition is
$$
 c=\sum_i w_i c_i\in d+J\subseteq(\mathbb Z/m)^3,
$$
where $d$ represents the adjusted demand and $J$ represents $H$.

## 3. One module for every fixed field

Over $R=\mathbb Z/m$ use a free module with basis $a_i$ for the sites and three additional elements $z_r$ fixed individually. Tag the fiber points by $a_i+jz_{r(i)}$ and the three fixed elements by themselves. The tags span since every fiber has a zero label. The linear map carrying these tags is forced to take each $a_i$ to its matched basis element plus $c_i z_{r(i)}$. This is invertible and works on the whole fiber.

Write $S=\sum_i\epsilon_i a_i$. Add a color class bearing $S+\sum_r h_r z_r$ for $h\in J$ on the source and for $h\in d+J$ on the target. The classes match exactly when $c+J=d+J$.

Convert the records to a colored simple graph by ordered incidence vertices. Assign zero tags to other vertices. For each graph vertex $v$ introduce independent new basis elements $b_v,f_v$. Take columns $b_v$ colored by vertex color and separate fresh colors for the families $f_v$, $b_v+f_v$, $b_v+b_u$ for edges, $b_v+t_v$ for nonzero tags $t_v$, and the distinct nonzero tags themselves. All vectors are distinct. The sums force the same permutation on the coordinate families and the attachments force the tag map. Repeat columns by different positive color multiplicities. Since the columns span the free module the matrix has a right inverse, so its rows freely generate their row module. Permutation equivalence of row modules therefore gives an invertible basis change even over this ring. The converse follows from the construction.

## 4. Removing prime-power coefficients

Suppose $m=\ell^a$. Use a separate construction over $F=\mathbb F_\ell$. A formal assignment $x$ chooses one point from each site fiber. Set $s(x)=\sum_i w_i j_i(x)$ in $(\mathbb Z/m)^3$. Any record match $f$ induces a bijection of assignments with $s'(fx)=s(x)+c$. Append three dummy fibers with points individually fixed by colors, labeled by all residues and weighted by different coordinate vectors. This makes $s$ surjective without changing $c$.

As tag space use the span over $F$ of indicators of partial assignments on at most $D=3(m-1)$ sites. Include a vertex bearing each such tag, linked to its chosen points by incidence, including the empty assignment. Their match is forced and induces exactly transport of functions by the assignment bijection. A basis consists of products of indicators of specified nonreference points at distinct sites of degree at most $D$. Indeed the constant and all nonreference indicators give a basis locally, and the reference indicator is one minus the sum of the others. Tensoring these bases proves independence. Dimension and representation size are polynomial at fixed $q$.

Add a distinguished tag on each side for the functions $\mathbf1_{s(x)\in J}$ and $\mathbf1_{s'(x)\in d+J}$. Surjectivity makes equality of transported functions equivalent to the prescribed coset condition.

To construct these tags without enumerating assignments, represent each coordinate contribution by its integer residue $0,\ldots,m-1$. In $F[t]/(t^m)$ multiply the corresponding factors $(1+t)^{\mathrm{residue}}$. Since $(1+t)^m=1$, the result depends only on the sum modulo $m$. The $m$ polynomials $(1+t)^j$ for $0\le j<m$ form a basis by triangularity. Extracting the coordinate of $(1+t)^j$ therefore gives the indicator of residue $j$. Compute all three coordinates using separate variables truncated at $m$. Each positive-degree term of a site factor depends on just that site, and the constant term is independent of it. Every coefficient is thus in the partial assignment space of degree at most $3(m-1)$. Iterative multiplication in the stated indicator basis, using pointwise products at repeated sites, takes polynomial time. Sum the extracted indicators over the desired coset, then apply the graph and column construction of §3 over $F$.

This includes $q=5,9,17$ with binary output. The polynomial degree depends on the fixed field. The construction gives no unrestricted same-field reduction.
