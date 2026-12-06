# A fixed strictly concave objective selects a canonical Manin/Lens prior

Fix positive dyadic weights \(w_s\), one for every finite sequence \(s\), with computable sum \(W\) and a uniform effective tail bound, such as \(w_s=2^{-e(s)-1}\) for an effective bijection \(e\). On probabilities on a nonempty closed subset \(A\) of Baire space define
\[
 J(\mu)=\sum_s w_s\sqrt{\mu([s])}.
\]

**Theorem.** This single bounded computable strictly concave objective has a unique maximizer on \(\mathcal P(A)\), even when \(A\) is not compact. The maximizing probability has full support and a known uniform gap at each live cylinder:
\[
 \mu([s])>\left(\frac{w_s}{8W}\right)^2\qquad\text{when }A\cap[s]\ne\varnothing.
\]
The maximizer is independent of the closed-set name. Uniformly producing it is Weihrauch-equivalent to deciding all ill-founded indices in a sequence of trees. On Cantor space the degree is \(\lim\).

On an exact tree target of the previously constructed reversible Manin/Lens channel, this is an objective on the actual prior. Replace \(\mu([s])\) by \(4\cdot 2^{|s|}p(X_s)\), where \(p(X_s)\) is the prior's flow coordinate. The expression is bounded on all law inputs if each rescaled coordinate is capped at 1. The objective then has the same unique maximizing prior on each attainable tree target and the same selection degree. In particular a fixed continuous optimization rule produces a representation-independent canonical prior.

## 1. Compactify the cylinder variables

Use variables \(m_s\in[0,1]\). Impose \(m_\varnothing=1\), \(m_s=0\) if \(A\cap[s]\) is empty, and the inequalities
\[
 \sum_{i\in F}m_{s^\frown i}\le m_s
 \qquad\text{for every finite }F\subseteq\mathbb N.
\tag{1}
\]
The admissible arrays form a nonempty compact subset of the countable product \([0,1]^{\mathbb N^{<\mathbb N}}\). Each law on \(A\) gives such an array. The square-root objective is continuous on the product because any omitted tail is bounded by the sum of the omitted weights, uniformly over all arrays. It therefore attains a maximum on this compact domain.

To prove that no maximizer loses mass, write
\[
 d_s=m_s-\sum_i m_{s^\frown i}\ge0,\qquad
 r_s=\lim_{n\to\infty}\sum_{\substack{u\succeq s\\ |u|=|s|+n}}m_u.
\]
The sums at successive levels are nonincreasing and bounded below. Telescoping their differences gives
\[
 m_s=r_s+\sum_{v\succeq s}d_v.
\tag{2}
\]
Also \(\sum_i r_{s^\frown i}=r_s\) by passage to the limit through a series dominated by \(\sum_i m_{s^\frown i}\). Thus \(r\) is the cylinder array of a subprobability on \(A\), of total mass \(r_\varnothing\). This follows from the consistent discrete distributions at each level, supported on the live prefixes. Any \(s\) with \(d_s>0\) is live. Fix one \(x_s\in A\cap[s]\) for each of them, and add \(d_s\delta_{x_s}\) to the subprobability. Equation (2) at the root shows the result is a probability. At every \(u\), all defect mass from \(s\succeq u\) contributes to \([u]\), so the new mass is at least \(m_u\). If any \(d_s>0\), the child cylinder at the next bit of \(x_s\) gains at least \(d_s\) in addition to all the terms in (2). Strict monotonicity of its square-root term then strictly increases the objective. Hence each maximizing array has \(d_s=0\) for all \(s\) and is an actual probability on \(A\).

The objective is strictly concave on probabilities. Different probabilities differ on a cylinder, whose term is strictly concave with positive weight. Every other term is concave. Thus the maximizer is unique.

## 2. The positive gap

Fix \(x\in A\cap[s]\) and let \(r=w_s/(8W)\). If the maximizing measure has \(m=\mu([s])\le r^2\), change it to
\[
 \mu'=(1-r^2)\mu+r^2\delta_x.
\]
Since \(0<r\le1/8\), we have \(1-m\ge1/2\). In the selected cylinder, using the difference of squares gives
\[
\sqrt{m+r^2(1-m)}-\sqrt m
 = \frac{r^2(1-m)}{\sqrt{m+r^2(1-m)}+\sqrt m}
 \ge \frac{r}{6}.
\tag{3}
\]
Here the denominator is nonzero and at most \(3r\), using \(m\le r^2\). For every other cylinder the new mass is at least \((1-r^2)\) times the old mass. Its square-root loss is at most \(1-\sqrt{1-r^2}\le r^2\) because the old square root is at most one. Hence the gain from (3) is at least \(w_s r/6\), and the combined losses elsewhere are at most \(Wr^2=w_s r/8\). This contradicts maximality and proves the claimed strict gap.

## 3. Computing the unique maximum

Given the liveness decisions for all prefixes, the compact arrays (1) are effectively closed in a computably compact countable product. Conditions on nonlive nodes and the violations of finite inequalities can be enumerated as forbidden open sets. The objective is computable on this product by its fixed effective tail bound. Its supremum over (1) is upper semicomputable: to certify a rational strict upper bound \(b\), check that the compact space is covered by the forbidden open sets and the open set \(J<b\). Semidecidability of effective finite covers supplies this test.

The value is also lower semicomputable with liveness decisions. For each live prefix, choose a branch through it by following least live children. These chosen branches are dense in \(A\) and their finite rational mixtures are weakly dense in \(\mathcal P(A)\). Evaluate \(J\) approximately on such mixtures. Since the maximum on (1) is an actual probability on \(A\), the lower and upper values coincide. The maximizing array is then an effectively closed singleton in the computably compact product. To recover any finite precision, enumerate the complement and search for a small rational cylinder whose complement has a finite subcover from that enumeration. Existence follows from compactness. This computes the unique array. To compute the probability, find a finite collection of deep cylinders whose certified combined mass exceeds \(1-\varepsilon\). The search terminates because the masses on that level sum to one. Choose a supported representative in each cylinder using liveness. The small diameters bound the error of replacing their probabilities by corresponding point masses, with residual mass below \(\varepsilon\).

The liveness decisions are all supplied in one parallel well-foundedness call. Conversely, form the tagged union closed set from a sequence \((T_i)\), with one known fallback point in the zeroth cylinder and \([T_i]\) in the cylinder tagged \(i+1\). The gap for that cylinder turns a name for the maximizing measure into a decision whether \(T_i\) has a branch. This proves the Baire-space equivalence. On Cantor space, liveness is a uniform \(\Pi^0_1\) property, so \(\lim\) suffices. For hardness, put an optional isolated point in each binary cylinder \([0^i1]\) according to whether the \(i\)-th given stream stays zero and always include \(0^\infty\). Reading the same gap computes the parallelized limited principle of omniscience. [Brattka–Gherardi](https://arxiv.org/abs/0905.4679)

The maximization proof, the probability representation and the degree claims are written arguments. For the relation to arbitrary full-support selection, see the [companion proof](FullSupport.md). The gain inequality has a [Lean proof](SquareRootReserve.md).
