# Exact matrix-multiplication restrictions from principal-submatrix interlacing

A linear restriction of the triangle tensor with bonds $(a,b,a)$ to a two-slice pencil is exactly a pencil
$$
 P(x,y)=X\big((xC_0+yC_1)\otimes I_b\big)Y,
 \qquad C_0,C_1\in M_a(F).
 \tag{1}
$$
The two outside maps $X,Y$ are constant and independent. This note applies inverse matrix completion and the first jet of a linear system to the exact restriction problem. It gives a complete field-sensitive criterion for square pencils with an invertible member, a complete criterion for arbitrary rectangular pencils when $a=2$, and sharp exact versus border gaps. The results answer the regular-square milestone and give a singular separation for the two-slice restriction problem, building on the [previous border criterion](https://github.com/Dugongue/MathProofs/blob/ca6b054b72aa516bb1615f3d38061bc897506984/MatrixMultiplicationFrontier/Pencils.md). Here “border” uses Zariski closure over $\mathbb C$.

## 1. Every square pencil with an invertible member

Suppose one member of a square target of size $s$ is invertible over $F$. Use that as the first slice and normalize to $(I_s,B)$. Put $m=ab$, assume $1\le s\le m$, and let $h=m-s$. For every monic irreducible $\phi\in F[z]$ appearing in $B$, let $w_{\phi,j}$ be the number of $\phi$-primary elementary divisors with exponent at least $j$. For absent irreducibles all these numbers are zero.

**Theorem 1.** The target is an exact restriction over $F$ if and only if there exist nonincreasing sequences of nonnegative integers $c_{\phi,j}$ of finite support satisfying
$$
 |b c_{\phi,j}-w_{\phi,j}|\le h
 \quad\text{for every }\phi,j,
 \qquad
 \sum_\phi \deg(\phi)\sum_{j\ge1}c_{\phi,j}=a.
 \tag{2}
$$
For $h\ge b$ the test always accepts over every field. For $h<b$ it uses only irreducibles appearing in $B$ and only the nonzero levels of $w$. Set
$$
 l_{\phi,j}=\max\!\left(0,\left\lceil\frac{w_{\phi,j}-h}{b}\right\rceil\right),
 \qquad
 u_{\phi,j}=\left\lfloor\frac{w_{\phi,j}+h}{b}\right\rfloor .
 \tag{3}
$$
The test first checks $l_{\phi,j}\le u_{\phi,j}$. It then checks if $a$ is a weighted sum of one integer from each interval $[\sum_j l_{\phi,j},\sum_j u_{\phi,j}]$, using weight $\deg\phi$. This is bounded knapsack after factorization. Over an algebraically closed field, the test is just the pointwise interval condition and
$$
 \sum_{\phi,j}l_{\phi,j}\le a\le \sum_{\phi,j}u_{\phi,j}.
 \tag{4}
$$

**Proof.** If $h<b$, then $s>(a-1)b$. From $I_s=X(C_0\otimes I_b)Y$ we obtain $\operatorname{rank}(C_0)b\ge s$, so $C_0$ is invertible. It can be absorbed into $X$, leaving $XY=I_s$ and $B=X(C\otimes I_b)Y$. For any $h$, such a compression is equivalent to the existence of a matrix similar to $C\otimes I_b$ with leading principal block $B$. Use the ordered decomposition into $\operatorname{im}Y$ and $\ker X$, with basis of the first part supplied by $Y$. Conversely a principal block is obtained by such a compression.

Use the Thompson–Marques de Sá principal-submatrix completion theorem. If full invariant factors of the larger matrix are $\alpha_1|\cdots|\alpha_m$ and those of the target are $\beta_1|\cdots|\beta_s$, including factors equal to one, the necessary and sufficient condition for completion is
$$
 \alpha_i\mid\beta_i\mid\alpha_{i+2h}\qquad(1\le i\le s).
$$
Take the second condition as unrestricted when $i+2h>m$. The number of $\alpha_i$ divisible by $\phi^j$ is $b c_{\phi,j}$, and the number of $\beta_i$ divisible by $\phi^j$ is $w_{\phi,j}$. The first divisibility demands $b c_{\phi,j}-h\le w_{\phi,j}$, and the second $w_{\phi,j}-h\le b c_{\phi,j}$, by comparing the starting indices of their terminal intervals. This gives (2) for precisely the compressions with invertible first source slice. Both directions in the completion theorem are over $F$. [Thompson](https://doi.org/10.1016/0024-3795(79)90144-7) · [Marques de Sá](https://doi.org/10.1016/0024-3795(79)90145-9)

When $h\ge b$, the lower choices (3) are feasible and satisfy $b l_{\phi,j}\le w_{\phi,j}$. Their total weighted dimension is thus at most $s/b\le a$. A linear irreducible, chosen arbitrarily over $F$, has upper bounds at least one in all levels. Increase its sequence by increasing the length of its longest block, or adding its first block of arbitrary length if none exists. This fills the exact remaining dimension without leaving the intervals. Thus (2) always holds, and invertible-source realizations already give every target in this case. This proves the theorem without any restriction on the original $C_0$ for this range.

For $h<b$ all zero levels force $c=0$. Both endpoints in (3) are nonincreasing. Starting at the lower sequence for one $\phi$, repeatedly increase by one the first coordinate that is still below its upper bound. Nonincrease is preserved because all earlier coordinates have attained their upper bounds. Thus every intermediate total is attainable. This proves the bounded knapsack statement, and (4) follows when all degrees equal one.

In characteristic zero, geometric exact membership on rational input can be computed by polynomial-matrix Smith operations and gcd's alone. Let $\beta_i$ be the invariant factors of $zI-B$. The counts of roots with any specified $w_{\phi,j}$ can be recovered by gcd's of $\beta_i$ with its derivatives through order $j-1$, followed by taking squarefree parts and their degrees. For each $j$, the degree for $\beta_{s-r+1}$ counts roots with $w_{\phi,j}\ge r$. Taking successive differences counts each possible $w_{\phi,j}$, sufficient to apply (3)–(4) without naming roots.

## 2. A sharp exact-to-border gap

**Corollary 2.** Over an algebraically closed field, every square regular pencil of size $s\le m$ is exact if and only if $s\le (a-1)b+1$, with the convention that the statement is about uniform coverage at size $s$. This includes $b=1$. To see the upper coverage at the last boundary $h=b-1$, note that $u=\lceil w/b\rceil$, $bl\le w$, and $l\le u$ for every entry. Sum the bounds and use $s=ab-b+1$ to get (4). The range $h\ge b$ follows from Theorem 1. If $s\ge2$ and $0\le h\le b-2$, take
$$
 B=J_2(0)\oplus 0_{s-2}.
 \tag{5}
$$
Its Weyr sequence is $(s-1,1)$. All upper choices have sum exactly $a-1$ when $a\ge1$, so it is not exact. This completes the sharp coverage claim.

For $a,b\ge2$, pencil (5) is nevertheless in the complex border image for **every** $0\le h\le b-2$. The earlier common-divisor criterion reduces to $(b-h)t\le \sum_i\min(t,d_i)$ when assigning $t$ coalescing eigenvalues to one point of the padded pencil. Assign all $a$ to the sole eigenvalue zero. The right side is $s=ab-h$, as all blocks in (5) have size at most $a$, and $s\ge(b-h)a$. [Pointwise border criterion and its strict-orbit proof](https://github.com/Dugongue/MathProofs/blob/ca6b054b72aa516bb1615f3d38061bc897506984/MatrixMultiplicationFrontier/Pencils.md)

In particular, fix $a\ge2$ and let $s\ge a$. Every regular square pencil of size $s$ is exact for $b=\lceil(s-1)/(a-1)\rceil$. Pencil (5) has exactly this minimum exact $b$, while its minimum border $b$ is $\lceil s/a\rceil$. Indeed the flattening bound gives the border lower bound and the same coalescence test gives membership at that lower bound. Thus the worst ratio of minimum exact to minimum border bond $b$ among regular square pencils tends to $a/(a-1)$ for fixed $a$ as $s\to\infty$. The bound for every pencil follows from the uniform coverage threshold and the flattening bound.

The coefficient field can affect the exact threshold. If $h=b-1$ and $B$ is cyclic, the criterion over $F$ says exactly that the characteristic polynomial of $B$ has a monic divisor of degree $a$. In fact each nonzero level has one allowable choice to add, and choosing a number of consecutive initial levels is equivalent to choosing a divisor exponent. For example, the companion of $z^s-2$ at $s=(a-1)b+1>a$, $a,b\ge2$, is exact over $\mathbb C$ and fails over $\mathbb Q$ by Eisenstein.

For arbitrary rectangular or singular input, a separate sufficient range follows by padding to a square pencil with an invertible member. If a member of a $u$-by-$v$ pencil has rank $\rho$ over $F$, complete that member to an invertible matrix of size $u+v-\rho$, using identity maps on the missing row and column directions after row and column basis changes. Complete the other slice arbitrarily. The original is an exact restriction of this regular completion. Thus over an algebraically closed field $u+v-\rho\le(a-1)b+1$ suffices for exact membership. Over arbitrary fields $u+v-\rho\le(a-1)b$ suffices.

## 3. All rectangular and singular pencils when $a=2$

Compress away common unused row and column directions first. The resulting row and column dimensions $u,v$ are the ranks of the two outside flattenings. Formula (1) is invariant under this compression in both directions. A dimension above $2b$ rules out exact membership. Otherwise, the following alternatives are exhaustive over **any** field.

**Theorem 3.** When $a=2$ a pencil is exact if and only if at least one of these tests succeeds.

1. $\min(u,v)\le b$.
2. $P$ has a zero matrix at an $F$-rational point of the projective line.
3. Two distinct $F$-rational projective evaluations of $P$ have rank at most $b$.
4. Some degree-two closed point gives evaluation of rank at most $b$ over its residue field, including a purely inseparable quadratic residue field.
5. At some $F$-rational point, set $B$ to be the corresponding slice and $A$ to be any independent slice. With $\ell=\operatorname{rank} B$, set
   $$
   t=\operatorname{rank}\!\left(\ker B\xrightarrow{A} F^u/\operatorname{im} B\right).
   $$
   Then $\ell+t\le b$.

A zero pencil is included. The test in 5 is intrinsic to the point, since adding a multiple of $B$ to $A$ does not change the induced map.

**Singular or scalar source.** A singular $2$-by-$2$ pencil has either a common image line or a common row line. Indeed, if two nonzero rank-one slices have independent outputs and independent rows, their sum has rank two. Thus a singular source implies test 1 after restriction. Conversely, a pencil with $u\le b$, $v\le 2b$ is obtained from the source $ \left(\begin{smallmatrix}x&y\\0&0\end{smallmatrix}\right)$ by taking a surjective first row map and arbitrary slices of the column map. Transpose when $v\le b$. A proportional target satisfies test 2 and is obtained from a scalar source. Conversely, a regular source with both normalized slices scalar produces only proportional targets.

**Two split simple summands.** The source can be put in diagonal form with two independent linear forms, each repeated $b$ times. The target is a combination of these two forms with coefficient matrices of rank at most $b$. Evaluating at the two roots gives precisely test 3. Any pair of low-rank evaluations can be factored separately, giving the converse.

**Irreducible quadratic source.** The source has an invertible $F$-rational slice (a binary quadratic cannot vanish at all $F$-rational projective points). After normalizing, its second slice acts by multiplication by $\omega$ in the field $E=F[\omega]$, where $\omega^2=t_0\omega+u_0$ and this polynomial is irreducible. After repetition the ambient space is $E^b$. Let $\lambda:E\to F$ extract the coefficient of $\omega$. Every $F$-linear map from $E$ to $F$ has the form $z\mapsto\lambda(gz)$, since the pairing is nondegenerate: for any $g\ne0$ one can take $z=g^{-1}\omega$. Therefore a restriction is equivalent to an $E$-matrix product $R=G H$ through $E^b$ such that $\lambda(R)=A$ and $\lambda(\omega R)=B$ entrywise. The unique matrix meeting these two equations is
$$
 R=B-t_0 A+\omega A .
$$
Its factorization exists exactly when it has rank at most $b$ over $E$. This is test 4 at the root $t_0-\omega$. The calculation works without separability and avoids trace descent.

**Double rational root and a nontrivial Jordan block.** After changing slices, let the source be $(I_2,J_2)$, repeated $b$ times. Its restrictions satisfy
$$
 B=X_1Y_2,\qquad A=X_1Y_1+X_2Y_2 .
 \tag{6}
$$
For necessity put $p=\operatorname{rank}Y_2$, $q=\operatorname{rank}X_1$. We have $p+q-\ell\le b$ by the dimension formula for composition. On $\ker Y_2$, $A$ lands in $\operatorname{im}X_1$. The codimension of $\ker Y_2$ in $\ker B$ is $p-\ell$, and $\operatorname{im}X_1/\operatorname{im}B$ has dimension $q-\ell$. These two bounds give $t\le p+q-2\ell$, hence test 5. For sufficiency take $Y_2$ to be $B$ with values in a fixed $\ell$-dimensional summand of $F^b$. Extend its output identification to a map $X_1$ whose image is $\operatorname{im}B+A(\ker B)$, possible since this has dimension $\ell+t\le b$. Lift $A|_{\ker B}$ through $X_1$ to define $Y_1$ on $\ker B$ and extend arbitrarily. Now $A-X_1Y_1$ vanishes on $\ker Y_2$, so it equals $X_2Y_2$ for an appropriate $X_2$. This gives (6).

These cases exhaust the classification of the two-dimensional source pencil. In the Jordan branch $\ell+t$ also has a simple invariant-factor interpretation. In a local coordinate $\xi$ at the chosen evaluation point, write $P=B+\xi A$. Eliminate an invertible $\ell$-by-$\ell$ pivot of $B$ by row and column operations over $F[[\xi]]$. The remaining block is $\xi\bar A+O(\xi^2)$, with $\bar A$ the induced map in test 5. Therefore exactly $\ell+t$ nonzero invariant factors have local valuation zero or one. This derives a decision test from the first two coefficients of the local linear system. Over $\mathbb C$ or for geometric membership on rational input, if the normal rank is at most $b$, test 3 automatically succeeds. Otherwise test 3 asks for two distinct roots of the $(b+1)$-st homogeneous invariant factor, and test 5 asks for a double root of that factor. Computing polynomial Smith data on a chart and checking infinity supplies a polynomial number of field operations. Test 2 is a linear dependence check.

### A singular border-only family

For each $b\ge2$, let
$$
 P(z)=zI_2\oplus L_{b-1}(z)
$$
where $L_j$ is the usual $j$-by-$(j+1)$ right singular Kronecker block. The concise dimensions are $b+1$ and $b+2$, both greater than $b$ and at most $2b$. Its normal rank is $b+1$. The only point of rank at most $b$ is $z=0$, where the rank is $b-1$ and the induced first-jet rank is two. Therefore none of the five exact tests succeeds. Over $\mathbb C$, the padded deficiency is $b-1$, so the border criterion asks for total coalescence capacity two with multiplier $b-(b-1)=1$. The two simple elementary divisors at zero supply that capacity. Thus the pencil is in the border image and outside the exact image. For $b\ge3$ the same construction gives square singular examples by replacing $L_{b-1}$ by $L_1\oplus L_{b-2}^{\mathsf T}$.

## Provenance and scope

The source mechanism is principal-submatrix completion in inverse matrix theory, together with the quotient first jet used in linear-system completion. It yields the exact restriction image in the stated regular-square and $a=2$ regimes. The recent triangle-network paper describes the border variety, including the dense bundle, and the earlier portfolio gives the pointwise border test. [Bernardi and Gesmundo](https://arxiv.org/abs/2602.15114) · [Portfolio pointwise test](https://github.com/Dugongue/MathProofs/blob/ca6b054b72aa516bb1615f3d38061bc897506984/MatrixMultiplicationFrontier/Pencils.md)

These are written proofs. The exact replay checks the two nontrivial $a=2$ factorization branches over a small field and the weighted interlacing inequalities on bounded partitions.
