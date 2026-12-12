# Nearly minimal lists of small primes covering all ideal classes

A list of $k$ prime ideals has at most $2^k$ products using each prime at most once. To reach a group of $h$ classes requires $k\ge\log_2 h$. **Any fixed factor above this lower bound suffices with high probability** for a random list from the small primes specified below. One can even remove a positive fraction of the list after seeing it. In the ordinary class group this yields a single squarefree rational integer that makes *every* integral matrix over the field's integers factor through its field rank.

**Input and previous work.** This applies [Jao, Miller and Venkatesan, Theorem 1.1 and Remark 1.2(a)](https://arxiv.org/pdf/0811.0647#page=3) using the hypothesis on finite-order Hecke characters supplied by [OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). The input prime estimates are the only use of the December manuscript.

[Bisson and Sutherland, §4.1](https://arxiv.org/pdf/1101.0564#page=6) conjectured coverage and near-uniformity for a specific initial sequence of prime ideals of an imaginary quadratic order. We prove a random-list version of both assertions, with a larger pool and prescribed tolerance to deletions. Their deterministic initial sequence remains outside the result. We make no claim of priority or independent certification.

## The random list

Fix the degree of the number field $K$. Write $\mathfrak m$ for an integral modulus at the finite places, $q=|\operatorname{disc}K|N\mathfrak m$, and let $G$ be any quotient of the narrow ray class group modulo $\mathfrak m$. Put $h=|G|$ and let $h\to\infty$. Fix $\epsilon>0$. The pool consists of the primes $\mathfrak p$ coprime to $\mathfrak m$ with **rational prime** norm at most
$$
x=(\log q)^2(\log\log q)^{2+\epsilon}.
$$
Take $k=\lceil d\log_2 h\rceil$ independent uniform draws from this pool, conditioning on distinct rational norms. Here $d>1$ is fixed.

Choose $0\le\eta<1/2$ and write $H_2(\eta)=-\eta\log_2\eta-(1-\eta)\log_2(1-\eta)$ with $H_2(0)=0$. Suppose
$$
\Delta=d(1-\eta)-1-dH_2(\eta)>0 .
$$
For example $d=2$ permits $\eta=1/16$. For a surviving set of positions $J$ let $\mu_J$ be the distribution on $G$ of the product of a uniformly random subset of those positions, including the empty subset.

**Theorem.** With probability tending to one, the following hold simultaneously for every deletion of at most $\lfloor\eta k\rfloor$ positions.

1. Every class occurs as a subset product of the survivors.
2. For any fixed $0<c<\Delta/2$, the total variation distance from $\mu_J$ to the uniform distribution is at most $h^{-c}$.
3. For any fixed $0<\rho<\Delta$, every class has at least
$$
\frac{2^{|J|}}{2h^{1+dH_2(\eta)+\rho}}
$$
representations by subsets of $J$.

Here $c,\rho$ are fixed before taking the limit. For no deletions, the third assertion loses at most $2h^\rho$ compared with the average multiplicity, for arbitrarily small fixed $\rho>0$. If $\Delta>1$, one also has
$$
\max_{g\in G}|h\mu_J(g)-1|\le h^{-c'}
$$
for any fixed $0<c'<(\Delta-1)/2$ simultaneously for all these deletions.

## The prime estimate

Let $Y$ denote the class of an unconditioned draw and $P$ the pool size. The cited graph theorem, equations (1.5) and (1.6), uses the multiset of classes together with their inverses. Applied to our quotient it gives
$$
P=\operatorname{li}(x)+O_{[K: \mathbb Q]}(\sqrt x\log(xq)),\qquad
\lambda:=\max_{\chi\ne1}\left|\mathbb E\operatorname{Re}\chi(Y)\right|
\ll \frac{\sqrt x\log(xq)}{P}.
$$
Here the constants depend only on the fixed degree. The real part appears because the inverse class contributes the conjugate. With this choice of $x$, the error relative to $\operatorname{li}(x)$ is $O((\log\log q)^{-\epsilon/2})$. Hence $\lambda=o(1)$ and $P\gg (\log q)^2(\log\log q)^{1+\epsilon}$.

We have $\log h=O(\log q)$. Indeed the narrow ray class number is at most $2^{[K: \mathbb Q]} N\mathfrak m$ times the ordinary class number by the ray class exact sequence. Minkowski gives an ideal of norm $O_{[K: \mathbb Q]}(\sqrt{|\operatorname{disc}K|})$ in each ordinary class. The count of ideals of norm at most $Z$ is at most $Z^2\zeta_K(2)\le Z^2\zeta(2)^{[K: \mathbb Q]}$. Thus the probability that two draws have equal rational norm is at most $\binom{k}{2}[K: \mathbb Q]/P=o(1)$ by a union bound. It suffices to prove the result for independent draws and then condition.

## From small average bias to full coverage

Write the group multiplicatively. For independent draws $Y_1,\ldots,Y_s$, let $\mu$ denote the subset distribution conditional on the list. Character orthogonality gives
$$
V(\mu):=h\sum_{g\in G}(\mu(g)-1/h)^2
=\sum_{\chi\ne1}\prod_{i=1}^s\left|\frac{1+\chi(Y_i)}2\right|^2.
$$
Since $|1+z|^2/4=(1+\operatorname{Re}z)/2$ on the unit circle,
$$
\mathbb E V(\mu)\le h\left(\frac{1+\lambda}{2}\right)^s .
$$
The total variation distance is at most $\sqrt{V(\mu)}/2$ and the maximum relative deviation at most $\sqrt{hV(\mu)}$. The number of possible deletions is at most $2^{kH_2(\eta)}=h^{dH_2(\eta)+o(1)}$ by the binary entropy bound. For each survivor set $s\ge d(1-\eta)\log_2 h$, so Markov's inequality and a union bound give the claimed distribution estimates.

A small average error by itself can leave some classes unrepresented. To deal with this, expose a list in two stages. If the current missing set is $A$ of density $a$, one further draw $Y$ leaves the missing set $A\cap YA$. The expected new density satisfies
$$
\mathbb E\big[|A\cap YA|/h\mid A\big]\le a^2+\lambda a(1-a).
$$
Indeed expand the indicator in characters using the uniform inner product. The trivial term contributes $a^2$, the remaining squared Fourier coefficients sum to $a-a^2$ and only the real parts of the eigenvalues contribute.

Fix a deletion pattern. Take the first
$$
s_0=\left\lceil(1+dH_2(\eta)+\rho/2)\log_2 h\right\rceil
$$
survivors. Their missing density is at most $V(\mu)$ since each missed class contributes $1/h$ to it. Thus with failure probability at most $h^{-dH_2(\eta)-\rho/4+o(1)}$ the missing density is at most $h^{-\rho/4}$. Now use survivors up to position
$$
s_1=\left\lceil(1+dH_2(\eta)+\rho)\log_2 h\right\rceil
$$
in the surviving list. There are enough since $\rho<\Delta$. Missing density never increases. Conditional on success in the first stage, the expected number of classes still missing is at most
$$
h\left(h^{-\rho/4}+\lambda\right)^{s_1-s_0}.
$$
This is smaller than $h^{-A_0}$ for every fixed $A_0>0$ eventually, because the base tends to zero and $s_1-s_0$ grows proportionally to $\log h$. A union bound over all deletions proves coverage by those first $s_1$ survivors. For every subset of the remaining $|J|-s_1$ positions a target class can be completed using the first $s_1$. These completions are distinct, proving the multiplicity assertion.

## Three arithmetic consequences

**Simultaneous integral factorization.** Take $G=\mathrm{Cl}(\mathcal O_K)$ with trivial finite modulus. For any surviving list put
$$
t_J=\prod_{i\in J}N\mathfrak p_i .
$$
It is a squarefree rational integer at most $x^k$. On the event in the theorem, for **every** integral matrix $M$ of any shape and field rank $r$, $t_JM$ is a sum of $r$ integral outer products. The same list works simultaneously for all $M$ and all the stated deletions.

To see this write $R=\mathcal O_K$ and let $Q$ be the saturation of the column module of $M$ in the target free module. For $r>0$, write $Q\simeq R^{r-1}\oplus I$ by [Steinitz classification, Conrad, Theorems 6 and 10](https://kconrad.math.uconn.edu/blurbs/gradnumthy/relativeintandidealclasses.pdf). For every subset ideal $\mathfrak a$ in the inverse class of $I$, form the free lattice $W=R^{r-1}\oplus\mathfrak a I$ inside this fixed splitting. As $\mathfrak a\mid t_J R$, the lattice contains $t_JQ$. Write the columns of $t_JM$ in a basis of $W$ to obtain the factorization. Different subsets give different ideals and hence different middle lattices, which remain distinct under changes of the middle basis. Thus the same multiplicity lower bound applies to these factorization orbits for every positive-rank input. Rank zero needs no products. The lower bound $\log_2 h$ concerns covering by the selected subset ideals. A single rational prime may split into several ideals, so the argument gives no matching lower bound on the number of rational factors of a universal scalar.

**Imaginary quadratic orders.** For an order of conductor $f$, take the quotient onto the proper invertible ideal class group from the ray group with finite modulus $f\mathcal O_K$. Then $q$ is the absolute order discriminant. This quotient and the action of prime ideals on complex elliptic curves with that endomorphism ring are described in [Jao, Miller and Venkatesan, Proposition 3.1 and proof of Theorem 3.2](https://arxiv.org/pdf/0811.0647#page=11). Hence from any starting class every other class can be reached by applying a subset of the surviving prime ideal actions in list order. The norms used in a path are distinct. This is an existence and counting statement, with no efficient inversion claim.

**Ordinary congruences.** Take $K=\mathbb Q$ and the narrow ray group for modulus $m$, giving $G=(\mathbb Z/m\mathbb Z)^\times$. The very same list of $\lceil d\log_2\varphi(m)\rceil$ distinct small primes supplies a squarefree representative of every invertible residue class by a divisor of its product. This treats arbitrary $m\to\infty$. For related unconditional questions on smooth squarefree representatives see [Munsch and Shparlinski, Theorem 1.1](https://arxiv.org/pdf/1710.04705#page=3) and [Martin and Parvardi, §1](https://arxiv.org/pdf/2008.10198#page=1). The size bound here applies to each prime factor. The whole representative may be as large as $x^k$.
