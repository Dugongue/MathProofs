# Divisors, prescribed generators, Galois images and algorithms

Informal consequences of [OpenAI, Dedekind ERH, Theorem 1.1 and Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). These are historical implications, including ones since strengthened.

1. **Robin.** $\sigma(n)<e^\gamma n\log\log n$ for every $n>5040$. See [Lagarias](https://arxiv.org/pdf/math/0008177).
2. **Lagarias.** For $n\ge1$, $\sigma(n)\le H_n+\exp(H_n)\log H_n$ with $H_n=\sum_{j=1}^n1/j$. [Main criterion](https://arxiv.org/pdf/math/0008177).
3. **Washington and Yang.** The constant $e^\gamma/2$ works in the strict Robin inequality for odd $n\ge18565284664427130919514350125$. [Theorem 1.2](https://arxiv.org/pdf/2008.04787).
4. **Nicolas.** For primorials $N_k$, the differences $(N_k/\varphi(N_k)-e^\gamma\log\log N_k)\sqrt{\log N_k}$ form a bounded sequence. [Small values of the Euler function](https://arxiv.org/abs/1202.0729).
5. **Dudek and Platt.** The last integer counterexample above $e$ to $\pi(x)^2<ex\pi(x/e)/\log x$ occurs at $38\,358\,837\,682$. Here $\pi(x)$ counts primes. [Theorem 1.3](https://arxiv.org/pdf/1407.1901).

## Dirichlet characters and Kummer extensions

6. **Lamzouri, Li and Soundararajan.** Every reduced class modulo $q>3$ contains a prime at most $(\varphi(q)\log q)^2$. [Corollary 1.2](https://arxiv.org/pdf/1309.3595).
7. **Imaginary quadratic fields.** For fundamental $-q$ with $q\ge10^{10}$, the same authors give $\sqrt q/\log\log q\ll h(-q)\ll\sqrt q\log\log q$ with explicit constants in [Corollary 1.3](https://arxiv.org/pdf/1309.3595).
8. **Artin via Hooley.** For every integer $g$ other than $-1$ or a perfect square, the primes with primitive root $g$ have positive relative density $A(g)$. The hypothesis concerns the zeta functions of $\mathbb Q(\zeta_m,g^{1/m})$ for squarefree $m$. [Frei, Koymans and Sofos, introduction](https://arxiv.org/pdf/1804.00573).
9. **Fan and Pollack.** The count up to $x$ is asymptotic to $A(g)\pi(x)$ even with $g$ varying in the permitted set when $\log\log(2|g|)=o(\log x)$. [Theorem 1.1](https://arxiv.org/pdf/2505.05601).
10. **Wagstaff via Moree.** For rational $g\ne0,1,-1$ and integer $t\ge1$, the density for index exactly $t$ is $\sum_{n\ge1}\mu(n)/[\mathbb Q(\zeta_{nt},g^{1/(nt)}): \mathbb Q]$, a rational multiple of Artin's constant. [Theorem 2](https://arxiv.org/pdf/1112.5090).
11. **Frei, Koymans and Sofos.** A sufficiently large odd integer is a sum of three odd primes each having 27 as a primitive root exactly when it is 3 modulo 12. [Corollary 1.2](https://arxiv.org/pdf/1804.00573).

## Applications of number field estimates

12. **Mayle and Wang.** For a non-CM elliptic curve over $\mathbb Q$ of conductor $N$, the mod $\ell$ representation is surjective for primes $\ell>964\log\operatorname{rad}(2N)+5760$. [Theorem 1](https://arxiv.org/pdf/2109.08656).
13. **Chen and Swidinsky.** The threshold improves to $446\log\operatorname{rad}(2N)+2254$. [Theorem 1.7](https://arxiv.org/pdf/2501.00202). Both use number field Chebotarev estimates.
14. **Koiran.** Feasibility of integer polynomial systems over the complex numbers is in the public-coin interactive proof class AM. See [the account and generalization by Ait El Manssour et al.](https://arxiv.org/pdf/2408.13027).
15. **Ait El Manssour, Balaji, Nosan, Shirmohammadi and Worrell.** The parametric problem over an algebraic closure of $\mathbb Q(t_1,\ldots,t_m)$ is in AM under their encoding. [Theorem 1](https://arxiv.org/pdf/2408.13027).

**Consequence for bilinear maps.** Given two arrays of rational structure constants of the same dimensions depending polynomially on parameters, one can test in AM whether the corresponding bilinear maps become isomorphic over that algebraically closed function field. Use matrices $U,V,W$ and impose $W B(e_i,e_j)=C(Ue_i,Ve_j)$ for all basis pairs. Give each matrix an inverse by equations with an auxiliary matrix. The number and size of the equations are polynomial in the dense input size and bilinearity extends the identities to all vectors. Item 15 applies. For fixed integral arrays this tests geometric equivalence, leaving the integral feasibility problem in [the diagonal family](Sections.md) a separate question.
