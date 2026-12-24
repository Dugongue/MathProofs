# One missing inequality and a one-unit change of height

A PQ set below is an existential projection of linear constraints and bounds $`x\le yz`$ over the naturals. Fix any rational ratio $`\rho>1`$. Every product in the lower bounds can carry the two linear inequalities $`y\le\rho z`$ and $`z\le\rho y`$. All dimensions and the number of constraints can be fixed independently of an enumeration index.

## Exact arithmetic on a boundary

**Theorem 1.** Allowing one negative occurrence of a square bound in an otherwise positive existential PQ conjunction gives exactly the computably enumerable relations. In particular testing containment of a binary PQ set in the fixed set

```math
T=\{(B,D):D+1\le B^2\}
```

is $`\Pi^0_1`$-complete. In contrast both directions of inclusion between a Presburger set and a PQ projection are decidable by [Selection](Selection.md).

**Proof.** Impose $`D\le B^2`$ and exclude $`D+1\le B^2`$. Now $`D=B^2`$. For $`0\le a,b,c\le B`$ choose a fixed integer $`L>1`$ with $`(L+1)/(L-1)\le\rho`$. Use variables for the four upper products and their linearly defined factors, with $`\sigma,\tau\in\{-1,1\}`$.

```math
u_{\sigma\tau}\le(LB+\sigma a)(LB+\tau b),\qquad
\sum u_{\sigma\tau}=4L^2 D,\qquad
\sum\sigma\tau u_{\sigma\tau}=4c .
```

The unsigned sum saturates all four products. The second enforces $`c=ab`$. This is the signed version of the complement construction of [Cantone, Lemma 4](https://arxiv.org/html/2612.34346v2). All factors satisfy the ratio test. The one excluded inequality is shared across all gates.

By the Davis–Putnam–Robinson–Matiyasevich theorem, each computably enumerable relation has a natural Diophantine representation. Move signed terms across and express polynomial evaluation by positive additions and products. Choose $`B`$ large enough for all arithmetic wires, leaving the internal variables of the displayed construction unrestricted. Conversely a solution on the boundary gives a true evaluation. Enumeration gives the reverse inclusion of classes. Applying this to a universal enumeration and leaving $`B,D`$ visible gives the fixed-target hardness. Noncontainment is enumerable by testing points, since membership in PQ projections is decidable. $`\square`$

The two-coordinate dimension is sharp. For completeness, a unary coordinate projection is effectively ultimately periodic. In an original solution fix all coordinates up to a gap between small and large values. With $`n`$ variables start $`b_0`$ at two or the maximum absolute coefficient or constant, whichever is larger. For $`j=0,\ldots,n`$ put $`d_j=n!(2b_j)^n`$ and $`b_{j+1}=1+(n+1)d_j`$. Some interval $`(b_j,b_{j+1}]`$ is empty of coordinate values. Fix the small coordinates and linearize products with a small factor. Drop the other products. The resulting polyhedron has vertices and primitive rays bounded by $`d_j`$ by minors. Each large coordinate is positive on some ray. Sum at most $`n`$ such integral rays to get $`r`$ covering all large coordinates with entries at most $`nd_j`$. Then $`x+tr`$ remains a solution for every natural $`t`$. For an omitted product the coefficient of $`t`$ on the right already dominates the one on the left. In a chosen coordinate above $`b_{n+1}`$ this gives a positive step at most $`n d_n`$. The common multiple of all these candidate steps therefore works on the entire tail. In each residue class existence above the cutoff is decidable by [Selection, Lemma 2](Selection.md), and its first occurrence can then be found. This proves the claim.

## Counting distinct boundary points

Let $`W_e`$ be a standard enumeration of computably enumerable subsets of the naturals. Write

```math
I=\{(B,D): B\ge1,\quad 0\le D<B^2\}.
```

**Theorem 2.** Uniformly in $`e`$ there are binary PQ sets $`I\subseteq V_e\subseteq U_e\subseteq I\cup\{(B,B^2):B\ge1\}`$ such that $`U_e\setminus V_e`$ has exactly one point for each member of $`W_e`$, with effective decoding. In particular every vertical section of each set is an initial segment and the two heights differ by at most one. They have identical convex hulls and are both Zariski dense.

**Proof.** Fix a universal Diophantine circuit for $`n\in W_e`$. Let $`R(e,n,m)`$ say it has a satisfying evaluation with every arithmetic wire, including inputs and witnesses, at most $`m`$. This is monotone in $`m`$. Encode the input and budget by

```math
B=(m+n)^2+n+C,\qquad C\ge2 .
```

This is injective because for fixed $`s=m+n`$ the code lies in $`[s^2+C,s^2+s+C]`$ and those intervals are disjoint. All intermediate pairing wires fit within $`B`$.

On the boundary use the four products above to implement the pairing and $`R(e,n,m)`$ for $`U_e`$. For $`V_e`$ keep the pairing and require $`m\ge1`$ and $`R(e,n,m-1)`$ instead. For both, keep $`B\ge1`$, $`D\le B^2`$, and add a bit $`\delta`$ with $`D+\delta\le B^2`$. In the arithmetic circuit constraints replace every literal offset, including a prescribed input $`e`$, by that offset times $`1-\delta`$. Represent any literal gate input by a wire. Keep the external bounds on arithmetic wires and the four-product construction unchanged. On the boundary $`\delta=0`$ is forced. The pairing uses a separate output wire $`b_*`$ and the homogenized offset $`C(1-\delta)`$. Connect it to the external scale by $`b_*+r=B`$ and a signed multiplication gate with operands $`r,1-\delta`$ and output zero. On the boundary this forces $`r=0`$, as required.

Below the boundary set $`\delta=1`$, take all ordinary circuit wires zero, including $`b_*`$, and set $`r=B`$. The ordinary gates can use four outputs $`L^2D`$ each. For the connecting gate take instead

```math
u_{\sigma\tau}=(L+\sigma)L D.
```

These fit the capacities $`(L+\sigma)L B^2`$, sum to $`4L^2 D`$ and have signed sum zero. Thus the entire strict interior belongs to both presentations, including when $`D=0`$. No product with an unbounded ratio is used.

The boundary difference consists exactly of the code of the least successful budget for each $`n\in W_e`$. This removes multiplicities without requiring a unique Diophantine witness. For the hull, $`(1,0)`$ is common and no boundary point at $`B=1`$ was added. Mixing $`(1,0)`$ with $`(M,M^2-1)`$ for arbitrarily large $`M`$ gives unbounded attainable height at every real abscissa above one. The horizontal base is available too. Density follows since a polynomial vanishing on $`I`$ has more roots on each sufficiently large vertical line than its degree in the second variable. $`\square`$

**Corollary.** Equality of nested binary PQ projections is $`\Pi^0_1`$-complete. Finiteness of their difference and semilinearity of their difference are each $`\Sigma^0_2`$-complete. Infinitude is $`\Pi^0_2`$-complete.

Indeed emptiness and finiteness of $`W_e`$ give the lower bounds by the standard index-set theorems. An infinite subset of the parabola cannot be semilinear, since every infinite semilinear set contains a nonconstant arithmetic ray. For the upper bounds membership is decidable, a finite box can be guessed for finiteness, and a Presburger formula can be guessed and compared pointwise for semilinearity.

## Which observations can detect the difference?

For any prescribed finite list of integral linear forms, one can choose $`C`$ effectively so that **all** their separate images of $`U_e,V_e`$ agree for every $`e`$. For $`\alpha B+\beta D`$ reverse signs if needed to make $`\beta>0`$. At a sufficiently large boundary point $`(B,B^2)`$ use the interior point $`(B+\beta,B^2-\alpha)`$. Its value is identical. When $`\beta=0`$ use $`(B,0)`$. Choose the code offset beyond all these thresholds.

Conversely all positive integral linear forms together separate any two different subsets of $`\mathbb N^2`$. For a point $`(b,d)`$ in the difference choose coprime $`a>d`$ and $`c>b`$, for example consecutive integers large enough. The fibre of $`aB+cD`$ there has steps $`(c,-a)`$ and contains just that one nonnegative point. Each individual scalar image of a PQ projection is decidable as an ultimately periodic set by adjoining its output coordinate. Consequently **no computable bound in the two presentations** suffices for the sizes of separating coefficients, even restricted to the nested pairs in Theorem 2. Such a bound would decide equality by finitely many scalar comparisons.
