# A common spectrum for every tiling of the line with a fixed translation set

**Theorem.** Let a measurable subset of $\mathbf R$ of positive finite measure tile the line by translations from $T$ with multiplicity one almost everywhere. All such tiles with the same $T$ have a common spectrum. In particular the tile-to-spectral direction of [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) holds without boundedness assumptions.

The input concerning unbounded sets is [Periodicity of translation sets and spectra for finite-measure sets on the line](../PeriodicConfigurations/Periodicity.md). The rest of the argument is given here, including the finite step. The latter uses the solution of the Coven–Meyerowitz problem by [Hu, Li, Wang, Wang, Wu and Zhu](https://arxiv.org/abs/2609.14026) and independently [Prajapati](https://arxiv.org/abs/2609.22280). Section 2 gives a Chinese remainder presentation of the argument of Prajapati, Sections 3–6. These are recent preprints. For the universal spectrum setting see [Lagarias and Wang](https://doi.org/10.1006/jfan.1996.3008) and [Dutkay and Lai](https://arxiv.org/abs/1301.0814).

## 1. Rationality of the translation set

Normalize one tile to have measure one, scaling $T$ by the same factor. By periodicity we can write
$$
 T=F+m\mathbf Z,\qquad |F|=m\in\mathbf N,
$$
with distinct representatives modulo $m$. Integration over a period shows that every tile for these translations has measure one. Translate $T$ so that $0\in F$, which does not change the family of tiles. Periodizing any one tile modulo $m$ gives the indicator of a set $E$ on the circle of length $m$, since a nonnegative integer periodization whose translates sum to one has only values zero or one almost everywhere. The translates $E+t$ for $t\in F$ partition that circle up to null sets.

Use the [dilation lemma of Grebík, Greenfeld, Rozhoň and Tao](https://wrap.warwick.ac.uk/174823/1/WRAP-Measurable-tilings-abelian-group-actions-23.pdf). For clarity, put $P=\sum_{t\in F}\tau_t$ for the sum of translation operators on the circle. Since $P\mathbf1_E=1$, for any prime $\ell>m$ we have
$$
 \sum_{t\in F}\tau_{\ell t}\mathbf1_E
 \equiv P^\ell\mathbf1_E=m^{\ell-1}\equiv1\bmod\ell
$$
by commutativity and the binomial theorem. The left side takes values between zero and $m$, hence equals one. By iteration the dilations $rF$ all give tilings for positive integers $r\equiv1\bmod m!$. If some $t/m$ were irrational, these dilations would bring $t$ arbitrarily close to zero on the circle. This contradicts disjointness from the copy at zero, by continuity of translations in $L^1$ and positivity of $|E|$.

Thus for some positive integer $N$, setting $d=m/N$, we have
$$
 T=d(B+N\mathbf Z),\qquad B\subset\{0,\ldots,N-1\}.
 \tag{1}
$$
For each tile $\Omega$ of $T$ and almost every $x\in[0,d)$ the set
$$
 A_x=\{j\in\mathbf Z:x+dj\in\Omega\}
$$
tiles $\mathbf Z$ by $B+N\mathbf Z$, by imposing the tiling identity simultaneously at the countably many $x+dj$. Therefore $A_x$ projects injectively modulo $N$, and its projection and $B$ tile the cyclic group $C_N=\mathbf Z/N\mathbf Z$ by unique addition. In particular $N/m$ is an integer.

## 2. Cyclic tiles and mixed Fourier zeros

For $A\oplus B=C_N$, call a divisor $s>1$ of $N$ a zero order for $A$ if its indicator has zero Fourier coefficient at a character of order $s$. The same then holds at every such character by Galois conjugacy. For each prime $\ell\mid N$ the orders $\ell,\ldots,\ell^{v_\ell(N)}$ are partitioned between the zero orders of $A$ and $B$. Indeed each occurs on at least one side by the tiling equation. For each side the product of the corresponding distinct cyclotomic polynomials divides its mask polynomial. Evaluating at one shows that the number on that side is at most the $\ell$-valuation of its size. Since $|A||B|=N$, equality holds and there is no overlap.

We show by induction on $N$ that for either side the product of any nonempty selection of its prime-power zero orders at **distinct primes** is again a zero order. The case $N=1$ is vacuous. For $N>1$ choose a prime $p\mid N$ and label the two sides so that $B$ has zero order $p$. Write
$$
 C_N=C_{p^e}\times G,\qquad p\nmid|G|,\qquad H=C_{p^{e-1}}\times G
$$
by the Chinese remainder theorem. Slice the sets according to the first digit in the $p$ coordinate, writing $A_i,B_j\subset H$ for the slices. Thus $(x,g)$ in slice $i$ represents $(i+px,g)$. The $B_j$ have equal positive sizes and the $A_i$ do not all have equal sizes by the order $p$ assignment.

Write $F_{ij}=\mathbf1_{A_i}*\mathbf1_{B_j}$ on $H$. These functions take values zero or one by uniqueness of addition. They depend only on the $G$ coordinate. Indeed take a character of $H$ with nontrivial first component given by a root $\theta$ of $p$-power order. Lifting by a $p$-th root $\zeta$ of $\theta$, the Fourier tiling equation gives
$$
 \left(\sum_i\zeta^i\widehat{\mathbf1_{A_i}}\right)
 \left(\sum_j\zeta^j\widehat{\mathbf1_{B_j}}\right)=0
$$
where the coefficients are evaluated at the chosen character, using a consistent sign convention. Since $\zeta$ has degree $p$ over the field generated by $\theta$ and the character values on $G$, one of the coefficient lists vanishes completely. Thus all $F_{ij}$ have zero coefficient there.

For a character with trivial first component use a primitive $p$-th root in the same identity. Then one of the two coefficient lists is constant. This gives
$$
 F_{ij}-F_{il}-F_{kj}+F_{kl}=0
$$
by Fourier inversion. At each point of $G$ the binary array $(F_{ij})$ has one entry equal to one on each cyclic diagonal $i+j=c\bmod p$. Indeed the carry in the first component of $H$ does not affect a function depending only on $G$. If two rows differ, their difference is constant and they must be the all-zero and all-one rows in some order, forcing all rows constant. Otherwise all rows coincide. Consequently the ones form a single row or a single column.

Write $F_{ij}=X_i+Y_j$ on $G$ for the indicators of the resulting row and column choices. These indicators partition $G$. The convolution identities
$$
 F_{ij}*F_{kl}=F_{il}*F_{kj}
$$
hold on $H$ by commutativity, hence on $G$ since lifting to $H$ multiplies the convolution by $p^{e-1}$, cancellable over the integers. Expanding gives $(X_i-X_k)*(Y_j-Y_l)=0$. Sum over $k,l$ and reduce modulo $p$ to get $X*Y=0$ in the group ring over $\mathbf F_p$, where $X=\sum_i X_i$ and $Y=\sum_jY_j$. Since $X+Y=\mathbf1_G$, the convolution square of $X$ is constant, so its $p$-th power is constant. But this power simply permutes the coefficients by $g\mapsto pg$. Thus $X$ is constant even as a binary function. A choice always by columns is impossible, since $|A_i||B_j|$ varies with $i$. It follows that each $F_{ij}$ is independent of $j$, and for any fixed $j$ these functions partition $H$ as $i$ varies.

Translate each $A_i$ independently by $(h_i,0)$ in $H$. The sum of their translated indicators tiles with each $B_j$ by invariance of $F_{ij}$ in the first component. This sum is an indicator because $B_j$ is nonempty. Denote the resulting set by $C_h$. Thus
$$
 C_h\oplus B_j=H
 \tag{2}
$$
for all choices.

All primary zero orders of $A$ away from $p$ pass to each $C_h$ since the $G$ coordinate has not changed. Each primary order $p^t$ of $A$ has $t\ge2$ and passes as $p^{t-1}$ to every $A_i$, by the degree-$p$ argument above applied to $A$ alone. Hence $C_h$ has that lower zero order too. These account for the full lists by the sizes $|C_h|=|A|$ and the prime-power count. In (2) every $B_j$ therefore has exactly the original lists of $B$ away from $p$, and its $p$-list consists of the orders $p^t$ of $B$ with $t\ge2$ lowered to $p^{t-1}$.

Take a proposed mixed order for $A$. Away from $p$, induction for $C_0$ directly gives the zero. If the order uses $p^t$ with $t\ge2$, lower that exponent by one. At the resulting character of $H$, induction makes the transform of $C_h$ vanish for **every** $h$. Varying just one $h_i$ by one multiplies the $i$-th contribution by a nontrivial root, so that contribution must vanish. Thus every slice vanishes there, giving the original zero for $A$ by summation. For $B$, apply induction directly to every $B_j$, again lowering any $p$ exponent by one and dropping the $p$ factor if the exponent was one. Whenever the remaining order is nontrivial this gives the zero by summing the slices with their character factors. The sole remaining case is the known order $p$. This proves the mixed zero assertion.

## 3. The common spectrum

For the fixed $B$ in (1), the prime-power orders assigned to its complement are independent of the complement. Write $J$ for their set. Use the following subset of $C_N$ as frequency labels:
$$
 L=\left\{\sum_{\ell^s\in J} u_{\ell,s}\frac{N}{\ell^s}\bmod N:
                   0\le u_{\ell,s}<\ell,\quad u_{\ell,s}\in\mathbf Z\right\}.
$$
For two distinct digit choices the order of the difference is the product over primes where they differ of the largest power with a changed digit. This follows by taking the $\ell$-part of the difference divided by $N$ in $\mathbf Q/\mathbf Z$. Thus the choices are distinct, and $|L|=N/m$. By Section 2 every nonzero difference has order a zero order of every complement. So $L$ is a common spectrum for the finite fibres modulo $N$.

On the real line take
$$
 \Gamma=\{l/m+k/d:l\in L,\ k\in\mathbf Z\},
$$
using any representatives for $L$. Under the fibre decomposition of $L^2(\Omega)$, the exponential at this frequency has entries on $A_x$ equal to
$$
 e^{2\pi i(l/m+k/d)x}\,e^{2\pi i l j/N}
 \qquad(j\in A_x).
$$
At almost every $x$ the vectors indexed by $l$ are orthogonal, have squared norm $N/m=1/d$, and span the fibre. For each $l$, the scalar factors indexed by $k$ are a modulation of the ordinary Fourier basis on $[0,d)$ with squared norms $d$. This proves orthonormality and completeness, by taking inner products first on the fibres and then on the interval. The construction uses $T$ alone. Undoing the initial scaling proves the assertion.

