# Exact and two-error copy costs for a star

We treat the rational version of [Eto, Definition 4.1 and Question 4.13](https://arxiv.org/pdf/2612.39031#page=20). The motivating arithmetic comparison is [Arithmetic tensor geometry, Definition 5.1](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=12). See also [the question and discussion of Gehring's cases](https://arxiv.org/pdf/2612.39031#page=25) and the earlier [finite two-error matrix estimates](../ArithmeticTensorProfiles/FiniteRank.md). The proof here needs neither a conjectural arithmetic input nor the existence of a particular spectral functional.

## 1. Two costs

Work over $\mathbb Q$, with a fixed finite set of at least two legs and fixed nonzero tensors $S,T$ on those legs. Formats may differ. Powers group corresponding legs. An exact realization at power $n$ is a restriction of $J$ direct-sum copies of $T^{\otimes n}$ to $S^{\otimes n}$ by a separate rational linear map on each leg. Equivalently this is a sum of $J$ product-map images. Write $j_n$ for the minimum. This is finite by extraction of one nonzero coordinate per copy and expansion into simple tensors. Submultiplicativity gives
$$
                 \rho(S,T)=\lim_n n^{-1}\log_2 j_n=\inf_n n^{-1}\log_2 j_n.
$$

At integer precision parameter $c\ge1$ a two-error realization has image $M$ on $J$ copies, with all local maps dyadic, and
$$
 S^{\otimes n}=M+G+L,\quad G_{\mathbf i}\in 2^{cn}\mathbb Z,\quad
                   |L_{\mathbf i}|\le 2^{-cn}.
$$
Each local entry has absolute value and reduced denominator at most $2^{Kn}$ for a common constant $K$ along the sequence. Let $\rho_c$ be the infimum of $\limsup n^{-1}\log_2 J$ over such sequences for all sufficiently large $n$, with $J\ge1$. At zero cost with arbitrary precision this is exactly the subexponential-copy condition in the cited definition (zero copies can be replaced by a zero map).

**Block observation.** $\rho_c\le\rho$ for every $c$. Fix a finite block length $b$ with rational optimal exact maps, and maps for the bounded remainders. Tensor them to length $n$ using the distributivity of tensor products over labeled sums. Clear denominators of each local block map by a single integer before taking powers. All local entries are integral of size $2^{O_b(n)}$, and the image is $Q_n S^{\otimes n}$ with $1\le Q_n\le 2^{O_b(n)}$. Multiply one whole local map by a positive dyadic approximation to $Q_n^{-1}$ of precision $2^{-C n}$ for sufficiently large $C=C(b,c,S)$. This gives the permitted errors with $G=0$. The image is still an exact nonzero scalar multiple of the target. The copy rate is at most $b^{-1}\log_2 j_b$. Take the infimum. In particular this approximation never increases a matrix flattening rank of the target.

## 2. The theorem

Let the target be a product of wires from one center $0$ to the other legs, of respective dimensions $d_1,\ldots,d_k\ge1$. Thus with $D=\prod_i d_i$ it is
$$
       S=\sum_{\mathbf i} e_{\mathbf i}\otimes e_{i_1}\otimes\cdots\otimes e_{i_k}.
$$
Legs of dimension one are allowed. Put $A_n(T,d)$ equal to the largest rank of the center versus leaves matrix of $T^{\otimes n}$ after **independent rational maps** at the leaves to dimensions $d_i^n$. The center may be retained or mapped down to dimension $D^n$ without affecting this maximum.

**Theorem.** For every rational supply $T\ne0$, and every integer $c>\log_2 D$,
$$
 \rho_c(S,T)=\rho(S,T)=\log_2 D-\log_2\alpha(T,d),
 \qquad \alpha(T,d)=\lim_n A_n(T,d)^{1/n}.
$$
Consequently $S\preceq_M T$ if and only if $S\lesssim T$. This answers the star-target case of Question 4.13, with no tight-support condition on the supply. The result includes the extraction of a wire with arbitrarily many assisting parties.

**Proof.** Write $N=D^n$, $a=A_n(T,d)$. We have $1\le a\le N$ and supermultiplicativity by tensoring witnesses. Each exact copy contributes rank at most $a$. Conversely fix a rank-$a$ row space $U\subset\mathbb Q^N$ after the chosen leaf maps. Use the group of independent signed permutation matrices on the leaves. Averaging their conjugates of the real orthogonal projector onto $U$ gives $(a/N)I$. Independent signs kill every off-diagonal entry, and permutations act transitively on coordinates. For a current span $H$ the dimension increase from adjoining a translate is at least the trace of its projector against $I-P_H$, since the eigenvalues on the projected subspace lie in $[0,1]$. Some translate thus decreases the codimension by a factor at most $1-a/N$. After at most $1+\lceil (N/a)\ln N\rceil$ translates the span is full. These translates are rational, so the spanning statement holds over $\mathbb Q$. The center can now synthesize every desired row using a separate map on each copy. This proves
$$
           N/a\le j_n\le 1+\lceil (N/a)\ln N\rceil.
$$

For the lower bound with two errors, take a witness sequence of finite upper rate. After flattening, $I_N=M+G+L$. The integral matrix $H=I_N-G$ has odd determinant. Its entries, and its operator norm, are bounded by $2^{K'n}$ for some constant $K'$. Indeed the supply entries are products of $n$ fixed entries, the number of summands is at most exponential, and the local maps have the assumed heights. Also $\|L\|_{\rm op}\le N2^{-cn}=2^{-\eta n}$ with $\eta=c-\log_2 D>0$. All singular values of $H$ after the first $R=\operatorname{rank}M$ are at most this norm by the min-max characterization. Thus
$$
               1\le|\det H|\le 2^{K'nR-\eta n(N-R)}.
$$
So $Ja\ge R\ge \eta N/(K'+\eta)$. The constant may depend on the witness sequence but does not affect its rate. The block observation completes the proof.

## 3. A family of monotones for arbitrary targets

The same quantity $\alpha$ has a useful extension. Partition the legs into fixed blocks, compress each block jointly to an assigned dimension $d_i^n$ and choose any matrix cut of the blocks. Define $A_n$ as maximum rational rank on this cut after compression. Then for arbitrary $S,T$,
$$
                   \log_2 \alpha(S,d)-\log_2\alpha(T,d)\le\rho(S,T)
$$
and the same inequality holds for $\rho_c$ for all sufficiently large $c$ depending on the tensors and format. Thus these rates are monotone under two-error comparison. The assertion allows fixed assisting contractions as dimension-one outputs in the optimization.

Indeed choose a nonzero maximal minor of size $r=A_n(S,d)$ as a polynomial in the compression matrices. Its total degree is at most the number of blocks times $r$. A polynomial nonzero over $\mathbb Q$ does not vanish on the entire integer grid from zero to its degree, by induction on variables. So maximizing compressions exist with integral entries of size $2^{O(n)}$. Apply them to the two-error identity, take this minor's rows and columns, and multiply by the $n$-th power of a common denominator of $S$. The resulting target matrix $B$ is integral and nonsingular, $|\det B|\le 2^{Cnr}$ by Hadamard. The transformed high error remains divisible by $2^{cn}$, the low error has operator norm at most $2^{-n}$ for sufficiently large $c$, and $C$ is independent of the witness and $c$.

Write again $B=M'+G'+L'$ and $H=B-G'$, $q=\operatorname{rank}H$. Expanding $\det(H+G')$ by columns, each nonzero term uses at least $r-q$ columns of $G'$. Hence $cn(r-q)\le Cnr$. Taking $c>2C$ gives $q\ge r/2$. Apply the singular-value argument to a nonsingular integral $q$-minor of $H$. It gives $\operatorname{rank}M'\ge q/(K''+1)$ for some constant $K''$, since $\|H\|_{\rm op}\le2^{K''n}$. Each original summand followed by the compressions is among the permitted block maps on $T$. Thus $A_n(S,d)\le 2(K''+1)J A_n(T,d)$. Taking rates proves the assertion. This argument also works with any fixed integral radix at least two after scaling the precision constants.

## 4. A general comparison gap bound

Let $r_i$ be the ranks of the individual flattenings of a nonzero rational target $S$. For all sufficiently large $c$,
$$
 0\le\rho(S,T)-\rho_c(S,T)
      \le \min_i\log_2\left(\frac{\prod_{j\ne i}r_j}{r_i}\right).
$$
Indeed $S$ is supported on the product of its mode spans, by choosing bases of the flattening images. For center $i$ take leaf sizes $r_j$ and center output size $\prod_{j\ne i} r_j$. Then $A_n(S,d)=r_i^n$. The corresponding star restricts to $S$ by a center map followed by mode inclusions. Apply Sections 2 and 3 for each center. This proof only requires the two-error estimates on the original target.

[Several independent stars](Forests.md) need additional control on the image of a proposed two-error realization.
