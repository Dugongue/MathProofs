# Exact recovery with an unknown graph and a parity problem for cubic phases

[Grenfell](https://hexagonmath.org/pdf/2612.03109v1) studies recovery from stabilizer labels when the graph is supplied and observes an obstruction to deterministic recovery without that information. Here the graph is hidden. A **heralded** operation announces success or failure and must produce the exact state on success, with strictly positive probability on every input.

## Theorem 1. Sharp threshold for a hidden binary graph

Let $A$ range over all simple labeled graphs on $n\ge2$ vertices, represented by binary adjacency matrices. The input consists of $k$ copies of

$$
C_A=2^{-n/2}\sum_{x\in\mathbb F_2^n}|x,Ax\rangle .
$$

Each vertex holds its two local bits in each copy. The target is

$$
T_A=2^{-n/2}\sum_b (-1)^{\sum_{i<j}A_{ij}b_ib_j}|b\rangle .
$$

A single heralded protocol independent of $A$ exists precisely for $k\ge\lfloor n/2\rfloor$. The threshold is the same for global operations and for local operations with classical communication.

**Fourier support principle.** Let $G$ be a finite binary vector space. Suppose input states indexed by $a\in G$ have expansions

$$
\psi_a=\sum_{z\in S}(-1)^{z(a)}u_z
$$

with nonzero mutually orthogonal vectors indexed by a subset of the dual. Suppose the targets have the same form with vectors $v_w$ and support $D$. Exact heralded conversion by global operations is possible precisely when some translate of $D$ lies in $S$.

Indeed each successful Kraus operator sends $\psi_a$ to a scalar $c(a)$ times the target, since the output on success is pure. Choose an operator with scalar function not identically zero. At any frequency outside $S$ we have $\sum_w\widehat c(z+w)v_w=0$. Orthogonality forces each coefficient to vanish. Thus every nonzero Fourier coefficient of $c$ supplies a translate. Conversely if $z_0+D\subseteq S$, send $u_{z_0+w}$ to $v_w$ and kill the orthogonal complement. Scale this linear map to a contraction. It realizes a successful branch at constant positive probability, since the extra sign is global.

**The source frequencies.** Apply a Hadamard to every second bit. The basis is now indexed by rows $r_i\in\mathbb F_2^{2k}$, collecting the first and transformed second bits at vertex $i$. Every amplitude has modulus $2^{-kn}$ and its sign is

$$
(-1)^{\sum_{i<j}A_{ij}[r_i,r_j]},
$$

where the bracket is the standard alternating pairing summing $xy'+yx'$ over copies. Group basis vectors by their alternating Gram matrix. These matrices are exactly the alternating matrices of rank at most $2k$, by splitting an alternating form successively into hyperbolic planes and its radical. Frequencies are specified by entries above the diagonal. The target frequencies are the matrices $K_b$ with entries $b_i b_j$ off the diagonal and zeros on it.

**The obstruction.** For every alternating matrix $Z$ some $Z+K_b$ has rank at least $2\lfloor n/2\rfloor$. Restrict to the first $2m=2\lfloor n/2\rfloor$ coordinates. The Pfaffian of this minor is multilinear in the bits, and the coefficient of their full product is the number of perfect matchings modulo two, namely one. Every perfect matching contributes that product once. A nonzero multilinear polynomial is nonzero somewhere on the Boolean cube by successive evaluation at zero and one. The determinant is the square of the Pfaffian. Apply the support principle.

**Local sufficiency.** The alternating matrix with all off-diagonal entries one has rank $2m$ since its kernel is zero in even order and the constant line in odd order. Choose a fixed Gram realization by vectors $v_i$ in the input pairing. All are nonzero. Each party locally retains just the basis labels $0,v_i$, mapping them to $0,1$. If all succeed, the phase on $b$ is exactly the target phase. The probability is $2^{n-2kn}$, independent of the hidden graph. ∎

## Theorem 2. Optimal unambiguous identification

With unrestricted joint measurements, require the full graph as a classical output with no errors and allow an inconclusive outcome. For $m=\lfloor n/2\rfloor$ the optimal worst-case probability of success is zero below $m$ copies, and for $k\ge m$ it is

$$
\prod_{j=0}^{m-1}\left(1-2^{-2(k-j)}\right).
$$

The same formula holds for a uniform prior. Thus at the exact threshold even learning the entire graph succeeds with probability bounded away from zero uniformly in its order.

**Proof.** In the Fourier expansion of Theorem 1 put $\mu(z)=\|u_z\|^2$, the probability of a particular Gram matrix of uniform independent rows. Write $N=2^{\binom n2}$. The Gram matrix of input states has eigenvalues $N\mu(z)$ by character orthogonality. Constant success probability $p$ is feasible precisely when this matrix dominates $pI$. Necessity follows by stacking the conclusive measurement operators, since different inputs have orthogonal successful images of squared norm $p$. Conversely the inequality makes the assignment from each input vector to $\sqrt p$ times its distinct basis label a well-defined contraction. Uniform average success can be made constant by randomly translating the graph and undoing the translation on the answer. A translation acts unitarily by character signs. Thus both optima equal the smallest eigenvalue.

The distribution of the row Gram matrix is invariant under invertible row changes acting by congruence. Put a specified rank-$2r$ matrix into standard form with $r$ hyperbolic pairs followed by zeros. The chance of matching it divided by the chance under uniform alternating entries is

$$
\prod_{j=0}^{r-1}(1-2^{-2(k-j)})\cdot
2^{\binom{n-2r}{2}}\Pr(\text{remaining Gram matrix is zero}),
$$

where the remaining rows are uniform in dimension $2(k-r)$. Indeed a first hyperbolic pair costs the probability of a nonzero first vector times one half. Each subsequent row must be perpendicular to both, costing two independent bits and leaving uniform rows in the symplectic complement. Repeat. The last factor is at least one since each row need only satisfy at most one linear condition per preceding row. At maximal rank it is exactly one. The product decreases with $r$, so the minimum occurs there. Below threshold maximal rank is impossible. Finally the product at threshold is at least $1-\sum_{j\ge1}4^{-j}=2/3$. ∎

## Theorem 3. A sharp parity threshold for cubic phases

Let $V$ be the span of binary cubes $x^{\otimes3}$ for $x\in\mathbb F_2^d$, and $\ell(z)$ the fewest such cubes summing to $z$. A hidden linear functional $a\in V^*$ supplies copies of

$$
\psi_a=2^{-d/2}\sum_x(-1)^{a(x^{\otimes3})}|x\rangle .
$$

For any nonzero prescribed $z\in V$, the minimum number of copies needed to report $a(z)$ with heralded exact success is $\lceil\ell(z)/2\rceil$. Below this threshold the two uniform ensembles at the two bit values have identical density matrices. Even allowing errors, no measurement can achieve positive average advantage there.

More precisely let $\mu_k(w)$ be the probability that the sum of $k$ independent uniform-input cubes is $w$. The optimal worst-case conclusive probability with no errors is

$$
\sum_{w\in V}\min\{\mu_k(w),\mu_k(w+z)\}.
$$

The optimal worst-case probability of a correct binary guess, allowing errors, is

$$
\frac12+\frac12\sum_{w\in V}\sqrt{\mu_k(w)\mu_k(w+z)}.
$$

**Proof.** Group the basis strings by their sum of cubes. In each nonempty class the uniform unit vector has coefficient $(-1)^{a(w)}\sqrt{\mu_k(w)}$. Averaging the outer product conditioned on $a(z)$ leaves only terms with index difference zero or $z$ by character orthogonality. Thus the two ensembles split over unordered pairs $\{w,w+z\}$. If their masses are $u,v$, the two unnormalized vectors in the block are $(\sqrt u,\pm\sqrt v)$. Measuring the block first loses nothing for the uniform average.

For error-free identification, the two failure vectors in a measurement dilation must retain inner product $u-v$ since the successful labels are orthogonal. By Cauchy–Schwarz their average squared norm is at least $|u-v|$. Attenuating the larger coordinate to match the smaller gives orthogonal successful vectors with mass $2\min(u,v)$ and attains this bound. For binary guessing the difference of the two outer products has eigenvalues $\pm2\sqrt{uv}$. The positive eigenspace maximizes its trace against an effect between zero and identity, giving average correct mass $(u+v)/2+\sqrt{uv}$. These block measurements have equal performance for every hidden functional, using fair guesses on one-dimensional blocks in the guessing problem. Summation gives the formulas.

Both advantages require a pair of positive masses. Such a pair gives a decomposition of $z$ into at most $2k$ cubes. Conversely split such a decomposition into two lists of length at most $k$ and pad them with zero cubes. ∎

**Complexity consequence.** Deciding whether the optimal conclusive probability is positive, or whether the optimal guessing probability exceeds one half, is NP-complete for the classical description $(z,k)$ of this state family. A list of at most $2k$ cubes certifies either, and a shortest list is linearly independent so has polynomial length. For hardness [Obozov and coauthors, Theorem A](https://hexagonmath.org/pdf/2612.02107v1) supply hard instances of the binary Tensor Game with a certified lower bound divisible by four, asking whether equality holds. Use half this bound as the number of copies. This is an exact decision result with no assertion of a polynomial gap.

## Theorem 4. The squared distance counts optimal decompositions

Suppose a binary signature $z$ has certified length at least $2k>0$. For the two conditional density matrices $\rho_0,\rho_1$ at $k$ copies, with $d$ the dimension of the vector being cubed, one has

$$
\operatorname{Tr}((\rho_0-\rho_1)^2)
=4\,2^{-2kd}(2k)!\,N_{2k}(z),
$$

where $N_{2k}$ counts unordered decompositions into exactly $2k$ cubes. Thus the distance detects the number of optimal decompositions even when different decompositions share many summands.

**Proof.** Squaring the two-by-two difference blocks in Theorem 3 gives $4\sum_w\mu_k(w)\mu_k(w+z)$ for the trace. This convolution is four times the probability that $2k$ independent uniform-input cubes sum to $z$. Any successful list has no zero or repeated vector by the length bound. Every unordered decomposition therefore occurs in exactly $(2k)!$ orders. ∎

For the surface signatures in [Rigidity of optimal binary cube decompositions](Tensors.md), take $k=2(m-1)$ for $m$ edges. The squared distance vanishes unless the omitted edge and affine image tests there both succeed. Otherwise the count in the formula is exactly $2^{\dim\ker\Phi}$ for that omission. Thus the quantum statistic distinguishes the dimension of the translation freedom using only the threshold ensemble pair.
