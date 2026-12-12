# Restricted label images of growing dimension

**Research draft.** Fix $k=\mathbb F_q$. Use the pencil comparison problem of [a restricted image of one extension-field label](../TensorFieldActions/Factor.md). The two pencils $T,B$ have side and label dimension $n$. Let $E=\mathbb F_{q^d}$ be supplied explicitly with $d_0(q)\le d\le n$, where $d_0$ is the constant in that paper. A given label $v\in E^n$ has coordinates spanning $E$ over $k$. Require all ground-field invertible triples satisfying
$$
                  P T(x)=B(fx)Q,\qquad f(v)\in U ,
$$
for a supplied affine $E$-space $U$ of dimension at most $L$, with $1\le L\le n$ now **allowed to grow**.

**Theorem.** There is a deterministic polynomial-time source test. Upon acceptance there are two exact listing bounds, with output streamed.

| Bit time | Working space |
| --- | --- |
| $n^{O_q(L)}$ | $n^{O_q(L)}$ |
| $n^{O_q(L^2\log n)}$ | $\operatorname{poly}_q(n)$ |

The first row uses ordinary polynomial-size computations in a quotient algebra of dimension $n^{O_q(L)}$. The second computes individual entries when needed. Both bounds also hold in mean time for algorithms exact on every input, with a uniform source and maximum over its presentations, targets and permitted constraints taken inside the expectation. We assume fixed polynomial size bounds on the input field descriptions.

For example, supply one arbitrary label operator on each side, requiring the label map to intertwine them. If the source has any eigenvalue of degree $d\ge d_0$ with geometric multiplicity $L$, the theorem applies, without restrictions on its other primary components. A mismatched multiplicity rules out a solution. Otherwise take a nonzero eigenvector for $v$ and the matching target eigenspace for $U$. The Frobenius conjugates of the source eigenvector are independent because the eigenvalues are distinct. Hence the coordinates span $E$, and $L\le n/d$ by the same argument on the whole eigenspace. Check the full constraint on the output. In particular, the bounds give $q^{o(n)}$ mean time for $d/\log n\to\infty$ with the first space bound and for $d/(\sqrt n\log n)\to\infty$ with polynomial space. The thresholds here are sufficient. A supplied spectral decomposition with identified corresponding eigenspaces suffices as well.

The algorithm does not construct an operator on an unmarked tensor. A decomposition consisting only of low-degree factors with large multiplicities need not give any improvement by this method.

## 1. Passing to square polynomial systems

Use the tests and completion in [the restricted-image theorem, §§1–3](../TensorFieldActions/Factor.md). We specify why the change in $L$ preserves their conclusions. The source tests concern the ground $d$-space read from $v$, the full endomorphisms, and the linear differential test in the entire $E^n$. None involves the target image dimension. With failure probability at most $q^{-4n}$ they pass simultaneously in every source presentation and for all allowed $d,v$. On acceptance a prescribed $u=f(v)$ gives a polynomial-time exact completion by linear equations. The tests and this completion are valid for every accepted source.

Parameterize $u$ by $l\le L$ coordinates on $U$. Treat $l=0$ directly. The five-block matrix in the cited proof represents the equations on the two ambient matrices with entries
$$
              P T(F^iv)-B(F^iu)Q,\qquad 0\le i\le4,
$$
where $F$ is entrywise $q$-power. The entries of this linear system are polynomials of degree at most $q^4$ in the $l$ parameters. Every genuine value has a known rank $r$ of this system matrix, equal to its rank for the identity comparison at $v$. The differentials of the order-$(r+1)$ minors span the full cotangent space at each genuine value by the source test. Restriction to any affine parameter space containing it preserves spanning there.

Apply the [Vandermonde charts and bordering argument, §6](../TensorFieldActions/Repeated.md). There are polynomially many charts, each giving polynomially many bordered minors of degree at most $D=\max(n,(r+1)q^4)=\operatorname{poly}_q(n)$. At each genuine value one chart has these minors zero with differentials spanning the $l$ coordinates. If $|E|$ is smaller than the polynomial chart requirement or $D+1$, simply enumerate $U$ in $n^{O_q(L)}$ time and polynomial space. Otherwise use the charts over $E$.

Try every $l$-tuple of bordered minors, at most $n^{O_q(L)}$ choices. It suffices to find all simple $E$-zeros of each square system of $l$ polynomials $F_i(X)$ thus obtained. Each polynomial has degree at most $D$, and at a simple zero the Jacobian has rank $l$. Extra candidates are harmless because we check the original equations. Below all bounds are uniform for these systems.

## 2. One polynomial carrying all coordinates

Work over $E(t)$ and use the deformation
$$
                  F_i(X)+t X_i^{D+1}=0,\qquad 1\le i\le l .
$$
As in [the simple-root construction, §3](../TensorFieldActions/Repeated.md), monomials with each exponent at most $D$ form a basis of the quotient. Reduction replaces a factor $X_i^{D+1}$ by $-t^{-1}F_i$, strictly lowering total degree. Two applicable replacements for distinct indices can be performed on the original factors in either order. Induction gives a unique reduced form, vanishing on every monomial multiple of any equation. This proves the basis assertion. Put
$$
       N=(D+1)^l,\qquad h=lD+1,\qquad J=\binom{l+h}{l}.
$$
Here $N,J\le n^{O_q(L)}$ and $h$ is polynomial in $n$. Multiplication by each $X_i$ has an $N$-square matrix with entries of degree at most $h$ in $t^{-1}$, since a basis monomial times $X_i$ has degree at most $h$.

Introduce another indeterminate $z$ and take the characteristic polynomial
$$
       C(t^{-1},z,Y)=\det\left(YI-\sum_{i=1}^l z^{i-1}\operatorname{Mult}(X_i)\right).
$$
Its degrees in the displayed variables are at most $hN,(l-1)N,N$. Let $H(z,Y)$ be its coefficient of the **highest occurring** power of $t^{-1}$. It is nonzero since $C$ is monic in $Y$.

If $x$ is a simple $E$-zero of the original square system, it lifts to $x(t)\in E[[t]]^l$ solving the deformed equations. Inductively the next coefficients are determined by the invertible original Jacobian. Evaluation at this lift is a homomorphism from the quotient into $E((t))$. Cayley–Hamilton, applied to the identity element and then evaluated, gives
$$
               C\left(t^{-1},z,\sum_i z^{i-1}x_i(t)\right)=0.
$$
Multiply by the power of $t$ clearing the largest pole and specialize at zero. Hence $\sum_i z^{i-1}x_i$ is a polynomial root of $H(z,Y)$ in $Y$. This uses one equation for the entire coordinate vector and avoids a Cartesian product of univariate root lists.

### Recovering the polynomial roots

Given a prefix $b(z)=\sum_{j<i}b_jz^j$ of length $i$, substitute $Y=b(z)+z^i W$ into $H$. Divide out the largest common power of $z$ and put $z=0$ to get a nonzero polynomial $P(W)$. The substitution is injective and all degrees are at most $2lN+N$. Every extending polynomial root must have next coefficient in the $E$-roots of $P$. Recurse on those choices from the empty prefix until length $l$, and verify candidates.

If $\alpha$ has multiplicity $m$ in $P$, then the next specialized polynomial at that child has degree at most $m$. Indeed in the normalized polynomial substitute $W=\alpha+z W'$. The coefficient of $z^m(W')^m$ is nonzero by the definition of multiplicity, and no power of $W'$ exceeds the corresponding power of $z$. The first nonzero coefficient in $z$ has degree at most $m$ in $W'$. Thus the sum of degrees on each level is at most $N$, and each noninitial level has at most $N$ nodes. This argument allows repeated roots and arbitrary other components of the original polynomial system.

## 3. Time and space with stored matrices

All polynomials and matrices above have at most $n^{O_q(L)}$ entries or coefficients. The original bordered minors can be interpolated on grids of $D+1$ field elements per variable. Reductions of monomials through degree $h$ are computed in increasing degree, with at most $J$ monomials. The characteristic polynomial can be interpolated in the three displayed variables using ordinary determinants. The next two sections give elementary field and univariate root procedures using polynomial cost in $n,N,J$ when matrices are stored. All prefix polynomials can be computed directly from $H$. Thus the first time and space bounds follow for candidate generation.

## 4. Polynomial space for coefficient access

Put $A=n+N+J+2$. We give the implementation in detail because storing a single dense multiplication matrix could exceed polynomial workspace. All matrix dimensions and univariate or fixed-variate degree bounds below are at most $A^{O_q(1)}$. The bit length of an index is $O_q(\log A)=O_q(L\log n)$.

**Fields.** For grids of size polynomial in $A$, work if necessary over an extension of $E$ whose degree over the prime field is polynomial in $n$. One deterministic construction repeatedly adjoins a root of $X^p-X-c$, where $p$ is the fixed characteristic and $c$ has nonzero absolute trace in the current field. Such a $c$ occurs in a prime-field basis because the trace polynomial is nonzero and has degree less than the field size. The field-size Frobenius translates a root by that nonzero trace, so the root has degree $p$. Stop once the field is large enough. This tower has polynomial representation and arithmetic cost by standard polynomial reduction at each degree-$p$ step, with $O(\log n)$ steps. Grid elements can be generated by index. Interpolation of one coefficient at a time uses ordinary Lagrange sums, with the products of linear factors computed by balanced recursion on the factors and a sum over the split of the desired degree. Each evaluation and index can be discarded after use.

**Matrix powers and determinants.** For a square matrix of side $b\le A^{O_q(1)}$ with entries available on request, compute an entry of a power with exponent at most $A^{O_q(1)}$ by halving the exponent and summing over the intermediate index. Depth is $O_q(\log A)$ and the time overhead is $A^{O_q(\log A)}$. For a determinant let $C_i$ be the trailing principal submatrices, written
$$
                  C_i=\begin{pmatrix}a_i&r_i\\ c_i&C_{i+1}\end{pmatrix}.
$$
The Schur complement in formal power series gives
$$
   \det(I-u C_1)=
     \prod_{i=1}^b
       \left(1-u a_i-u^2\sum_{j=0}^{b}u^j r_i C_{i+1}^j c_i\right)
                         \pmod{u^{b+1}} .
$$
The final empty block contributes no last sum. Extract the coefficient of $u^b$ by the same balanced product recursion, with the appropriate sign. These recursions use polynomial space and overhead $A^{O_q(\log A)}$ relative to the entry routine. They apply over every field used here.

**Reduction matrices.** Evaluate at fixed values of $t^{-1},z,Y$. Index all monomials of total degree at most $h$. A $J$-square matrix sends a reducible monomial to its one-step replacement at the first applicable index and fixes irreducible monomials. Its entries need at most individual coefficients of the original $F_i$. Access those by grid interpolation of a bordered determinant, enumerating the grid by a vector of $l$ indices. Monomials can likewise be indexed by enumerating exponent vectors and keeping those of total degree at most $h$, at cost $(h+1)^l\le n^{O_q(L)}$. For this last enumeration one may instead use the binomial counts of completions to unrank an index in polynomial time. Raising the one-step matrix to the power $h$ gives the required full reductions. Thus entries of the multiplication matrices and then evaluations of $C$ have the asserted polynomial-space procedures.

Use interpolation and scanning to locate the highest nonzero power defining $H$ and evaluate any required coefficient. For a prefix substitute directly at evaluation points and interpolate in the two variables to locate the first nonzero power of $z$ and read coefficients of $P$. Each node is obtained from its prefix and $H$ afresh, so depth $l$ does not entail nesting $l$ interpolation routines.

## 5. Univariate roots without storing the polynomial

Here $P$ has degree $b\le N$ and coefficients available by the preceding procedure. Skip nonzero constants. Normalize to monic. Let $s=[E: \mathbb F_p]$, let $\beta_1,\ldots,\beta_s$ be a prime-field basis, and work in $R=E[W]/P$. Find the $E$-roots by a prefix search on their coordinates
$$
                      \operatorname{Tr}_{E/\mathbb F_p}(\beta_i W).
$$
These separate points by nondegeneracy of the trace pairing, since a nonzero multiplier is bijective and the trace is nonzero.

For a proposed prefix $c_1,\ldots,c_j\in\mathbb F_p$, form in $R$ the elements
$$
     W^{p^s}-W,\qquad
           \sum_{a=0}^{s-1}(\beta_i W)^{p^a}-c_i,\quad 1\le i\le j .
$$
There is a root with the prescribed prefix exactly when these elements generate a proper ideal in $R$. Indeed their common irreducible divisor with $P$ must divide the split polynomial $W^{p^s}-W$. The ideal is the column span over $E$ of their multiplication matrices placed side by side. Thus one needs a test for less than full row rank, even for a nonsquarefree $P$.

The entries of those matrices are accessible using a constant number of power routines. The companion matrix of $P$ represents multiplication by $W$. The prime-field linear matrix of Frobenius in $R$ has columns obtained by reducing $\beta_i^p W^{pa}$ for $0\le a<b$ using companion powers. Its powers through $s$ give all the required residues. Multiplication by each residue is a linear combination of companion powers with those residue coefficients.

To test a $b$-row matrix $G$ for full row rank, evaluate
$$
           \det\left(G\,\operatorname{diag}(u,u^2,\ldots,u^{c})
                                      G^{\mathsf T}\right)
$$
where $c$ is its column count. The determinant is identically zero in the deficient case. Otherwise the greedy basis in column order has uniquely smallest index sum among bases, since its $i$th index is no later than the $i$th index of any basis. Cauchy–Binet gives that term the square of its nonzero minor as coefficient. Test at more than $bc$ distinct extension-field points. This completes the rank test.

There are at most $b$ roots. At each depth keep only prefixes known to extend, so the number of tests is at most $p s(b+1)$. Traverse depth first and recover each root from its full trace coordinates by prime-field linear algebra. This gives polynomial cost in $A$ when the matrices are stored. For polynomial space it uses a fixed number of nested determinant, powering and interpolation procedures, independently of the prefix depths. Each such procedure multiplies the cost by at most $A^{O_q(\log A)}$ with polynomial stack space. The resulting total time remains
$$
                  A^{O_q(\log A)}
                       = n^{O_q(L^2\log n)} .
$$

## 6. Listing and exceptional sources

For each candidate image use the ground completion in §1. Verify the original equalities and any additional supplied intertwining conditions. To avoid duplicates regenerate all earlier candidates if necessary and use the first occurrence of each image. This squares a time bound at most, preserving both displayed orders. A transporter has just one image for the specified vector. All traversals, with their prefixes and current positions, fit the stated space bounds.

On source decline use the unrestricted deterministic completion and filter the solutions, as in [the exceptional-cost argument, §3](../TensorFieldActions/Factor.md). Its $q^{n+o(n)}$ scan is charged to an invariant exceptional event of probability at most $q^{-4n}$. The last simultaneous endomorphism stage already has negligible unconditional mean cost. Hence the same mean bounds hold for total exact listing with the stated maximum. $\square$
