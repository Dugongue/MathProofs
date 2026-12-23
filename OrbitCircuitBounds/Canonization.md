# A local complete invariant with superlinear canonization complexity

A complete invariant identifies equivalent inputs by equality of its outputs. A canonical form must also return a member of the class. We study this distinction in the sense of [Fortnow and Grochow](https://arxiv.org/abs/0907.4775), measuring the size of unrestricted fan-out, fan-in-two circuits.

**Theorem.** Assuming the quantitative circuit theorem specified below, there is a total polynomial-time equivalence relation on binary strings with a polynomial-time constructible linear-size NC⁰ complete invariant and a polynomial-time canonical form, for which every bounded-error canonical-form circuit requires more than $N(\log N)^a$ gates at every sufficiently large length $N$, for an absolute $a>0$. This holds even for quantum circuits with input-independent advice. The hard distribution is supported on two-element classes. In a second construction with $k=\lceil\log_2\log_2 N\rceil$ the classes sampled have size $2^k$ and the best success against **any fixed choice of representatives** at this gate budget is between $2^{-k}$ and $2^{-k}+2^{-\Omega(\sqrt{N/k})}$.

All proofs are informal. The lower bounds use Claude's [P Does Not Have Circuits of Linear Size](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/p-needs-superlinear-circuits.pdf), specifically the [matrix-vector lemma, mean-square proposition and sparse-system construction](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/systems.tex). We take these as inputs without independently verifying that manuscript. We use its model throughout. Boolean gates are arbitrary binary functions. Quantum gates are arbitrary two-qubit channels, with classical input and output, free measurements, ancillas and input-independent advice, one use per quantum wire and unrestricted fan-out of classical wires. All logarithms are binary.

## 1. From the mean-square estimate to a distribution on invertible systems

For large $n$ put $p=\lfloor(\log n)/4\rfloor$ and let $q$ be the least power of two at least $\sqrt n$. The cited construction supplies a uniform seed $\theta$ and a binary block matrix $M(\theta)$ with at most $q\log^2 p$ independent uniform square diagonal blocks and zeros elsewhere. These are the offset matrices plus $Z^T\pi Y$ from the source, with $q$ copies of each type. There is an absolute $c>0$ such that for any circuit $E$ of at most $n(\log n)^c$ gates,

$$
\mathbb E_{\theta,z}\gamma(\theta,z)^2\le 2^{-q(\log n)^c},\qquad
\gamma(\theta,z)=\mathbb E_{x,E}(-1)^{E(\theta,Mx,z)+z^Tx}.
$$

Here $x,z$ are independent uniform vectors independent of the seed, and the inner expectation includes measurements. Crucially this estimate precedes the source's worst-case sparse-system corollary.

The same construction gives a polynomial-time constructible fixed binary matrix $A_n$ with at most three entries per row and column different from zero. In at most $n$ gates one obtains $u,v$ from $(\theta,y,z)$, with $u$ independent of $y$ as a function, so that

$$
D=A_n+\operatorname{diag}(u)
$$

is invertible exactly when $M$ is and then $(D^{-1}v)_1=z^TM^{-1}y$. Indeed the source applies $M$ by routing bits after taking row products, appends a dot product with $z$, introduces variables for intermediate values, and aligns each scalar multiplication with a diagonal position. The right side carries $y$. Copy instructions bound the number of uses, and identity padding gives dimension $n$. The scalar choices depend only on the seed and $z$.

Let $\mathcal D_n$ be the law of $(u,v)$ obtained with $y=Mx$ conditioned on invertibility. A uniform binary square matrix is invertible with probability $\prod_{j=1}^h(1-2^{-j})>1/4$ in dimension $h$ (separate the first two factors and use the union bound on the tail). Hence the conditioning event $I$ has probability at least $4^{-q\log^2 p}$. For circuits of size at most $\tfrac12 n(\log n)^c$ predicting $(D^{-1}v)_1$ on this law the absolute signed correlation is at most

$$
\varepsilon_n=2^{-q(\log n)^c/2+q\log^2p}.
$$

Indeed compose with the reduction and use Cauchy–Schwarz on $\mathbb E[1_I\gamma]/\Pr(I)$. The exponent is negative of order $\sqrt n(\log n)^c$. This estimate also bounds the mean absolute conditional correlation given $(\theta,z)$ by the same argument.

## 2. Inverting on an independent uniform right side

Draw $u$ from the first marginal of $\mathcal D_n$ and let $b$ be independently uniform. A circuit of at most $\tfrac14 n(\log n)^c$ gates recovers $D^{-1}b$ with probability at most $\varepsilon_n$.

**Proof.** On $(u,v)$ draw an independent uniform $r$ and ask the circuit about $b=v+Dr$. Check its answer $s$ by $Ds=b$. If correct, output $(s+r)_1$. Otherwise output a fair independent bit. The extra cost is $O(n)$ because the support template is fixed and sparse. For each $(u,v)$ the shifted right side is uniform, and on the invertible distribution the signed correlation is exactly the recovery probability. Apply Section 1. Independent random bits can be supplied by measurements or averaged over fixed choices.

## 3. Two descriptions of one class

First take $k=1$. At length $N$ let $n=\lfloor(N-1)/3\rfloor$. Parse the input as $(u,i,s,t)$ with three $n$-bit vectors and one tag bit, retaining leftover bits unchanged. Define equivalence by equality of the following invariant, with the leftover bits appended,

$$
F(u,0,s,t)=(u,Ds,t),\qquad F(u,1,s,t)=(u,s,Dt).
$$

Lengths are separate. The displayed data take $N-1$ bits. Prefix a length delimiter as in Section 4, and use identity equivalence at exceptional small lengths. Each output bit uses only a bounded number of inputs, even on singular parameters. Given the invariant, try both tags and use Gaussian elimination to choose the lexicographically first feasible preimage. This gives polynomial-time canonization on the entire domain.

For invertible $D$ a class indexed by $(u,b_0,b_1)$ has exactly the members

$$
(u,0,D^{-1}b_0,b_1),\qquad (u,1,b_0,D^{-1}b_1).
$$

Draw $u$ as in Section 2, choose independent uniform $b_0,b_1$, fix the leftovers to zero and take a uniform member. Conditional on either tag, producing the other member with probability $\rho$ would invert a uniform right side with probability at least $\rho$. Indeed place the unknown right side in the unsolved position and put a fresh uniform vector in the solved position. Its image under $D$ is independently uniform conditional on $u$. Read the missing solution from the output. Thus the chance of a successful switch is at most $\varepsilon_n$.

For every fixed canonical form the input already equals its representative with probability exactly $1/2$. Outside that event success requires a switch. This proves the upper bound $1/2+\varepsilon_n$ with no restrictions on how the representative was selected. It also shows why a circuit returning a valid member without consistency is insufficient.

## 4. Amplification and a quantitative tradeoff

Take $k$ independent slots of the preceding kind, each with its own parameter, using $n=\lfloor(N-k)/(3k)\rfloor$ and retaining all unused bits. For different lengths distinguish the invariants by prepending the length in unary with a terminator, which preserves linear size and locality. This convention also handles small lengths. Use the product distribution. The class size is exactly $2^k$ there. The probability of any successful switch in a specified slot is at most $\varepsilon_n$ because all other slots are independent and can be fixed by averaging. A union bound gives

$$
\Pr[\text{correct canonical output}]\le 2^{-k}+k\varepsilon_n.
$$

Copying the input attains the first term for every fixed canonical form. More generally for a fixed list of at most $L$ representatives per class the upper bound becomes $L2^{-k}+k\varepsilon_n$ for hitting that list. For both choices of $k$ in the theorem one may take $a=c/2$ since $N(\log N)^a\le n(\log n)^c/4$ eventually. This proves the theorem.

The relation is total. Singular parameters can have larger fibers. The hard distribution uses only invertible parameters, and no efficient procedure to recognize that promise is required by the invariant.
