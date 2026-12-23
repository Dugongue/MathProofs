# Adaptive gate counts from Fourier Choi states

All logarithms are binary except $\ln$. Use the positive Fourier transform of size $2^n$. The normalized Choi vector, obtained by transforming half of $n$ Bell pairs, is

$$
|\Phi\rangle=2^{-n}\sum_{x,y}
 \exp\left(i\pi\sum_{0\le i\le j<n}2^{i-j}x_i y_j\right)|x,y\rangle .
$$

Here $x_i$ has place value $2^i$ and $y_j$ has place value $2^{n-1-j}$. Fidelity with a pure target means its projector probability.

## Theorem 1. A strong converse for simultaneous transforms

Allow adaptive Clifford circuits with stabilizer ancillas, Pauli measurements, classical randomness and feedforward, discards, and $T$ or $T^\dagger$ gates. Assume almost sure termination. For a tensor product of transforms of widths $n_i\ge2$, set

$$
L=\sum_i(2n_i-2),\quad \rho=\cos(\pi/8),\quad
a=-\tfrac{1}{4}\log_2((1+\rho)/2),\quad c=a/(1+a).
$$

Let $T_*$ count the charged gates on a uniformly random computational basis input. Let $F$ be the fidelity of the normalized Choi output with the ideal product Choi vector. Then

$$
F\le {\mathbb E}\,2^{-c(L-T_*)_+},\qquad
{\mathbb E}T_*\ge L\left(1-\frac{1-F}{1-2^{-cL}}\right).
$$

For $u>0$ the probability of $T_*\le L-u$ is at most $(1-F)/(1-2^{-cu})$. Moreover

$$
\Pr[T_*<L]\le \frac{2(1-F)}{1-\rho}.
$$

Unhalved diamond error at most $\varepsilon$ gives $1-F\le\varepsilon/2$ by testing the ideal projector. A deterministic budget must be at least $L$ if $\varepsilon<1-\rho$. These statements allow joint processing across copies. They concern the distribution averaged over inputs.

### Pauli coefficients

Ignore overall Pauli phases. Write the bit flips on a block as $(a_i,b_j)$, and the remaining signs as a binary linear character. The expectation is a uniform phase average. Subtracting the old phase from the flipped phase gives mixed coefficient $-2\pi 2^{i-j}$ when $a_i\ne b_j$ and zero otherwise, for $i\le j$. Other terms are constant or linear. The diagonal mixed term vanishes modulo $2\pi$.

Use four classes of binary tests on flips, pooled across blocks.

1. All $a_i\oplus b_{i+1}$.
2. All $a_i\oplus b_{i+2}$ with even $i$.
3. The same with odd $i$.
4. The single bit $a_{n-2}$ per block.

Use only valid indices. The first three classes form edge differences on the path $b_1,a_0,b_2,a_1,\ldots,b_{n-1},a_{n-2}$. The fourth fixes its common value. Only $a_{n-1},b_0$ are free per block in the kernel.

If $k$ tests in any one class are nonzero, the modulus is at most $\rho^k$. Indeed, for a difference class keep the paired variables of the nonzero tests, freezing the rest. In increasing order of left indices, mixed terms below the diagonal vanish modulo $2\pi$ by spacing. Average over the selected $x$ bits first and take absolute values. Each resulting factor is $|\cos((v+\theta y)/2)|$ where $v$ depends only on later selected $y$ bits and frozen bits, and $|\theta|=\pi$ or $\pi/2$. Averaging the paired $y$ bits in increasing order costs at most $\cos(|\theta|/4)$ per factor, by Cauchy–Schwarz and the cosine addition formula. In class four, if $b_{n-1}=0$ the last distance-one test is nonzero, giving $1/\sqrt2$ by the paired argument. If $b_{n-1}=1$ the coefficient of $x_{n-2}$ for fixed $y$ is $\pi/2$ modulo $\pi$, again giving $1/\sqrt2$. Multiply over the independent blocks.

### Stabilizer codes

Write $N=2\sum n_i$. Take a signed commuting Pauli group of binary dimension $N-r$ fixing a nonzero code space, and let $z$ be the dimension of its pure $Z$ subgroup. The squared projection $f_{\rm code}$ of the target into the code is at most $2^{-z}$ by flatness. Also it is the average of the signed expectations, by group averaging. The flip image has dimension $N-r-z$. At least $(L-r-z)_+$ tests can be chosen independent there, and at least a quarter of those in one class. A uniform group element gives independent fair bits on those tests. Thus

$$
f_{\rm code}\le\min(2^{-z},2^{-a(L-r-z)_+})\le 2^{-c(L-r)_+}.
$$

If $r<L$, either a pure $Z$ constraint exists or some group element has a nonzero test. The projector of that one constraint gives $f_{\rm code}\le(1+\rho)/2$. This also identifies the exact number of independent Pauli symmetries. The bound allows at most two per block, attained by flipping $x_{n-1}$ with sign $(-1)^{y_{n-1}}$ and flipping $y_0$ with sign $(-1)^{x_0}$.

### From transcripts to codes

Refine each discard by a computational measurement with forgotten result. On Bell input fix a nonzero pure transcript with $t$ charged gates. Its vector on the $N$ retained qubits is proportional to

$$
v=(I\otimes b^{\otimes t})|\sigma\rangle,\qquad b=\langle0|+e^{i\pi/4}\langle1|,
$$

where $\sigma$ is a normalized stabilizer state. Indeed copy a control bit into a fresh zero by CNOT and contract the copy with $b$ to apply $T$. Add a Clifford for $T^\dagger$. Defer contractions along the fixed transcript. Clifford conjugation transports stabilizers and fixing a Pauli measurement outcome replaces an anticommuting generator by the signed measured Pauli after clearing the other anticommutations. A deterministic outcome needs no change. Measured product factors may be removed.

The density of a pure stabilizer state is its group average. Partial trace keeps precisely the stabilizers supported on the retained side, so each marginal is proportional to a code projector. Both have the same rank $2^r$ by Schmidt decomposition. Thus $r\le t$, the retained code has $N-r$ constraints, and the resource side has $t-r$. The normalized branch fidelity $f$ is bounded by $f_{\rm code}$. All averages use actual transcript probabilities. They give $\mathbb E f=F$, and the cost law agrees with uniform basis inputs because the circuit sees the maximally mixed state. The stated tails follow by averaging the infidelity. On $[0,L]$ the exponential lies below its endpoint chord, whose extension beyond $L$ dominates one. Applying this to $r$ proves the mean bound even for $\mathbb E r$.

## Theorem 2. Precision beyond the code dimension

Suppose at least one width is at least four and $0<\varepsilon<1$ bounds the diamond error. Set

$$
R=L\max\left(0,1-\frac{\varepsilon}{2(1-2^{-cL})}\right),\qquad
\beta=4\log_2(1+1/\sqrt2).
$$

Then

$$
\mathbb E T_*\ \ge\
\max\left\{
\frac{\log_2(2/\varepsilon)+\beta R-11}{2+\beta},
\quad R+\frac{\log_2(1+\ln(2/\varepsilon))-21}{\log_2 10},
\quad R
\right\}.
$$

The second bound adds a growing precision charge even where the first is weaker than the dimension bound. For instance, at $\varepsilon=2^{-n}$ on one block the lower bound is $2n+\log_{10} n-O(1)$.

### Arithmetic test

We develop the one-qubit test and deferred contractions of [Mele, Eisert and Bittel, version 2](https://hexagonmath.org/2612.05861v2). Put $s=t-r$, $h=\langle v|v\rangle$ and $B=b^\dagger b=I+(X-Y)/\sqrt2$. Primes denote conjugation $\sqrt2\mapsto-\sqrt2$ in the real quadratic field. Both $B$ and its coefficient conjugate are positive.

For the chosen block let $P$ project onto odd reference $x$. On that subspace define

$$
A_x=\frac{\cos(\pi x/8)X+\sin(\pi x/8)Y}{\cos(\pi/8)}
$$

on $y_3$, and write $PA$ for this controlled observable extended by zero. The ideal conditional qubit is its positive eigenvector with eigenvalue $\sqrt D$, $D=4-2\sqrt2$. Put $p=\langle v|P|v\rangle$ and $u=\langle v|PA|v\rangle$. The negative eigenspace on the odd sector is orthogonal to the ideal Choi vector, so

$$
1-f\ge(\sqrt D p-u)/(2\sqrt D h).
$$

The Pauli coefficients of $PA$ clear with $(\sqrt2)^3$. In fact, after taking out $(-1)^{x_3}$, the $X,Y$ coefficients on odd inputs in order $x_1+2x_2=0,1,2,3$ are $(1,w,-w,-1)$ and $(w,1,1,w)$ where $w=\sqrt2-1$. Their Walsh coefficients in the order $I,Z_1,Z_2,Z_1Z_2$ are $(0,1-1/\sqrt2,1/\sqrt2,0)$ and $(1/\sqrt2,0,0,1/\sqrt2-1)$. Multiply by $P=(I-Z_0)/2$. Consequently $(\sqrt2)^{t+3}p,(\sqrt2)^{t+3}u$ belong to $\mathbb Z[\sqrt2]$ by expanding $B^{\otimes t}$ and using stabilizer expectations $0,\pm1$. The conjugate observable squares to $D'P$ by the same coefficient identities. Thus $|u'|\le\sqrt{D'}p'$ and $0\le p'\le h'$.

If $p=0$ then $f\le1/2$. Otherwise $Dp^2-u^2$ is nonzero because $DD'=8$ is not a rational square. The norm of $2^{t+3}(Dp^2-u^2)$ is a positive integer. Bounding its conjugate factor by $2^{t+3}D'(p')^2$ and using $\sqrt D p+u\le2\sqrt D p$ yields

$$
1-f\ge\frac{1}{32\cdot4^{t+3}hp(p')^2}.
$$

Both $h,h'$ are at most $(1+1/\sqrt2)^s$. Indeed, the resource marginal is $2^{-t}$ times the sum of its signed stabilizers. Each term contributes at most $2^{-\mathrm{wt}/2}$ in modulus, where weight counts nonidentity sites. One can select $s$ independent binary linear coordinates on the stabilizer labels on distinct sites. To see this, pick a site with nonzero projection and a local functional nonzero on that projection. If a nonidentity stabilizer lives only there, choose the functional nonzero on it. Such labels span at most a line by commutation. On the kernel, deleting the site is injective and preserves commutation because the remaining local labels at that site lie on a line. Recurse. Weight dominates the Hamming weight of the selected coordinates, proving the sum bound. We conclude

$$
\log_2(1/(1-f))\le 2t+\beta s+11.
$$

Jensen's inequality and $\mathbb E r\ge R$ give the first claim.

### A second bound using only the surplus $s$

Consider all resource Pauli labels paired in the stabilizer of $\sigma$ with retained labels in the span of $Z_0,\ldots,Z_3$ on the reference and $X,Y$ on the tested output. These resource labels form a binary space $V$ of dimension at most $s+6$, since the kernel of projection to retained labels has dimension $s$. All contributing terms in $p,u$ occur here.

For any subspace $U\subseteq V$, retain only terms with resource label in $U$, writing $p_U,u_U$. If $p>0$ then **every** $p_U>0$. Indeed, project $\sigma$ onto odd reference parity first. Its normalized resource marginal is proportional to a stabilizer projector. Truncating its Pauli expansion to $U$ keeps a subgroup, so the resulting operator is a positive scalar times a projector onto a larger space. Its pairing with the positive $B^{\otimes t}$ stays strictly positive. This argument concerns the grouped coefficients after summing the retained labels.

Starting with $U=0$, adjoin a minimum-weight label of $V$ outside $U$ at each step. Write $W$ for the sum of weights already selected. Every label in $U$ has weight at most $W$. Hence $k=W+3$ suffices in place of $t+3$ to clear the two truncated denominators. Each of $p_U,u_U$ and their conjugates has modulus at most $2^{s+4}$, since each retained Pauli has at most $2^s$ partners and the displayed expansions have at most eight terms with coefficients of modulus at most one even after conjugation. The same integer norm argument, now using absolute values, gives

$$
|Dp_U^2-u_U^2|\ge2^{-2k-2s-12},\qquad
|\sqrt D p_U-u_U|\ge2^{-2W-3s-24}.
$$

Indeed the conjugate difference has modulus at most $(D'+1)2^{2s+8}$ and the other linear factor at most $(\sqrt D+1)2^{s+4}$.

Stop if there is no next label or its weight $w_*$ is at least $4W+8s+64$. The omitted contribution to $\sqrt D p-u$ is then zero or at most $2^{s+6-w_*/2}$ by the same term count and weight decay. It is less than half the last lower bound. Since the full expression is nonnegative and $h\le2^s$, this gives $1-f\ge2^{-2W-4s-27}$. Each continuation replaces $W$ by at most $5W+8s+64$, at most $s+6$ times. Therefore, also covering $p=0$,

$$
\log_2(1/(1-f))\le(4s+32)5^{s+6}\le 2^{19}10^s .
$$

The function $x\mapsto\log_2(1+\ln(1/x))$ is decreasing and convex on $(0,1]$ by differentiation. Its value at $1-f$ is at most $21+s\log_2 10$. Jensen and $\mathbb E(1-f)\le\varepsilon/2$ prove the second claim.

### Context

The argument uses stabilizer nullity in the sense of [Beverland, Campbell, Howard and Kliuchnikov](https://arxiv.org/abs/1904.01124) and its unitary interpretation in [Jiang and Wang](https://arxiv.org/abs/2103.09999). The estimates above use the overlap with entire stabilizer codes to handle approximation. The precision test is tied to the Clifford and $T$ model. The exact nullity argument alone would give no such precision charge.

