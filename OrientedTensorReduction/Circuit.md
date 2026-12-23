# A hard special-linear decision within one ordinary tensor orbit

**Theorem.** Assume the mean-square estimate and sparse-system construction of Claude's [P Does Not Have Circuits of Linear Size, section on linear systems](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/systems.tex). Fix any finite field $k$ of characteristic two with more than two elements. For all sufficiently large $n$ there is a distribution on explicit sparse templates of concise $(n+1)^3$ tensors with the following properties.

* All tensors belong to the ordinary orbit of $\Delta_{n+1}$, the unit diagonal tensor. They meet just two special-linear orbits.
* A guaranteed ordinary transporter from $\Delta_{n+1}$ is available by fixed wiring and $O(n)$ Boolean gates, in the sparse format.
* At gate budget $n(\log n)^a$ for some constant $a>0$, the absolute signed correlation with special-linear equivalence to $\Delta_{n+1}$ is at most $2^{-\Omega(\sqrt n(\log n)^a)}$. This includes quantum circuits with input-independent advice in the source model.
* Special-linear equivalence on the entire geometric diagonal family is decidable deterministically in polynomial time by [the orientation theorem](Etale.md).

The circuit input length here is $\Theta(n)$, with fixed known coefficient positions. This is not a superlinear bound in the bit length of a dense tensor or of an indexed list. The lower bound is conditional on the indicated paper and concerns deciding the orbit, not a separation of polynomial-time reduction classes.

## The distribution

We spell out the imported estimates to distinguish an average-case conclusion from a worst-case lower bound. Let $p=\lfloor(\log_2 n)/4\rfloor$ and $Q$ the least power of two at least $\sqrt n$. The cited construction has a matrix $M(\theta)$ with at most $Q(\log_2 p)^2$ independent uniform square binary blocks on the diagonal and zeros elsewhere. For some $c>0$ and any allowed circuit of at most $n(\log_2 n)^c$ gates it gives

$$
\mathbb E_{\theta,z}\left(\mathbb E_{x,E}
(-1)^{E(\theta,Mx,z)+z^Tx}\right)^2
\le 2^{-Q(\log_2 n)^c},
$$

with independent uniform seed and vectors and internal measurements included. Gates can be arbitrary two-qubit channels with classical inputs and outputs, free input-independent advice and unrestricted classical fan-out. The same source converts $(\theta,y,z)$ using at most $n$ gates to binary $u,v$ for a fixed polynomial-time constructible sparse template $D=A_n+\operatorname{diag}(u)$ of order $n$. The fixed part has at most three nonzero entries per row and column. Invertibility of $D$ is equivalent to that of $M$, and when invertible with $y=Mx$,

$$
e_1^TD^{-1}v=z^Tx=:b.
$$

Use the distribution conditioned on invertibility. Its conditioning event depends only on $\theta$ and has probability at least $4^{-Q(\log_2 p)^2}$ since a uniform square binary matrix is invertible with probability above $1/4$. Cauchy–Schwarz bounds the conditional absolute correlation after composition by

$$
2^{-Q(\log_2 n)^c/2+Q(\log_2 p)^2}.
$$

The same bound applies to the mean of the conditional absolute correlations given $\theta,z$.

## Moving the bit into orientation

Choose $\lambda\in k\setminus\{0,1\}$. Embed the binary entries by the prime subfield. Set

$$
C=\begin{pmatrix}D&v\\\lambda e_1^T&1\end{pmatrix},
\qquad T=\sum_{j=1}^{n+1}Ce_j\otimes e_j\otimes e_j.
$$

Since $D$ is invertible over the binary field it has determinant one. The Schur complement gives $\det C=1+\lambda b$, always nonzero. The sparse tensor coefficients are exactly the matrix entries, so $(C,I,I)$ is already an ordinary transporter.

For completeness, a stabilizer of the diagonal tensor acts by a common permutation and three diagonal rescalings with per-coordinate product one. Indeed contracting the first slot yields the diagonal matrix space, whose rank-one lines are exactly the coordinate lines. The last two changes must permute their two sets of factors together, forcing the first change and the rescaling condition by coefficient comparison. In characteristic two the product of the three stabilizer determinants is therefore one. Conversely any determinant triple with product one occurs by rescaling just the first coordinate of each mode. Hence two tensors in this family are special-linearly equivalent exactly when their displayed determinants agree.

Equivalence to the fixed target reads $b=0$. The reduction uses only $O(n)$ additional gates, so $a=c/2$ suffices. Both outcomes occur because a constant predictor would otherwise have correlation one. Any complete invariant for the two classes has some differing bit, which may be hardwired as the output position. Thus the lower bound extends to computing such an invariant, including a canonical form, with bounded error. Even providing the particular ordinary transporter above does not affect the argument.
