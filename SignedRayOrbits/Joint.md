# Simultaneous approximation by a single orbit of marked values

Fix a number field $K\subset\mathbf C$. Let $\mathcal G=\operatorname{Gal}(K^{\rm ab}/K)$. For every nonzero integral ideal $m$ write $L_m$ for the ray field with finite modulus $m$ and all real places included, $G_m=\operatorname{Gal}(L_m/K)$ and $\alpha_m$ for the identity-class value of Howe, Huffman, Kohlmeyer and Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), formula (37) at $w=1$. The analytic inputs are exactly those in [Dense normal generators](Analytic.md), §1.

## Theorem 1. Prescribed automorphisms

Fix any distinct $\sigma_1,\ldots,\sigma_k\in\mathcal G$. When $K\subset\mathbf R$, write $c\in\mathcal G$ for complex conjugation and suppose also $\sigma_i\ne c\sigma_j$ for all $i,j$. Then the tuples

$$
\big(\sigma_1(\alpha_m),\ldots,\sigma_k(\alpha_m)\big)
$$

are dense in $\mathbf C^k$, even with $m$ required to be a multiple of any prescribed ideal. More precisely, if $m_0$ already separates the specified automorphisms and, in the real case, their conjugates, it suffices to take $m=m_0 b$ for squarefree $b$ supported on primes of arbitrarily large norm outside any fixed finite set.

At separating levels the entries are distinct members of a single normal basis. Each entry alone generates the full field $L_m$. For a real embedding the omitted coincidences impose exactly the evident conjugation relations. For a nonreal embedding there are no further restrictions.

## 1. A finite rank criterion

Write $G=G_m$, $\alpha=\alpha_m$, and expand

$$
g(\alpha)=\sum_{\chi\in\widehat G} C_\chi\chi(g),\qquad
C_\chi=|G|^{-1}\sum_{g\in G}g(\alpha)\chi(g)^{-1}.
$$

All $C_\chi$ are nonzero by normality. For fixed $g_i\in G$ put $v_\chi=(\chi(g_i))_{i=1}^k$. The argument of [Dense normal generators](Analytic.md), formula (1), gives every vector

$$
\sum_{\chi} C_\chi v_\chi
 \exp\left(\sum_{h\in G} t_h(1-\chi(h)^{-1})\right),
\qquad t_h\ge0,
\tag{1}
$$

as a limit of tuples at moduli $mb$ with squarefree $b$ supported on arbitrarily large primes. This holds for **any** lifts of the $g_i$ to those levels. Indeed the old characters take the same values on all lifts, and the absolute tail estimate for the new characters is unchanged on multiplying each term by a number of modulus one. The same sets of primes work in all coordinates.

For each unordered pair $\{\chi,\chi^{-1}\}$ with $\chi^2\ne1$, choose a representative and define a real-linear map

$$
A_\chi(z)=C_\chi v_\chi z+C_{\chi^{-1}}\bar v_\chi\bar z,\qquad z\in\mathbf C.
$$

It suffices that these images span $\mathbf C^k$ over $\mathbf R$ even after deleting any one pair. Indeed set $a=\sum_{\chi^2=1,\ \chi\ne1}C_\chi v_\chi$. Then $a+\sum A_\chi(z_\chi)=0$ is solvable with every coordinate nonzero. Each coordinate can be freely prescribed by surjectivity after deleting its pair, and finitely many proper affine subspaces cannot cover a real affine space.

Given $y\in\mathbf C^k$, perturb this solution by a fixed real-linear right inverse to make the left side $e^{-R}(y-C_1 v_1)$ for arbitrarily large $R>0$. Choose bounded logarithms of the perturbed coordinates by local branches near the original solution. Assign the conjugate logarithms to the inverse characters and zero to the self-inverse ones. Fourier inversion gives a bounded real array $s_h$ of sum zero for which $\sum_h s_h(1-\chi(h)^{-1})$ equals the assigned logarithm. Indeed on the sum-zero subspace this is the negative Fourier transform, and the logarithms obey conjugate symmetry and vanish at the trivial character. Setting $t_h=s_h+R/|G|$ gives nonnegative entries and adds $R$ to the exponent of every nontrivial character. Thus (1) equals $y$.

## 2. Independence after deleting frequencies

Let $T$ consist of the characters with $\chi^2\ne1$ after possibly deleting one inverse pair. Suppose

$$
|G^2|>4k(k+1),\qquad G^2=\{g^2:g\in G\}.
$$

Then the vectors $e_g=(\chi(g))_{\chi\in T}$ belonging to any set of at most $k(k+1)$ distinct elements of $G$ are linearly independent over $\mathbf C$.

To see this, a dependence gives a function $f$ supported on at most $k(k+1)$ elements with Fourier support confined to the self-inverse characters and possibly one further pair. For any $d\in G^2$ the difference of $f$ and its translate by $d$ has Fourier support of size at most two and ordinary support of size at most $2k(k+1)$. Every nonzero function on $G$ has product of support sizes at least $|G|$, by Parseval and the Cauchy–Schwarz bound for each Fourier coefficient. Thus every such difference vanishes. A nonzero $G^2$-invariant function has support of size at least $|G^2|$, proving the assertion.

## 3. Choosing a level and excluding real-linear relations

Start at a separating $m_0$. Such a level exists by finite separation in the inverse limit of the narrow ray groups, and can be made divisible by any prescribed ideal. Choose an odd prime $\ell>k^3+4k(k+1)$. Let $M/\mathbf Q$ be finite Galois containing $K$, $\mu_\ell$ and $\ell$th roots of a generating set of the units of $K$. Choose a rational prime $p$ splitting completely in $M$, larger than $\ell$ and $|G_{m_0}|$, avoiding all prescribed exclusions and the primes below $m_0$. Fix $P\mid p$ in $M$ and $\mathfrak p=P\cap\mathcal O_K$.

Use $m=m_0(p)$ for $K\subset\mathbf R$ and $m=m_0\mathfrak p$ otherwise. The inertia group $I$ at $\mathfrak p$ in $G=G_m$ has order divisible by $\ell$. In fact the ray exact sequence identifies it with the residue units modulo the image of global units satisfying the other ray conditions. Every unit reduces to an $\ell$th power and $\ell\mid p-1$. Thus $|G^2|\ge\ell$, and $p\nmid |G|$ since the kernel on removing all new primes has order dividing a power of $p-1$.

Write $g_i=\sigma_i|_{L_m}$. If the real-linear span in §1 fails, some nonzero functional $\operatorname{Re}\sum_i a_i y_i$ kills all the remaining maps. Testing all complex $z$ gives

$$
\sum_i a_i\chi(g_i)+D_\chi\sum_i\bar a_i\chi(g_i)=0
\quad(\chi\in T),\qquad
D_\chi=\frac{\overline{C_{\chi^{-1}}}}{C_\chi}.
\tag{2}
$$

The inverse character equation follows by conjugation. If $K\subset\mathbf R$, complex conjugation acts in $G$ and the Fourier formula gives $D_\chi=\chi(c)$. Equation (2) contradicts §2 applied to the $2k$ distinct elements $g_i,cg_i$.

Suppose $K\not\subset\mathbf R$ and denote complex conjugation on the algebraic closure by $\iota$. The prime $(\iota^{-1}P)\cap\mathcal O_K$ differs from $\mathfrak p$. Otherwise some element of $\operatorname{Gal}(M/K)$ would take $P$ to $\iota^{-1}P$, forcing $\iota$ to fix $K$ pointwise by complete splitting. Consequently $M\iota(L_m)/M$ is unramified at $P$, while $ML_m/M$ has inertia mapping onto $I$, since $M_P=K_{\mathfrak p}=\mathbf Q_p$. The roots of unity of order $|G|$ are also unramified at $p$.

Let $V$ be the complex span of the $e_{g_i}$ in $\mathbf C^T$, and $D$ the diagonal matrix with entries $D_\chi$. By (2), $V\cap DV\ne0$. This is a rank condition on a matrix with algebraic entries, so it persists under every automorphism of the algebraic closure, irrespective of whether the original relation had algebraic coefficients. For each $d\in I$ choose an absolute inertia lift at $P$. It fixes all character values and $\iota(L_m)$, and sends $C_\chi$ to $\chi(d)C_\chi$ by the Fourier formula. It therefore sends $D$ to $\operatorname{diag}(\chi(d)^{-1})D$. Multiplication back by the inverse diagonal yields

$$
\operatorname{span}\{e_{d g_i}:1\le i\le k\}\ \cap\ DV\ne0
\qquad(d\in I).
$$

Choose $k+1$ elements $d$ of $I$ with their sets $\{d g_i\}$ pairwise disjoint. Each preceding set forbids at most $k^2$ choices and $|I|>k^3$. The resulting $k+1$ spans are in direct sum by §2. They cannot all meet the $k$-dimensional space $DV$ nontrivially. This contradiction proves the rank criterion. Applying §1 and including the first splitting prime factors in the squarefree multiplier proves Theorem 1. $\square$

## Consequences

**Arbitrary lower classes.** At a fixed lower level one may prescribe the restrictions of the $k$ automorphisms arbitrarily, even all equal. Lift them to distinct automorphisms avoiding conjugate pairs when appropriate. This is possible since each fibre is infinite, for instance by the unbounded degrees of the cyclotomic subextensions. Apply Theorem 1 at a separating multiple of the lower level. Thus one can approximate $k$ unrelated complex targets using conjugates that agree on any given finite abelian subfield.

**Simultaneous tracking.** For any countable sequence of distinct automorphisms satisfying the same separation condition and any triangular array $y_{n,i}\in\mathbf C$ for $1\le i\le n$, there is a cofinal divisibility chain $m_n$ with

$$
\max_{i\le n}|\sigma_i(\alpha_{m_n})-y_{n,i}|<1/n .
$$

At stage $n$ require a multiple of the preceding modulus and of $(n!)$, and use Theorem 1 for the first $n$ coordinates. Each ideal divides some $(n!)$, proving cofinality.

**Pointwise closure.** In the product topology on $\mathbf C^{\mathcal G}$, the functions $\sigma\mapsto\sigma(\alpha_m)$ have closure all functions for a nonreal embedding. For a real embedding the closure consists exactly of functions satisfying $f(c\sigma)=\overline{f(\sigma)}$. This follows from the finite-coordinate description of basic open sets and Theorem 1. It remains true after requiring the moduli to be multiples of any fixed ideal.

**Fixed ideal labels.** Let $\mathfrak a_1,\ldots,\mathfrak a_k$ be distinct nonzero integral ideals prime to $m_0$. Then the tuples of arithmetic Artin translates $\operatorname{Art}_m(\mathfrak a_i)\alpha_m$ are dense with $m=m_0 b$ and $b$ squarefree, prime to the labels and supported outside any given finite set, with arbitrarily large prime norms.

Indeed we first separate the labels already in the ordinary ray group without signs, by adding finitely many fresh primes. Nonprincipal ratios are separated automatically. For each principal ratio $(\gamma)\ne(1)$ choose a finite place where $\gamma$ has nonzero valuation and an odd prime $\ell$ different from its residue characteristic and not dividing that valuation. The field $E=K(\mu_\ell,U^{1/\ell})$ for $U=\mathcal O_K^\times$ is unramified there, since the defining polynomials for roots of units have unit discriminant there. Thus $\gamma$ is not an $\ell$th power in $E$ by valuation. Chebotarev in $E(\gamma^{1/\ell})/K$ supplies a fresh prime splitting in $E$ where $\gamma$ is not an $\ell$th power in the residue field. All units there reduce to $\ell$th powers, so no unit multiple of $\gamma$ is one modulo that prime. This separates the two labels. In the real case complex conjugation acts trivially on the ordinary ray field and is nontrivial on adjoining the splitting prime factors of §3, since the resulting narrow ray field contains $K(\mu_p)$ by the norm action on roots of unity. Hence the labels and their conjugates are distinct at that level. Now use §§1–3, always excluding the label primes. The labels at every higher level restrict to those already fixed, which is all that the proof needs.
