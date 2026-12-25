# The coupling entropy method for Frankl's conjecture is lossless

**Status:** written proof, not independently audited. Frankl's conjecture itself remains **open**; this note is a structural result about the entropy method. **Priority:** Corollary 3 was already proved by X. Peng (Hexagon 2612.00255v1, Theorem 9.1), whose proof also contains the main content of Theorems 1 and 2 and Corollary 4. See "Relation to Peng's theorem" below.

## Setting and notation

All logarithms are natural. For a finite family $\Omega\subseteq 2^{[n]}$ and a probability measure $\mu$ on $2^{[n]}$ write $\operatorname{supp}\mu=\{S:\mu(S)>0\}$, $H(\mu)=-\sum_S\mu(S)\log\mu(S)$, and $p_i(\mu)=\mu(\{S: i\in S\})$ for the marginal (frequency) of element $i$. Put $p^*(\mu)=\max_i p_i(\mu)$.

A *self-coupling* of $\mu$ is a pair of random sets $(A,B)$ with $A\sim\mu$ and $B\sim\mu$. Its *union law* is the law $\nu$ of $A\cup B$, and we write $H(A\cup B)=H(\nu)$.

The **Frankl constant** is
$$c_{UC}=\inf\{\,p^*(\mathcal F): \mathcal F\subseteq 2^{[n]}\text{ finite, union-closed},\ \mathcal F\neq\{\emptyset\},\ \mathcal F\neq\emptyset\,\},$$
where $p^*(\mathcal F)$ is the largest element frequency in $\mathcal F$. Frankl's conjecture is $c_{UC}\ge 1/2$. The arXiv papers of Jiang and of Costa–Sadhu (2026) give $c_{UC}\ge 0.38288525$. Later Hexagon preprints claim more:

| Claimed lower bound | Source |
|---|---|
| $0.384521$ | Peng, 2612.00255v1 |
| $2/5$ | Yang–Zhang, 2612.01413v1 |
| $0.4000110449$ | Qian, 2612.02008v1 |
| $0.40168055558$ | Long, 2612.01607v1 |
| $701604297/1735355000>0.4043$ | Dumitru, 2612.04815v2, improving a bound $0.40420\ldots$ it credits to Shao and Zhou |

The last is the largest claim we found (December 2026). The proofs of the four bounds from $2/5$ upwards are computer-assisted. These are preprint claims, which we have not checked. Nothing below depends on them.

**Gilmer's entropy method, coupled form.** If $\mathcal F$ is union-closed and $\mu=\mathrm{Unif}(\mathcal F)$, then every self-coupling has $A\cup B\in\mathcal F$, so $H(A\cup B)\le\log|\mathcal F|=H(\mu)$. Hence any statement of the form

> $\mathrm{S}(c)$: every probability measure $\mu\ne\delta_\emptyset$ on $2^{[n]}$ with $p^*(\mu)<c$ admits a self-coupling with $H(A\cup B)>H(\mu)$

implies $c_{UC}\ge c$. Gilmer, Sawin, Alweiss–Huang–Sellke, Chase–Lovett, Yu, Cambie, Liu, Jiang and Costa–Sadhu all prove instances of $\mathrm S(c)$ for restricted coupling classes (independent, mixtures, conditionally i.i.d., protocols) and through a coordinate-by-coordinate chain-rule lower bound. Let
$$c_{\mathrm{coup}}=\sup\{c:\mathrm S(c)\text{ holds}\}$$
be the best constant the method could give with **no** restriction on the coupling.

## Results

**Definition.** Call $\mu$ *monotone* if $\operatorname{supp}\mu$ is union-closed and $\mu(S)\le\mu(T)$ whenever $S\subseteq T$ are both in $\operatorname{supp}\mu$.

**Theorem 1 (no-gain characterisation).** For a probability measure $\mu$ on $2^{[n]}$ the following are equivalent:
1. every self-coupling of $\mu$ has $H(A\cup B)\le H(\mu)$;
2. every symmetric self-coupling with $\Pr[A\ne B]\le\varepsilon$ has $H(A\cup B)\le H(\mu)$, for some $\varepsilon>0$;
3. $\mu$ is monotone.

**Theorem 2 (monotone weights carry the Frankl constant).** $c_{UC}=\inf\{p^*(\mu):\mu\text{ monotone},\ \mu\ne\delta_\emptyset\}$.

**Corollary 3 (the method is lossless).** $c_{\mathrm{coup}}=c_{UC}$. In particular Frankl's conjecture is equivalent to $\mathrm S(1/2)$, and also to its restriction to symmetric couplings that are $\varepsilon$-close to the diagonal coupling $A=B$.

**Corollary 4 (weighted Frankl).** Frankl's conjecture holds if and only if: for every union-closed $\mathcal F\ne\{\emptyset\}$ and every weight $w:\mathcal F\to(0,\infty)$ with $w(S)\le w(T)$ for $S\subseteq T$, some element $i$ has $\sum_{S\ni i}w(S)\ge\frac12\sum_S w(S)$. More precisely, the infimum of the weighted maximal frequency over all such $(\mathcal F,w)$ equals $c_{UC}$.

Corollary 4 is the case $\mu=w/\sum w$ of Theorem 2, since such $\mu$ is exactly a monotone measure.

**Relation to Peng's theorem.** Peng (Hexagon 2612.00255v1, 3 December 2026, Theorem 9.1; a Lean 4 formalization is reported there) proved the following for every $0<\alpha\le1/2$: all finite union-closed families with a nonempty member have maximum frequency at least $\alpha$ if and only if every nonconstant finite random set with all element frequencies below $\alpha$ has a coupling of two copies with $H(X_1\cup X_2)>H(X)$. The case $\alpha=1/2$ says that Sawin's question is equivalent to Frankl's conjecture. We learned of this paper after writing this note. Compared with it:

- **Corollary 3** is already known. Since $c_{UC}\le1/2$, it is Peng's theorem in other words.
- **Theorem 1, (1) ⇔ (3),** is contained in Peng's proof, which characterises the laws whose diagonal coupling is optimal by the same mass transfer and the same Gibbs bound. The near-diagonal form (2) is not stated there, but it follows from the same transfer.
- **Theorem 2 and Corollary 4** follow from Peng's proof, which passes from increasing weights to ordinary counting at every threshold $\alpha\le1/2$. Peng uses upward closures of type classes. The proof below uses level sets of $\mu^k$ instead. Peng attributes the increasing-weight version of the conjecture to Gowers (weblog, 2016).

What we did not find in that paper is the explicit near-diagonal statement, the entropy identity in the proof of Theorem 1, the level-set construction, and the iteration remark at the end. These are variants of presentation or proof, not a stronger theorem.

**Consequence for barriers.** Cambie's 0.382345… for Sawin's question, Liu's protocols, and the Costa–Sadhu ceiling 0.3828852599… for the inequality used in their proof are ceilings for a *restricted* coupling class or for the single-letter chain-rule relaxation. They are not the current state of the art: the resampling preprints listed above claim constants beyond them. Those methods have limits of their own. Qian (2612.02008v1) reports a ceiling for averaged history transfer with the weights used there, and Long (2612.01607v1) cites an obstruction of Mira at 0.40162 for one coordinatewise comparison. By Corollary 3, no barrier below $c_{UC}$ can hold for the unrestricted coupling method. A proof of Frankl's conjecture by entropy alone exists in principle. What it needs is a lower bound on $\sup_{\text{couplings}}H(A\cup B)$ for **non-monotone** measures, and the obstruction lies only in monotone measures.

## Proof of Theorem 1

**(3) ⇒ (1).** Let $\mu$ be monotone and $(A,B)$ any self-coupling, with union law $\nu$. Since $\operatorname{supp}\mu$ is union-closed, $\operatorname{supp}\nu\subseteq\operatorname{supp}\mu$, so $\log\mu$ is finite $\nu$-a.s. By Gibbs' inequality $D(\nu\|\mu)\ge0$,
$$H(\nu)\le-\mathbb E\log\mu(A\cup B).$$
Monotonicity gives $\mu(A\cup B)\ge\max(\mu(A),\mu(B))\ge\sqrt{\mu(A)\mu(B)}$, so
$$-\mathbb E\log\mu(A\cup B)\le-\tfrac12\mathbb E\log\mu(A)-\tfrac12\mathbb E\log\mu(B)=H(\mu).$$
The proof in fact gives the quantitative identity
$$H(\mu)-H(A\cup B)=D(\nu\|\mu)+\mathbb E\Big[\log\frac{\mu(A\cup B)}{\sqrt{\mu(A)\mu(B)}}\Big]\ \ (\ge 0).$$

**(1) ⇒ (2)** is trivial.

**(2) ⇒ (3).** Suppose $\mu$ is not monotone. Start from the diagonal coupling $A=B\sim\mu$, whose union law is $\mu$. For distinct $S,T\in\operatorname{supp}\mu$ and small $\epsilon>0$, define the symmetric coupling $\pi_\epsilon$ by moving mass $\epsilon$ from each of $(S,S)$ and $(T,T)$ onto each of $(S,T)$ and $(T,S)$. Both marginals stay $\mu$, and $\Pr[A\ne B]=2\epsilon$. Let $U=S\cup T$. The union law changes from $\mu$ to
$$\nu_\epsilon=\mu-\epsilon\mathbf 1_S-\epsilon\mathbf 1_T+2\epsilon\mathbf 1_U .$$
- *Case $U\notin\operatorname{supp}\mu$* (the support is not union-closed; choose such $S,T$). Then $U\ne S,T$, and
  $H(\nu_\epsilon)-H(\mu)=2\epsilon\log\frac1{2\epsilon}+O(\epsilon)$, which is $>0$ for small $\epsilon$.
- *Case the support is union-closed but $\mu(S)>\mu(T)$ for some $S\subsetneq T$ in it.* Then $U=T$ and $\nu_\epsilon=\mu-\epsilon\mathbf 1_S+\epsilon\mathbf 1_T$. Since $\frac{d}{dx}(-x\log x)=-\log x-1$,
  $$\frac{d}{d\epsilon}H(\nu_\epsilon)\Big|_{0}=(\log\mu(S)+1)-(\log\mu(T)+1)=\log\frac{\mu(S)}{\mu(T)}>0.$$

In both cases $H(A\cup B)>H(\mu)$ for every small enough $\epsilon$, which contradicts (2). ∎

*Remark.* For a general pair the first-order gain is $\log\mu(S)+\log\mu(T)-2\log\mu(S\cup T)$. The "no first-order gain" condition is therefore $\mu(S)\mu(T)\le\mu(S\cup T)^2$ on a union-closed support. Taking $S\subseteq T$ shows this is equivalent to monotonicity.

## Proof of Theorem 2

"$\ge$": if $\mathcal F\ne\{\emptyset\}$ is union-closed, then $\mathrm{Unif}(\mathcal F)$ is monotone, $\ne\delta_\emptyset$, and its marginals are the frequencies of $\mathcal F$.

"$\le$": fix a monotone $\mu\ne\delta_\emptyset$ and let $\Omega=\operatorname{supp}\mu$, $H=H(\mu)$, $p_i=p_i(\mu)$, $m=p^*(\mu)$, and fix $\eta>0$. We build union-closed families with largest frequency at most $m+\eta+o(1)$.

**The family.** For $k\ge1$ identify $\omega=(S_1,\dots,S_k)\in\Omega^k$ with the set $\bigcup_j S_j\times\{j\}\subseteq[n]\times[k]$, and write $\mu^k(\omega)=\prod_j\mu(S_j)$. Put $\delta=\eta^2$ and
$$\mathcal F_k=\{\omega\in\Omega^k:\ \mu^k(\omega)\ge e^{-k(H+\delta)}\}.$$

**$\mathcal F_k$ is union-closed.** The union of $\omega,\omega'\in\Omega^k$ is coordinatewise, $(S_j\cup S'_j)_j\in\Omega^k$, because $\Omega$ is union-closed. By monotonicity,
$$\mu^k(\omega\cup\omega')=\prod_j\mu(S_j\cup S_j')\ge\prod_j\sqrt{\mu(S_j)\mu(S_j')}=\sqrt{\mu^k(\omega)\mu^k(\omega')}\ge e^{-k(H+\delta)}.$$
This is where the geometric-mean form matters: the condition $\mu(S\cup T)\ge\min(\mu(S),\mu(T))$ alone would not tensorise.

**Types.** For $\omega\in\Omega^k$ let $P_\omega$ be its type, the empirical distribution of $S_1,\dots,S_k$ on $\Omega$. Membership in $\mathcal F_k$ depends only on the type:
$$\omega\in\mathcal F_k\iff -\sum_x P_\omega(x)\log\mu(x)=H(P_\omega)+D(P_\omega\|\mu)\le H+\delta .$$
The standard type bounds (Cover–Thomas, Thm 11.1.1 and 11.1.3) are: at most $(k+1)^{|\Omega|}$ types, and $(k+1)^{-|\Omega|}e^{kH(P)}\le|T_P|\le e^{kH(P)}$ for the type class $T_P$.

**Frequencies.** Permuting the $k$ coordinates preserves $\mathcal F_k$. So the frequency of $(i,j)$ in $\mathcal F_k$ does not depend on $j$, and it equals $\mathbb E_{\omega\sim\mathrm{Unif}(\mathcal F_k)}[P_\omega(i)]$, where $P(i):=\sum_{x\ni i}P(x)$. Call a type *bad* if it lies in $\mathcal F_k$ and $P(i)\ge p_i+\eta$ for some $i$. A bad type has total variation distance $\ge\eta$ from $\mu$, so Pinsker gives $D(P\|\mu)\ge2\eta^2$, and therefore $H(P)\le H+\delta-2\eta^2=H-\eta^2$. Hence
$$\#\{\omega\in\mathcal F_k\text{ of bad type}\}\le n(k+1)^{|\Omega|}e^{k(H-\eta^2)}.$$
On the other side, choose a type $Q_k$ on $\Omega$ with $\|Q_k-\mu\|_\infty\le|\Omega|/k$. Since $\log\mu$ is bounded on $\Omega$, $-\sum Q_k\log\mu\to H$ and $H(Q_k)\to H$. So $Q_k$ lies in $\mathcal F_k$ for all large $k$, and $|\mathcal F_k|\ge|T_{Q_k}|\ge(k+1)^{-|\Omega|}e^{kH(Q_k)}$. Therefore
$$\Pr_{\mathrm{Unif}(\mathcal F_k)}[\text{bad}]\le n(k+1)^{2|\Omega|}e^{-k(\eta^2-(H-H(Q_k)))}\xrightarrow[k\to\infty]{}0,$$
and every frequency of $\mathcal F_k$ is at most $m+\eta+o(1)$.

**$\mathcal F_k\ne\{\emptyset\}$.** Because $\mu\ne\delta_\emptyset$, some $x\ne\emptyset$ has $\mu(x)>0$. Then $Q_k(x)>0$ for large $k$, so $T_{Q_k}\subseteq\mathcal F_k$ contains a nonempty set.

Hence $c_{UC}\le m+\eta$ for every $\eta>0$, that is, $c_{UC}\le m$. ∎

## Proof of Corollary 3

If $c\le c_{UC}$ and $\mu\ne\delta_\emptyset$ has $p^*(\mu)<c$, then $\mu$ is not monotone by Theorem 2. By Theorem 1, $\mu$ has a gaining coupling, so $\mathrm S(c)$ holds and $c_{\mathrm{coup}}\ge c_{UC}$. Conversely, $\mathrm S(c)$ implies $c_{UC}\ge c$ (Gilmer's observation above). The near-diagonal symmetric version follows from part (2) of Theorem 1. ∎

## What this does and does not say

- It does **not** prove Frankl's conjecture. It shows the conjecture is *exactly* the statement that monotone measures, which are precisely the entropy-stationary points of self-coupling under union, have a marginal $\ge1/2$.
- It locates the loss in current entropy proofs. The constants of Jiang and Costa–Sadhu (≈ 0.3829) are limited by the restricted coupling class and the chain-rule single-letterisation $H(A\cup B)\ge\sum_i H(Z_i\mid X^{i-1},Y^{i-1})$. They are not limited by the coupling method itself. We have not analysed the later resampling proofs (constants above $2/5$) in these terms.
- **Iteration reading.** Replace $\mu$ repeatedly by the union law of an entropy-*maximising* self-coupling. Entropy and every marginal are nondecreasing. The maximal gain $G(\mu)=\max H(A\cup B)-H(\mu)$ is continuous in $\mu$ and tends to $0$ along the iteration, so every limit point is monotone by Theorem 1. Hence Frankl's conjecture is equivalent to: from every $\mu\ne\delta_\emptyset$, the limiting largest marginal is at least $1/2$. (If the conjecture holds, apply Theorem 2 to the limit; conversely, start from $\mathrm{Unif}(\mathcal F)$, whose limit points are again $\mathrm{Unif}(\mathcal F)$ when the diagonal coupling is chosen at zero gain.) This is a reformulation, not a reduction in difficulty. For arbitrary gaining couplings the gains may be summable and the iteration may stall at a non-monotone measure, so no such claim is made there.

## Credits and literature

The entropy method is due to Gilmer (2022). Its sharpenings, which this note builds on, are by Sawin, Alweiss–Huang–Sellke, Chase–Lovett, Yu, Cambie, Liu, Jiang (2609.08291) and Costa–Sadhu (2610.02295); the tilted variant is by Jahangiri (2612.17059). The type-class bounds are standard (Cover–Thomas). Weighted forms of the union-closed conjecture appear in the literature; see the Bruhn–Schaudt survey and Poonen's weight criterion. Peng (Hexagon 2612.00255v1, Section 9) has priority for Corollary 3 and for the main content of Theorems 1 and 2 and Corollary 4, as described above. **No novelty is claimed for those statements.** The increasing-weight version is credited there to T. Gowers, *FUNC4 – further variants* (weblog, 22 February 2016), which we have not consulted. Lower bounds quoted above: Yang–Zhang (Hexagon 2612.01413v1), Long (2612.01607v1), Qian (2612.02008v1), Dumitru (2612.04815v2).
