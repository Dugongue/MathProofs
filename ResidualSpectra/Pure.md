# Intervals of nullity limits along pure p-towers

For every prime $`p`$ there exist a finitely generated residually $`p`$ group $`G`$, finite matrices $`M_k`$ over $`\mathbb F_p[G]`$ and nonnegative rationals $`b_k`$ for $`k\ge1`$ with the following property. Given **any** sequence $`x_k\in[0,1]`$, one descending chain of normal subgroups $`N_j`$ of $`p`$-power index with trivial intersection satisfies

```math
\lim_{j\to\infty}\frac{\dim\ker M_k(G/N_j)}{|G/N_j|}=b_k+x_k
\qquad(k\ge1).
```

Here a matrix acts on copies of the regular representation. In particular one finite matrix has an interval of limits of length at least one. The chains have only $`p`$-group quotients, in the very characteristic of the matrices. The intervals are translated. We do not assert that the left endpoints vanish, or that the host is free or finitely presented. Extension of scalars preserves the conclusions.

The starting example is [Claude, note 195](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails/tex/proof.tex). We adapt the independent copies construction of [An interval of normalized nullity limits](../LimitIntervals/Towers.md). Its averaging idempotent would require a lamp order prime to the characteristic. Here a nilpotent lamp gates individual equations. This produces random paths with three kinds of constraints. Exactly one mark of each kind gives the variable part of the answer. We compute why all other paths give a rational background.

## The independent copies

Use the input from the cited construction. There are finite elementary abelian $`p`$-groups $`U,V`$, their free product $`L`$, the kernel $`H`$ of $`L\to U\times V`$, and a matrix $`M_*`$ over $`\mathbb F_p[H]`$. Two residual chains $`K_j^0,K_j^1`$ normal in $`L`$, inside $`H`$, of $`p`$-power index have normalized nullities on $`H/K_j^e`$ tending to $`Ae`$ for $`e\in\{0,1\}`$ and a fixed $`A\ge1`$. These are the intersection chain and positive chain of note 195 after restriction of scalars. The commutators $`[u,v]`$ generate $`H`$.

Take an integer $`h`$ sufficiently large that with
```math
\delta=p^{-h},\qquad q=1-\delta,\qquad \rho=q^4
```
we have $`\rho>0.95`$. For $`(a,b)\in\mathbb Z^2`$ let
```math
d(a,b)=\max(|a|,|b|,|a+b|),
```
the span of $`0,a,a+b`$. Enumerate all integer pairs by increasing span, breaking ties lexicographically. When an uncovered pair $`(a_i,b_i)`$ is reached, take its entire congruence class $`C_i`$ modulo a new strictly increasing power $`P_i`$ of $`p`$ in both coordinates. Write $`d_i=d(a_i,b_i)`$. Require
```math
P_i>2^{i+10}(1+d_i),\qquad
\sum_{n\ge P_i-d_i}(2n+1)^2\rho^n\le \rho^{d_i}.
```
The partition is disjoint by divisibility. Every other point of $`C_i`$ has span at least $`P_i-d_i`$.

To color **all** first coordinates, including zero, use $`k=1+v_p((p+1)a-1)`$. This is finite for every integer $`a`$. Impose also $`P_i>2^{i+10}p^{k-1}`$ for the representative's color. Every class then has just one color. For a given $`k`$ put $`s=p^{k-1}`$. On each diagonal $`a+b=n`$ with $`n\ge16s`$ the number of positive candidates of this color is at least
```math
(n-1)(1-1/p)/s-2\ge n/(4s),
```
by subtracting counts in one residue class modulo $`ps`$ from one modulo $`s`$. An earlier representative of span at most $`n`$ removing a different such point requires $`P_i\le 2n`$. Its class contains at most $`1+n/P_i\le3n/P_i`$ candidates on the diagonal. The sum of these bounds over classes of the given color is below $`n/(4s)`$. Hence each such diagonal contains a positive representative of that color. We will set the bits of all representatives with $`d_i<16s`$ in that color to zero.

Form $`D`$ inside the product of the groups $`L^{B_i}\rtimes B_i`$ with $`B_i=(\mathbb Z/P_i)^2`$. Generate it by simultaneous unit translations $`t_1,t_2`$, elements $`U_u`$ placing $`u`$ at zero and elements $`V_v`$ placing $`v`$ at $`(-a_i,-b_i)`$ in each factor. Translation moves sites by addition. For $`T=t_1^at_2^b`$, the commutator
```math
[U_u,T V_v T^{-1}]
```
is supported only in the factor with $`(a,b)\in C_i`$ and there equals $`[u,v]`$ at zero. This holds for signed offsets as well. Choose bits $`\epsilon_i`$ and take $`D_j`$ to be the image in the first $`j`$ factors with $`L`$ replaced in factor $`i`$ by $`L/K_j^{\epsilon_i}`$. These are finite $`p`$-groups with descending kernels of trivial intersection. The orders in $`D_j`$ of $`t_1,t_2,t_1t_2^{-1}`$ all tend to infinity by projection to $`B_j`$. In the regular representation of $`D_j`$ the substituted commutator matrix for any fixed pair has normalized nullity tending to $`A\epsilon_i`$, because for $`j\ge i`$ restriction to the indicated subgroup is a sum of regular representations of $`H/K_j^{\epsilon_i}`$.

## Independent gates in characteristic p

Let
```math
G=D\times ((C_p)^{4h}\wr \mathbb Z),
\qquad
G_j=D_j\times ((C_p)^{4h}\wr (\mathbb Z/p^j)).
```
Use restricted wreath products and fold lamps at congruent sites by addition. This gives a residual chain since finite supports eventually separate and nonzero shifts survive. Write the regular action on functions as $`(g f)(y)=f(yg)`$. The shift reads the next position without changing lamps, and the lamp generators at the origin act at the current cyclic position.

At every position use the **same** monomial basis of the global lamp regular module. It is the truncated polynomial algebra with one variable $`z=c-1`$ for each individual lamp generator at each site, and relations $`z^p=0`$. Indeed the shifts of the lamp configurations act regularly, and this change of basis follows from $`(c-1)^p=0`$ and dimension. A row of equations involving only shifts and $`D`$ acts separately on each monomial. Multiplying it on the left by a lamp monomial enforces that row exactly on those input monomials whose product survives. Surviving products are distinct within the row. Thus equations can be switched on separately without mixing coefficients. Dividing the kernel dimension by the lamp group order averages over independent uniform exponents from $`0`$ to $`p-1`$.

Use four disjoint blocks of $`h`$ lamps. In the first block repeat each edge equation $`h`$ times with respective left multipliers $`z_1,\ldots,z_h`$. The edge to the next position is active unless all exponents are $`p-1`$, with activation probability $`q`$. In each of the other blocks use the single multiplier $`\prod_{\ell=1}^h z_\ell^{p-1}`$ on all rows of one type, giving vertex marks of types I, II, III of probability $`\delta`$ each. All these events are independent across blocks and positions. Distinct types may coincide.

## Equations on one path

Fix a color $`k`$, put $`m=p^k`$ and let $`R e_i=e_{i+1\bmod m}`$ on $`m`$ coordinates indexed from zero. Denote by $`E`$ the coordinate subspace on residues $`i`$ with $`(p+1)i-1`$ divisible by $`p^{k-1}`$ but not by $`p^k`$.

First rewrite the substituted matrix as equations in a list $`X`$ including intermediate variables:
```math
F X=0,\qquad X_{\beta}=T V_v T^{-1} X_{\alpha}
\quad\text{for each occurrence }(\alpha,\beta,v).
```
Here $`F`$ is over the group algebra of $`U`$, acting through $`U_u`$. To do so evaluate each word in the commutators one letter at a time, introducing uniquely determined variables, and impose the original row sums. Include a tautological occurrence $`(\alpha,\alpha,1)`$ for every variable. Neither the list nor $`F`$ depends on the offsets.

At each vertex include the following variables, each scalar taking values in the regular module of $`D_j`$. Across an active edge a variable with transport $`S`$ has next value equal to $`S`$ times its current value.

* The list $`X`$ and one $`Z`$ per occurrence have identity transport.
* Each occurrence has a pair $`Y_1`$ with transport $`t_1^{-1}`$ and a pair $`Y_2`$ with transport $`t_2^{-1}`$.
* Each variable $`X_\alpha`$ has a vector $`W_\alpha`$ with transport $`t_1^{-1} R`$.

Use the following vertex equations at marks of the stated type.

1. At I impose $`FX=0`$, $`Y_1=(X_\alpha,X_\beta)`$ for each occurrence and $`W_\alpha=e_0 X_\alpha`$ for every variable.
2. At II impose $`Y_1=Y_2`$ for each occurrence and $`W_\alpha\in E`$ in the coordinate index.
3. At III impose $`Y_2=(Z,V_v Z)`$ for each occurrence.

These are fixed finitely many group algebra rows using the gates above. In particular their sizes are independent of the quotient. No product of unknowns occurs.

On a path with exactly one mark of each type at positions $`u,v',w`$, put $`a=v'-u,\ b=w-v'`$. The value of $`Y_2`$ at III is $`T^{-1}(X_\alpha,X_\beta)`$. The $`W`$ rows at II allow arbitrary $`X`$ for offsets of the selected color, and force $`X=0`$ otherwise. All other variables are uniquely determined by $`X`$. Hence in the selected color this path contributes the substituted matrix nullity, and otherwise zero. This argument uses invertibility of the transports, with no requirement on the order of the marks.

## All other paths

We verify that their limiting contributions divided by $`|D_j|`$ are rational and depend only on a finite record. Hold the path length fixed. We may set any collection of variables to zero at a cost of $`o(|D_j|)`$ in kernel dimension if their possible values have that total dimension. For a fixed nonzero distance $`d`$, invariance under the $`d`$-th power of $`t_1,t_2`$ or $`t_1t_2^{-1}`$ has this property. Indeed a permutation by an element of order $`r`$ in the regular module has fixed space of dimension $`|D_j|/r`$.

If I occurs twice, then $`X,Y_1,W`$ can all be set to zero by comparing the two $`Y_1`$ equations and using the tautological occurrences. If II occurs twice, both pairs can be set to zero by comparing the two transports. If III occurs twice, $`Y_2,Z`$ can be set to zero by comparing the first components and then using the second. In each instance it suffices to compare one fixed pair of marks of the repeated type. Propagate zeros through ties at present marks. At I this works in either direction for the entire lists because every variable appears in an occurrence.

For precision, view the lists as a line
```math
X\ \xleftrightarrow{\rm I}\ Y_1\
\xleftrightarrow{\rm II}\ Y_2\
\xleftrightarrow{\rm III}\ Z.
```
A repeated mark zeros its connected component up to the negligible cost above. If all types are present with a repetition, the result is therefore zero. Otherwise each surviving component has at most two edges, each used once. A component containing $`X`$ is parametrized by $`X`$ alone, subject to $`FX=0`$ if I is present. Indeed the ties then just determine the next pair and possibly the following pair. If I is absent $`X`$ is free. A separate component containing $`Z`$ is parametrized by $`Z`$ alone by the reverse argument. Any remaining component of pairs is free on one pair per occurrence. Thus their normalized dimensions are integers except possibly for the $`F`$ restriction, whose normalized nullity is the rational nullity fraction on $`U`$ by restriction of the regular representation, since $`U`$ embeds in every $`D_j`$.

When I occurs exactly once, the $`W`$ equations further force $`X=0`$ unless every II position minus the I position has the selected residue condition. When I is absent each $`W`$ is free in the intersection of the coordinate subspaces $`R^{-v'} E`$ over all II positions $`v'`$ measured from the path start. The transports on the regular factor do not affect coordinate support. These rules also apply to zeroed components. Thus the limiting background for a path is a nonnegative rational function of a finite record, meaning a rational number assigned to each of finitely many states. Record the counts of marks of each type capped at two, the I residue when unique, the set of II residues modulo $`m`$, and the current position modulo $`m`$. Assign zero background to paths with exactly one of each type.

## Averaging and choosing the chain

A fixed position starts a path on $`L`$ vertices with probability $`\delta^2 q^{L-1}`$ when $`L<p^j`$. This requires two distinct missing boundary edges. Contributions per path divided by $`|D_j|`$ are bounded by the number of scalar variables per vertex since transports are invertible. The exceptional whole cycle with zero or one missing edge has probability $`q^{p^j}+p^j\delta q^{p^j-1}`$ tending to zero and bounded normalized contribution. Summing path starts and dividing by cycle length thus yields a convergent geometric average, with uniform tail control. The background $`B_k`$ in this average is rational. Indeed the finite record above evolves by a rational stochastic matrix $`P`$ as independent marks are read. With initial row $`u`$ and final background column $`f`$ the average is
```math
B_k=\delta^2 uP(I-qP)^{-1} f.
```
The inverse exists by $`q<1`$.

For a fixed offset pair there are $`(L-d(a,b))_+`$ placements of the three marks. Each placement with no other marks has probability $`\delta^3 q^{3(L-1)}`$. This includes coincident marks of different types. The total weight is therefore
```math
\sum_{L>d}\delta^5(L-d)\rho^{L-1}
=c\rho^d,\qquad c=\frac{\delta^5}{(1-\rho)^2}.
```
Writing $`w_i=\sum_{(a,b)\in C_i} c\rho^{d(a,b)}`$, we have
```math
c\rho^{d_i}\le w_i\le2c\rho^{d_i}
```
by the modulus choice. The limiting normalized nullity of our system is precisely
```math
B_k+A\sum_{i\text{ of color }k} w_i\epsilon_i.
```
Within color $`k`$ keep only indices with $`d_i\ge16s`$ as specified earlier. Their total weight is finite and at least $`c\rho^{16s}`$. In enumeration order each retained weight is at most the remaining tail, because the later representatives include one at every larger span and $`\rho/(1-\rho)>2`$. Consequently every number from zero to their total is a subsum. At each step omit the current term if the remaining tail suffices, and otherwise subtract the term. The remainder stays nonnegative and tends to zero.

Finally take $`r_k=\lceil 1/(c\rho^{16s})\rceil`$ block copies of the system and set $`b_k=r_kB_k`$. Choose a subsum equal to $`x_k/(r_k A)`$ in each color. The disjoint color classes use a single assignment of bits, hence a single residual chain. This proves the theorem.


## Joint moments under common refinements

For any prescribed positive integers $d_k$ one can strengthen the assertion as follows. Choose arbitrary probability measures $\mu_k$ on $\{0,1\}^{d_k}$. There are countably many chains $N_{r,j}$ in the same group, using only finite $p$-groups, such that for every nonempty $S\subseteq\{1,\ldots,d_k\}$ the limit for matrix $k$ on the levelwise intersection over $r\in S$ is
$$
b_k+\mu_k\{e:e_r=1\text{ for every }r\in S\}.
$$
The matrices and rational offsets here may depend on the arities but precede the laws.

Indeed choose the nested seed kernels $K_j^0\subseteq K_j^1$ from the intersection and positive chains above. Intersecting kernels at a fixed level takes the coordinatewise minimum of the bits because every factor is tested separately. In the diagonal count above at least $n/(8s)$ candidates survive as representatives for $n\ge16s$, since $\sum 3n/P_i< n/(8s)$ within the color. Start retaining at span $L_k=32s\,2^{d_k}$ and replace $16s$ by $L_k$ in the final block count. Each retained weight is followed by a tail at least $(2^{d_k}-1)$ times itself by the weight estimates and the number of representatives at each larger span. Allocate whole weights to the $2^{d_k}$ bins with targets $\mu_k(e)/(r_k A)$ and all excess mass assigned to the zero bin. This is possible by the [greedy allocation argument](Laws.md). Give the corresponding index in chain $r$ the bit $e_r$, using zero beyond the specified arity and on all discarded indices. The path calculation is unchanged, and a nonempty meet never counts the surplus.

This assertion concerns synchronized levels. Refining each individual chain to consecutive indices as in [the scalar construction](Scalar.md) preserves individual limits. No synchronization after separate reindexing is required or claimed.
