# Local decision reductions from binary tensor isomorphism

Consider ordinary three-tensor isomorphism over the two-element field, with independent invertible changes of basis on the three modes of dimension $n$. Write $G=\mathrm{GL}_n(2)^3$. The two inputs are arbitrary binary arrays $X,Y$. There are no weights, markings or witness requirements on the decision problem.

A proposed reduction produces two simple graphs on $m$ vertices. Each output bit may inspect up to $k\ge1$ entries of the two arrays jointly, with adaptive choices and unlimited computation. Different bits can have completely different decision trees. No compatibility with a group action is assumed. Require soundness on all pairs, meaning that isomorphic output graphs imply isomorphic tensors.

For every $g\in G$ allow an arbitrary list of at most $L$ permutations of the output vertices. The list can depend on $g$, and the choice of a member can depend on the entire input pair. Uniform independent $X,g$ give an ordinary yes pair $(X,gX)$. The probability that some listed permutation is an isomorphism on this pair is at most

$$
2^{-\Omega(n)}+L\exp\left(-\Omega\left(\frac{n^{4/3}}{2^k k\log n}\right)\right)
$$

for $2k\le c n^{4/3}/\log n$ with sufficiently small absolute $c>0$.

In particular a reduction with polynomially many possible witness permutations per basis change fails on almost every random yes pair under this list requirement when $k\le(4/3-\epsilon)\log_2 n$, for any fixed $\epsilon>0$. The graph size here is unrestricted. Taking the entire symmetric group as the list removes the witness requirement. Then any correct local pair reduction satisfies

$$
m\log(2m)=\Omega\left(\frac{n^{4/3}}{2^k k\log n}\right)
$$

in the indicated range. This size bound alone may be weaker than counting input probes. The first result controls the number of possible witnesses even when the graphs are very large.

## Sparse linear tests on a random yes pair

Put $t=\lfloor c_0n^{4/3}/\log_2 n\rfloor$ for a small absolute constant $c_0$. Except with probability $2^{-\Omega(n)}$ over $g$, the distribution $(X,gX)$ for uniform $X$ is exactly uniform on every set of at most $t$ entries. Indeed a failure is equivalent by linear algebra to a nonzero tensor $A$ with both $A$ and $B=g^\top A$ of Hamming weight at most $t$ and combined weight at most $t$. We exclude even the separate bounds. The three transposes are independent uniform invertible matrices $h_i$.

Set $s=\lceil n^{1/3}\rceil$. First suppose that the span of the fibers of $A$ parallel to some axis has dimension at least $s$. For fixed $A,B$ and fixed transformations in the other two modes, the equation determines $h_i$ on at least $s$ independent vectors, since the other transformations preserve this span. Its probability is at most $(2^n-2^{s-1})^{-s}$. There are at most $(1+n^3)^{2t}$ pairs of arrays of the allowed weights, by listing the positions and padding. A union bound handles this case for small $c_0$.

With probability $1-2^{-\Omega(n)}$ none of the $h_i$ sends any nonzero vector of weight at most $n/100$ to one of weight at most $n/100$. For instance the number of such vectors is at most $(1+1/100)^n100^{n/100}<2^{n/4}$ by the binomial theorem, and a fixed nonzero vector has uniform nonzero image.

Suppose now that every mode rank is less than $s$. Set $u=n/(100s)$. In the $i$th mode space let $U_i$ be the span of all vectors of weight at most $u$ in the axis-$i$ fiber span of $A$. Define $W_i$ by taking the analogous span for $B$ and pulling it back by $h_i^{-1}$. Every vector of $U_i$ is supported on at most $su$ coordinates by taking a basis from these light vectors. The corresponding assertion holds for $h_iW_i$, since the mode ranks are unchanged. Thus $U_i\cap W_i=0$.

The tensor $A$ dies upon quotienting any two modes $i,j$ by $U_i,U_j$. Indeed contract mode $i$ against any linear functional killing $U_i$. The resulting matrix has fewer than $u$ nonzero entries, since only fibers of weight greater than $u$ contribute and $t<u^2$ for large $n$. Every axis-$j$ fiber of this matrix belongs to the full mode-$j$ span and has weight less than $u$, so lies in $U_j$. This proves the double quotient assertion. Applying it to $B$ gives the same assertion for $A$ and $W_i,W_j$.

Choose bases containing bases of both disjoint subspaces in each mode. Every nonzero coefficient of $A$ would have to use at least two $U$ positions and at least two $W$ positions among three. This is impossible.

## Exposing a proposed graph isomorphism

Fix a good $g$ and one permutation. Being an output isomorphism is the conjunction of equalities between corresponding bits. Work first on the entire cube of pairs. Under a partial assignment fixing at most $t$ bits this conjunction cannot hold identically. Otherwise fix any compatible $X$. At least $2^{n^3-t}$ compatible $Y$ would lie in its orbit, which has size at most $2^{3n^2}$.

Pick a nonidentical equality after the current restriction. Its failure indicator is a nonzero binary multilinear polynomial of degree at most $k$. Each bit is a sum of indicators of accepting paths of length at most $k$, and failure is the sum modulo two of the bits. Such a polynomial is one on at least a $2^{-k}$ fraction of the remaining cube. Fix all variables outside a highest-degree monomial arbitrarily. The top coefficient survives and at least one assignment to the remaining variables works.

Expose both bit computations, using at most $2k$ more queries. As long as the overall number of queries is at most $t$, every adaptive transcript has exactly its product-distribution probability, since each leaf specifies a cylinder. Thus the conditional chance of failure remains at least $2^{-k}$ at each new trial under the actual yes distribution. Make $\lfloor t/(2k)\rfloor$ trials unless failure occurs first. The probability of a valid permutation is at most $(1-2^{-k})^{\lfloor t/(2k)\rfloor}$. Taking a union bound over the list proves the result.
