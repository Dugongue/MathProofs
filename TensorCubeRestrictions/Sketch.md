# Fixed linear sketches of one cube give exponentially little planted signal

Let $A$ be a uniform cube of side $n$, let $g$ be uniform in $G=\mathrm{GL}_n(q)^3$ independently, and put $B=gA$. Write $E$ for $(g_1)_{11}=0$ or its complement. If $L$ is any fixed surjective linear sketch to $m\le n^{3/2}/1000$ field symbols, the conditional distribution of $(B,L(A))$ given $E$ has total variation distance $q^{-\Omega(n)}$ from an independent uniform cube and uniform sketch. This allows arbitrary computation on that pair. Randomizing the sketch independently of the cubes is harmless. This result does not handle adaptive sketches or general computation on both cubes.

## Collision reduction

Given $B$, the conditional source is $g^{-1}B$ for a fresh conditional group element. Let $W=\operatorname{im} L^*$ in the dual cube space. Expand the conditional density of $L(g^{-1}B)$ relative to uniform in the additive characters of the sketch space. Averaging the squared absolute value of a nonconstant Fourier coefficient over $B$ gives
$$
     \Pr_{g,h\mid E}[g^{-T}T=h^{-T}T]
          \le \Pr(E)^{-2}/|GT|,
$$
where $T$ is the corresponding nonzero element of $W$ and $g,h$ are independent. Indeed orthogonality gives equality on the left and the unrestricted images are uniform on the orbit. Here the notation $GT$ uses the dual action. Parseval and Cauchy–Schwarz reduce the assertion to
$$
              \sum_{0\ne T\in W} |GT|^{-1} \le q^{-\Omega(n)}.
$$
The conditioning cost is at most $4q^2$ for large $n$.

## Counting small supports

The minimal mode supports of $T$ have dimensions $r,s,t$, ordered with $r$ largest after choosing a mode permutation. If $r>\sqrt n/10$, moving that mode alone gives at least $q^{nr}/4$ tensors by varying the independent frame in that mode. Summing over all $q^m$ sketch vectors pays this case. In the rest assume $1\le s,t\le r\le\sqrt n/10$. The orbit has size at least
$$
                 q^{n(r+s+t)-r^2-s^2-t^2}
$$
by moving the three support spaces independently, using graphs of linear maps.

Write $X,Y,Z$ for the ambient modes. Put $H=\lceil\sqrt n\rceil$. Given a subspace $D\le X$, write $W_D$ for the projection of $W$ modulo $D$ in the first mode. Call a line $\ell$ in $X/D$ expensive if
$$
                 \dim (W_D\cap(\ell\otimes Y\otimes Z))\ge H.
$$
All expensive lines together span dimension at most $m/H$ since independent lines give direct summands inside the ambient space. Hence there are at most $q^{m/H}$ possible expensive lines at each step.

Starting with $D=0$, build the first support of $T$ one quotient line at a time, choosing any chain ending there. Record the number $b$ of expensive steps and their positions. The number of chains with that pattern is at most $q^{(r-b)n+bm/H}$.

Choose a chain basis $x_1,\ldots,x_r$ and write $T=\sum x_i\otimes M_i$. Expose the matrices in reverse order. At step $i$ take $D$ to be the span of the first $i-1$ basis elements. For a fixed tail $M_{i+1},\dots,M_r$, differences between possible next matrices lie in the corresponding line intersection in $W_D$ under the identification by $x_i$ modulo $D$. Thus cheap steps have at most $q^H$ options.

If there are no expensive steps, at most $q^{rH}$ tensors occur on a fixed chain. Otherwise first expose the full second and third support spaces at a cost bounded by $16q^{n(s+t)}$. Each expensive matrix now costs at most $q^{st}$ since it lies in their tensor product. Each cheap matrix still costs at most $q^H$ even with the additional restrictions. This bound suffices without a saving on the second and third spaces.

For $b\ge1$, subtracting the orbit exponent from the resulting count gives at most
$$
 -bn+bm/H+bst+rH+r^2+s^2+t^2
            \le -0.98bn+0.14n
$$
for large $n$, ignoring the constant factor $16$. For $b=0$ one instead gets at most $-(s+t)n+rH+r^2+s^2+t^2$. The at most $2^r$ patterns, six permutations and polynomially many choices of dimensions preserve an exponential saving. This proves the estimate.

The same proof applies with either event replaced by any conditioning on the transporter of probability $q^{-o(n)}$. The result rules out a limited class of predictors, including arbitrary postprocessing of a fixed subquadratic collection of linear observations up to the stated threshold. It gives no lower bound for a predictor that reads both inputs fully.
