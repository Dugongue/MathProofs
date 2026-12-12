# Exact tensor comparison uniformly in the field size

## 1. The field dependence

**Theorem.** Put $k=\mathbb F_q$ in standard finite-field coordinates. On trilinear forms of side $n$, the [exact listing theorem](../ExactAverageTensorSearch/ExactAverage.md) holds uniformly in $q$. More precisely, writing $\mathcal I(A,B)$ for the list of triples of invertible matrices taking $A$ to $B$, there is a deterministic algorithm returning this list on every input pair, with bit cost satisfying
$$
         \mathbb E_A\max_{A'\simeq A, B} T(A',B)
                   \le q^{n/2+O(\sqrt n)}\operatorname{poly}(n,\log q)
$$
for uniform $A$, with absolute constants. This allows $q$ to grow arbitrarily with $n$.

The key change is to find singular directions with an arbitrarily small exponential failure probability using blocks of **absolute constant dimension**, even when a fixed slice is singular with probability tending to zero. The argument only needs bounded moments of the number of singular directions in a block.

## 2. A uniform block estimate

Fix an integer $D\ge1$. Write $M(x)$ for the matrix slice of the cube in the first mode at label $x$. Partition the coordinate basis into disjoint blocks of size $b$ and discard a remainder. We show that except with probability $q^{-2Dn}$ at least $4D$ blocks have a singular nonzero direction. Here $b$ and the minimum $n$ depend only on $D$.

Take $h=32D$ and choose a sufficiently large constant $b$ depending on $D$. In one block take representatives $u_i$ for the $L=(q^b-1)/(q-1)$ projective points. Expose all but the last row of the $b$ basis matrices. If any of the resulting rectangular slices has deficient row rank, the block already supplies a singular direction. Otherwise each rectangular slice at $u_i$ has a kernel line $[v_i]$.

The event of full row ranks but some dependence among at most $h$ kernel lines has probability at most $q^{-n+O_{b,h}(1)}$. Indeed take a minimal dependent sublist of length $j\le h$. The $u_i\otimes v_i$ on that sublist are independent. In a relation write the last $v$ in the independent preceding vectors. A nonzero coefficient at the last tensor would force the last $u$ proportional to a preceding one. Hence for specified representatives the kernel constraints on the exposed rows have probability $q^{-(n-1)j}$. There are at most $q^{n(j-1)}q^{j-1}$ choices for the lines, and at most $L^j$ choices of indices. This proves the estimate.

On the remaining full-rank exposures the last-row evaluations on the $v_i$ are uniform and $h$-wise independent, since the coefficient tensors of any at most $h$ evaluations are independent. Let $Z$ count the zero evaluations, with mean $\mu=L/q\ge q^{b-2}$. We have
$$
                    \mathbb E(Z-\mu)^h\le C_h\mu^{h/2}.
$$
Indeed expand the centered sum. Singleton indices vanish. A term with $a\le h/2$ distinct indices has absolute expectation at most $(2/q)^a$ by independence on those indices and the absolute moments of a centered Bernoulli variable. There are at most $h^h L^a$ such terms. Thus the conditional probability of no singular direction is at most $C_h q^{-(b-2)h/2}$. Choose $b$ large enough that this is at most $\tfrac12 q^{-4Db}$ for all $q\ge2$. For sufficiently large $n$ the cost of the exceptional exposures obeys the same bound.

The blocks are independent, so fewer than $4D$ successful blocks have probability at most
$$
       \sum_{j<4D}\binom{\lfloor n/b\rfloor}{j}
                      q^{-4Db(\lfloor n/b\rfloor-j)}
                \le q^{-2Dn}
$$
for all sufficiently large $n$ uniformly in $q$.

## 3. Checking the remaining estimates

We detail the use of [the exact algorithm](../ExactAverageTensorSearch/ExactAverage.md). All bounds here use absolute constants once $D=32$.

1. The first-stage record takes $q^{O(\sqrt n)}\operatorname{poly}(n,\log q)$ per line on all inputs. For the singular-slice argument use the twelve-vertex shortcut of §2 of that paper and the [two-matrix pencil bound](../ExactAverageTensorSearch/Rectangular.md). The path has bounded length. A field of size greater than $n$ can be made by testing monic polynomials of degree $1+\lceil\log_q(n+1)\rceil$ in $q^{O(1)}\operatorname{poly}(n,\log q)$ time. The fixed-line failure bound is $q^{-n+O(\sqrt n)}$ with absolute constants. The [invertible estimate](../TensorSearchAndDeterminants/AverageRecovery.md) uses Gaussian-product bounds uniform down to $q=2$.
2. The second stage uses §2 above. Choosing roots from the $4D$ blocks costs at most $(nq^b)^{4D}$ possibilities in the probability bound. This is $q^{O_D(1+\log_q n)}$. The edge counting in §4 of the exact algorithm uses only powers of $q$ for the choices of independent and dependent vertices. For a bounded number of bounded-length paths, the total number of marked vertices is bounded in terms of $D$. The rank loss when restricting to unmarked coordinates is $O_D(1)$. The additional forced entries in the two-matrix tests also number $O_D(1)$. Thus the fixed-path costs there give $q^{-2Dn+O_D(1+\log_q n)}$ before the final relaxation to $q^{-Dn}$. The raised cap is $\lceil\sqrt{(2D+3)n}\rceil$. None of the estimates uses a lower bound independent of $q$ for the probability of a single singular matrix.
3. In the adversarial-presentation version one may scan **all** source directions for a single such singular record and then all target directions. The absence of any source success is invariant. Its probability is at most $q^{-32n}$ by the preceding block argument on the originally sampled tensor. This scan costs $q^{n+O(\sqrt n)}\operatorname{poly}(n,\log q)$. For decision or obtaining a single witness the scan needs only polynomial working space. In particular the bounded-length paths can be traversed depth first with iterators for each kernel and scalar choice.
4. The endomorphism-space second moment in §5 of the exact algorithm is $O(q^4)$, since the nonscalar sum there is at most $\sum_{a\ge1} (a+1)^4 q^{4-4na}$. With the Cauchy–Schwarz factor $q^{-16n}$ the resulting unconditional expected cost of reaching and executing the last stage for injective pencils is at most $q^{-4n+O(1)}\operatorname{poly}(n,\log q)$. For kernel dimension $l>0$ the bound is a sum over $1\le l\le n$ with individual exponents at most
$$
           12n+nl+(l(n-l)-n^2 l)/2+O(1).
$$
This is smaller for sufficiently large $n$. Selecting the minimum endomorphism dimension over all independent twelve-tuples gives the same estimates under arbitrary presentations. Finding one witness or testing whether there is one outside a specified scalar orbit needs only polynomial working space, by sequential enumeration. The argument uses only absence of a second-stage success as a prerequisite to invoking the last stage.

Finally the expected number of empty first-stage point lists over the entire space is at most $q^{O(\sqrt n)}$. Use the disjoint graphs of §6 of the exact algorithm. Their construction and the number of points tested per graph cost at most $q^{n/2+O(1)}$ times a polynomial before the work per point. The probability of needing the second stage is at most $q^{-n/2+O(\sqrt n)}$. The expected stabilizer size is $O(q^3)$ by the eigenvalue-defect sum in §2 there, so the cost of listing all matches in the successful comparison also fits the theorem. All small dimensions below absolute cutoffs can use exhaustive search, at cost $q^{O(1)}$ times a polynomial on that bounded range. This proves the theorem. $\square$
