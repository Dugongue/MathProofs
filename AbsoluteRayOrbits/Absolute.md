# Deforming every embedding at once

Let $K\subset\mathbf C$ have degree $d$, and write $G=\operatorname{Gal}(K^{\rm ab}/K)$. For a nonzero integral ideal $m$ take the ray field $L_m$ with all real signs and write $G_m=\operatorname{Gal}(L_m/K)$. Use arithmetic Frobenius. Put
$$
X=\operatorname{Emb}_{\mathbf Q}(K^{\rm ab},\mathbf C),\qquad
X_m=\operatorname{Emb}_{\mathbf Q}(L_m,\mathbf C).
$$
Each of the $d$ fibers over an embedding of $K$ is a torsor under right composition by $G$ or $G_m$. Use Haar probability on each fiber and equal weights on the fibers. Give $X$ the inverse limit topology. Complex conjugation $J$ acts on the left and commutes with the right action. It is free on $X$ since $K^{\rm ab}$ contains $i$. Call a function compatible if $f(J\sigma)=\overline{f(\sigma)}$.

## Coefficients and their houses

Use the identity-class value $\alpha_m=V_{m,S_*,1}(1)$ of W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1). Our inputs are the explicit construction and the Fourier and normal-basis assertions of that preprint, especially (27), (37), (41) and Proposition 5.1. At the given embedding,
$$
g(\alpha_m)=\sum_{\chi\in\widehat G_m} b_\chi E_\chi(m)\chi(g),
\quad
E_\chi(m)=
\prod_{\substack{\mathfrak p\mid m\\\mathfrak p\nmid\mathfrak f_\chi}}
\frac{1-\chi(\mathfrak p)^{-1}/N\mathfrak p}{1-1/N\mathfrak p}.
$$
Here $\mathfrak f_\chi$ is the finite conductor. The coefficients $b_\chi=b_\chi(1)$ are independent of the level. All are nonzero since a normal basis gives an invertible matrix of conjugates, diagonalized after column inversion by the finite Fourier transform. Conversely nonvanishing of all Fourier coefficients gives normality by the same argument. In particular $b_1$ is a fixed nonzero element of $K$, the normalized trace. Put $a_m=\alpha_m/b_1$.

**House estimate.** Write $\|z\|_{\rm h}$ for the maximum absolute value of the conjugates of an algebraic number. For $F_\chi=N\mathfrak f_\chi$ one has
$$
\|b_\chi\|_{\rm h}\ll_K F_\chi^{-3},
\qquad
\sum_{\chi\in\widehat G} F_\chi^\theta\|b_\chi\|_{\rm h}<\infty
\quad(\theta<1).
$$

**Proof.** In (27) the prefactor is $F_\chi^{-3}/h_K$ with $h_K$ the class number. What follows is a finite sum with weights $2^{-k}p_k(F_\chi)$, $0\le p_k(F_\chi)\le1$ by (12), of rational averages of selected terms $A_1(\zeta_\ell^x)$, $\ell=2k$. The selection can be viewed as replacing omitted terms by zero. We check the bound after *any* field embedding, without transporting the selection rule.

By (17)–(18) each selected term is a product of radicals of $U(\zeta_n^v)$ for $1<n\mid\ell$ and $v$ invertible modulo $n$. Their exponents are the least residues of $xv^{-1}$ divided by $n$. For odd $x$ there is also a square root of $(-1)^\nu\alpha/H_0$ in the notation of (16)–(17). Branches do not affect absolute values after embedding, by taking integer powers. The latter factor has house at most $\sqrt2$. With $\Delta$ the absolute discriminant, (16) bounds the coefficient sum of $U-1$ in absolute value at every embedding by $4d\Delta\,2^{-s_k^2}$, where $s_k\ge\ell$. Thus the house of each term is bounded by
$$
\sqrt2(1+4d\Delta\,2^{-s_k^2})^{\ell-1}\ll_K 1.
$$
This proves the first bound. The ray exact sequence bounds the number of characters of finite conductor $\mathfrak f$ by $2^d h_K N\mathfrak f$. Summing uses convergence of $\zeta_K(2-\theta)$. $\square$

For $\sigma\in X$ the coefficient of $\chi$ in $g\mapsto\sigma(g a_m)$ is
$$
C_{\sigma,\chi}(m)=B_{\sigma,\chi} E_\chi(m),
\qquad B_{\sigma,\chi}=\sigma(b_{\sigma^{-1}\chi}/b_1).
$$
Here $\sigma^{-1}\chi$ means transport of the values at roots of unity, a power automorphism preserving the conductor. The formula follows by applying $\sigma$ to the finite sum and reindexing. The $b_\chi$ belong to $K^{\rm ab}$ by Fourier inversion. The house estimate controls the tails simultaneously. In particular this argument uses conjugates of the original mark throughout.

## Lemma 1. A chain of prescribed increments

Fix $m$, $H=G_m$ and finitely many real arrays $t_{j,h}\ge0$ for $1\le j\le s$, $h\in H$. Define
$$
D_j(\chi)=\exp\sum_{h\in H} t_{j,h}(1-\chi(h)^{-1}).
$$
There are nested levels $m_j=m q_1\cdots q_j$ with pairwise coprime squarefree $q_j$ prime to $m$ such that, simultaneously for every $j$ and $\sigma\in X$,
$$
\sigma(a_{m_j})\quad\text{approximates}\quad
\sum_{\chi\in\widehat H} C_{\sigma,\chi}(m)\prod_{i\le j}D_i(\chi)
$$
to arbitrary uniform accuracy. The new primes may avoid any finite set and have arbitrarily large norm. The fields can increase strictly.

**Proof.** For each $j,h$ choose disjoint finite sets of primes in class $h$ of norms above $Y$ whose reciprocal norm sums approximate $t_{j,h}$ from above within $1/Y$. Chebotarev gives divergence in each class. The logarithm of the factor for norm $Q$ is $(1-\chi(h)^{-1})/Q+O(Q^{-2})$ uniformly. The total error tends to zero. For every character the full Euler product at the new level is bounded in terms of $m$ and the arrays alone, by the factor bounds $(Q+1)/(Q-1)$. Each new conductor has norm above $Y$ since all signs were already included. The house estimate now gives uniform convergence. To force strict growth add at each step one further prime as in Lemma 2 below with negligible reciprocal norm. $\square$

A useful observation is that every array equal to one at the identity and a constant $c>1$ elsewhere is interior among feasible increments with conjugate symmetry $D(\chi^{-1})=\overline{D(\chi)}$ and fixed trivial entry. Indeed take all $t_h=(\log c)/|H|$. On real arrays of sum zero the logarithmic map is the negative Fourier transform, an isomorphism onto conjugate symmetric arrays with trivial entry zero. Small perturbations of the logarithms thus lift while preserving positivity. More generally, take any nonzero entries with this symmetry and positive entries at quadratic characters. Choose conjugate logarithms, real at quadratic characters. Solve in the sum-zero space and then add a large constant to every $t_h$. This multiplies all nontrivial entries by the same large positive scalar.

## Lemma 2. A prime distinguishing all base embeddings

At any step one may add a single place $\mathfrak p$ over a fresh rational prime $p$ such that inertia there has order divisible by a prescribed prime $\ell$, with no other place over $p$ in the modulus. As long as this last condition is retained and $\mathfrak p$ remains present, **every relative primitive element of the resulting ray field is absolutely primitive**.

**Proof.** Choose a finite Galois extension $M/\mathbf Q$ containing $K$, $\mu_\ell$ and $\ell$-th roots of generators of the unit group of $K$. Take $p\ne\ell$ arbitrarily large splitting completely in $M$, and add one prime $\mathfrak p$ above it to exponent one. By the ray exact sequence its inertia is the residue unit group modulo reductions of the units satisfying the other ray conditions. These are $\ell$-th powers and $\ell\mid p-1$. Further enlargements preserve ramification by restriction.

For embeddings $\sigma,\tau$ of the resulting field $L$ differing on $K$, choose a place of $M$ pulling back by $\sigma$ to $\mathfrak p$. Its pullback by $\tau$ is different. Indeed complete splitting identifies the embeddings of $K$ into $M$ bijectively with the places above $p$ by pullback at this fixed place, since the decomposition group is trivial. The local base change to $M$ is trivial there. Thus $M\sigma(L)$ is ramified there and $M\tau(L)$ is unramified. If $K(x)=L$ and $\sigma x=\tau x$, these fields coincide, a contradiction. Embeddings agreeing on $K$ are separated by relative primitivity. $\square$
