# An arbitrary auxiliary channel at criticality

Write $\alpha$ for independence number, $\Theta(B)=\lim_n\alpha(B^n)^{1/n}$ for Shannon capacity, juxtaposition for strong product, $+$ for disjoint union, $\vee$ for complete join, and $E_a$ for the independent alphabet of size $a$. Graphs are finite, simple and nonempty.

## 1. Partial words with arbitrary prices

Fix graphs $Z_1,\ldots,Z_d$ and positive prices $c_i$. Allow any finite number of slots of each type $Z_i$. In each slot a word may specify a letter or leave a blank. Each word also has one fully specified letter of $W$. A code distinguishes every pair of different words by distinct nonadjacent letters in some commonly occupied coordinate. Put
$$
 \Phi_c(W)=\sup_{\mathcal C}\sum_{w\in\mathcal C}\prod_i c_i^{-a_i(w)}
$$
where $a_i(w)$ counts the specified slots of type $i$ and the supremum includes all slot counts.

A spectral point $\phi$ is a nonnegative graph parameter normalized on a singleton, additive on sums, multiplicative on products and monotone under distinction-preserving maps. Let $D_c$ consist of the spectral points with $\phi(Z_i)\le c_i$ for every $i$.

**Theorem 1.** With empty minimum interpreted as infinity,
$$
 \lim_{k\to\infty}\Phi_c(W^k)^{1/k}
 =\min_{\phi\in D_c}\phi(W)
 =\sup_{q\ge1,\ h_i\ge0}
 \left(\frac{\Theta(W^q\prod_i Z_i^{h_i})}{\prod_i c_i^{h_i}}\right)^{1/q},
 \tag{1}
$$
where $q,h_i$ are integers. Every strict lower bound on the middle quantity has a finite ordinary code certificate without blanks. If $D_c$ is empty then $\Phi_c(E_1)=\infty$.

**Proof.** For every spectral point the weight sum at prices $\phi(Z_i)$ is at most $\phi(W)$. Concatenate $l$ members and group by occupied counts $a_i$. For a class of size $s$ with $b_i$ available slots in total of type $i$, map
$$
 E_s\prod_i Z_i^{b_i-a_i}\ \longrightarrow\ W^l\prod_i Z_i^{b_i}
$$
by filling blanks in order. Different members retain a distinction and for identical members the fillings retain every distinction. Hence $s\le\phi(W)^l\prod_i\phi(Z_i)^{a_i}$. Sum the normalized bounds over polynomially many classes and take roots. This gives the upper bound for every $k$. The limit exists by concatenation. Ordinary codes in powers of $W^q\prod Z_i^{h_i}$ give the lower bound by the right side.

Use [Zuiddam's spectral formula](https://arxiv.org/abs/1807.00169) and the compact convex model of the spectrum in logarithmic coordinates on vertex-transitive graphs from [Vrana and Zuiddam, §7.1](https://arxiv.org/abs/2611.34664). For every graph $B$, $\log\phi(B)$ is continuous and convex in this model. In $B^n$ the type classes with given letter counts are vertex transitive. Their maximum spectral value is between $\phi(B)^n/(n+1)^{|B|}$ and $\phi(B)^n$, by deleting edges between classes. Normalized logarithms of these maxima are convex and converge to the desired function.

Let $f=\log\phi(W)$ and $g_i=\log\phi(Z_i)-\log c_i$. For $T>0$ apply compact convex minimax to $f+\sum_i t_i g_i$ with $0\le t_i\le T$, convex in the spectral coordinates and affine in the multipliers. Thus
$$
 \sup_{0\le t_i\le T}\min_\phi\left(f+\sum_i t_i g_i\right)
 =\min_\phi\left(f+T\sum_i(g_i)_+\right).
$$
The latter increases to the constrained minimum by compactness, diverging for infeasible constraints. Any sequence of minimizers with bounded objective as $T\to\infty$ has only feasible limit points. Rational multipliers suffice by continuity. Write $t_i=h_i/q$ and apply the spectral formula. Passing from capacity to a finite power preserves strict inequalities. For $W=E_1$ all powers coincide, giving the last assertion. $\square$

For countably many prices take all finite sublists. Compactness gives the simultaneous minimum as the supremum of the finite minima. For example, assign $c_i=\psi(Z_i)$ for every vertex-transitive graph and a pointwise minimal spectral point $\psi$. The type-class comparison shows every feasible point is below $\psi$ everywhere, so (1) recovers $\psi$ alone.

## 2. A fixed channel implementing two prices exactly

Suppose graphs $G,H$ have a code of size $D$ in $GH$. Choose prices $u,v>0$ with $uv=D$, and positive integers $a,b$ with $au=bv=M/2$ for an integer $M$. Put
$$
 X=E_M\vee(aG+bH).
$$
Integer coefficients denote disjoint copies. With slots $G,H$ and prices $u,v$, for **every** auxiliary graph $W$,
$$
 \lim_{n\to\infty}\frac{\alpha(X^nW)}{M^n}=\Phi_{u,v}(W).
 \tag{2}
$$
This keeps exactly one use of $W$. Neither the graphs nor the prices need depend on $W$.

**Upper bound.** In each position independently draw a uniform pure letter of $E_M$ and one of the other summands, each $G$ copy with probability $u/M$ and each $H$ copy with probability $v/M$. Keep codewords agreeing with the chosen pure letter wherever pure and the chosen summand wherever outside. Erase pure letters to blanks. All distinctions persist because opposite join sides cannot distinguish and only one letter or summand was retained on either side. The expected partial weight of each word is $M^{-n}$, proving the bound.

**Lower bound.** Replace each logical $G$ slot by a block of $N$ physical positions. A blank gets all $M^N$ pure words. For a specified letter, take every first-passage sign string of length $r\le N$ hitting $+1$ for the first time at $r$, with $G$ positive and $H$ negative. Use all choices of copies at the indicated positions. Pair the $(r-1)/2$ negative positions with as many positive ones in a fixed manner. In each pair use the given code of size $D$. The remaining positive position carries the logical letter. Fill the suffix freely with pure letters.

Each fiber is a code and distinct nonconfusable logical letters have mutually distinguishing fibers. Indeed first-passage strings are prefix-free, distinct copies distinguish, and at identical prefixes with identical copies the pair codes and remaining letter suffice, together with suffix distinctions. A string of length $r=2k+1$ contributes the following fraction of $M^N$.
$$
 \frac{a^{k+1}b^k D^k}{M^{2k+1}}=\frac{2^{-r}}{u}.
$$
Summing gives the probability of hitting $+1$ by $N$ for a fair walk, divided by $u$. This tends to $1/u$ by recurrence. For $H$ use first passage to $-1$, giving $1/v$. Replace all slots of a fixed partial code independently, keeping $W$ unchanged. Distinctions between logical words survive, so the resulting normalized sizes tend to the partial weight sum. Normalized optima are nondecreasing by appending pure letters. This proves (2).

## 3. The critical complementary pair

For [Mergen's pair](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html) on the 63 nonzero even vectors of $\mathbb F_2^7$, let distinct vectors be adjacent at dot product zero in $G$ and one in $H$. The diagonal gives $D=63$. Take $a=63,b=64,u=8,v=63/8,M=1008$. The endpoint computation in [the accompanying proof](AuxiliaryChannels.md) gives $\Theta(G)=\Theta(H)=7$ and $\Theta(GH)=63$. Both graphs have every spectral price at most nine, by transitivity and the seven-cliques. Indeed independent uniform translates of a clique in each position give a clique covering any word with probability $9^{-n}$, so $O(n9^n)$ cliques suffice to cover the power by the union bound. The spectral minimum formula and diagonal code thus give points with prices $(7,9)$ and $(9,7)$. Log convexity of their transitive coordinates gives $(8,63/8)$. The constraints of (1) force equality in both by the diagonal code.

Consequently the first limit below exists for every $W$ and the iterated limit is
$$
 \lim_{k\to\infty}
 \left(\lim_{n\to\infty}\frac{\alpha(X^n W^k)}{1008^n}\right)^{1/k}
 =\min_{\phi(G)=8,\ \phi(H)=63/8}\phi(W).
$$
In particular a strict gain over $\alpha(W)^k$ after normalization for some finite $k,n$ is equivalent to the constrained minimum being strictly larger than $\alpha(W)$. A strict finite gain propagates by repeating the entire code. At one use the corresponding exact test is $\Phi_{u,v}(W)>\alpha(W)$.

Finally let $J=E_R\vee(m(aG+bH))$ vary with $\delta=mM/R-1\ge0$, $n\to\infty$ and $n\delta\to0$. The normalized one-use optimum $\alpha(J^n W)/R^n$ still tends to (2). The upper sampling proof now gives each outside letter expected weight $1/(mM)$, so the upper bound loses at most $(1+\delta)^n$. In the lower proof each stopping prefix gains the factor $(1+\delta)^r$ relative to the critical construction. This proves the claim. It distinguishes gains bounded away from zero on this scale and does not decide the first occurrence of a vanishing gain.
