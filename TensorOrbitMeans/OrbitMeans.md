# Mean tensor isomorphism under uniform sampling of orbits

*Research note. Informal proofs.*

A uniform tensor and a uniform isomorphism class induce different laws. For example, among binary tensors of format $2\times2\times2$ the zero tensor has mass $1/256$ under the first law and $1/8$ under the second. A small distance between the laws alone cannot transfer an exponential running time.

We prove that any exact deterministic listing algorithm for ordinary three-tensors can be modified to preserve its mean bound under uniform sampling of classes, even with the worst presentation and target chosen inside the mean. The change costs at most a constant factor in the bit model with fixed simulation conventions, plus an exponentially small additive term. More generally the result holds for weighting by powers of the stabilizer up to $n/3-300$. The zero tensor obstructs such a general statement above $n/3+O(1)$. We also compute the first correction to the orbit count.

## 1. Sampling and statements

Let $V=\mathbb F_q^n$, $X=V^{\otimes 3}$ and $G=\mathrm{GL}(V)^3$, acting in three labeled factors. Replacing any factor by its dual gives the same problem by inverse transpose. Write $K$ for the scalar triples with product one, and put

$$
 S(x)=|G_x|/(q-1)^2,\qquad
 \mathbb E_b H=\frac{\mathbb E[S^b H]}{\mathbb E S^b}.
$$

Unsubscripted expectations use independent uniform entries. Write $1_E$ for an event indicator. On invariant functions $\mathbb E_1$ is uniform over orbits by orbit-stabilizer. At integer $b$ the law counts tensors decorated with $b$ independently chosen stabilizer elements modulo $K$, sampling uniformly from the set of all decorated objects.

**Theorem 1.** Uniformly for real $0\le b\le n/3-300$ and sufficiently large $n$,

$$
 1\le \mathbb E S^b\le 1+q^{-\Omega(n^2)}.
$$

For $b\ge n/3+1$ the moment is at least $q^{3n^2-O(n)}$. More precisely, with $R=(q^n-1)(q^n-q^{n-1}-1)/(q-1)$,

$$
 |X/G|=\frac{q^{n^3}(q-1)^2}{|G|}
 \left(1+3R q^{-n^2}+O(q^{-2n^2+O(n)})\right).
$$

**Theorem 2.** For an exact deterministic algorithm $A$ listing all transporters from $x$ to $y$ without repetition, define

$$
 H_A(x)=\max_{x'\in Gx,\ y\in X} T_A(x',y).
$$

There is an exact deterministic algorithm $B$ with the same output specification and at most a polynomial additive workspace overhead, for which

$$
 \mathbb E_b H_B\le C\mathbb E H_A+q^{-\Omega(n^2)}
 \qquad(0\le b\le n/3-300).
$$

Time includes writing each answer. We use ordinary finite-field coordinates with polynomial bit cost in $n,\log q$ and write-only output. The constant 300 is convenient and unoptimized. The same construction permits restricting the maximum to isomorphic targets. At $b=n/3+1$ the zero tensor alone contributes at least $q^{3n^2-O(n)}$ to the normalizing sum in expectation units. In fact the mean list length there is at least $(q-1)^2(\mathbb E S^b)^{1/b}$ by monotonicity of power means. This rules out a half-exponent listing bound at that tilt.

## 2. Two bounds for a fixed space

For $g=(g_1,g_2,g_3)$ put $r_i=n-\max_\lambda\dim\ker(g_i-\lambda I)$ over the algebraic closure, $t=\sum_i r_i$, and $D=\sum_i(n^2-c_i)$, where $c_i$ is the dimension of the matrix centralizer. Let $L(g)$ denote the codimension of the fixed space on $X$. All dimensions are unchanged by scalar extension.

**Global bound.** We have $D\ge nt$ and $L(g)\ge nD/3$. Indeed let $u_i(\lambda,j)$ count Jordan blocks at $\lambda$ of size at least $j$. Then $c_i=\sum u_i(\lambda,j)^2\le (n-r_i)n$. This follows because two blocks of sizes $a,b$ with equal eigenvalue admit $\min(a,b)$ dimensions of intertwiners, by taking the image of a cyclic generator in the kernel of the appropriate power. Unequal eigenvalues give zero.

Triangularize the third factor. For each diagonal entry $\mu$ the kernel dimension of $\mu g_1\otimes g_2-I$ is at most $\sqrt{c_1 c_2}$. In matrix coordinates this is the intertwining equation between $g_1$ and $\mu^{-1}g_2^{-\mathsf T}$, so apply Cauchy–Schwarz to the two block counts after relabeling eigenvalues. Inverse transpose preserves block sizes since inversion preserves the ranks of the corresponding shifted powers. Solving the triangular system successively gives nullity at most $n(c_1+c_2)/2$. Average the three pair bounds.

There are at most $q^{d+9n}$ triples with $D\le d$. For one factor the rational canonical form has at most $2^n$ degree lists and at most $q^n$ monic polynomial lists per degree list. A centralizer of dimension $c$ has at least $q^{c-n}$ units. Indeed restrict determinant to its coordinates and reduce modulo $z^q-z$ in each variable. The polynomial still takes value one at the identity and has degree at most $n$. A nonzero reduced polynomial of total degree $h$ in $c$ variables is nonzero on at least $q^{c-h}$ points. Induct on the variables using the leading coefficient when the degree in the last variable is $j$, with at least $q-j\ge q^{1-j}$ choices on each good fiber. Thus each conjugacy class has size at most $q^{n^2-c+n}$, proving the count.

**Local bound.** For $0<t<n/32$ we have $L(g)\ge t(n-t)^2$. Each largest eigenspace $E_i$ has rational eigenvalue $\lambda_i$ by uniqueness and Frobenius. If the product differs from one, the tensor product of these spaces alone gives the bound. Otherwise put $U_i=\mathrm{im}(g_i-\lambda_i I)$ and count dimensions as follows.

The image of $g-I$ contains the three spaces with $U_i$ in position $i$ and $E_j$ in both other positions. Choose a basis in each factor adapted simultaneously to $U_i,E_i$ by extending a basis of their intersection. The three spaces are coordinate spaces. Their sum has dimension at least

$$
 \sum_i r_i\prod_{j\ne i}(n-r_j)-n\sum_{i<j}r_i r_j
 \ \ge\ tn^2-nt^2\ \ge\ t(n-t)^2.
$$

Here $3\sum_{i<j}r_i r_j\le t^2$. The number of triples with defect sum at most $t<n/32$ is bounded by $(t+1)^3q^{3+2nt}$ by factoring each scalar difference through a space of dimension $r_i$.

## 3. Weighted exceptional sets

Call a tensor large if some stabilizing triple has $D\ge n^2/32$. On the stratum with maximum $D=d$ we have $S\le q^{d+9n}$ and probability at most $q^{d+9n-nd/3}$ by a union bound. Thus for the stated range of $b$,

$$
 \mathbb E[S^b\,1_{\rm large}]
 \le \sum_{n^2/32\le d\le 3n^2} q^{(b+1)(d+9n)-nd/3}
 \le q^{-5n^2}
$$

for sufficiently large $n$. The exponent is at most $-299d+3n^2$.

On the remaining tensors with $S>1$, the maximum defect sum is an integer $1\le t<n/32$. Indeed the zero tensor is large (use a single full Jordan block), and scalar stabilizers of a nonzero tensor belong to $K$. Put $N_t=(t+1)^3q^{3+2nt}$. The local bound gives

$$
 \mathbb E[S^{8b/7}\,1_{\rm small,\ S>1}]
 \le\sum_{1\le t<n/32} N_t^{1+8b/7} q^{-t(n-t)^2}
 \le q^{-\Omega(n^2)} .
$$

The coefficient of $tn^2$ is at most $16/21-(31/32)^2+o(1)$. This proves the upper moment bound. For the lower bound use $S(0)=|G|/(q-1)^2\ge q^{3n^2-3n-2}$, using the ordered basis count, and probability $q^{-n^3}$.

For the orbit formula sum $q^{-L(g)}$ over $G$ and divide by $|K|$ to obtain $\mathbb E S$. Terms with $D\ge n^2/32$ contribute $q^{-\Omega(n^3)}$ by the global bound. For $2\le t<n/32$ the local sum is at most $q^{-2n^2+O(n)}$ by isolating $t=2$ and using $(n-t)^2\ge(31n/32)^2$ thereafter. At $t=1$ only product-one dominant eigenvalues matter to this precision. Modulo $K$ these triples have one nonidentity factor $I+uv^{\mathsf T}$ with $u,v\ne0$ and $v^{\mathsf T}u\ne-1$. There are $R$ such matrices after dividing by the $q-1$ reciprocal rescalings. Each costs exactly $n^2$ equations. The scalar triples outside $K$ fix only zero. Orbit-stabilizer now gives the formula.

## 4. An exact auxiliary algorithm with an eighth moment bound

Write a tensor as a linear pencil $M:k^n\to M_n(k)$ over $k=\mathbb F_q$. For target $N$ the equations are $PM(x)=N(fx)Q$ with all maps invertible. Put $r=80$ and assume $n\ge r$. For an ordered independent tuple of labels $u$ let

$$
 E_u=\{(P,Q):PM(u_i)=M(u_i)Q,\ 1\le i\le r\}.
$$

Allow singular pairs. For the first $r$ coordinate vectors write $Z=|E_u|$. Then $\mathbb E Z^{16}\le q^{O(1)}$. Expand into 16 pairs and take the largest defect $a$ among the 32 matrices, allowing eigenvalue zero. The map $M\mapsto PM-MQ$ for an attaining pair has rank at least $na$ by triangularizing $Q$ and solving column by column, or transposing to interchange sides. The slices are independent. Counting each matrix of defect at most $a$ by $(a+1)q^{1+2na}$ as above (trivial for $a\ge n/2$) gives the bound

$$
 \sum_{a=0}^n(a+1)^{32}q^{32+(64-r)na}.
$$

Let $\ell=\dim\ker M$. A union bound over independent tuples of $j$ kernel vectors gives $\Pr(\ell\ge j)\le q^{nj-n^2j}$, hence $\mathbb E q^{16n\ell}=O(1)$.

Choose a tuple minimizing $|E_u|$ by enumeration and linear algebra, breaking ties in a fixed order. Its minimum is invariant under all presentations by relabeling and conjugation and is bounded by $Z$ in the initially sampled coordinates. Reject unequal kernel dimensions. Enumerate all possible ordered independent images $v$ of the tuple and solve $PM(u_i)=N(v_i)Q$. Skip spaces of dimension different from $\dim E_u$. An invertible solution would identify the spaces by left multiplication in both components. For each invertible pair in a retained space solve for $f$ linearly, requiring $fu_i=v_i$. There are at most $q^{n\ell}$ possibilities since differences map into $\ker N$. Keep the invertible ones. Each answer determines its image tuple uniquely.

The maximum time $H_C$ of this algorithm over all presentations and targets satisfies

$$
 H_C\le \operatorname{poly}(n,\log q)\ q^{rn} Z q^{n\ell},
 \qquad \mathbb E H_C^8\le q^{O(n)}
$$

by Cauchy–Schwarz. Its workspace is polynomial by streaming the loops. Pointwise it costs at most $q^{3n^2+O(n)}$ since $Z\le q^{2n^2}$. Bounded dimensions can use direct enumeration.

Run $A$ and this algorithm in parallel by alternating steps with outputs suppressed. Replay the first to finish to print its answers. This gives $H_B\le C_0\min(H_A,H_C)$ with a fixed constant in a multitape model with separate tapes, including the cost of resetting the simulation. The auxiliary algorithm and simulation control use polynomial extra space (a clock can be bounded by the auxiliary time bound). On $S=1$ charge $C_0 H_A$. On large tensors charge the pointwise auxiliary bound against §3. On the other exceptional tensors apply Hölder with exponents $8$ and $8/7$ to $H_C$ and the restricted weight in §3. Both exceptional charges are $q^{-\Omega(n^2)}$. Divide by $\mathbb E S^b\ge1$. This proves Theorem 2.

## 5. What transfers to search

**Conditional application.** If a deterministic complete listing algorithm has uniform-entry mean $q^{n/2+O_q(\sqrt n)}$ with the maximum in Theorem 2, the same bound holds for a uniformly sampled isomorphism class with adversarial representatives and arbitrary target. The proof also preserves a bound $q^{n-s}\operatorname{poly}_q(n)$ for isomorphic targets and workspace $q^s\operatorname{poly}_q(n)$ whenever supplied by the starting algorithm. Theorem 2 does not require an efficient sampler for classes.

For uniform classes of $n$-dimensional matrix spaces under left-right equivalence, condition on injectivity of the pencil. Each such class corresponds to exactly one tensor orbit since all ordered bases differ by a label transformation. The excluded mass under the tilted law is at most $q^{n-n^2}+q^{-\Omega(n^2)}$ by the kernel bound on $S=1$ and §3 elsewhere. Conditioning therefore preserves the estimate. Each ambient equivalence determines its label map uniquely, so suppressing that map introduces no duplicates.

Here is a sufficient accounting criterion for the initial mean, useful for distinguishing it from a success probability. Suppose a deterministic procedure has equivariant point records and a projective point is empty if its record list is empty. Assume the following bounds under uniform entries for fixed $q$.

* The expected total number $F$ of empty points is $q^{O_q(\sqrt n)}$.
* A source scan of a $d=\lfloor n/2\rfloor$ dimensional subspace costs at most $Q=q^{n/2+O_q(\sqrt n)}$. A covered subspace suffices for an exact join against a target subspace of dimension $n+1-d$ at cost at most $Q(1+|G_x|)$. Indeed each label isomorphism gives a nonzero intersection, though the record correctness and cost require separate proofs.
* An exact second test costing at most $q^{n+O_q(\sqrt n)}$ can decline only on an invariant event of probability at most $q^{-32n}$.

Use the graphs of multiplication by every element of $\mathbb F_{q^{n-d}}$ on a fixed $d$-dimensional subspace of that field. Distinct graphs meet only at zero. Construct the field by enumerating monic polynomials and testing irreducibility within $Q$ time. In every presentation at most $1+F$ graphs are scanned before success or exhaustion. Exhaustion requires $F\ge q^{n-d}$, so Markov pays for the second test. Theorem 1 pays for the stabilizer term. For completion use §4 with $r=12$ and the second moment of $Z$ (four matrices give coefficient $8-12$ in place of $64-80$). On injective pencils the mean charge apart from polynomial factors is at most $q^{12n}(\mathbb E Z^2)^{1/2}q^{-16n}$. On noninjective pencils use Cauchy–Schwarz with $\mathbb E[1_{\ell>0}q^{2n\ell}]\le\sum_{j\ge1}q^{(3n-n^2)j}$. All bounds dominate the maximum before averaging. This verifies the accounting under the stated hypotheses. Establishing the record estimates themselves is outside this transfer theorem.

**Comparison.** [Li, Li, Qiao, Tao and Wang, Table 2 and Problem 1.5](https://arxiv.org/pdf/2604.00591) discuss exponential time on typical inputs and the subexponential question. Changing the sampling law does not settle that question. [Couvreur and Levrat, §2.4](https://arxiv.org/pdf/2504.01230) discuss a heuristic half exponent for finding an equivalence of matrix codes in the cubic case. The distinction here concerns the averaging law and complete output. The action has three independent general linear factors throughout.

**Finite check.** For $q=n=2$, enumeration of all 256 inputs gives the following counts. One can reproduce them by taking the six ordered pairs of distinct nonzero binary columns as the matrices and testing every Kronecker product of three of them on every binary vector of length eight.

| Stabilizer size | 2 | 4 | 8 | 12 | 18 | 216 |
|---|---:|---:|---:|---:|---:|---:|
| Tensors | 108 | 54 | 27 | 54 | 12 | 1 |
| Orbits | 1 | 1 | 1 | 3 | 1 | 1 |

The stabilizer sum is 1728, giving eight orbits after division by 216. The uniform-entry mean is $6.75$ and the uniform-orbit mean is $35.5$. This checks the weighting identity in small dimension, independently of the asymptotic estimates.
