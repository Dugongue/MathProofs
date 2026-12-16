# Uniform limits of the entire Galois orbit

Fix an embedded number field $K$. Write $G=\operatorname{Gal}(K^{\rm ab}/K)$ with Haar probability measure. For the identity-class marked value at finite level $m$ with all real signs, form the locally constant function

$$
F_m(g)=g(\alpha_m),\qquad g\in G.
$$

The [joint approximation theorem](Joint.md) permits arbitrary finite tests subject to complex conjugation. Here we control every conjugate at once. We classify the limits after division by **one positive real number per level**. The classification uses the nonzero coefficients $b_\chi=b_\chi(1)$ of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1), equations (27) and (37), with characters viewed on $G$. Set $\widehat f(\chi)=\int_G f(g)\chi(g)^{-1}\,dg$.

## Theorem 1. Exact uniform closure along cofinal chains

For $f\in C(G,\mathbf C)$ the following are equivalent.

1. There are moduli $m_j$ forming a divisibility chain cofinal among all integral ideals and positive real $R_j$ with $F_{m_j}/R_j\to f$ uniformly.
2. The mean of $f$ is zero. For every nontrivial character put $z_\chi=\widehat f(\chi)/b_\chi$. Then

$$
z_{\chi^{-1}}=\overline{z_\chi},\qquad
z_\chi\ge0\quad\text{when }\chi^2=1.
$$

The same conditions characterize the continuous functions obtainable by convergence in $L^1$. More generally they characterize the functions in each $L^p(G)$ obtainable by convergence in that norm, $1\le p<\infty$, with equality of functions understood almost everywhere.

**Necessity.** For a character present at level $m$, the Fourier coefficient divided by $b_\chi$ is

$$
\prod_{\mathfrak p\mid m,\ \mathfrak p\nmid\mathfrak f_\chi}
\frac{1-\chi(\mathfrak p)^{-1}/N\mathfrak p}{1-1/N\mathfrak p}.
$$

Otherwise the coefficient is zero. These numbers satisfy the required symmetry and positivity. The trivial coefficient is the constant $b_1$. For any fixed nontrivial character the modulus of its coefficient tends to infinity along **every** cofinal chain. Indeed all factors have modulus at least one. Choose a ray class $h$ on which $\chi$ is nontrivial. The log modulus at primes in this class is

$$
(1-\operatorname{Re}\chi(h))/N\mathfrak p+O((N\mathfrak p)^{-2}).
$$

The reciprocal norms in the class have divergent sum by Chebotarev. Cofinality eventually includes every finite subproduct. Nontrivial characters exist, for example from the cyclotomic tower. Since norm convergence implies convergence of every Fourier coefficient, $R_j\to\infty$ is forced. Thus the limiting mean is zero. In particular the unscaled functions diverge in every one of these norms, including $L^1$.

**Sufficiency at one finite level.** Fix a modulus $m$ and a function $f$ factoring through $G_m$ with the indicated properties. Write $C_\chi=\widehat F_m(\chi)$. For nontrivial characters at this level set $w_\chi=\widehat f(\chi)/C_\chi$. These still have the same symmetry and positivity. Approximate the array arbitrarily closely by arrays with no zero entries, using positive entries at real characters. It suffices to treat one such array. Choose logarithms $u_\chi$ conjugately on inverse pairs and real on real characters, and set $u_1=0$.

By real Fourier inversion there are real $s_h$, $\sum_h s_h=0$, with

$$
\sum_{h\in G_m}s_h(1-\chi(h)^{-1})=u_\chi.
$$

For any sufficiently large $T$, put $t_h=s_h+T/|G_m|$. Now $t_h\ge0$. By the prime deformation argument in [Dense normal generators](Analytic.md), §1, the functions $F_{mb}$ for suitable squarefree $b$ with arbitrarily large prime factors approach

$$
b_1+e^T\sum_{\chi\ne1}C_\chi w_\chi\chi
$$

uniformly on $G$. Indeed the finite list of old multipliers converges as stated there. The sum of the absolute values of the new coefficients tends to zero for fixed $m,T$, independently of the lift of each element of $G_m$. Take $R=e^T$. First choose $T$ large enough to suppress the mean, then choose the fresh primes to approximate the finite sum. In particular one can require $R$ to exceed any specified bound.

**Passage to the limit.** Average $f$ over the kernels of $G\to G_{(j!)}$. The resulting finite functions keep exactly the Fourier coefficients factoring through the corresponding quotient. They converge uniformly for continuous $f$ by uniform continuity, and in $L^p$ for finite $p$ by density of continuous functions and contractivity of averaging. At step $j$ take a common multiple of $(j!)$ and the preceding chosen modulus. The averaged target factors through that larger level and the additional zero coefficients are allowed. Use the finite construction to accuracy $1/j$ with $R_j>j$ there. This proves sufficiency and cofinality. $\square$

## Corollary 2. Uniform escape with two limiting directions

Take any nontrivial quadratic character $\eta$ of $G$. There exists a cofinal chain for which

$$
\sup_{g\in G}\left|\frac{g(\alpha_{m_j})}{R_j}-b_\eta\eta(g)\right|\longrightarrow0 .
$$

In particular even the **smallest** absolute value among the conjugates tends to infinity. The ratio of the largest to the smallest tends to one. Exactly half the conjugates approach each of the two limiting directions after normalization. Indeed the character takes each sign equally often at every sufficiently high level, and $b_\eta\eta$ satisfies the criterion.

## Corollary 3. Approximation and escape on one chain

Fix a countable sequence of automorphisms as in [Joint approximation](Joint.md) and arbitrary complex targets for each finite initial segment. A single cofinal chain can track the targets to error $1/j$ on its odd stages $2j-1$ and exhibit the uniform escape of Corollary 2 on its even stages. At an odd stage apply joint approximation above the preceding level and $(j!)$. At an even stage apply the finite construction to $b_\eta\eta$ above both the preceding level and the conductor of $\eta$, taking $R_{2j}>j$ and normalized error below $1/j$. The two constructions impose no conflicting condition on the next modulus.
