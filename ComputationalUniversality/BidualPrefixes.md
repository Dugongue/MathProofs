# Permutation prefixes and the geometry of iterated bidual quotients

All spaces are real Banach spaces. Write $J_X:X\to X^{**}$ for the canonical embedding, $F X=X^{**}$, $R X=F X/J_X X$ and $Q_X:F X\to R X$ for the quotient. Iteration uses the quotient norm at every step. We write $\ell_1^N\prec_f X$ if $X$ contains copies of $\ell_1^N$ with distortion arbitrarily close to one.

For a permutation $\pi$ of $[N]=\{1,\ldots,N\}$, let $A_\pi$ consist of the indicator vectors of all its prefixes, including the empty and full prefixes, in $\mathbb F_2^N$. Define $p(k)$ to be the largest $N$ for which some $k$ permutations satisfy
$$
 A_{\pi_1}+\cdots+A_{\pi_k}+\langle\mathbf1\rangle=\mathbb F_2^N .
 \tag{1}
$$

Here $\mathbf1$ denotes the all-ones vector.

**Theorem.** For every $k\ge1$,
$$
 R^k X\ne0\quad\Longrightarrow\quad \ell_1^{p(k)}\prec_f X,
 \qquad
 p(k)=k\big(\log_2 k+\log_2\log_2 k+o(1)\big)
 \quad(k\to\infty).
$$

[Davis, Johnson and Lindenstrauss](https://doi.org/10.4064/sm-55-2-123-140) give the general $k+1$ bound, and [Davis and Lindenstrauss](https://doi.org/10.4064/sm-58-2-179-196) give four for $k=2$. For comparison, [Liu and Shen, pp. 2–5](https://arxiv.org/pdf/2612.21526#page=2) construct spaces with $R^kX\ne0$ excluding $\ell_1^{2^k+1}$ from finite representability. The asymptotic formula here concerns the permutation parameter. It does not assert that this parameter is optimal among Banach space arguments.

The mechanism is that inserting a gap in an iterated bidual is isometric and merging neighboring positions is contractive. In each of $k$ ordered blocks one can merge so as to reverse the signs of an arbitrary prefix of a prescribed permutation, up to two boundary terms. The nonzero quotient guarantees a nonzero initial alternating sum. The boundary terms become negligible unless the desired finite representability already holds.

## 1. Inserting and merging

Number the factors of $F^r X$ from inside to outside. Inserting a vacant position with $a$ positions inside and $b$ outside means applying $F^b J_{F^a X}$. More generally let
$$
I_S:F^k X\longrightarrow F^r X,\qquad S\subseteq[r],\quad |S|=k
$$
leave the original factors in positions $S$, inserting the others. Equivalently, reading from inside to outside, start with the identity on $X$ and replace the current map $L$ by $F L=L^{**}$ at an occupied position, or by $J_{\mathrm{target}(L)} L$ at a vacancy. These are isometries. Composing insertions composes their increasing index maps by naturality of $J$.

For a Banach space $Z$ set $\mu_Z=J_{Z^*}^*:F^2 Z\to F Z$. This contraction satisfies
$$
\mu_Z J_{F Z}=\mu_Z F(J_Z)=1_{F Z}.
$$
The first identity is restriction of functionals, and the second follows by taking adjoints of $J_Z^* J_{Z^*}=1_{Z^*}$. Merging two neighboring positions with $a$ positions inside and $b$ outside means applying $F^b\mu_{F^a X}$. If the two positions include at most one occupied position of $I_S$, the result is the insertion at the merged index set. This follows from the two identities and naturality, including when both positions are vacant. Consequently an increasing surjection of positions, allowing ties, acts contractively on all insertions on which it identifies no two occupied positions. Use any fixed decomposition into adjacent mergers. We will only merge within blocks containing one occupied position each.

### A nonzero alternating sum

For positive lengths $M_1,\ldots,M_k$ make $k$ successive blocks of those lengths. Write $I_{j_1,\ldots,j_k}$ for the insertion leaving position $j_a$ in block $a$ occupied. For $z\in F^k X$ define
$$
W(M_1,\ldots,M_k)=
\sum_{1\le j_a\le M_a}
(-1)^{\sum_a(j_a-1)} I_{j_1,\ldots,j_k}z .
$$
We choose $z$ once so that $W(2,\ldots,2)\ne0$.

Here are the details verifying nonvanishing. Set $\rho_0=1_X$ and $\rho_j=R(\rho_{j-1})Q_{F^{j-1}X}:F^j X\to R^j X$. Here $R(L)$ is induced by $L^{**}$. These maps are onto since a surjection induces a surjection on biduals by Hahn–Banach, hence on quotients. Choose $\rho_k z\ne0$. Also $R$ preserves isomorphic embeddings. For a closed inclusion $U\subset V$ and $w\in U^{**}=U^{\perp\perp}$, Hahn–Banach gives $\operatorname{dist}(v,U)\le\|J_Vv-w\|$, so $\operatorname{dist}(w,J_U U)\le2\operatorname{dist}(w,J_V V)$. Factor an embedding through its range.

Define $D_1=Q_{F X}$ and, for $j\ge2$,
$$
D_j=R(D_{j-1} C_{2j-1})Q_{F^{2j-1}X}:F^{2j} X\to R^j(F X),
$$
where $C_l:F^l X\to F^{l-1}X$ merges the last two positions. On the insertions in $j$ blocks of length two, $D_j$ kills every term except the one with all second positions occupied. On that insertion it gives $R^j(J_X)\rho_j$.

Indeed a vacant final position is killed by the outer quotient. If the last position is occupied, the insertion is $F(J_{F^{2j-2}X}I')$ with $I'$ the earlier insertion. Move this through the quotient using $Q_B F(L)=R(L)Q_A$ for $L:A\to B$. The merge cancels the displayed $J$, leaving $R(D_{j-1}I')Q_{F^{j-1}X}$. This gives the induction, starting with $Q_{F X}F(J_X)=R(J_X)Q_X$. Since $R^k(J_X)$ is injective, $D_k W(2,\ldots,2)=(-1)^k R^k(J_X)\rho_k z\ne0$.

## 2. Making the boundary small

Suppose for contradiction that (1) holds and $\ell_1^N\not\prec_f X$. Then
$$
\lambda=\sup_{\|x_i\|\le1}\frac1N\min_{\varepsilon_i=\pm1}
\Big\|\sum_{i=1}^N\varepsilon_i x_i\Big\|<1 .
$$
Indeed, if each signed sum has norm above $N-\eta$, its norming functional takes value above $1-\eta$ on each corresponding signed vector. Taking signs matching arbitrary coefficients gives an almost isometry. The same $\lambda$ works in every $F^r X$ by iterating the [principle of local reflexivity, Theorem 3.10](https://kielich.amu.edu.pl/Stefan_Banach/pdf/oeuvres2/02pelczynski.pdf#page=19). Thus for $d=N^s$ vectors of norm at most $B$ in one such space there are signs giving sum of norm at most $B d\lambda^s$. Group them $N$ at a time and repeat.

Fix one block and arbitrary lengths of all other blocks. Abbreviate the alternating sum with length $l$ there by $W_l$. For even $M\ge 2\cdot 2^d$,
$$
\|W_2\|\le 2\lambda^s\|W_M\|.
\tag{2}
$$
To see this, write $W_M$ as a sum of $M/2$ consecutive pairs $U_j$, with opposite signs within each pair. Every $U_j$ is an isometric insertion of $W_2$. Every subsum has norm at most $\|W_M\|$. Merge the two positions of each unwanted pair so its terms cancel, then reinsert the vacant positions. The same operation projects any combination $\sum a_j U_j$ onto any one of its terms contractively.

Label the first $2^d$ pairs by the sign vectors $\omega\in\{\pm1\}^d$. The $d$ vectors $v_i=\sum_\omega\omega_i U_\omega$ have norms at most $2\|W_M\|$ by the subsum bound. For any signs $\varepsilon_i$, keeping only the pair labeled $\varepsilon$ gives $\|\sum\varepsilon_i v_i\|\ge d\|W_2\|$. The preceding iterated sign estimate proves (2). Keeping a single pair also proves $\|W_M\|\ge\|W_2\|$, so $W=W(M,\ldots,M)$ is nonzero by successive applications.

## 3. Realizing sign choices

In each of $k$ larger blocks of length $MN$, subdivide into $M$ successive groups of $N$ positions. For $i\in[N]$, let $x_i$ be the isometric insertion of $W$ which in every group of block $a$ uses the position of $i$ in $\pi_a$.

Choose prefix lengths $t_a$ and merge the $a$th block into $M+1$ positions by sending position $r$ in group $j$ to
$$
 j+\mathbf1_{\{r>t_a\}} .
$$
If an end position is unused, insert that vacancy after merging. The resulting common map is contractive. In each block the alternating coefficient list for $x_i$ is either $v=e_1-e_2+\cdots-e_M$ or its one-step shift $v'$. Since $M$ is even,
$$
 v'=-v+(e_1-e_{M+1}).
$$
The insertion sum is multilinear in its $k$ coefficient lists. Replace shifted lists by $-v$ one at a time. Each difference is an isometric insertion, up to sign, of the alternating sum with that block shortened to two positions and the others of length $M$, since their lists are still shifted or unshifted alternating lists up to sign. Thus the image of $x_i$ differs by at most $2k\lambda^s\|W\|$ from a common copy of $W$ times the sign $(-1)^{\#\{a:i\text{ outside prefix }a\}}$.

By (1) these signs can be prescribed up to a common sign, since replacing all prefixes by their complements translates the sumset by a fixed vector. Consequently every signed sum of the $x_i$ has norm at least $N(1-2k\lambda^s)\|W\|$. For large $s$ this contradicts the definition of $\lambda$. This proves the Banach space implication.

For example, the permutations $1234$ and $2413$ suffice when $k=2$. Modulo the all-ones vector, identify the first three coordinate vectors with the standard basis of $\mathbb F_2^3$. The two prefix sets become $\{000,100,110,111\}$ and $\{000,010,101,001\}$. Their sum fills the quotient. This is exactly (1).

## 4. How many signs do the permutations control?

All logarithms in this section are to base two. Counting modulo $\mathbf1$ gives $2^{N-1}\le N^k$. This implies
$$
N\le k(\log k+\log\log k+o(1)).
$$
Indeed $N-1\le k\log N$ first gives $N\le2k\log k$ for large $k$ by monotonicity of $(N-1)/\log N$. Substituting twice yields the displayed estimate.

We prove the matching lower bound even without the common sign. Put $L=\log k$, $e=L^{-1/3}$,
$$
N=\lfloor k(L+\log L-20e)\rfloor,\qquad t=\lceil L^2\rceil,\qquad r=k-t .
$$
Take $r$ independent uniform permutations and, for each, the probability measure $\mu_\pi$ uniform on its $N+1$ prefixes. For $S\subset[N]$ write $\widehat\mu(S)=\mathbb E_{x\sim\mu}(-1)^{\sum_{i\in S}x_i}$. If $|S|=s$ then
$$
\mathbb E_\pi|\widehat\mu_\pi(S)|^2
\le b_s:=\frac{N+1-s}{(N+1)(s+1)} .
\tag{3}
$$

To verify this, order $N$ independent uniform points in $[0,1]$, with labels $1,\ldots,N$, and integrate the parity of the selected labels of $S$ to the left of a moving cut. The second moment of that integral is
$$
\int_0^1\int_0^1(1-2|u-v|)^s\,du\,dv
=\begin{cases}1/(s+1)&s\ \text{even},\\1/(s+2)&s\ \text{odd}.\end{cases}
$$
Conditionally on the order, the $N+1$ spacings are uniform on the simplex, by the constant joint density of order statistics. The diagonal and off-diagonal second moments are $2/((N+1)(N+2))$ and $1/((N+1)(N+2))$ respectively, by integrating one squared spacing and using symmetry. Therefore the conditional second moment is $(1+(N+1)|\widehat\mu_\pi(S)|^2)/(N+2)$. Rearrangement gives (3).

Let $\mu$ be the convolution of the $r$ measures and let $D$ be the fraction of the group missing from its support. Parseval gives
$$
D\le 2^{-N}\sum_x(2^N\mu(x)-1)^2
=\sum_{S\ne\varnothing}|\widehat\mu(S)|^2,
\qquad
\mathbb E D\le\sum_{s=1}^N\binom Ns b_s^r .
$$
For clarity, the latter sum is at most $2^{-ek}$ for large $k$, as follows.

* For $s\le\sqrt N$, use $b_s\le1/2$ and at most $N^{\sqrt N+1}$ subsets.
* For $\sqrt N<s<N/16$, use $b_s\le N^{-1/2}$ and at most $2^{0.4 N}$ subsets by the binomial entropy bound.
* For $N/16\le s<(1/2-e)N$, use $b_s\le16/N$ and at most $2^N\exp(-2e^2N)$ subsets by the binomial tail bound. Here $N-r\log N=O(k)$ while $e^2 N/k$ tends to infinity.
* For $s\ge(1/2-e)N$ use $b_s\le (1+6e)/N$ for large $k$, by (3). This gives at most $2^{N-r\log N+r\log(1+6e)}$. Since $\log N\ge L+\log L$ eventually and $t\log N=o(ek)$, the exponent is at most $-10ek$ for large $k$.

Fix an outcome with $D\le2^{-ek}$. Take $t$ independent uniform translates of the support. The expected number of points missed by all translates is $2^N D^t<1$. Hence some $t$ translates cover the group. Each translating vector is a prefix of a suitable additional permutation, by listing its support first. The other additional permutations can use their empty prefixes. Thus the sum of the $k$ prefix sets covers the entire group, proving the asserted asymptotic formula.
