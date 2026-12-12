# Binary forms and lines on surfaces

At $p=31$ the smooth cubic surface $x^3-2y^3=u^3-v^3$ contains the line $x=4y,\ u=v$. Replacing $2$ by $3$ leaves the rational point $[0:0:1:1]$ in place but removes **every** rational line. Indeed $3^{10}\equiv25\pmod{31}$, so $3$ is not a cube. The following results explain why testing one pencil detects even the lines outside it, how small a prime can distinguish two surfaces, and how hard it is to produce a line.

These are informal proofs. The geometric correspondence and computational reductions are unconditional. The quantitative prime bound assumes the Dedekind extended Riemann hypothesis (ERH) asserted in [OpenAI, Theorem 1.1, December 12 release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). The last algorithmic corollary separately uses a stated factoring theorem.

## A pencil that detects every line

For a monic separable polynomial $f$ of degree $d\ge3$ over a field $k$ of characteristic prime to $d$ or zero, set

$$
X_f\ \subset\ \mathbf P^3_k,\qquad F(x,y)=u^d-v^d,\qquad F(x,y)=y^df(x/y).
$$

**Theorem 1.** The surface is smooth. Its scheme of lines through $P=[0:0:1:1]$ is $\operatorname{Spec} k[t]/(f)$. Over every extension $L/k$ one can recover a root in $L$ from **any** $L$-line on $X_f$ by linear algebra.

**Proof.** A nonzero common zero of the two partials of $F$ would be a multiple projective root by Euler's identity. The other two partials force $u=v=0$, proving smoothness. Every line through $P$ lies in the tangent plane $u=v$. In the pencil of directions $[x:y]$ there, the remaining equation on a direction is precisely $F(x,y)=0$, by comparing coefficients on the line. This computation works over arbitrary test algebras. Monicity excludes $y=0$, giving the claimed scheme. A root $a$ gives the line $x=ay,\ u=v$.

Conversely, represent a line by a two-dimensional subspace $W$ and project to the $(u,v)$-plane. If the kernel is nonzero it supplies a nonzero $(x,y,0,0)$ on the line. If the projection is an isomorphism, $W$ is the graph of a linear map $A$ with $F(A(u,v))=u^d-v^d$ identically. Rank at most one would make the left side zero or a scalar times a power of one linear form. The right side has $d$ distinct geometric roots. Hence $A(1,1)$ is nonzero and gives a root. In both cases divide $x$ by $y$. This proves the claim for lines as subschemes, including over small finite fields. $\square$

This construction specializes the point-to-line question in [Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*](https://hexagonmath.org/2612.00619v1). Only the marked pencil realizes the specified scheme here. The two projection cases are the root and graph lines of [Boissière and Sarti, Theorem 3.1](https://arxiv.org/abs/math/0606100). The rational root $[1:1]$ on the right makes the graph case useful for extraction.

## Small primes separating two surfaces

Let $g,f\in\mathbf Z[t]$ be monic of degrees $m,d\ge3$, with $g$ irreducible over $\mathbf Q$ and $f$ irreducible over $E=\mathbf Q[t]/(g)$. Write $D_g,D_f$ for the absolute polynomial discriminants. Let $M$ be any positive multiple of $mdD_gD_f$, so extra excluded primes are allowed. Put

$$
B=md^2+d^2\log D_g+md\log D_f.
$$

**Theorem 2 (ERH).** There is a prime

$$
p\nmid M,\qquad p\ll B^2+md^2\log M
$$

such that $X_g$ has an $\mathbf F_p$-line and $X_f$ has none. The implied constant is absolute and effective. The same separation holds over $\mathbf Q_p$. The proof requires ERH only for fields of degrees at most $md^2$.

**Proof.** Let $a_p,b_p$ count the roots of $f,g$ modulo $p$. Consider the signed test

$$
T_p=b_p(a_p-1)(a_p-d).
$$

It is positive exactly at the desired primes and nonpositive elsewhere. We evaluate it by counting roots in three finite étale algebras. This adapts the second-moment method in [Lucia's answer on the least prime without a root](https://mathoverflow.net/a/145732) and [Bellaïche, §5.2](https://arxiv.org/abs/1308.1022). Weighting by $b_p$ imposes the positive incidence condition. Tensor products of orders let us use only Dedekind zeta functions.

Write $R_h=\mathbf Z[t]/(h)$ and $R_j=R_g\otimes_{\mathbf Z}R_f^{\otimes j}$ for $0\le j\le2$, where $R_0=R_g$. Let $r_j$ count the field factors of its rational algebra. Their total degree is $n_j=md^j$. The tensor trace matrix is a Kronecker product, so

$$
\log|\operatorname{disc}R_j|=L_j=d^j\log D_g+jmd^{j-1}\log D_f.
$$

The product of the absolute field discriminants divides the absolute order discriminant by the index formula. Away from $M$ the orders are maximal locally, and the total number of degree-one primes over $p$ in these fields is exactly $b_pa_p^j$, by counting maps to $\mathbf F_p$.

For $x\ge3$ use $w_x(p)=2(1-p/x)\log p$ on primes up to $x$. We have

$$
\sum_{\substack{p\le x\\p\nmid M}}w_x(p)b_pa_p^j
=r_jx+O\big(\sqrt x(n_j+L_j)+n_j\log M\big).
$$

Indeed [Grenié and Molteni, Theorem 1.1](https://arxiv.org/abs/1312.4465) gives the first integrated prime-ideal estimate for each field $K$. Multiplying by $2/x$ gives main term $x$ and error $O(\sqrt x([K : \mathbf Q]+\log|D_K|))$ including prime powers. For each rational prime power $p^e$ with $e\ge2$, the total contribution is bounded by $2[K : \mathbf Q]\log p$, by summing residue degrees over primes above $p$. The sum of $\log p$ over these powers is $O(\sqrt x)$ by Chebyshev's bound, summing over exponents through $\log_2 x$. Removing the remaining primes dividing $M$ costs at most $2n_j\log M$ across the fields.

By hypothesis $r_0=r_1=1$. Over $K=E[t]/(f)$ the polynomial $f$ has a linear factor and a nonconstant coprime complement. Thus $R_2\otimes\mathbf Q=K[t]/(f)$ has $r_2\ge2$. Combining the estimates with coefficients $1,-(d+1),d$ in descending order gives

$$
\sum_{\substack{p\le x\\p\nmid M}}w_x(p)T_p
=(r_2-1)x+O\big(\sqrt x B+md^2\log M\big).
$$

At a sufficiently large absolute constant times the proposed bound the sum is positive. Theorem 1 now gives separation. Hensel lifting supplies the positive local line, while any $\mathbf Q_p$-root of a monic integral polynomial would reduce to a root modulo $p$. $\square$

In the opening example $g=t^3-2$ and $f=t^3-3$ meet the hypotheses. The prime $2$ ramifies in the first cubic field by Eisenstein and does not divide the second polynomial discriminant. A root of $f$ in the first cubic field would identify the fields by degree.

**Algorithmic consequence.** On these promised inputs, under ERH one can find a separating prime and a line deterministically in polynomial bit time in the dense input lengths and $\log(2M)$. Enumerate primes avoiding $M$ and evaluate both polynomials on all residues. The discriminant bit lengths are polynomial by the determinant formula and Hadamard's inequality. Theorem 2 bounds the numerical value of the first successful prime by a polynomial. This procedure needs no factoring hypothesis.

## Extracting a line at a supplied large prime

**Theorem 3.** Over prime fields with the prime given in binary, finding any rational line on a promised soluble $X_f$ and completely factoring dense univariate polynomials are equivalent under deterministic polynomial-time Turing reductions. Existence alone is decidable in deterministic polynomial time by computing $\gcd(f,t^p-t)$ via modular powering.

**Proof.** Factoring gives a root and hence a line. Conversely we first extract one root of any nonconstant squarefree split polynomial $h$. For degree one use division. If $p\le\max(3,\deg h)$ test every residue. For larger $p$ and degree at least three, apply the line oracle to $X_h$ and use Theorem 1. For degree two choose $c$ with $h(t)$ and $h(t-c)$ coprime. Only zero and the two nonzero root differences can fail, so four trials suffice. Their product is squarefree split of degree four. From the returned root either take it directly or subtract $c$. Every query satisfies the promise.

For completeness, let $H$ be a monic squarefree input. In $A=\mathbf F_p[t]/(H)$ find the fixed space of Frobenius by linear algebra and modular powering. By the Chinese remainder theorem it is a product of one copy of $\mathbf F_p$ per irreducible factor. Dimension one certifies irreducibility for nonconstant $H$. Otherwise take a nonscalar fixed element $z$. Its minimal polynomial, found by the first dependence of its powers, is squarefree split with at least two roots. Extract one root $a$ as above. Then $\gcd(H,z-a)$ is a proper nonconstant factor. Recurse on both parts. For repeated factors, if the derivative vanishes take the coefficientwise $p$-th root by dividing exponents by $p$ and multiply output multiplicities by $p$. Otherwise $H/\gcd(H,H')$ is squarefree, containing once the factors of multiplicity prime to $p$. Factor this quotient and recurse on the gcd, ignoring constants. Each split preserves the total degree budget, and taking a $p$-th root decreases it. Leading coefficients are recorded separately. All operations have polynomial bit cost. $\square$

Consequently the uniform deterministic bound stated in [OpenAI, *Deterministic Polynomial Factorization over Prime Fields*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Deterministic-Polynomial-Factorization-over-Prime-Fields-October-4-2026/Deterministic-Polynomial-Factorization-over-Prime-Fields.pdf) implies deterministic polynomial-time line extraction in this family even at a supplied large prime.
