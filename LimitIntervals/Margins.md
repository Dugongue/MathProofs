# Exact local independence on prescribed modular fibers

Let $`A`$ have columns $`a_i\in(\mathbb Z/q)^r`$ for $`1\le i\le m`$, $`q\ge2`$. Let $`\mu`$ be independent bits with probabilities $`p_i\in[\alpha,1-\alpha]`$, $`0<\alpha\le1/2`$. A basis is a set of $`r`$ columns invertible modulo $`q`$. Suppose bases have nonnegative weights summing to $`\lambda>0`$, with total weight through column $`i`$ at most $`p_i(1-p_i)`$. For an integer $`t\ge1`$ put

```math
C=4/\alpha,\quad B=(1+(q-1)e^{-4\lambda/q^2})^r-1,\quad \delta=e^{2t}C^{2t}B.
```

**Theorem.** If $`\delta\le1/2`$, for every $`b`$ there exists a probability law $`\pi_b`$ on $`Ax=b`$ matching the product law on every set of at most $`t`$ coordinates. For every feasible $`x`$,

```math
\left|\frac{\pi_b(x)}{q^r\mu(x)}-1\right|\le4\delta e^{-3t/2}C^{-t}.
```

The estimate gives positive mass throughout the prescribed fiber. For uniform bits, $`\ell`$ disjoint bases give $`\lambda=\ell/4`$. In particular $`\ell\ge q^2(\log(4r(q-1))+2t(1+\log8))`$ suffices, by $`(1+x)^r-1\le2rx`$ when $`rx\le1/2`$. This gives a sufficient regime for exact low-order marginals. Compare the existence problem for graph orientations in [Jafari](https://arxiv.org/abs/2610.07034), modular walks in [Benjamini, Kozma and Romik](https://arxiv.org/abs/math/0405601) and correction of distributions in [Rubinfeld and Xie](https://people.csail.mit.edu/ronitt/papers/Rubinfeld_Xie.pdf).

## The character estimate

Use the unnormalized measure $`\nu=q^r\mathbf1_{\{Ax=b\}}\mu`$. For every real multilinear polynomial $`P`$ of degree at most $`d`$,

```math
|\nu(P)-\mu(P)|\le e^{d/2}B\|P\|_{2,\mu}.\tag{1}
```

For a nonzero character index $`z`$ expand $`\exp(2\pi i z\cdot Ax/q)`$ in the orthonormal product basis formed from constants and standardized bits. At site $`i`$ the squared constant coefficient is $`|1-p_i+p_i\exp(2\pi i z\cdot a_i/q)|^2`$. Thus squared coefficient masses are the law of independent inclusions with probabilities

```math
s_i=4p_i(1-p_i)\sin^2(\pi z\cdot a_i/q).
```

The mass in degrees at most $`d`$ is at most $`e^d\prod_i(1-(1-e^{-1})s_i)`$ by exponential Markov. Cauchy–Schwarz and $`\sin(\pi/q)\ge2/q`$ bound the absolute contribution against $`P`$ by

```math
e^{d/2}\|P\|_2\exp\left(-4q^{-2}\sum_{i:z\cdot a_i\ne0}p_i(1-p_i)\right).
```

Choose a basis $`J`$ according to normalized packing weights. By capacity and Jensen the exponential is at most

```math
\mathbb E_J\exp(-4\lambda|\{i\in J:z\cdot a_i\ne0\}|/q^2).
```

Summing over all nonzero $`z`$ gives $`B`$ since the basis change is bijective even for composite moduli. Character orthogonality proves (1).

## Correcting the moments without leaving the fiber

We use $`\|P\|_4^2\le C^d\|P\|_2^2`$ under $`\mu`$. For a standardized bit $`Y`$, $`|Y|\le1/\sqrt\alpha`$. Expansion and $`4|a b^3|/\sqrt\alpha\le2a^2b^2+2b^4/\alpha`$ give

```math
\mathbb E_Y(a+bY)^4\le a^4+8a^2b^2+3b^4/\alpha\le(a^2+Cb^2)^2.
```

Write $`P=U+YV`$ with degrees at most $`d,d-1`$ on the remaining coordinates. The triangle inequality in $`L^2`$ gives $`\|P\|_4^2\le\|U\|_4^2+C\|V\|_4^2`$, and induction finishes.

For degree at most $`t`$, apply (1) to $`P^2,P^4`$, reducing powers of bits. Since $`\|P^4\|_2=\|P^2\|_4^2\le C^{2t}\mu(P^4)`$, and similarly for $`P^2`$,

```math
\nu(P^2)\ge(1-\delta)\mu(P^2),\qquad \nu(P^4)\le(1+\delta)\mu(P^4).
```

Hölder gives $`\nu(|P|)\ge\nu(P^2)^{3/2}/\nu(P^4)^{1/2}\ge C^{-t}\|P\|_2/4`$ for nonzero $`P`$. Thus (1) implies

```math
|\mu(P)-\nu(P)|\le4\delta e^{-3t/2}C^{-t}\nu(|P|).
```

The discrepancy is a well-defined bounded linear functional on the restrictions of degree-at-most-$`t`$ polynomials in $`L^1(\nu)`$. Extend by finite-dimensional Hahn–Banach and represent by a function $`h`$ bounded by this same constant, strictly below one. Put $`\pi_b=(1+h)\nu`$. Testing the constant gives mass one. Testing indicators of bit assignments gives the required marginals.

## Simultaneous transport and exact noise

On a connected bipartite pattern orient from rows to columns and remove one row from the signed incidence matrix. Spanning trees give bases by leaf expansion. Prescribed row and column sums with equal totals modulo $`q`$ determine a reduced demand after negating the column demands. The omitted equation then follows automatically.

Suppose a second pattern admits a family of bijective relabelings onto the first by row and column permutations. A single random subpattern meets the same demand after every relabeling precisely when the demand is invariant under all relative permutations, assuming compatible totals and the packing hypothesis for uniform bits. Necessity follows by comparing relabelings. Pull back $`\pi_b`$ by one fixed relabeling for sufficiency. Every relabeling merely permutes the bits, preserving uniform $`t`$-wise independence.

In particular take invertible matrices on the two vertex classes with every supported matching pair sending edges into the target pattern of equal size. Such pairs exist by determinant expansion, and the inclusions are bijections by size. Fix a row matching $`\sigma_0`$ and draw arcs $`\sigma_0(i)\to x`$ for nonzero matrix entries at $`(x,i)`$. Relative permutations use directed cycles. Every simple cycle extends by fixing the other matched vertices, and each internal arc of a strongly connected component belongs to a cycle. Hence invariance is exactly constancy on those components, with the same argument for columns.

For an arbitrary random initial bit vector $`X`$, choose a flip vector conditionally with all probabilities $`\alpha`$, replacing $`a_i`$ by $`(1-2X_i)a_i`$ and the target by $`b-AX`$. Signs preserve the basis condition, and the packing must now use capacities $`\alpha(1-\alpha)`$. The output $`Z`$ meets the demand. For every $`|S|\le t`$,

```math
\mathbb E[(-1)^{\sum_{i\in S}Z_i}\mid X]=(1-2\alpha)^{|S|}(-1)^{\sum_{i\in S}X_i}.
```

Thus for $`t\ge2`$ every pairwise disagreement probability $`p`$ becomes exactly $`p+2\alpha(1-\alpha)(1-2p)`$. This holds simultaneously for arbitrary weighted graph cuts on the coordinates.
