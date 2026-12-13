# Concentration and recovery of rare slices in ordinary three-tensors

**Research draft.** Over a fixed finite field $k=\mathbb F_q$ take a uniform ordinary three-tensor on three distinguished $n$-spaces. Write $A(x)$ for its square matrix at first label $x$. A mark is a projective label whose matrix has nullity **exactly** $d$. Put
$$
 d=\lfloor\sqrt n\rfloor-s,\qquad b=n-d^2,\qquad
 C\le s=o(\sqrt n)
$$
with $s$ integral and $C$ a sufficiently large absolute constant. Thus $b=\Theta(s\sqrt n)$. If $W$ counts marks and $\lambda=\mathbb E W$, then
$$
 \lambda=\Theta_q(q^b),\qquad
 \Pr(|W-\lambda|\ge\lambda/2)\le q^{-\Omega(sn)}.              \tag{1}
$$
The estimate comes from high centered moments. Dense subspaces of the linear dependencies between labels give enough Fourier cancellation even when pairwise independence gives far too weak a tail.

## 1. What a single input test would imply

Set $m=d^2-4$. A test receives just **one** pencil of $m$ square matrices of side $n$. Compare the following two laws.

* The matrices are independent uniform.
* Choose a uniform projective label in $k^m$ and condition the uniform pencil on this label being a mark. Do not reveal the label.

The exact existence test has advantage at least $3/4$ for large $n$. Indeed a fixed label is marked with probability $p_d$ between $q^{-d^2}/16$ and $4q^{-d^2}$. Choose its kernel and an injection of the quotient, using the bounds $q^{j(N-j)}$ and $4q^{j(N-j)}$ for the number of $j$-spaces in dimension $N$, and $\prod_{i\ge1}(1-q^{-i})>1/4$. The union bound under the uniform law is at most $4q^{-4}/(q-1)$. The same estimates give the mean in (1).

**Comparison theorem.** Suppose a bit test of worst time $T$ has absolute difference of mean outputs at least a known $\epsilon=q^{-o(n)}$ under these laws. A randomized procedure of time
$$
          R=(1+T)q^{O_q(b)}\operatorname{poly}_q(n,1/\epsilon)   \tag{2}
$$
lists all isomorphisms to each arbitrary target with probability at least $1-q^{-10n^3}$, outside an invariant source exception of probability $q^{-\Omega(sn)}$. The guarantee is for each pair in every presentation, and every output is checked. Moreover, with advice of size bounded by (2) up to constants in the exponents there is a deterministic procedure exact on **every** pair, satisfying
$$
 \left\|\max_{A'\simeq A,\ B}\mathrm{time}(A',B)\right\|_p\le R
                       \quad (1\le p\le c s)                      \tag{3}
$$
for an absolute constant $c>0$. If $C$ is sufficiently large this includes both mean and root mean square. For a deterministic exact decision oracle for the existence of a mark on any $m$-slice input, including dependent slices, (3) holds uniformly **without advice**, with $\epsilon=1$.

For example $s=\lceil\log n\rceil$ gives an overhead $q^{O_q(\sqrt n\log n)}$ times polynomial factors in the inverse gap and supplies a growing range of moments. Neither a fast detector nor a fast exact decision method is supplied.

The earlier study *From a hidden low-rank slice to listing all tensor isomorphisms* passes from planted MinRank detection to comparison using random subpencils. Here a signed noise polynomial from [Two matrices and three rows, §4](../TensorRestrictionThresholds/ThreeRows.md) makes the signal simultaneous at every mark of a typical source. This eliminates the need for the actual search algorithm to succeed on typical subpencils of each fixed source. We give a separate deterministic construction for exact oracles. Both use the pointed comparison and fallback estimates of [Cubes](../TensorMeanTime/Cubes.md).

## 2. Concentration via the dependency coefficients

Write $p_0=p_d$ and use the centered function
$$
             f(M)={\bf1}_{\operatorname{nullity}M=d}/p_0-1 .
$$
It has mean zero, $\|f\|_1\le2$ and $\|f\|_2^2\le1/p_0$ in uniform probability measure. For normalized additive Fourier coefficients,
$$
       \max_H|\widehat f(H)|\le q^{-n+d+O(1)}.                     \tag{4}
$$
At nonzero frequency this is a character average over uniform rank $n-d$ matrices. Generate such a matrix as $UV$ with independent uniform full rank factors through dimension $n-d$. For fixed nonzero test matrix $H$, the coefficient $HV^{\mathsf T}$ on $U$ vanishes with probability at most $4q^{-(n-d)}$ by testing a nonzero row. Otherwise, expose all columns of $U$ except one with a nonzero coefficient. The last column is uniform outside their span. Its nontrivial character sum on this complement, normalized by the complement size, is at most $q^{n-d-1}/(q^n-q^{n-d-1})$ by itself, but is zero unless that coefficient annihilates the span. The latter event costs at most $4q^{-(n-d-1)}$ by exposing the columns before conditioning on independence. This proves (4).

Let $h$ be the largest even integer at most $b/4$. In the $h$th moment of $(W-\lambda)/\lambda$, group ordered tuples of projective labels by rank $r$ of their span, and put $a=h-r$. The case $a=0$ vanishes by independence. If $L$ is the number of projective labels, the fraction of rank-$r$ tuples is bounded by
$$
               2^h L^{-a} q^{ra}.
$$
Choose $r$ basis positions, choose their labels, then specify the others by coefficients. Since $f$ is unchanged by scaling, the expectation for a tuple is
$$
 \mathbb E\prod_{i=1}^r f(M_i)
          \prod_{j=1}^a f\left(\sum_{i=1}^r c_{ij}M_i\right)
$$
for independent uniform matrices $M_i$. If any coefficient row $c_i\in k^a$ is zero this vanishes. The trivial absolute bound is $2^r p_0^{-a}$. With the tuple fraction this costs at most
$$
                q^{-(b-r)a+O(h)} .                              \tag{5}
$$

**Extra cancellation for $a<h/10$.** Among nonzero subspaces $D\le k^a$ maximize
$$
         \rho=\#\{i:c_i\in D\}/\dim D .
$$
Write $u=\dim D$ and $I=\{i:c_i\in D\}$. Then $\rho\ge r/a>9$. There is a probability law on bases of $D$ drawn from the indexed rows in $I$, with every index included with probability $1/\rho$. Indeed the constant vector of these marginals lies in the convex hull of basis indicators. For any real weights sort the indices by decreasing weight and take a greedy independent basis. On each prefix its count equals the rank of that prefix, at least the prefix length divided by $\rho$ by maximality. Total counts agree. Summation by parts gives weight at least the proposed weighted sum for every weight vector, proving the assertion by separation.

Fix the matrices outside $I$. The remaining independent matrices enter the $a$ extra arguments through the $u$-tuple
$$
                         \sum_{i\in I}c_i\otimes M_i
$$
in coordinates on $D$. Give the inputs the signed density $\prod_{i\in I} f(M_i)$ relative to uniform. The density of the resulting tuple, relative to uniform on $u$ matrices, has Fourier coefficients
$$
                  \prod_{i\in I}\widehat f(c_i\cdot H)
$$
where $H$ runs over tuples of $u$ matrices. Up to sign convention this follows by evaluating each character before pushing forward.

Its supremum norm is at most the sum of absolute coefficients. Using the random basis $B$ above, the product at each $H$ in absolute value is the weighted geometric mean of $\prod_{i\in B}|\widehat f(c_i\cdot H)|^\rho$. The arithmetic mean dominates. Summing and changing coordinates for each basis bounds the norm by
$$
 \left(\sum_J|\widehat f(J)|^\rho\right)^u
 \le \left(p_0^{-1}q^{-(\rho-2)(n-d-O(1))}\right)^u
 \le q^{-\rho u n/2} .
$$
The middle step is (4) and Parseval, and the last uses $d\le\sqrt n$, $\rho>9$ and large $n$. This replaces the factor $2^{|I|}$ of the trivial absolute bound, even with arbitrary fixed translates from outside $I$, since the other $a$ factors together are bounded by $p_0^{-a}$.

Consequently for $a<h/10$ we gain at least $rn/(2a)$ in the negative exponent of (5). The sum $(b-r)a+rn/(2a)$ is $\Omega(b\sqrt n)$ by the arithmetic-geometric mean inequality. For $a\ge h/10$ the first term alone is $\Omega(b^2)$. Summing and applying Markov at relative error $1/2$ gives (1) since $b\ge\sqrt n$ and $b\sqrt n=\Theta(sn)$.

**Other slice conditions.** The proof of (1) also applies to any subset of matrices closed under nonzero scalar multiplication, of density $\Theta_q(q^{-d^2})$, whose uniform law has nonconstant character averages bounded by $q^{-n+o(n)}$. Indeed only the mean scale, scaling invariance and (4) with this weaker exponent were used. In particular nullity at least $d$ qualifies. Condition on exact nullity $j\le2\sqrt n$ to apply the same character estimate, while the larger nullities have total conditional probability at most $q^{-3n+O(1)}$ by the kernel count.

**A test on the full cube itself.** The weak-test conclusion (2)–(3) works unchanged with $m=n$, or more generally $n-m=O(b)$ and $m\le n$. In the full case the optimal distinguishing advantage is
$$
             \Theta_q(q^{-b/2}).
$$
Indeed the planted density is $W/\lambda$, and pairwise independence gives $\operatorname{Var}W=\lambda(1-p_0)$. Also $\mathbb E(W-\lambda)^4=O_q(\lambda^2)$. To see this repeat the tuple expansion for $h=4$. The terms with $a\ge2$ contribute $O_q(\lambda^{-2})$ to the relative fourth moment by (5). At $a=1$ the only surviving case uses three nonzero coefficients in the fourth argument. Expand this last factor in characters. The expectation in absolute value is at most $\sum_H|\widehat f(H)|^4$, since the three coefficient scalings preserve $f$. This is at most $p_0^{-1}q^{-2n+O(\sqrt n)}$ by (4), negligible even before multiplying by the tuple fraction. Hence $\mathbb E|W-\lambda|=\Theta_q(\sqrt\lambda)$ by interpolation of the first and fourth moments and the second moment upper bound. Divide by $2\lambda$ to get the asserted total variation. In particular the full-side statistical signal is subexponentially small and still sufficient if accessible efficiently.

## 3. Simultaneous recovery under weak detection

First define a bounded function $P(A)$ on full cubes by averaging the detector over its coins, a uniform injection of the $m$ labels into the first mode and independent uniform invertible matrix changes on the left and right. These draws can be simulated at a single detector cost plus polynomial work. The function is invariant under all three basis changes. For each fixed line $x$ and fixed matrix $A(x)$ of nullity $d$,
$$
    \left|\mathbb E[P(A)\mid A(x)]-\mathbb E P(A)\right|
       \ge \epsilon\frac{q^m-1}{q^n-1}=:\delta .
$$
Indeed if the image avoids $x$ the pencil is uniform even under the conditioning. Otherwise the preimage line is uniform, the matrix there is uniform on its rank class by the two changes, and the other basis matrices are independent uniform. The fraction of images containing $x$ gives the displayed factor.

For a label covector $v$ and independent uniform matrix $M$ translate the pencil by $v\otimes M$. Write $K$ for averaging with a uniform $v$ and $L_x$ for averaging with $v$ uniform on $x^\perp$. Use
$$
 t=\lceil 3\sqrt{sn}\rceil,\qquad
 p_t(z)=\prod_{j=1}^t\frac{z-q^{-j}}{1-q^{-j}}=\sum_{\ell=0}^t a_\ell z^\ell.
$$
Here $\sum|a_\ell|\le C_q$ for a fixed finite constant by the infinite product of the factors $(1+q^{-j})/(1-q^{-j})$. The eigenvalues of $K$ on characters are $q^{-r}$ where $r$ is the rank of the bilinear pairing on the covectors and matrices specified by the character. Averaging first over $M$ proves this. For $L_x$ the same holds with the first input restricted to $x^\perp$. The eigenspace for eigenvalue one thus consists of constants for $K$, and of functions of $A(x)$ for $L_x$. All other eigenvalues after applying $p_t$ are bounded in absolute value by $4q^{-t(t+1)/2}$, by the roots and the product formula. Parseval shows that the invariant pointed score
$$
                 S(A,x)=(p_t(L_x)-p_t(K))P(A)
$$
differs in $L^2$ from $\mathbb E[P(A)\mid A(x)]-\mathbb E P(A)$ by at most $8q^{-t(t+1)/2}$. A union bound over all lines and Markov give
$$
 \Pr_A[\text{some mark has }|S(A,x)|<\delta/2]
        \le 256 q^{n-t(t+1)}\delta^{-2}
        \le q^{-\Omega(sn)} .                                    \tag{6}
$$

To find every line with $|S(A,x)|\ge\delta/4$ without knowing $x$, for each $1\le\ell\le t$ use the bounded score
$$
 F_\ell(v_1,\dots,v_\ell)=
       \mathbb E_{M_1,\dots,M_\ell} P\left(A+\sum_i v_i\otimes M_i\right).
$$
Its average over $(x^\perp)^\ell$ minus its unrestricted average equals the sum of its nonzero Fourier coefficients supported on tuples of vectors from the line $x$. The constant term $\ell=0$ cancels. Hence some coefficient at a nonzero tuple in that line has magnitude at least $\tau=\delta q^{-t}/(4C_q)$. List all coefficients of this magnitude by the bounded prefix-energy decoder of [Prediction, §2](../TensorCubeRestrictions/Prediction.md), approximating the score by independent samples directly. More explicitly, the squared energy under a given frequency prefix is the expectation of the product of two fresh scores on arguments with a common uniform suffix and independent uniform prefixes, multiplied by the character of the prefix difference against the tested frequency prefix. Take real parts. Keep estimates above $\tau^2/2$ with additive errors at most $\tau^2/4$. Parseval bounds each level by $4/\tau^2$ retained prefixes, enforced as a hard cap. Fresh bounded samples and a union bound over the capped tree give simultaneous success with error at most $q^{-12n^3}$ in $\operatorname{poly}_q(n,1/\tau)$ score calls including all $\ell$. For every returned tuple use the first nonzero component as a projective label and test the nullity directly.

For each proposed mark also estimate $S(A,x)$ within $\delta/32$ using fresh bounded samples of the defining polynomial, for instance estimating each difference of powers to accuracy $\delta/(32C_q)$. Independent sampling of the covectors and matrix changes and all label-space operations cost polynomial time per sample. Rejection sampling for injections and invertibles can be capped by a polynomial in $n$ and $\log(1/\delta)$ per draw, since the acceptance probability stays bounded below, with total error at most $q^{-12n^3}$. Fixed-field character evaluations need only polynomially many bits of precision. All these steps fit (2).

## 4. Listing and exceptional inputs

Use the singular records of Cubes §§1 and 3 at round parameter $D=s$. On the source, apart from probability $q^{-\Omega(sn)}$, the pencil is injective and at most $q^{O(\sqrt{sn})}$ singular lines have empty lists. Indeed the corank cap, noninjectivity and the joint failed-root count there give this bound simultaneously in every presentation. The statement only concerns source records. The capped procedure takes $q^{O(\sqrt{sn})}\operatorname{poly}_q(n)$ time per point even at arbitrary targets. Choose $C$ large enough that $\lambda/2$ exceeds the failed-root bound, since $b/\sqrt{sn}$ grows at least as a constant times $\sqrt s$.

Run the previous section on both inputs. On the source take one mark with a nonempty record list and estimated absolute score at least $3\delta/8$. If none exists declare failure in the randomized version. Otherwise compare one source occurrence with all target occurrences at all returned target marks, checking every recovered map and removing repetitions. Whenever the estimates and Fourier lists are accurate this is exact, since the chosen line has true absolute score above $\delta/4$. Every isomorphism sends it to a mark with the same absolute score, and the source occurrence transports. By (1) and (6), except on probability $q^{-\Omega(sn)}$ in the source, such a line is found whenever the estimates and lists are accurate. Bounded sample estimates for the scores can be given the same failure budget as for the lists. This proves the randomized guarantee.

The probability bounds on estimation and decoding hold on every fixed input independent of source typicality. By a union bound over all $q^{2n^3}$ pairs fix tapes simultaneously making these steps accurate. Their lengths are bounded by (2) since random bits count toward time. This is existential advice. On a source failure use the total algorithm in Cubes with storage parameter $\lfloor n/2\rfloor$. Writing $\beta\le q^{-c_1sn}$ for the probability of requiring fallback in some presentation, Hölder bounds its contribution to the $p$-norm by
$$
           \beta^{1/(2p)}q^{n/2+O(\sqrt n)}\operatorname{poly}_q(n)
$$
by the $2p$-norm of Cubes, available since $s=o(\sqrt n)$. Take $c$ small enough and increase $C$ if needed. This proves (3).

## 5. Exact decisions without advice

Assume an exact oracle for existence of a mark on $m$ labels. It decides whether a specified subspace of dimension at most $m$ contains a mark by taking its basis slices and padding with zero slices. Padded labels projecting to zero have nullity $n$, not $d$.

Here is a deterministic enumeration with a threshold $J=\lceil 16q^b\rceil$. Use the same procedure on both tensors. It must succeed when $W\le J$, and reports overflow if it proves $W>J$. Choose the smallest integer $e\ge b+5$ with $q^e> 4nJ$. For large $n$, $e=O(b)$ and $e<n$. Identify the label space with polynomials of degree less than $n$ over $k$. Try all monic irreducible polynomials of degree $e$, testing by trial division if desired, at total cost $q^{O(e)}\operatorname{poly}_q(n)$. For each such polynomial let $F$ be the subspace of its multiples in the label space. It has codimension $e$ and we can test whether it is free of marks because $n-e<m$.

When $W\le J$ some such $F$ is free. Indeed there are at least $q^e/(2e)$ monic irreducibles for large $e$ by counting degree-$e$ elements in the extension, since the union of proper subfields has size at most $e q^{e/2}$. A mark can exclude at most $(n-1)/e$ such polynomials by degree. Thus failure to find $F$ proves overflow.

With a free $F$ choose a complement, enumerate its projective lines and take a normalized representative $v$ of each. Every mark has a unique normalized representative $v+w$ for $w\in F$. Determine $w$ by prefix enumeration in a fixed basis of $F$. For a prefix $w_0$ extended by zeros and suffix subspace $F_0$ the single query on
$$
                         \langle v+w_0\rangle+F_0
$$
is valid since the dimension is at most $n-e+1\le m$. It answers exactly whether a completion exists, since no mark lies in $F_0$. Start at the empty prefix and branch only after yes. Stop after $J+1$ leaves to certify overflow. Depth-first enumeration takes $O_q(q^e+n(J+1))$ queries because each explored positive prefix leads to a leaf before moving to another branch.

Use the same pointed comparison as before with the full enumerated lists and no scores. If the source overflows or has no usable mark, use the total fallback. Otherwise target overflow excludes isomorphism by invariance of $W$. Since $J\ge 2\lambda$, (1) and the record bound give the same fallback tail as before. All other costs fit (2) with $\epsilon=1$. This proves the uniform exact assertion. The output on small dimensions outside the asymptotic range can always be obtained by exhaustive search.

The high-moment bound is unconditional. The missing computational step in this route is a sufficiently fast single-pencil distinction or decision. $\square$
