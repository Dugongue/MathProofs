# Limits of sums of products of powers

We count the number of summands and the sum of degrees of the distinct polynomial bases, allowing arbitrary nonnegative integer exponents. Passing to limits costs at most a polynomial in these two parameters. In particular the exponential lower bounds on **every** separator in [the three-plane argument](DetProducts.md) survive approximation.

## 1. Statement and conventions

Take $s$ summands over $\mathbb C$,
$$
                    \sum_{i=1}^s c_i\prod_j F_j^{e_{ij}},
       \qquad \deg F_j\le d_j,\qquad \sum_j d_j=L.
$$
The scalars and bases may vary along a sequence converging coefficientwise to a polynomial $G$. We require no convergence of the bases or scalars separately. Fix the exponent table along the sequence. This includes Zariski closure for each table by constructibility of the parameterized image and Euclidean density in its closure. One can also allow a finite collection of tables, of arbitrarily large entries, by passing to a subsequence.

**Theorem.** The polynomial $G$ has an exact expression of this type with at most $s$ summands and total base degree at most
$$
                L+1+ 8s^5(L+1)^2 .
$$
The estimate is uniform in the number of variables and independent of the exponent magnitudes. The theorem charges an arbitrary degree-$b$ residual polynomial a cost of $b$. It does not give an efficient circuit to compute such a residual polynomial in many variables.

For related applications of differential equations to debordering under different size measures, see [Bhat, Dutta and Shringi, TR26-245](https://eccc.weizmann.ac.il/report/2026/245/). Our argument uses the orders of vanishing of Wronskians along **nested limiting subspaces**, recording one new order for each product added to a list.

## 2. Reduction to homogeneous bases

Assume $G\ne 0$. Absorb constant bases into coefficients. Introduce a homogenizing variable $z$. Homogenize each base to its assigned degree and use $z$ as one extra base, raising each term to the common degree $D=\max_i\sum_j d_j e_{ij}$ by multiplication by a power of $z$. This operation homogenizes the output to degree $D$, so preserves convergence. At the end put $z=1$. Write $M=L+1$ for the new degree budget. We include $z$ in the notation $F_j,e_{ij},d_j$ from now on.

Index the sequence by $\nu$. For each $\nu$ choose a maximal independent subset of the products
$$
                      f_{i,\nu}=\prod_j F_{j,\nu}^{e_{ij}}.
$$
Pass to a subsequence where the chosen indices are fixed, and discard other columns, absorbing their contribution into scalar coefficients. Discard unused bases. Normalize each base to norm one, again adjusting scalars. Take limits on the product of unit spheres to get nonzero homogeneous bases $F_{j,0}$. Let $p$ range over the distinct nonconstant irreducible factors of all $F_{j,0}$, up to proportionality. Put
$$
            a_{i,p}=\operatorname{ord}_p\prod_j F_{j,0}^{e_{ij}}.
$$
Thus $\sum_p a_{i,p}\deg p=D$ for every retained index, and $\sum_p\deg p\le M$.

For every subset $I$ of retained indices, take a further common subsequence so that the spans of $\{f_{i,\nu}:i\in I\}$ converge in the Grassmannian of $|I|$-dimensional subspaces of degree-$D$ forms. Denote the limit by $V_I$. These subspaces are nested for nested index sets since inclusion is closed. The homogenized output lies in $V_{\rm all}$. Individual limit products may be dependent even though $\dim V_I=|I|$.

## 3. Reduction to one variable

Fix a basis of each $V_I$. Substitute a general polynomial curve $\gamma(t)$ of degree at most $s$ in the full space of variables including $z$. We use three properties.

1. Restriction is injective on $V_{\rm all}$. Indeed at most $s$ point evaluations suffice to span its dual and a polynomial curve of degree at most $s-1$ can interpolate their locations at distinct parameter values. Injectivity is open.
2. Each $p\circ\gamma$ has degree $s\deg p$, has only simple roots, and shares none with any other such factor.
3. For each chosen basis polynomial $h$ and each $p$, the residual $h/p^{\operatorname{ord}_p h}$ does not vanish at any point of the curve where $p$ vanishes.

To check the last two assertions, full degree holds by a general leading coefficient. The curve avoids any fixed codimension-two closed set by counting the parameter $t$ and imposing at least two conditions on $\gamma(t)$. This handles intersections, residual factors and the singular locus of each reduced hypersurface. At a smooth point of $p=0$, tangency likewise imposes two conditions since the value and first derivative of the curve at fixed $t$ are independent parameters. All requirements are finite and simultaneous.

Restriction of the approaching spans converges to the corresponding restricted $V_I$ since the restriction is injective on the limit. For example, restrict bases converging to a basis of $V_I$, which exist by a Grassmannian chart.

## 4. The additional order in a nested pair

Fix a prime $p$ in our list and a root $\alpha$ of $p\circ\gamma$. Write $W_I$ for the univariate Wronskian of any basis of the restricted $V_I$, well-defined up to nonzero scalar. Put $W_\varnothing=1$. Set $q=|I|$ and $Q=\binom q2$. We claim
$$
           \left|\operatorname{ord}_\alpha W_I-
                      \sum_{i\in I} a_{i,p}\right|\le QsM.
$$

Indeed in the Wronskian of the approaching products restricted to the curve, factor out
$$
            B_\nu=\prod_j(F_{j,\nu}\circ\gamma)^{
                          \max(0,\sum_{i\in I}e_{ij}-Q)}.
$$
Each Leibniz term differentiates the factors $Q$ times in total, so this simultaneous extraction is valid even for bases with common factors. The residual has degree at most $QsM$ by counting the remaining undifferentiated or differentiated factors in each term, at most $Q$ per base with degrees at most $sd_j$ each. The extracted factor tends to a nonzero polynomial $B_0$. Normalize the residuals to norm one and take a convergent subsequence. The product of the limits represents $W_I$ up to nonzero scalar since the Wronskian depends projectively and continuously on the subspace. This last assertion uses multilinearity, alternation and nonvanishing for independent univariate polynomials in characteristic zero.

At $\alpha$, extraction loses at most $Q\sum_j\operatorname{ord}_p F_{j,0}\le QM$ from the sum of the orders, and the residual can add at most $QsM$. This proves the claim.

Let $S_I$ consist of the distinct orders at $\alpha$ of nonzero polynomials in the restricted $V_I$. Elimination of leading Taylor coefficients gives a basis with strictly increasing orders, so $|S_I|=q$. The lowest Taylor term of its Wronskian has coefficient equal to the product of the leading coefficients times the Vandermonde of the orders, since successive falling factorials are monic of successive degrees. Hence
$$
              \sum_{b\in S_I} b=\operatorname{ord}_\alpha W_I+Q.
$$
For $i\in I$ the set $S_{I\setminus\{i\}}$ lies in $S_I$ and misses exactly one order $b$. Subtracting the two formulas gives
$$
             |b-a_{i,p}|\le (q-1)^2sM+q-1\le B,
                     \qquad B=s^3 M.
$$
Adding indices in any order therefore pairs all orders in $S_I$ with indices so that each discrepancy is at most $B$.

## 5. Splitting before extracting common factors

Start with all retained indices in one group. For one prime $p$, sort by $a_{i,p}$ and split at every consecutive gap greater than $2B$. For the resulting groups the possible order sets at $\alpha$ are disjoint by Section 4. Their limiting subspaces therefore add directly, since at the smallest order in any putative dependence only one group contributes. Their dimensions add up to the dimension of the parent subspace, so their direct sum is precisely that subspace. Repeat inside each group with the next prime until all primes have been used. This proof avoids any assumption that the original products remain independent after specialization.

In each final group $I$ the range of each $a_{i,p}$ is at most $2(s-1)B$. Every chosen basis element of $V_I$ is divisible by
$$
                  C_I=\prod_p p^{\max(0,\min_{i\in I}a_{i,p}-B)}.
$$
Indeed Section 4 bounds its restricted order from below and the third property of the curve identifies this order with the original multiplicity. Divisibility extends to all of $V_I$. Comparing with any member's degree-$D$ product gives
$$
                     D-\deg C_I\le (2s-1)BM.
$$
Write the output according to the direct sum. Each component is $C_I$ times one residual form of the displayed bounded degree. The primes together cost at most $M$, and the at most $s$ residual forms cost at most $2s^5M^2$ in total. Dehomogenizing proves the asserted bound.

## 6. Consequence for separating polynomials

Apply the theorem to a coefficientwise limit that separates the point in [the exponential lower bound](DetProducts.md). The approximants need not vanish on the variety. The exact expression obtained has cost polynomial in $s+L$. Consequently $s+L=\exp(\Omega(d^2))$ or larger for the determinant constructions, and likewise $\exp(\Omega(n^2))$ or larger for the matrix constructions. No separate upper bound on the exponents as a function of $d$ or $n$ enters this conclusion.
