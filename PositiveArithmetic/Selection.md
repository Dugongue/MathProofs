# Uniform witnesses for upper polynomial inequalities

Work over the natural numbers, including zero. Allow arbitrary Presburger conditions and, positively, atoms

```math
x\le P(y_1,\ldots,y_r)
```

where $`P`$ is any polynomial with **nonnegative integer coefficients**. Variables may repeat. Positive means that the extra atoms are combined by conjunction and disjunction, with no negations of them. Call the resulting finite matrices upper polynomial systems. Presburger-definable auxiliary quantities may be introduced by their graphs. The prequadratic problem in [Cantone](https://arxiv.org/html/2612.34346v2) uses $`P=yz`$ and existential quantification.

**Theorem 1.** Given a Presburger set $`D`$ of any finite dimension and an upper polynomial system $`R(x,y)`$, it is decidable whether

```math
\forall x\in D\ \exists y\ R(x,y).
```

Whenever true, there is an effectively obtainable Presburger function $`f`$ on $`D`$ with $`R(x,f(x))`$ everywhere. One can choose all existential variables at once. In particular every single-valued total relation of this form on a Presburger domain is Presburger definable.

A witness can be chosen uniformly. On individual inputs arbitrary finite values can always be named. The theorem provides a finite collection of linear and congruence conditions covering every input simultaneously.

## 1. Two linear approximations

For an integer $`K\ge1`$ define an **inner approximation** of each atom as follows. Choose any subset of its argument variables and fix them to constants at most $`K`$, testing these equalities. Substitute the constants and split the polynomial as $`L+H`$ into its affine part and its terms of degree at least two. Put $`s=\max(0,x-L)`$. Accept if $`s=0`$, or if some term of $`H`$ has one distinguished factor occurrence $`u`$ and an integer $`1\le k\le K`$ such that

```math
s\le ku,\qquad \text{all other factor occurrences of that term are at least } k .
```

The coefficient of a listed term is at least one. The finite disjunction is Presburger, implies the original atom and increases with $`K`$. Denote the resulting matrix by $`R_K`$.

For an **outer approximation**, fix precisely the arguments of value at most $`K`$, branching on their values. If the residual polynomial is affine impose the resulting inequality, and otherwise impose nothing further. This also is Presburger. It contains the original relation and decreases with $`K`$ by nonnegativity.

**Lemma 2.** Existential feasibility is decidable. An infeasible system already has an infeasible outer approximation.

Indeed suppose the outer approximations have solutions for arbitrarily large $`K`$. Pass to a subsequence on which one disjunct in disjunctive normal form applies, and each coordinate is constant or tends to infinity. Fix the constant coordinates. Every residual affine atom holds along the tail. The remaining Presburger conditions, including these affine atoms, have a linear component $`u+\sum_j\mathbb N r_j`$ containing infinitely many of the points, by Presburger semilinearity. Include the fixed equalities in these conditions. Each divergent coordinate occurs positively in some generator. Along $`u+t\sum_j r_j`$ every remaining nonlinear right side grows at least quadratically and every left side at most linearly. This gives an actual solution for sufficiently large integer $`t`$. Search for a solution and for an empty outer approximation in parallel. $`\square`$

As a consequence any two disjoint existential projections have effectively separable Presburger supersets. Apply the lemma to their conjunction with the observed coordinates identified. The projections of the two outer approximations at the same cutoff are disjoint. The same proof works for a finite family with empty joint intersection.

## 2. Separating the sizes of the inputs

Two sequences have the same limiting Presburger type here if every Presburger test is eventually constant on them with the same answer. From any sequence in $`\mathbb N^d`$ one can extract a subsequence with an eventual answer to every such test by diagonal selection.

**Lemma 3.** After passing to a subsequence there is another sequence of the same limiting Presburger type on which any two divergent absolute values of rational affine forms are either comparable up to positive constant factors, or the larger eventually dominates every fixed power of the smaller.

**Proof.** Arrange by diagonal extraction that each rational affine form is constant or diverges with fixed sign, all ratios of divergent magnitudes have limits in $`[0,\infty]`$, and each fixed congruence stabilizes. The vector space of rational affine forms has finite dimension. Forms of magnitude at most any given order form a rational subspace. Strict increases of order strictly increase this subspace, so there are finitely many orders. Take a rational basis adapted to this flag, starting with the bounded subspace, which includes $`1`$.

For each divergent block divide its basis evaluations by a common representative magnitude. The resulting limit vector $`\lambda`$ has no nonzero rational linear combination equal to zero. Otherwise a nonzero combination of the new basis elements would belong to the previous subspace. At stage $`j`$, retain the original bounded evaluations and prescribe the divergent blocks to be $`T_i\lambda_i`$ in increasing order. Take $`T_1=(j!+j)^2`$ and $`T_{i+1}=T_i^{j+1}`$. This specifies a real point since the basis includes $`1`$. The displacement from the original point annihilates the linear parts of all bounded forms. That rational vector space is spanned by its integer lattice. Round the displacement in a lattice basis to a multiple of $`j!`$ of the lattice, at cost $`O(j!)`$. The new integer point has the old residues for every fixed modulus eventually. Every fixed divergent form retains its sign and has the size of its highest block up to constant factors. Bounded forms are unchanged. In particular coordinates are eventually nonnegative. Presburger quantifier elimination now gives the assertion. $`\square`$

## 3. Adjusting a lift without changing its input

Suppose $`v`$ runs along a sequence as in Lemma 3 and has true witnesses. All subsequent subsequences preserve its limiting type. Choose one disjunct, and pass to a subsequence on which every coordinate of the full solution is constant or diverges to infinity. Substitute the constant arguments in each polynomial and introduce the residuals $`s`$ of Section 1 by their Presburger graphs. If $`H=0`$ impose $`s=0`$. Fix also any bounded residuals after another extraction.

The resulting Presburger conditions, temporarily omitting the inequalities $`s\le H`$ with nonempty $`H`$, have a linear component containing a subsequence of the full solutions. In this component write the full vector and its input part as

```math
u+Rt,\qquad v=u_0+At,\qquad t\in\mathbb N^a.
```

The matrices are fixed and nonnegative. Absorb constant parameters into the base after extraction, so every remaining $`t_i`$ tends to infinity. If there are none, the lift is fixed.

Pass to a subsequence ordering the parameters by magnitude, and on which each ratio $`\log(t_i)/\log(t_j)`$ converges in the extended nonnegative reals. Group together those with positive finite limiting ratio. Within a group any two are bounded by fixed powers of each other. Between successive groups every member of the larger dominates every fixed power of every member of the smaller. Number groups from largest to smallest.

**Lemma 4.** Keeping $`v`$ exactly fixed, we can replace the integer parameters so that within each group they are comparable up to constant factors. Each new parameter lies between a positive constant times the old group minimum and a constant times the old group maximum.

**Proof.** For a group $`G`$ project by a rational linear map $`Q`$ with kernel the span of columns of $`A`$ in *larger* groups. Put $`b=Q(v-u_0)`$, $`M=QA_G`$, and let $`m_G,h_G`$ denote the old group minimum and maximum. Then

```math
b=M t_G+o(m_G),\qquad \|b\|_\infty=O(h_G).
```

After extraction either $`\|b\|_\infty=o(m_G)`$, in which case set $`T_G=m_G`$, or $`\|b\|_\infty\ge c m_G`$ for a fixed $`c>0`$, in which case set $`T_G=\|b\|_\infty`$. Take a limit $`b/T_G\to w`$. It belongs to the closed polyhedral cone generated by the columns of $`M`$.

In fact $`w`$ is relatively interior. Otherwise a rational supporting functional $`\ell`$ vanishing at $`w`$ is nonnegative on all columns and positive on at least one. Hence $`\ell b\ge c' m_G`$ eventually for some $`c'>0`$, but $`\ell b=o(T_G)`$. This is impossible for $`T_G=m_G`$. In the other case $`T_G`$ is, on a subsequence, the absolute value of a fixed rational affine input form. So is $`|\ell b|`$. They are polynomially comparable by the bounds on $`m_G,h_G`$, contradicting Lemma 3.

Consequently $`w=M\alpha`$ with every entry of $`\alpha`$ strictly positive. Indeed subtract a sufficiently small multiple of the sum of all columns before taking a nonnegative representation. This works also for a linear subspace cone.

Choose new real parameters starting with the smallest group. After compensating for all smaller groups the residual lies in the span of the current and larger columns, initially by the original representation. Its projection divided by $`T_G`$ equals $`w+o(1)`$ because the new smaller parameters are negligible. A fixed linear right inverse on the image of $`M`$ corrects $`\alpha`$ by $`o(1)`$ to solve this projected equation exactly. Multiplying by $`T_G`$ gives the desired positive entries and leaves a residual in the span of larger columns. Continuing yields $`At'=v-u_0`$.

Finally $`t'-t`$ lies in $`\ker A`$. Round this difference in a fixed basis of the integer lattice in that rational space. The error is bounded independently of the point. Adding the rounded difference to the original integer tuple preserves the equation, positivity eventually and all comparison bounds. $`\square`$

## 4. Assembly and decision

Each divergent coordinate of the full vector is governed by the largest group contributing to its row of $`R`$, by nonnegativity. For $`s\le H`$ with $`s`$ divergent, some factor of a term of $`H`$ must have group at least as large as that of $`s`$. Otherwise the whole fixed polynomial would be negligible compared with the original $`s`$. After Lemma 4, this factor $`u`$ satisfies $`s\le ku`$ for a fixed positive integer $`k`$. Every other occurrence in that term tends to infinity, because all bounded arguments had already been substituted. If $`s`$ is bounded and $`H`$ nonempty the same test works with any term for sufficiently late points. Thus the modified lifts pass one fixed inner approximation along the tail. This argument concerns the residuals themselves, so cancellation between $`x`$ and $`L`$ causes no loss.

Now suppose the theorem's universal statement is true but no $`R_K`$ suffices. For each $`j`$ choose $`x_j\in D`$ with no $`R_j`$ witness. Every fixed Presburger test $`\exists y\,R_K(x,y)`$ eventually fails. Lemma 3 gives inputs of the same limiting type, still in $`D`$, with separated sizes. They have true lifts by hypothesis. Sections 3 and 4 give a fixed $`K`$ passing on a subsequence, a contradiction.

To decide the statement, search for a sufficient $`K`$ by Presburger decision while searching for a counterexample input by Lemma 2. In the positive case select the lexicographically first witness for $`R_K`$ by a Presburger formula. This proves Theorem 1. $`\square`$

## Consequences

* If an existential projection and its complement both have upper polynomial presentations, the set is effectively Presburger, by separation. Conversely any Presburger set has both presentations.
* A projection is semilinear exactly when it equals one of its inner projections. Necessity uses Theorem 1 on its own domain. Sufficiency is immediate. Equality for a proposed cutoff is decidable by Lemma 2 applied to the original relation and the complement of the inner projection. This gives a semidecision procedure for semilinearity.
* On a Presburger domain, a finite positive cover has a Presburger refinement, including simultaneous choices of the branch and of witnesses. No analogous assertion is made for arbitrary nonlinear domains. [A single square boundary](Boundary.md) shows why the domain condition matters.
