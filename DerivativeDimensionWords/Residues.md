# Recovering an entire output from one residue of a proof degree

The same integer can serve as a derivative dimension, a finite scheme length and a logarithm of a minimum proof degree. Here the third description can be accessed through a single residue of polynomial bit length, without writing the degree.

**Theorem.** In characteristic two give a nonzero binary matrix $M$ of order $2^n$ by a Boolean circuit on two $n$-bit addresses. Form
$$
 y_i=x_i^2-x_i,\qquad z=1+x^{\mathsf T}M y.
$$
A geometric certificate is a polynomial in the outputs vanishing at zero and identically one on the image. Computing its minimum total degree modulo $3^{n+2}$ is complete for polynomial-space functions of polynomial output length under polynomial-time metric reductions. This holds even for symmetric totally unimodular matrices of the form
$$
 M_{I,J}=[I\cap J=\varnothing]\,[x_{I\cup J}\text{ occurs in }P],
$$
where $P$ is specified as a sparse absolutely irreducible homogeneous multilinear form with unit coefficients. A list for $P$ alone suffices for the input in this restriction.

**Proof.** By the [exact degree law](../GeometricIPSAndDerivativeBits/DegreeTransfer.md) extending [Huang's cube example](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/grochow-1404.3820-geometric-ips/COUNTEREXAMPLE.md), the answer before reduction is $3\cdot 2^{r-1}$ where $r$ is the binary rank. The [implicit rank algorithm](../GeometricIPSAndDerivativeBits/RankBits.md) and modular powering give membership.

Divide the least nonnegative residue by three and double modulo $3^{n+1}$ to get $2^r$ there. The order of two modulo $3^a$ is $2\cdot3^{a-1}$ for $a\ge1$. Indeed $4-1$ has valuation one, and cubing a number congruent to one modulo three increases the valuation of its difference from one by exactly one by binomial expansion. The base order is two and at each lift the order divides three times the preceding order and cannot stay the same. Recover the exponent modulo two first. Given it modulo the order at one level, test its three possible lifts by modular powering at the next. Only one succeeds. Since $2\cdot3^n>2^n\ge r$, the final representative is $r$ itself. This takes polynomial time.

Use [Packing](Packing.md) for $P$ on $n$ variables. The matrix is the direct sum up to permutations of all derivative matrices with extra zero rows and columns. Its entry circuit just scans the monomial list. It is symmetric and totally unimodular, and $r=H(P)$. The recovered exponent therefore contains every requested output bit. By [the scheme construction](GeoWord.md), the same $r$ is also the unique minimum spanning length of either associated three-block tensor. This proves the theorem. The number of equations in the cube system can be exponential in its description length.

## A transfer to equations of secant varieties

For fixed $k\ge2$ and $b\ge1$ the total derivative dimension problem stays complete under polynomial-time metric reductions on absolutely irreducible sparse multilinear equations in the $b$-th ordinary power of the ideal of tensors of border rank at most $k-1$. Allow coefficients $\pm1$. All derivative matrices can still be totally unimodular.

Indeed take two disjoint copies of $P$, each multiplied by a product of $b$ fresh generic $k$ by $k$ determinants on pairwise disjoint entries of slices of the same ambient tensor. Assign the variables of the two copies to other distinct entries and enlarge the format as necessary. Sum the products. Each determinant vanishes on the indicated cone by flattening, giving ideal power membership. The sum is absolutely irreducible by disjoint supports and homogeneity. For a determinant the order-$j$ derivative matrix splits by chosen sets of rows and columns into signed rank-one blocks, since partial permutations on complementary sets combine with a fixed shuffle sign. Hence the total dimension is $\sum_j\binom kj^2=\binom{2k}k$. In a disjoint product the full derivative matrix is a Kronecker product. Tensoring with a signed rank-one block only repeats rows and columns up to sign, preserving total unimodularity. The interior direct sums and endpoint correction now give
$$
 H_{\rm equation}=2\binom{2k}k^b H(P)-2.
$$
Recover $H(P)$ by integer arithmetic. Fixed $k,b$ ensure polynomial sparse length. This extends the [single-bit secant construction](../GeometricIPSAndDerivativeBits/SecantBits.md) to recovery of a whole output with prescribed ideal power. It concerns the cost of measuring a supplied equation.
