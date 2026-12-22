# A sharper list bound for the uncoded bits

Use the notation and hypothesis of [Joint prediction of permuted inner products](Readout.md), in particular its estimate (1). Let $V=(X_i(1))_{i=1}^t$ be the original $t$ scalar answers. For $0\le m\le t$ write $m=2r+e$ with $e\in\{0,1\}$ and $N=t-e$. Define

$$
 H(t,m)=2^e\binom Nr\frac{N+1}{N+1-2r}.
$$

For the same circuit and an arbitrary measurement using the message and permutations, the probability of listing $V$ among $L$ strings is at most

$$
 L 2^{-t} H(t,k-1)+2^{t+2b-A}. \tag{3}
$$

For $k=t/d$ the leading loss in the exponent compared with uniform guessing is at most $(k/2)\log(t/k)+O(k)$, by the elementary binomial bound. Counting Fourier coefficients directly would give $k\log(t/k)+O(k)$. Positivity accounts for the improvement.

## An extremal inequality on the cube

For every nonnegative real function $f$ of Fourier degree at most $m$ on the binary $t$-cube,

$$
 f(0)\le H(t,m)\,\mathbb E f
$$

under uniform measure. The same holds at any point by translation. Normalize $f(0)=1$ when positive and symmetrize by coordinate permutations. The result is a polynomial $P$ in Hamming weight of degree at most $m$, since a symmetrized product of $j$ distinct bits has value $\binom{x}{j}/\binom{t}{j}$ at weight $x$.

Minimize the binomial mean among such polynomials with $P(0)=1$ and nonnegative values on the grid. A minimizing extreme point exists since each sublevel bounds every grid value and interpolation bounds all coefficients. At an extreme point there must be $m$ distinct zeros in the positive grid. Otherwise a nonzero polynomial of degree at most $m$ vanishing at zero and at all active constraints could be added and subtracted with small coefficient. Thus the roots are simple and, in increasing order, occur in consecutive pairs because the polynomial is negative between the first and second roots, the third and fourth, and so on. A final unpaired root must be $t$.

For odd degree remove the factor $1-x/t$. This preserves the value at zero and replaces the mean by half the mean on the grid of length $t-1$ by the binomial identity. It suffices to analyze the even case on $0,\ldots,N$. The paired factorization gives $P(x)=Q(x)Q(x-1)$ for a real polynomial of degree $r$, absorbing the positive scalar into $Q$.

Write $K_i(x)$ for the coefficient of $u^i$ in $(1-u)^x(1+u)^{N-x}$ and $B_i=\binom Ni$, with $B_{-1}=0$. For binomial weight $x$ with parameters $N,1/2$, averaging two generating functions with variables $u,v$ gives $(1+uv)^N$. Thus the $K_i$ are orthogonal with squared norms $B_i$ and form a basis up to each degree. Shifting $x$ to $x-1$ multiplies the generating function by $(1+u)/(1-u)$, so $K_i(x-1)=K_i(x)+2\sum_{j<i}K_j(x)$.

Write $Q=\sum_{i=0}^r c_iK_i$, $b_i=\sum_{j=i}^r c_j$ and $\Delta_i=B_i-B_{i-1}>0$ for $i\le r$. Orthogonality and the shift formula give

$$
 \mathbb E P=\sum_{i,j=0}^r c_i c_j B_{\min(i,j)}
 =\sum_{i=0}^r\Delta_i b_i^2.
$$

Telescoping the values at zero and minus one gives

$$
 Q(0)=\sum_i\Delta_i b_i,\qquad
 Q(-1)=\sum_i(B_i+B_{i-1})b_i.
$$

Since $(B_i+B_{i-1})/\Delta_i=(N+1)/(N+1-2i)$, weighted Cauchy–Schwarz bounds their product by $B_r(N+1)\mathbb E P/(N+1-2r)$. This proves the inequality.

The factor is asymptotically optimal for $r=o(N)$ among nonnegative functions of this degree. On $N$ bits take the square of the sum of all parity characters of weight at most $r$. Its peak divided by its mean is $\sum_{i\le r} B_i$ by orthogonality. For $e=1$ multiply by the indicator that the extra bit is zero, doubling the ratio. These are examples for the extremal inequality alone.

## From positivity to prediction

For fixed permutations and each possible output list $J$, put $f_J(x)=2^t\Pr[V=x,\text{ list }J\mid\pi]$. Its Fourier coefficient at a subset $I$ equals the trace of the measurement effect for $J$ against the operator $B_a$ in the companion proof, with $a_i=1$ on $I$ and zero elsewhere. For each $I$ the sum over lists of the absolute coefficients is at most $\|B_a\|_1$, by decomposing the Hermitian operator into positive and negative parts and summing the effects to identity.

Let $R_J$ be the sum of absolute coefficients at weights at least $k$. Dropping those terms and adding the constant $R_J$ gives a nonnegative majorant of degree at most $k-1$. The means of the majorants sum to $1+\sum_J R_J$. Estimate (1) with the Pauli expansion bounds $\mathbb E_\pi\sum_J R_J$ by $2^{t+2b-A}$. Apply the extremal inequality at the points listed by each $J$ and sum. If $L2^{-t}H(t,k-1)\le1$ this gives (3), and otherwise (3) holds trivially.
