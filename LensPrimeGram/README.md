# Recovering all bounded-degree count identities from prime fields

Consider a list of marked line pencils, or a list of four-dimensional marked extension problems as constructed below. For example, can one count always be the sum of two others over **every** finite field of good characteristic? Which quadratic identities hold among all the counts at once?

We give an explicit prime cutoff for recovering the complete space of such identities. We use only the counts over prime fields up to the cutoff, even though the conclusion covers all extension degrees. Recovery tolerates arbitrary errors at a set of primes of bounded total weight. The coefficient sizes of the sought identities do not enter the cutoff.

**Status.** Written proof conditional on the Dedekind extended Riemann hypothesis (ERH) asserted in [OpenAI, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). The geometric encodings and the exact Gram criterion are unconditional. The ERH input bounds the primes needed to reconstruct the Gram matrix from measurements.

## The observation theorem

Take monic separable $f_1,\ldots,f_m\in\mathbb Z[t]$ of positive degrees at most $d$. Write $a_i(q)$ for the number of distinct roots over $\mathbb F_q$. Fix a positive integer $M$ divisible by every absolute polynomial discriminant and allow any extra exclusions. Good primes are those not dividing $M$. For $k\ge1$ let

$$
 D=d^{2k},\qquad H=1+\lfloor\log_2 M\rfloor,\qquad B=D(1+2kH),\qquad x=(512B)^2.
$$

Let $v(z)$ be the column of all monomials in $m$ variables of total degree at most $k$, including $1$. From the observed count vectors $a(p)$ compute

$$
 A=\frac1x\sum_{\substack{p\le x\\p\nmid M}}
 2(1-p/x)\log p\ v(a(p))v(a(p))^{\mathsf T}.
$$

Round each entry to the nearest integer, obtaining $G$.

**Theorem.** Under ERH, $\ker_{\mathbb Q}G$ consists exactly of coefficient columns $c$ for which

$$
 c^{\mathsf T}v(a(p^e))=0
 \qquad\text{for every good prime }p\text{ and every }e\ge1.
$$

The same kernel results if the identity is required only at all but finitely many good primes in degree one. One may replace the data at any set of primes of total weight $\sum 2(1-p/x)\log p\le x/(8D)$ by arbitrary vectors in $[0,d]^m$. Entrywise numerical error at most $1/8$ in the resulting matrix before rounding is also allowed.

For fixed $k$, reconstruction takes deterministic polynomial bit time for explicit dense integer polynomials and binary $M$. Enumerating the primes and trying all residues is already polynomial at this cutoff. For example, compute logarithms to prescribed precision by reducing the argument by powers of two into $[1,2]$ and using the series for $2\operatorname{arctanh}((t-1)/(t+1))$ there. Absolute error $1/(32D)$ in each logarithm contributes at most $1/16$ to each matrix entry by bounding the number of terms by $x$. Rational linear algebra on the rounded entries finishes the computation.

## Why rounding works

Let $\Gamma$ be the Galois group of a common splitting field, and $\Omega_i$ the root set of $f_i$. Define $b_i(g)=|\Omega_i^g|$. The exact matrix we recover is

$$
 G_* = |\Gamma|^{-1}\sum_{g\in\Gamma}v(b(g))v(b(g))^{\mathsf T}.
$$

An entry indexed by exponents $\alpha,\beta$ is the orbit count on $\prod_i\Omega_i^{\alpha_i+\beta_i}$ by Burnside averaging, hence integral. Its value is also the number of field factors of the rationalization of the order

$$
 R=\bigotimes_i (\mathbb Z[t]/(f_i))^{\otimes(\alpha_i+\beta_i)}
$$

over $\mathbb Z$, with empty product $\mathbb Z$. Indeed the geometric points of this finite étale rational algebra are exactly the indicated tuples. Write $N=\operatorname{rank}R\le D$. The tensor trace pairing is a Kronecker product, so

$$
 L=\log|\operatorname{disc}R|
 =\sum_i(\alpha_i+\beta_i)\frac{N}{\deg f_i}\log|\operatorname{disc}f_i|
 \le 2kDH.
$$

At each good prime $R$ is locally maximal and unramified. Its maps to $\mathbb F_p$ count exactly the degree-one prime ideals above $p$ across its number field factors. Their number is precisely the corresponding entry of $v(a(p))v(a(p))^{\mathsf T}$. The sum of the logarithms of the absolute field discriminants is at most $L$ by the index formula. Thus all analytic estimates involve only fields of degrees at most $D$.

For detail, let $K$ have degree $n$ and absolute discriminant $\Delta$. Under ERH, [Grenié and Molteni, Theorem 1.1](https://arxiv.org/pdf/1312.4465#page=3) gives for $x\ge3$

$$
 \left|\frac2x\sum_{\mathrm N\mathfrak p^j\le x}
 (x-\mathrm N\mathfrak p^j)\log\mathrm N\mathfrak p-x\right|
 \le 40\sqrt{x}(n+\log\Delta),
$$

where $j\ge1$ and $\mathfrak p$ runs over prime ideals. This loose bound follows by dropping the negative terms in their first integrated estimate and using $\log x\le\sqrt x$. Their separate rational-field bound also fits it.

For any fixed rational prime power $p^a$ with $a\ge2$, the contribution to the normalized sum inside the absolute value is at most $2n\log p$. Indeed each prime ideal over $p$ contributes for at most one $j$, and the residue degrees sum to at most $n$. The elementary bound $\theta(y)=\sum_{p\le y}\log p\le4y$ follows by bounding primes in $(u,2u]$ by the prime divisors of $\binom{2u}{u}$ for dyadic integers $u$ and rounding $y$ up to a power of two. Thus

$$
 \sum_{a=2}^{\lfloor\log_2 x\rfloor}\theta(x^{1/a})
 \le4(\sqrt x+x^{1/3}\log_2 x)\le20\sqrt x,
$$

using $\sup_{x\ge1}x^{-1/6}\log_2x=6/(\exp(1)\log 2)<4$. Removing these powers costs at most $40n\sqrt x$. Removing degree-one primes dividing $M$ costs at most $2n\log M$.

After adding over the factors and dividing by $x$, the absolute entry error relative to $G_*$ is bounded by

$$
 \frac{80(N+L)}{\sqrt x}+\frac{2N\log M}{x}
 \le \frac{80}{512}+\frac{2}{512^2}<\frac16.
$$

Bad measurements contribute at most $1/8$ more, since each unweighted product lies between zero and $D$. Including the numerical allowance still leaves strict error below $1/2$. This proves $G=G_*$.

The quadratic form of $G_*$ averages the squares of $c^{\mathsf T}v(b(g))$. Its kernel is exactly vanishing on the full group. Good-prime counts in degree $e$ are $b(\operatorname{Frob}_p^e)$ by separability and reduction. Conversely a polynomial vanishing at almost every degree-one observation has zero average square in the limit, by the same estimate with $x$ tending to infinity. Equivalently use the unconditional Chebotarev theorem, which supplies every conjugacy class infinitely often. This completes the proof.

Rounding the Gram entries is essential to the argument. We do not require the measured rows to span the full observation space. Moreover, if a rational polynomial fails the identity test, it fails for a positive density of degree-one primes by Chebotarev. A failure of an identity need not specify a particular violating prime below the reconstruction cutoff.

## Two geometric interpretations of the same data

**Marked lines.** Suppose $f$ has degree $r\ge3$ and include $r$ in the excluded factors of $M$. Put $F(X,Y)=Y^rf(X/Y)$. On the smooth surface

$$
 F(X,Y)=U^r-V^r
$$

count lines through $[0:0:1:1]$. Smoothness follows from separability, Euler’s identity and the two derivatives in $U,V$. Every such line is in the tangent plane $U=V$ and is specified by a direction $[X:Y]$ annihilating $F$. Monicity rules out $Y=0$. Thus the marked count is $a(q)$. This uses only a pencil, a special case of the project’s line constructions inspired by [Ganz’s realization theorem](https://hexagonmath.org/2612.00619v1).

**Manin extension classes.** Here is a direct four-dimensional model using the Whitehead pairing in [Manin’s extension method](https://arxiv.org/abs/2007.10632). For $K=\mathbb F_q$ let $Y_K$ be the homotopy fibre of the cup product map

$$
 K(K,2)\times K(K,2)\longrightarrow K(K,4),
$$

where $K(K,j)$ denotes an Eilenberg–Mac Lane space of the additive group. The coefficient multiplication is field multiplication. The fibre has $\pi_2=K^2$, $\pi_3=K$ and $\pi_4=0$ by the exact sequence. Its Whitehead pairing is $[(u,v),(u',v')]=uv'+u'v$, choosing the sign of the output identification. Indeed pull the cup product back along the two classes on $S^2\times S^2$. Its top coefficient is the displayed expression because the two individual squares vanish. The attaching map of the product’s top cell is the Whitehead product, so this obstruction computes the bracket.

Mark a wedge of two 2-spheres by $a=(1,0)$ and $b=(0,1)$. For each wire of a circuit evaluating $f(t)$ add two 2-spheres $U,V$. Impose $[a,U]=[V,b]=0$ and $[U,b]=[a,V]$ by attaching 4-cells along the indicated brackets or differences. They set $U=(z,0)$ and $V=(0,z)$ for one wire value $z$. Implement addition by adding the brackets $[U,b]$, multiplication by $[U_i,V_j]$, and an integer constant $c$ by $c[a,b]$, in each case equating the expression to the output bracket. Force the final bracket to vanish. These are integer attaching maps independent of the field. Each root determines every wire uniquely. On the wedge the choices up to homotopy relative to the marking are exactly the sphere classes. A zero obstruction admits a filling unique up to homotopy relative to the boundary since $\pi_4=0$, and wedge homotopies extend by cofibration. Hence the relative extension count is exactly $a(q)$.

The recovery theorem therefore applies even to a mixture of these two types of counts. The marked sources are fixed as the coefficient field changes.

## What the counts can miss

Take the two degree-six polynomials

$$
 (t^2-2)(t^2-3)(t^2-6),\qquad
 t(t-1)(t^4-10t^2+1).
$$

Their counts agree over every good finite field. On the biquadratic Galois group the first root set is three two-point orbits, one for each nontrivial quadratic character. The second is two fixed points and one regular orbit, since the quartic has roots $\pm\sqrt2\pm\sqrt3$. Each action has six fixed points at the identity and two at every other element. Yet only the second polynomial has rational roots. The two line pencils have equal counts over all good finite fields and different counts over the rationals.
