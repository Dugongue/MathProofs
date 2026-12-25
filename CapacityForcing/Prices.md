# Recovering simultaneous spectral prices from one unrestricted capacity

An ordinary Shannon capacity can determine the values of a whole family of graphs at the **same** optimizing spectral point. This allows one to recover infinitely many comparisons after optimization. We give a quantitative version, a criterion for replacing components while preserving the exact capacity, and a construction with arbitrary prescribed families of subsets on which the prices become visible.

All graphs are finite, simple and nonempty. A code is an independent set. Write $`\boxtimes`$ for strong product, powers for strong powers, $`\sqcup`$ for disjoint union, $`\vee`$ for join and $`E_a`$ for the edgeless graph on $`a`$ vertices. A spectral point $`f`$ is additive on disjoint unions, multiplicative on strong products, normalized by $`f(E_1)=1`$ and monotone for maps that preserve distinct nonadjacent pairs. We use [Zuiddam's duality theorem](https://arxiv.org/abs/1807.00169) and [Vrana's join identity as recalled in Lemma 4.2](https://arxiv.org/pdf/2512.05357#page=5),

```math
\Theta(H)=\sup_{n\ge1}\alpha(H^n)^{1/n}=\min_f f(H),
\qquad
f(H\vee K)=\max\{f(H),f(K)\}.
```

In particular $`1\le f(H)\le |V(H)|`$. A value oracle gives rational approximations at any requested precision. Use natural logarithms.

## 1. One capacity determines all component prices

**Theorem 1.** Let $`S=\bigsqcup_{i=1}^d H_i`$, $`a=\Theta(S)`$. All spectral points minimizing $`S`$ have the same vector $`z=(f(H_i))_i`$. The vector and $`a`$ compute each other uniformly from the graphs. For every spectral point $`g`$,

```math
\left\|\frac{(g(H_i))_i}{g(S)}-\frac za\right\|_1
\le \sqrt{2\log(g(S)/a)}. \tag{1}
```

An arbitrary code $`C`$ in $`S^n`$ also estimates $`z/a`$. Its mean frequency vector $`p`$ of component labels under a uniform codeword satisfies

```math
\left\|p-\frac za\right\|_1
\le \sqrt{2\left(\log a-\frac{\log |C|}{n}\right)}. \tag{2}
```

**Proof.** Write $`L`$ for the component string of a uniform codeword, $`p_j`$ for its marginal at site $`j`$ and $`p=n^{-1}\sum_jp_j`$. Conditional on $`L=l`$ the code has at most $`\prod_j g(H_{l_j})`$ words, by the spectral upper bound on that product. With $`q_i=g(H_i)/g(S)`$ the entropy chain rule gives

```math
\log |C|\le H(L)+n\sum_i p_i\log g(H_i)
=n\log g(S)-D(\mathcal L(L)\Vert q^{\otimes n})
\le n\log g(S)-nD(p\Vert q).
```

The last step uses subadditivity of entropy and concavity of one-site entropy. Relative entropy satisfies $`D(p\Vert q)\ge\|p-q\|_1^2/2`$. Indeed group the coordinates according to the sign of $`p_i-q_i`$, apply the log-sum inequality and use that binary divergence has second derivative at least four in its first argument. Take a minimizing spectral point and codes approaching capacity. Their mean frequencies converge to the normalized prices for **every** minimizer. This proves uniqueness and (2). Using the same codes against $`g`$ proves (1). With a value oracle for $`a`$, search for a code with rate strictly within a prescribed positive tolerance of $`\log a`$. Existence follows from the definition of capacity and strict inequalities are recognizable. Equation (2) recovers $`z`$, and summation gives the converse.

In particular, for $`S`$ a disjoint union of monomials $`\boxtimes_j G_j^{b_{ij}}`$ with nonnegative integer exponents of full column rank, taking logarithms and solving the linear system recovers all $`f(G_j)`$ at every minimizer of $`S`$. This determines the values of every finite expression made from these $`G_j`$ and edgeless graphs by strong product, disjoint union and join. It decides every strict comparison under a promise of inequality. No test for exact equality of arbitrary computable reals is needed.

## 2. Exact replacement while preserving the unrestricted optimum

Let $`r_i=m_i/D>0`$ be rational with common denominator $`D`$. Replace $`H_i`$ by

```math
T_i=E_{m_i}\vee(E_D\boxtimes H_i),\qquad T=\bigsqcup_i T_i.
```

Call $`E_{m_i}`$ its baseline. The following criterion uses prices of the original unrestricted sum.

**Theorem 2.** One has $`\Theta(T)=D a`$ if and only if $`r_i\le z_i`$ for all $`i`$. In that case the minimizing spectral points are exactly the original ones. For any nonempty index set $`J`$, put

```math
\beta_J=\min_f\max_{i\in J}\frac{f(H_i)}{r_i}.
```

This is itself an ordinary capacity up to a rational factor. If $`\beta_J<1`$, then in every product of $`T_i`$ with indices in $`J`$, with arbitrary repetitions, the baseline product is the unique largest code. More precisely for any such product and any code $`C`$,

```math
\sum_{x\in C}\beta_J^{-b(x)}\le\prod_{\ell}m_{i_\ell},
\tag{3}
```

where $`b(x)`$ counts positions outside the baseline. If $`\beta_J>1`$, some power of the disjoint union over $`J`$ has a code larger than its baseline.

**Proof.** At each spectral point the new sum has value $`D\sum_i\max\{r_i,f(H_i)\}`$. Equality in the lower bound $`Da`$ forces minimization of the original sum and no increase in any term. Theorem 1 proves the equivalence. For any common positive integer multiple $`M`$ of the $`m_i`$,

```math
\beta_J=\frac1M\Theta\left(\bigvee_{i\in J}(E_{MD/m_i}\boxtimes H_i)\right).
```

If $`\beta_J<1`$ choose a point attaining it and take any rational $`1<u/v<1/\beta_J`$ with positive integers $`u,v`$. In each factor take $`v`$ disjoint copies of the baseline and $`u`$ disjoint copies of the other part, then join the two resulting graphs. The resulting graph is $`E_{v m_i}\vee (E_{u D}\boxtimes H_i)`$. Its value at the chosen point is $`v m_i`$. Lift each word with all choices of copy indices. An original distinguishing position still distinguishes, and two lifts of the same word differing at a copy index are distinguished there. Divide by $`v`$ to the power of the product length and pass to the limit $`u/v\to1/\beta_J`$ to get (3). For $`\beta_J>1`$, every point exceeds the baseline sum on $`J`$ by at least $`(\beta_J-1)\min_{i\in J}m_i`$, giving the last assertion by duality.

Here is a simultaneous consequence. Given a finite list of nonempty subsets $`J`$, a choice of rational thresholds preserving the exact capacity up to $`D`$ and satisfying $`\beta_J<1`$ for every listed $`J`$ exists precisely when

```math
\text{for each listed }J\text{ there exists }f_J
\text{ with }f_J(H_i)<z_i\text{ for all }i\in J.
```

Necessity follows above. For sufficiency take rational numbers strictly between the finitely many applicable lower values and the corresponding prices, using zero as an extra lower bound. The choices of $`f_J`$ can be different. In particular a sum whose component prices all strictly exceed their individual capacities transfers with exactly the same Turing degree to a sum whose individual components have unique baseline codes in every power.

## 3. Simultaneous observation for arbitrary families of subsets

**Theorem 3.** Fix any finite graph list $`G_1,\ldots,G_d`$, any $`k\ge1`$, and any nonempty upward closed family $`\mathcal U`$ of subsets of $`[k]`$ excluding the empty set. There is a finite array of connected diameter-two graphs $`T_{ij}`$ with $`i\in[k]`$ and $`0\le j\le d`$, each with a labeled independent baseline of the same size $`M`$. Put

```math
S_A=\bigsqcup_{i\in A,\ 0\le j\le d}T_{ij}.
```

* If $`A\notin\mathcal U`$, every code $`C`$ in any length-$`n`$ product of array entries with row indices in $`A`$ satisfies $`\sum_{x\in C}2^{b(x)}\le M^n`$. The only largest code is the baseline product.
* If $`A\in\mathcal U`$, the capacity of $`S_A`$ exceeds its baseline size. For **every** auxiliary graph $`B`$, the single ordinary number $`\Theta(B\boxtimes S_A)`$ computes all $`f(G_j)`$ at every minimizing point of $`B\boxtimes S_A`$. These values are identical across those minimizing points. The ratio of $`\Theta(S_A)`$ to the baseline size can be made arbitrarily large simultaneously for all such $`A`$.

Thus even when only the full set belongs to $`\mathcal U`$, one unrestricted capacity gives all the indicated prices. Removing any row leaves only the specified baseline codes at every length. No minimizing spectral point is supplied as input.

**Proof.** The modular intersection construction follows the method of [Alon and Lubetzky](https://arxiv.org/abs/math/0608083). Let $`G_0=E_1`$ and $`g=\max_j|V(G_j)|`$. For a large positive integer $`s`$ use the $`2^s`$ ways of choosing one element from each of $`s`$ disjoint pairs. Denote the corresponding sets by $`D_x`$. For each maximal subset $`J`$ outside $`\mathcal U`$ choose a different prime $`p_J>\sqrt s`$ with $`p_J=O_k(\sqrt s)`$, possible by repeated use of Bertrand's postulate. Over the field of order $`p_J`$ form

```math
F_J(x,y)=1-(s-|D_x\cap D_y|)^{p_J-1}.
```

All diagonal entries are one. For an off-diagonal pair the positive difference is at most $`s`$, so the entry can be nonzero for at most one $`J`$. Expanding in square-free monomials in the $`2s`$ indicators of $`D_y`$ gives the rank bound

```math
R=\sum_{h=0}^{\max_J p_J-1}\binom{2s}{h},
\qquad \log R=O_k(\sqrt s\log s).
```

Join distinct $`x,y`$ in $`X_i`$ if some $`F_J(x,y)`$ is nonzero with $`i\in J`$. Put $`M=2gR`$ and

```math
T_{ij}=E_M\vee(X_i\boxtimes G_j).
```

If $`A\notin\mathcal U`$ take a maximal excluded $`J`$ containing it. For each $`i\in A`$ the matrix $`F_J`$ vanishes on distinct nonadjacent pairs of $`X_i`$. After taking two disjoint copies of the nonbaseline part, a matrix on these copies is $`F_J`$ tensored with an identity of order $`2|V(G_j)|`$, of rank at most $`M`$. Factor it into row and column vectors of dimension $`M`$ and assign matching standard basis vectors on both sides to the $`M`$ baseline letters. Cross entries are unrestricted because of the join. Tensor over the positions. The resulting matrix restricts to an identity on every code, so the lifted code has size at most $`M^n`$. Lifting all words proves the weighted inequality.

If $`A\in\mathcal U`$, the diagonal code of size $`2^s`$ works in $`\boxtimes_{i\in A}X_i`$. Indeed a pair confusable in all positions would force $`A`$ into a single excluded $`J`$. Thus at every point $`f`$,

```math
\max_{i\in A} f(X_i)\ge 2^{s/|A|}\ge 2^{s/k}>M
```

for large $`s`$. This proves the ratio assertion since the baseline size is at most $`k(d+1)M`$. Now apply Theorem 1 to the components $`B\boxtimes T_{ij}`$ of $`B\boxtimes S_A`$. For its minimizing points the prices $`z_{ij}=f(B)\max\{M,f(X_i)f(G_j)\}`$ are recovered from its capacity. Consequently

```math
f(G_j)=\frac{\max_{i\in A}z_{ij}}{\max_{i\in A}z_{i0}}.
```

The same quotient works directly with normalized component frequencies in any limit of codes approaching capacity, by (2). The row attaining the maximum need never be selected. This proves Theorem 3.

## 4. What the optimization selects

For example take $`G_1=G`$ and $`B=G^N`$. The price recovered at any minimizing point $`f_N`$ satisfies

```math
\Theta(G)\le f_N(G)\le \Theta(G)\, |V(S_A)|^{1/N}.
```

Indeed evaluate the optimized product at a point minimizing $`G`$ and bound $`1\le f(S_A)\le |V(S_A)|`$. For a fixed $`N`$ these bounds do not identify the selected price with the minimum on $`G`$. The construction transfers halting degree to a single ordinary graph if any one of the selected prices has that degree, since every ordinary capacity is lower semicomputable and hence computable from the halting set. It does not exhibit such a price. Taking $`N`$ to infinity would use a family of graphs.
