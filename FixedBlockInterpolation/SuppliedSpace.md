# Deterministic recovery inside a supplied row space

Let $U\subseteq F^n$ be supplied by a basis of dimension $r$ over any field. For each of $a$ symmetric observations a compatible ideal is a symmetric matrix with rows in $U$. Off at most $p$ arbitrary sites per slice its off-diagonal errors have degeneracy at most $d$, meaning every nonempty induced error graph has a vertex of degree at most $d$. Diagonal entries are unrestricted.

**Theorem.** On compatible inputs one can deterministically recover all ideals simultaneously outside one common set of at most $(4p+4d+2)r$ sites. The output has joint row rank at most $r$. The operation bound is $f(r,p,d)(a+n+1)^{O(1)}$ for field arithmetic, equality tests and elementary discrete operations, independently of field size. No joint sparsity or common corruption sites are required. The exceptional set certifies agreement on the remaining principal squares and need not contain every declared corruption.

This order is sharp for the supplied-space problem. Take $r$ disjoint groups each of order $p+d+1$ and use their indicator vectors as the basis. Against zero observations compare zero ideals with one all-ones square per slice on its own group, zero elsewhere. Deleting $p$ of its sites leaves a clique of degeneracy $d$. By the diagonals the two common exceptional sets for any simultaneous answer must together cover all groups.

## Reduction to an exact problem

Put $k=p+d$ and $t=2k+1$. Each full error graph has degeneracy at most $k$. In an induced set with a good site choose a low-degree vertex among the good sites, then add at most $p$ neighbors. A set consisting only of corrupted sites already satisfies the bound.

While the restricted space has a nonzero vector supported on at most $2t$ active sites, delete its support. This costs at most $2tr$ sites since each projection drops dimension. To find a vector, normalize one coefficient in a current basis to one, trying each choice. Impose vanishing at every active site. If inconsistent, a subsystem of at most $r+1$ equations is inconsistent by linear elimination. Branch on dropping one site from this subsystem up to depth $2t$, stopping at consistency. This is complete since any feasible support must hit the subsystem.

On the survivors every nonzero vector in the projected space has support greater than $2t$. Write $X$ for a matrix with its basis as columns. All symmetric ideals there have the form $X B X^T$ with $B$ symmetric. Indeed if $P X=I$ then $X P H=H$ for an ideal $H$, so $B=PHP^T$ works. We next find a product with $k$-degenerate error graph independently for each observation.

## Exact fitting in a space of large minimum support

Maintain an affine family of symmetric coefficient matrices, initially all of them. Let $W$ consist of the sites whose product row varies in this family, computed by elimination. Outside $W$ every row and hence every column is fixed. If $W$ is empty, check the fixed product by greedy degeneracy peeling and accept only if it passes.

For each $i\in W$ test if a row prediction fits the observation on $W$ within $t$ entries. Use the inconsistent subsystem branching just described, now in the affine parameters with budget $t$. Two feasible predictions would differ by a vector supported on $W$ of weight at most $2t$, hence they coincide. Retain the unique row coefficient $y_i=X_iB$ for any fitting row, where $X_i$ denotes the corresponding row of $X$. Uniqueness follows since $X$ has full column rank.

Suppose a target $B_*$ with $k$-degenerate errors remains in the family. At least a fraction $1/(2k+1)$ of $W$ have induced error degree at most $2k$, since the degree sum is at most $2k|W|$ by peeling and larger degrees cost at least $2k+1$ each. These sites fit even counting the diagonal and their pairs $(X_i,y_i)$ lie on the linear graph $y=xB_*$. Thus at least a fraction $1/(2k+1)$ of the retained pairs lie on that subspace. If none were retained the branch fails.

Use the sampling lemma below and branch on one sampled pair, imposing $X_i B=y_i$. Some branch preserves the target, and every branch reduces affine dimension strictly since $i\in W$. Depth is at most $r(r+1)/2$. Thus this procedure also decides exact existence with degeneracy bound $k$ on the restricted domain.

## Sampling lemma

For an integer $K=2k+1$, from $M\ge1$ vectors in dimension $b$, repetitions allowed, one can deterministically select $O_{b,K}(\log^6(M+2))$ occurrences, allowing repeats, that meet every subspace containing at least a fraction $1/K$ of the input. The time is $g(b,K)(M+1)^{O(1)}$.

Use a balanced binary tree on occurrences of height at most $h=\lceil\log_2(M+2)\rceil$. Put $\eta=1/(4Kh)$ and $s=(100(b+1)Kh)^6$. A leaf stores $s$ copies. At each parent mix the two child distributions proportionally to their original leaf counts and round to $s$ equally weighted draws with additive error at most $\eta$ on each subspace. There are at most $(2s+1)^{b+1}$ subspace traces on the child lists since each is defined by the span of at most $b$ listed vectors. Enumerate those spans by elimination. The expected number of bad traces in independent draws is at most

$$
2(2s+1)^{b+1}\exp(-2s\eta^2)<1
$$

by the Bernoulli tail bound and $\log(2s+1)\le3s^{1/3}$. Fix draws successively without increasing that conditional expectation. Each remaining count is binomial with rational parameter so exact rational arithmetic suffices. Weighted averaging gives root error at most $h\eta=1/(4K)$. This proves hitting. The enumeration and conditional probability calculations cost $s^{O(b+1)}$ times a fixed polynomial per node, including rational bit costs. Powers of logarithms with parameter-dependent exponent, even after raising the sample size to the search depth, are absorbed by a parameter factor times $M+2$ using the maximum of $x^j e^{-x}$.

## Common agreement

Extend the fitted products by zeros on the initially deleted sites. On the restricted domain the difference from any compatible family has all rows in the projected space. Each difference graph is contained in the union of two $k$-degenerate graphs, hence has degeneracy at most $4k$ by counting edges on each induced set. In a nonzero difference slice restrict attention to its nonzero rows. The omitted columns are zero by symmetry. A low-degree vertex gives a nonzero row supported on at most $4k+1\le 2t$ sites including its diagonal. This contradicts the minimum support. Thus the products agree exactly on the entire restricted domain, simultaneously for every explanation.
