# The exact number of marks for simultaneous approximation

Use $X,G,L_m,a_m$ and the probability measure of [Deforming every embedding](Absolute.md). For $x\in K^{\rm ab}$ write $[x](\sigma)=\sigma x$.

## Theorem 1. A sharp bound for arbitrary tuples

Fix $r\ge1$. There is a fixed $r\times(rd+1)$ matrix $\Gamma$ over $K$, each row summing to one, with the following property. Take
$$
(x_1,\ldots,x_r)^{\mathsf t}=\Gamma(a_{m_1},\ldots,a_{m_{rd+1}})^{\mathsf t}
$$
at successively divisible levels starting above any prescribed divisor. Require every $x_i$ to generate a normal basis of the top field over $K$ and to generate that field over $\mathbf Q$. Then the closure of $([x_i])_i$, in the uniform norm or in any $L^p$ norm for $1\le p<\infty$, is precisely
$$
\{ f:X\to\mathbf C^r\text{ compatible with mean }(1,\ldots,1)
\text{ on every fiber}\}
$$
in the corresponding space, with continuity understood for the uniform norm. All field inclusions can be strict. A single cofinal sequence of such blocks has the entire closure as its set of subsequential limits, simultaneously for these norms.

**No fixed matrix over $K$ with fewer columns works**, even in $L^1$, even with arbitrary unrelated levels, allowing any translates of the individual marks and dropping all generation conditions.

### Proof of sufficiency

Take a basis $\beta_1,\dots,\beta_d$ of $K/\mathbf Q$. Write $N=rd$, and let $v_1,\dots,v_N$ list the vectors $\beta_j e_i$ of $K^r$. Set $q_j=2^{j-1}$ and
$$
v_{N+1}=-\sum_{j=1}^N(q_j/q_{N+1})v_j,\qquad
s=\sum_{j=1}^{N+1}v_j.
$$
Every component of $s$ and of $v_{N+1}$ is nonzero by basis independence. Divide each row of the column matrix $(v_j)$ by the corresponding component of $s$ to get columns $\gamma_j$. The first $N$ remain a rational basis, the last has no zero component and $\sum q_j\gamma_j=0$.

It suffices to approximate finite-level targets on some $X_m$, $H=G_m$. Indeed fiberwise averaging over the kernel of $G\to H$ preserves compatibility and fiber means, and converges by uniform continuity or density of locally constant functions. The finite-dimensional real-linear map
$$
(K\otimes_{\mathbf Q}\mathbf R)[H]\longrightarrow
\{f:X_m\to\mathbf C\text{ compatible}\},
\qquad \sum_h u_h h\longmapsto
\left(\sigma\mapsto\sum_h \sigma(u_h)\sigma(h a_m)\right)
$$
is an isomorphism. Here embeddings are extended real-linearly on tensors. This is the normal basis isomorphism followed by the archimedean decomposition of $L_m\otimes_{\mathbf Q}\mathbf R$. Fiber means correspond to the augmentation $\sum u_h$ because $a_m$ has normalized trace one.

Represent the target in these coordinates by $u$. With $e$ the group identity and $\mathbf1$ the all-ones vector, write uniquely
$$
u-\mathbf1 e=\sum_{j=1}^N \gamma_j w_j,\qquad w_j\in\mathbf R[H].
$$
Every $w_j$ has augmentation zero. Put $w_{N+1}=0$ and use $w_j(\chi)=\sum_h w_{j,h}\chi(h)$. Prescribe cumulative multipliers
$$
P_j(1)=1,\qquad P_j(\chi)=M q_j+w_j(\chi)\quad(\chi\ne1).
$$
Their combination by $\Gamma$ gives exactly the Fourier evaluation of $u$. Indeed translating $a_m$ by $h$ multiplies the $\chi$ entry by $\chi(h)$, and the large terms cancel. The ratios $P_j/P_{j-1}$ for $j>1$ tend to two off the identity with conjugate symmetry. The first array is also feasible for large $M$ by dividing off the constant $M/2$ off the identity and adding the two logarithmic arrays. Apply Lemma 1 of [Deforming every embedding](Absolute.md) to these increments, reserving the prime of Lemma 2 at the top.

For each row the last contribution has nonzero scalar coefficient. Every character outside the penultimate quotient sees only this contribution, and the mean is one. For any remaining zero Fourier coefficient append to the top level a sufficiently large prime in a class where its character is nontrivial. The last contribution changes by a factor different from one while the others are fixed. Preserve all previously nonzero old coefficients in all rows by taking the norm large, and exclude all primes above the reserved rational prime. By the house estimate, each alteration can have arbitrarily small uniform cost. Only finitely many repairs are needed. This proves normality and Lemma 2 gives absolute primitivity.

The means and symmetry are necessary by continuity. For a universal sequence, repeat a countable uniformly dense list of compatible finite-level targets with the required means, approximating with errors tending to zero. Include the preceding top modulus and $(j!)$ as initial divisors at step $j$. The same list is dense in every stated $L^p$ space. $\square$

### Proof of necessity

Fix a nontrivial quadratic character $\eta$ of $G$, available by taking a quadratic extension of $K$. Choose one lift $\sigma_v$ per embedding $v$ of $K$. Extract from each target the vector of its $\eta$ coefficients on the fibers divided by $B_{\sigma_v,\eta}$ from [Deforming every embedding](Absolute.md). This is a continuous real-linear operation in $L^1$. On compatible targets of mean one its range is the full archimedean image of $(K\otimes_{\mathbf Q}\mathbf R)^r$. Indeed at a level containing $\eta$ one can vary its coordinate freely by the group ring isomorphism and the real idempotent for $\eta$, since $E_\eta(m)>0$.

A translated mark contributes to this vector its column in the archimedean image multiplied by a real number in
$$
\{0\}\ \cup\ (-\infty,-1]\ \cup\ [1,\infty).
$$
The zero occurs when $\eta$ is absent. Otherwise this follows from the Euler factors and $\eta(h)=\pm1$. With at most $rd$ columns either the real span is proper, or the columns are a basis and these restrictions leave an open set missing in basis coordinates. Neither permits density. $\square$


## Theorem 2. Loss of the mean below exponent one

For the very same sequence, every compatible finite measurable tuple is a subsequential almost-everywhere limit. If it belongs to $L^p$ for some $0<p<1$, convergence can also be required in that space, simultaneously for all such exponents for which it is integrable. The restriction on the mean disappears. Moreover every compatible Baire-one tuple is the limit of a subsequence at **every** point of $X$.

**Proof.** Approximate a measurable tuple by bounded compatible locally constant tuples $f_j$ converging almost everywhere and in every indicated $L^p$. For detail, truncate at height $j$, then approximate the truncation in $L^1$ to error $2^{-j}$ by finite quotient averages. Summability gives almost-everywhere convergence of the errors and concavity gives their $L^p$ convergence. For Baire-one data instead use a pointwise convergent sequence of continuous functions, symmetrize by averaging with the conjugate pullback by $J$, and approximate uniformly by finite-level functions to vanishing error.

There exist disjoint $J$-stable clopen sets $A_j$ having arbitrarily small positive relative measure $\delta_j$ in every fiber. For instance $G$ surjects onto $\mathbf Z_3$ by the cyclotomic tower, since restriction has open image in the cyclotomic $\mathbf Z_3$ group over $\mathbf Q$. Choose conjugate origins on paired fibers, and note that on real fibers conjugation maps to zero in this quotient. Use disjoint cylinders there, shrinking each as needed. If $c_j$ is the fiberwise mean of $f_j$, add on $A_j$ the compatible correction $(\mathbf1-c_j)/\delta_j$. Each point is affected at most once. Take
$$
\delta_j^{1/j}(1+\|c_j-\mathbf1\|_\infty)<2^{-j}.
$$
For each fixed $0<p<1$ the integral of the $p$-th power of the correction tends to zero by the factor $\delta_j^{1-p}$. The corrected targets are continuous with the right means. Approximate each uniformly to error $2^{-j}$ along a subsequence by Theorem 1. $\square$
