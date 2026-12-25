# When a varying sum of products compresses to one graph

A channel may choose an arbitrary sequence of distinguishable branches before using their graphs. Different branch strings with the same letter counts can carry additional information through their multiplicity. We characterize when all that information and the subsequent unrestricted coding optimization can be absorbed by one fixed graph expression. The criterion includes systems with unbounded memory. For finite irreducible transition systems it reduces to a single polynomial identity and one eigenvalue test at each prescribed block length.

## The experiment

All graphs are nonempty, finite and simple. Use strong products and powers, $`\sqcup`$ for disjoint union and $`\vee`$ for complete join. All logarithms are binary. For any tuple $`G=(G_1,\ldots,G_d)`$ write $`G(k)=\boxtimes_i G_i^{k_i}`$ with the empty product a singleton. Let $`c_n(k)`$ be arbitrary nonnegative integers for $`k\in\mathbb N^d`$ with $`\sum_i k_i=n`$. Assume that at each length some coefficient is positive and all are at most $`2^{Cn}`$ for a fixed $`C`$. Define

```math
W_n(G)=\bigsqcup_{|k|=n} c_n(k)\,G(k).
```

Here a nonnegative integer denotes that many disjoint copies. We optimize the full independence number $`\alpha(W_n(G))`$. Write $`\Theta(B)=\lim_n\alpha(B^n)^{1/n}`$ for ordinary Shannon capacity. We ask for a fixed positive integer $`m`$, a positive rational $`D`$, and a single expression $`B(G)`$ using the inputs, edgeless constants, strong product, disjoint union and join such that for **every** tuple $`G`$,

```math
\lim_n\frac1n\log\alpha(W_n(G))
=\frac1m\log\frac{\Theta(B(G))}{D}.
\tag{1}
```

An arbitrary additional graph $`Z`$ once per site is included by replacing each $`G_i`$ by $`G_i\boxtimes Z`$. Our resulting expressions put exactly $`Z^m`$ in the product with $`B(G)`$. We also give an extension to arbitrary constant graphs.

Define the compact count record in the probability simplex times $`[0,C]`$ by

```math
K_n=\bigcup_{k:c_n(k)>0}\{k/n\}\times[0,\log c_n(k)/n].
```

Its height at an unattainable profile is by convention $`-\infty`$. For any nonempty compact limit $`K`$ of such records let $`h_K(p)`$ be the top height, with the same convention. The function is upper semicontinuous and its finite domain is compact. Limits of records below are in Hausdorff distance.

## Exact recovery of the entire height function

For any real $`p`$ in the simplex put

```math
A_G(p)=\min_f\sum_i p_i\log f(G_i),
```

where $`f`$ ranges over the compact graph spectrum of normalized positive evaluations additive under disjoint union, multiplicative under strong product and monotone under maps preserving distinct nonadjacent pairs. We use [Zuiddam's duality](https://arxiv.org/abs/1807.00169), $`\Theta(H)=\min_f f(H)`$. Thus $`A_G`$ is the continuous homogeneous extension of $`\log\Theta(G(k))`$ to real nonnegative vectors. Along a subsequence where $`K_n\to K`$,

```math
\lim\frac1n\log\alpha(W_n(G))=
R_K(G):=\max_p\{h_K(p)+A_G(p)\}.
\tag{2}
```

Indeed $`n^{-1}\log\alpha(G(k))=A_G(k/n)+o(1)`$ uniformly in $`|k|=n`$ for the fixed tuple. Changing an individual count by one changes log independence by at most $`\max_i\log |V(G_i)|`$, by fixing an extra letter or partitioning by that letter. Compare a sequence with $`k/n\to p`$ to repeated copies of a fixed nearby rational composition, using the definition of capacity on the repeated product. Let the rational error tend to zero. Compactness gives uniformity. Independence adds on disjoint unions, and the number of summands after grouping by counts is polynomial, proving (2).

**Theorem 1.** For any two compact records $`K,L`$ as above,

```math
\sup_G\big(R_K(G)-R_L(G)\big)
=\sup_{p:h_K(p)>-\infty}\{h_K(p)-h_L(p)\}.
\tag{3}
```

The same formula holds for arbitrary bounded real heights on compact finite domains, provided their extension by $`-\infty`$ is upper semicontinuous. Hence complete convergence of the count records is equivalent to convergence of the rates for every graph tuple. In particular one cannot generally substitute only the concave envelope of the height.

The upper bound is direct. For the lower bound we build graph tests whose normalized prices have a peak at any prescribed $`p`$, to vanishing **additive** error and with arbitrarily large loss away from $`p`$. When $`d=1`$ the assertion is immediate.

First find a tuple $`U`$ and a real vector $`a`$ such that $`A_U(x)+a\cdot x`$ on the simplex has a unique maximizer $`q`$ with every coordinate positive. For the interior assertion use a modular intersection construction following [Alon and Lubetzky](https://arxiv.org/abs/math/0608083). Take the $`N=2^s`$ sets selecting one item from each of $`s`$ disjoint pairs. Choose distinct primes $`p_j>\sqrt{s}`$ of order $`O_d(\sqrt s)`$ by repeated Bertrand bounds. Two distinct sets are adjacent in $`U_i`$ when $`s`$ minus their intersection size is divisible by some $`p_j`$ with $`j\ne i`$. At most one prime can divide this positive difference. Hence the diagonal of all $`d`$ graphs is an $`N`$-code, giving $`A_U(\mathbf1/d)\ge s/d`$. On the face $`x_j=0`$ every active graph admits over characteristic $`p_j`$ the fitting matrix

```math
1-(s-|S\cap T|)^{p_j-1}.
```

Its diagonal is one and its entries vanish on distinct nonadjacent pairs. Its rank is at most $`\sum_{\ell<p_j}\binom{2s}{\ell}`$ by multilinear expansion in the column indicators. Tensoring the matrices and restricting to identity matrices on codes bounds $`A_U`$ on that face by $`O_d(\sqrt s\log s)`$. For large $`s`$ all sufficiently small tilts $`a`$ therefore give interior maximizers. Choose one where the convex Lipschitz function $`\max_x(A_U(x)+a\cdot x)`$ of $`a`$ is differentiable, possible by almost everywhere differentiability. Each maximizer is a subgradient, proving uniqueness.

Fix now the desired $`p`$ and an integer $`J`$ so large that $`Jq-p`$ is strictly positive. There are arbitrarily large integers $`l`$ and nonnegative integer vectors $`r_l`$ with

```math
r_l=l(Jq-p)+o(1),\qquad |r_l|=l(J-1).
```

Indeed partition the torus into fine boxes and subtract multiples falling in the same box. The approximating positive multiples can grow unboundedly, using multiples of a period in the exact case. The sum condition then holds by integrality. Take

```math
G_i=U_i^l\boxtimes U(r_l)\boxtimes E_{b_i},
\qquad \log b_i=l(a_i+c)+o(1)
```

where $`c`$ makes all $`a_i+c`$ positive and $`E_b`$ denotes the edgeless graph of order $`b`$. Ordinary rounding suffices. With $`x=q+(y-p)/J`$, uniformly over the simplex,

```math
A_G(y)=lJ\big(A_U(x)+a\cdot x\big)+C_l+o(1)
```

for a constant $`C_l`$ independent of $`y`$. This follows by homogeneity and Lipschitz continuity on the orthant. Subtract $`lJ(A_U(q)+a\cdot q)+C_l`$. The resulting test is $`o(1)`$ at $`p`$, bounded above by $`o(1)`$ everywhere and tends uniformly to $`-\infty`$ outside every neighborhood of $`p`$. Thus after the same subtraction $`R_L(G)`$ tends to $`h_L(p)`$, even if this is $`-\infty`$, by upper semicontinuity and compactness. Likewise for $`K`$. This proves (3). Compactness of the space of nonempty compact subsets of a compact metric space and (2)–(3) give the convergence assertion, since the top heights determine these downward records.

## Exact one-graph theorem

For a concave upper semicontinuous height $`h`$ (extended by $`-\infty`$) set

```math
\Psi_h(t)=\max_p (h(p)+p\cdot t),\qquad t\in\mathbb R^d.
```

**Theorem 2.** For given $`m,D`$, equation (1) is possible exactly under the following conditions.

* $`K_n`$ converges to a record $`K`$ with concave height $`h`$.
* There exist finitely many nonzero homogeneous degree-$`m`$ polynomials $`P_j`$ with nonnegative integer coefficients satisfying

```math
D\,2^{m\Psi_h(t)}=\max_j P_j(2^t)
\qquad(t\in\mathbb R^d).
\tag{4}
```

In that case take the join over $`j`$ of the disjoint sums of the monomial products with multiplicities prescribed by $`P_j`$. The theorem also holds for limsup in place of limit, replacing record convergence by taking $`K`$ to be the set of all subsequential limits of points in $`K_n`$. This follows because (2) with that set gives the limsup directly.

To prove this, first note a convex duality identity. With $`\Psi_h`$ as above,

```math
\max_p(h(p)+A_G(p))=\min_f\Psi_h((\log f(G_i))_i).
\tag{5}
```

In fact replace the log price vectors by their compact convex hull, without affecting $`A_G`$. Finite-dimensional convex minimax gives equality against that hull using the compact convex domain of $`h`$ and upper semicontinuity. Each vector of the hull dominates a log price vector. This is [Vrana's interpolation](https://arxiv.org/abs/1903.01857), since the interpolated logarithmic refinement is averaged before maximizing over distributions. Monotonicity of $`\Psi_h`$ therefore gives (5).

The [spectral join rule](https://arxiv.org/pdf/2512.05357#page=5) evaluates complete join by maximum. Accordingly (5) proves sufficiency. Conversely any expression in the stated operations evaluates as a finite maximum of nonnegative integer polynomials, by distribution over maxima. Evaluate at $`G_i=E_{b_i}`$ with arbitrary positive integers $`b_i`$. The left side of (1) is $`\Psi_h(\log b)`$ by (2), defining $`\Psi_h`$ by the same formula even before concavity is known. Existence of a limiting record in the limit case follows by Theorem 1. Scaling all $`b_i`$ by a large integer multiplies the exponential on the left of (4) by that integer to power $`m`$. Thus the maximum total degree is $`m`$ and retaining only degree $`m`$ gives (4) on integer inputs. Homogeneity and continuity extend it to every positive input.

Delete all lower-degree monomials in the expression's spectral maximum. For every tuple the resulting optimized log value still satisfies (1), by substituting $`E_b\boxtimes G_i`$ for $`G_i`$ and sending $`b`$ to infinity after subtracting the common scaling term. Convergence on the compact spectrum is uniform for each tuple, since all variables are bounded above and at least one. Let $`\bar h`$ be the upper concave envelope formed by taking the top of the convex hull of $`K`$. Its pressure is unchanged. The retained formula and (5) now give $`R_K(G)=R_{\operatorname{conv}K}(G)`$ for every tuple. Theorem 1 forces $`h=\bar h`$.

This necessity is stronger than testing all scalar word enumerators. For example, offering just the $`d`$ pure strings with multiplicity one and offering one string for every count vector have the same scalar pressure $`\max_i t_i`$. For $`d\ge2`$ only the second family admits a universal expression. The first family lacks the intermediate count profiles.

## Finite irreducible systems

Let $`A_i`$ be square nonnegative integer matrices of the same size with $`\sum_i A_i`$ irreducible and nonzero. Count all paths with multiplicity, using label $`i`$ on a transition of $`A_i`$. Thus $`c_n(k)`$ sums the entries of all word products with count vector $`k`$. Put $`M(x)=\sum_i x_i A_i`$.

**Theorem 3.** For fixed $`m,D`$ one graph expression exists exactly when there is one homogeneous degree-$`m`$ polynomial $`P`$ with nonnegative integer coefficients satisfying

```math
\det(P(x)I-D M(x)^m)\equiv0,\qquad
P(\mathbf1)=D\rho(M(\mathbf1))^m.
\tag{6}
```

Here $`\rho`$ is the Perron root. No joins are needed. For fixed $`m`$ even with $`D`$ unspecified, the normalized candidate $`P/D`$ is uniquely determined by the Taylor polynomial of degree $`m`$ of $`\rho(M(x))^m`$ at $`\mathbf1`$.

Indeed the scalar weighted word enumerator is the entry sum of $`M(2^t)^n`$. Its normalized logarithm converges to $`\Psi(t)=\log\rho(M(2^t))`$, by the positive right eigenvector, even for periodic systems. This is a differentiable convex function by simplicity of the Perron root and convexity of the finite normalized log sums. Every subsequential record $`K`$ therefore has pressure $`\Psi`$. Its concave envelope is uniquely determined by this pressure. To see this, separate points above the closed convex downward extension of the record by affine functionals. Their height coefficient can be taken positive, by perturbation if needed on the compact generating set.

In fact $`K`$ already has the full concave height. At every relative interior point of the envelope domain there is a supporting affine upper bound to its concave height, by the supporting hyperplane theorem on the affine hull. The corresponding tilt makes that point a maximizing profile, and differentiability of $`\Psi`$ makes the maximizing profile unique. The original record attains the same support value, so it contains the point at its full height. Boundary heights follow by taking segments from a fixed relative interior point, using concavity and closedness. Thus every subsequential record is the same and Theorem 2 applies.

If (4) holds, the real analytic function $`D\rho(M(x))^m`$ on the connected positive orthant equals one of the polynomials on an open set, since finitely many closed equality sets cover that orthant. Analytic continuation gives equality everywhere, yielding (6). Conversely (6) means the candidate is always an eigenvalue of $`D M(x)^m`$. The locus where it is the spectral radius is closed and also open. Indeed a power of an irreducible matrix decomposes, on its fixed support classes, into irreducible blocks each with spectral radius $`\rho(M(x))^m`$ by restriction of a positive Perron vector. This eigenvalue is simple in each block, hence locally separated from the other distinct eigenvalues. Connectedness proves equality throughout. This gives (4). Translation of the Taylor polynomial back to the original variables gives the final assertion.

For example, two states with matrix
```math
\begin{pmatrix}
0 & x_1+x_2\\
x_3 & 0
\end{pmatrix}
```
compress exactly with $`m=2`$ to $`(G_1\sqcup G_2)\boxtimes G_3`$. More generally start with any finite sequence of nonempty disjoint sums of monomials all of the same degree within each sum. Implement each sum by parallel labeled paths between successive boundary states, one path per monomial copy, using private intermediate states. Close the sequence cyclically. The product of the polynomials is the Perron root to the power of the total length, as follows by eliminating the positive eigenvector on private paths. This compresses all initial and terminal state choices and all lengths with one graph.

### More general constants

If arbitrary fixed graph constants are allowed in the expression, the first condition of Theorem 2 remains necessary and sufficient together with the following replacement for (4). Use homogeneous polynomials with coefficients obtained by evaluating fixed nonempty graph constants, omitting absent terms. Require (4) for **each pointwise minimal spectral point** using its own coefficient evaluations, with the same finite list of graph constants throughout. Thus the numerical maximum on the right must be common to those points. This condition is also sufficient by using the same graph construction as before, since every continuous nondecreasing objective on the compact spectrum has a minimal minimizer by compactness of descending chains.

Here are details of necessity. Highest-degree extraction goes through as before because each nonzero coefficient lies between one and a fixed vertex count. Use $`G_i=E_{b_i}\boxtimes Z`$ in the extracted formula for arbitrary positive integers $`b_i`$ and a graph $`Z`$. The rate in (2) is then $`\Psi_h(\log b)+\log\Theta(Z)`$. Consequently the continuous nondecreasing function $`R(f)`$ given by the maximum of the extracted polynomials at $`b`$, with coefficients evaluated at $`f`$, satisfies

```math
\min_f R(f)f(Z)^m=D\,2^{m\Psi_h(\log b)}\Theta(Z)^m
```

for every $`Z`$. It follows that $`R`$ is constant at its minimum on all minimal points. Indeed for a minimal $`f_0`$ and any open neighborhood of it, every point outside has some graph priced strictly higher than at $`f_0`$. By compactness finitely many graphs $`T_j`$ suffice with a common ratio strictly above one. Take $`Z`$ to be the sum of $`\lceil L/f_0(T_j)^r\rceil`$ copies of $`T_j^r`$ over this list, with integer $`L`$ at least all the denominators. Then $`f_0(Z)`$ is at most twice the list length times $`L`$, while outside the neighborhood the price is at least $`L`$ times that ratio to power $`r`$. For large $`r`$ every minimizer of $`f(Z)`$ is inside the neighborhood. The displayed identity requires a simultaneous minimizer of $`R`$ and $`f(Z)`$, since the singleton test already gives the minimum of $`R`$. Shrinking neighborhoods proves the assertion. Homogeneity extends the common formula to all positive inputs. The argument with the concave envelope and (3) is unchanged.

All criteria here concern one construction valid for every choice of input graphs. They give actual individual graph reductions for families meeting them. They do not require a formula valid at only one special tuple to extend universally, and do not establish a halting-degree ordinary capacity.
