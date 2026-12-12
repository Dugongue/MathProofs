# A sharp decoding radius for noisy real data with modular matrix checks

An integer signal travels through a real channel. A second device sends the matrix of its negacyclic convolution modulo several primes. Each matrix can suffer an arbitrary low-rank disturbance, as when an unknown vector is added in different proportions to all columns. How much real noise can the combined observations tolerate?

## Exact result

Take a power of two $n\ge4$, an integer vector $u\in\mathbb Z^n$ and its multiplication matrix $C(u)$ in the power basis of $\mathbb Z[x]/(x^n+1)$. Identify vectors with their coefficient polynomials. The observations are

$$
y=u+e,\qquad B_p=C(u)\bmod p+E_p,\qquad
\|e\|_2\le R,\quad \operatorname{rank}_{\mathbb F_p} E_p\le t_p .
$$

The primes are distinct and finite in number. The $E_p$ need not be convolution matrices. Put

$$
D=\prod_p p^{\max(0,n-2t_p)/n}.
$$

**Theorem.** If $2R<D$, at most one signal fits the observations. If every $t_p=n/4$ and each prime in the list has a representation $p=a^2+b^2$ or $p=a^2+2b^2$, the threshold is exact for lists of odd primes. There exist ambiguous observations at $2R=D=\sqrt{\prod_p p}$.

**Proof of uniqueness.** Two candidates have difference $h$ with $\|h\|_2\le2R$ and modular ranks of $C(h)$ at most $2t_p$. For $h\ne0$, the determinant is nonzero since $x^n+1$ is irreducible over the rationals by Eisenstein at 2 after shifting $x$ by 1. A rank drop of $k$ modulo $p$ forces divisibility of the determinant by $p^k$. Indeed, an invertible row transformation modulo $p$ creates $k$ zero rows. Its integer lift has determinant coprime to $p$, and each of those rows contributes a factor $p$. The columns are signed shifts of $h$, so Hadamard's inequality gives

$$
D^n\le|\det C(h)|\le\|h\|_2^n\le(2R)^n.
$$

**Proof of sharpness.** Write $z=x^{n/4}$, so $z^4=-1$. The involution $x^*=x^{-1}$ corresponds to matrix transpose. For each prime take the factor $f_p=a+bz^2$ in the first case and $f_p=a+b(z+z^3)$ in the second. Since $z^2$ and $z+z^3$ are skew under the involution and square to $-1$ and $-2$, respectively, $f_p^*f_p=p$. Thus $h=\prod_p f_p$ satisfies

$$
C(h)^\top C(h)=D^2I.
$$

In particular $\|h\|_2=D$, and modulo each prime the column space is contained in its own orthogonal complement, hence has dimension at most $n/2$. Split the modular matrix as a sum $U_p+V_p$ of two matrices of ranks at most $n/4$ by grouping rank-one summands. Then $y=h/2$, $B_p=U_p$ fit both signals $0,h$, with errors $U_p,-V_p$ respectively. This proves the endpoint claim.

For $n=4$ and primes $3,5$, take $h=(1+x+x^3)(2+x^2)=2+x+x^2+3x^3$. The exact critical radii for no checks, only 3, only 5, and both are $1/2,\sqrt3/2,\sqrt5/2,\sqrt{15}/2$. In particular the two checks together guarantee uniqueness at radius $3/2$, where either alone admits ambiguity. This is an information-theoretic guarantee. It does not optimize transmission cost or decoding time.

## Origin and prior art

The transfer from [arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/README.md) is to compare simultaneous local errors on one object. Here its determinant converts each modular rank defect into divisibility, while real error controls its size. The proof is elementary and independent of the preprint's validity.

The [multimodular Hadamard test](https://flintlib.org/doc/algorithms/linear-algebra/multimodular.html), [rank-metric space-time codes](https://arxiv.org/abs/1605.05716), [Chinese remaindering with errors](https://www.wisdom.weizmann.ac.il/~oded/PSX/crt.pdf), and [linearized polynomial remainder codes](https://arxiv.org/abs/2505.15720) are close antecedents. The proposed contribution is the exact joint radius for this channel and its explicit endpoint witnesses. The targeted search did not establish priority.
