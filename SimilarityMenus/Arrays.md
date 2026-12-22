# Avoidance of arrays with independent choices in every entry

Fix arbitrary positive sequences $`u_i,v_j\to0`$. Given $`\eta>0`$ there exists one compact $`E\subset[0,1]`$ with $`|E|>1-\eta`$ having the following property.

**Theorem.** Choose any $`0<a\le b<\infty`$, any positive integer $`K`$, and for each column any nonempty set

```math
Z_j\subset\{z:a v_j\le |z|\le b v_j\},\qquad |Z_j|\le K.
```

There do not exist $`x,w_i\in E`$ with $`a u_i\le |w_i-x|\le b u_i`$ and

```math
\forall i,j\qquad (w_i+Z_j)\cap E\ne\varnothing.
```

All choices may be made after $`E`$, including the menus $`Z_j`$. Rows may use completely different choices in every column. The conclusion also holds on arbitrary tails. It excludes all nonzero affine copies of all these arrays since a common dilation changes only the two comparison constants. No gap assumption is imposed.

The case of single offsets includes two arbitrary infinite summands by taking one-sided sequences at their accumulation points and using closedness. For background see [Mora Cuéllar, Iosevich, Kulkarni, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2607.03584) and the [geometric-case exposition](https://arxiv.org/abs/2611.02454). The new ingredient for entrywise choices is a small open subset of the circle admitting simultaneous hits along every short line of bounded nonzero coordinate speeds. Its proof uses bounded overlap as in the read-$`k`$ estimates of [Gavinsky, Lovett, Saks and Srinivasan](https://arxiv.org/abs/1205.1478). We give all arguments.

## A simultaneous circle test

Write $`\mathbb T=\mathbb R/\mathbb Z`$. Fix $`R\ge1`$, $`K\ge1`$ and $`0<p<1/8`$. There are a set $`B\subset\mathbb T`$ of length below $`p`$, a number $`\delta>0`$ and a finite set $`D\subset[0,1/(4R)]`$ such that for every list of $`K`$ phases $`c_l`$ and speeds $`1\le |d_l|\le R`$ some $`t\in D`$ satisfies

```math
\operatorname{dist}(c_l+t d_l,\mathbb T\setminus B)>4\delta\qquad(1\le l\le K).
```

Partition the circle into $`N`$ equal half-open cells. Mark each independently with probability $`p/20`$ and let $`B`$ be the union of their open $`2/N`$ neighborhoods. Its expected length is at most $`p/4`$. Test $`t=j(2/N)`$ in the indicated range. For fixed data and one coordinate, no cell is visited twice, since the total motion is at most $`1/4`$ and successive values move at least $`2/N`$. Each trial involves at most $`K`$ cells, each used in at most $`K`$ trials. Greedily keep trials with disjoint cell sets, retaining at least the trial count divided by $`K^2`$. The probability that none has all cells marked is at most $`\exp(-c_{K,R,p}N)`$ for a positive constant.

Net the data at mesh $`1/(10N)`$ in each coordinate using actual admissible values. The net size is $`O_{K,R}(N^{2K})`$. For large $`N`$ there is a realization succeeding everywhere on the net with length below $`p`$ by Markov and a union bound. The same trials work for all data with margin greater than $`1/N`$. Take $`\delta=1/(10N)`$. Short lists are padded by repetition.

## Forcing all labels

By countably many rescalings and deletion budgets it suffices to treat $`a=1,b=R`$ and fixed $`K`$. Decrease $`\delta`$ if needed. Choose $`k`$ so that every circle point is within $`\delta`$ of a $`j/k`$, $`1\le j\le k`$. Enumerate all $`m=|D|^k`$ vectors of $`D^k`$ as $`d_{i,j}`$ with $`1\le i\le m`$.

Take $`H`$ with $`(1-(8R)^{-m})^H<p`$. Choose $`Hm`$ row scales from the first sequence, in stages $`h=1,\ldots,H`$ of $`m`$ rows each. Denote them in order by $`U_n`$, and use $`w_{h,i}`$ for the corresponding row centers. Choose $`U_1<1/(4R)`$, then successive scales so small that $`U_{n+1}<U_n/(100R)`$ and

```math
100R\sum_{n=1}^{Hm} U_{n+1}/U_n<p,
```

where $`U_{Hm+1}`$ is an extra positive cap. At each position independently shift a periodic union of intervals of length $`U_n/2`$ and period $`4RU_n`$ uniformly over its period. The label $`I_h(y)`$ is the first index in stage $`h`$ whose interval union misses $`y`$, and zero if none misses.

The expected measure of points of the unit interval having no zero label is less than $`p`$. Fix shifts with this cost and delete these points. Also delete all points within $`3RU_{n+1}`$ of any boundary at position $`n`$. This costs below $`p`$ by the ratio sum, since fewer than $`10/U_n`$ endpoints are relevant per position.

If the center survives, take a stage $`h`$ where it has label zero. At its $`i`$th row $`w=w_{h,i}`$ one has $`I_h(w)=i`$ and $`I_l(w)=I_l(x)`$ for $`l<h`$. Indeed all preceding tests are stable by the center collars, and the displacement at this position exceeds the interval length and is smaller than the gap. If $`w`$ survives, every label at $`w`$ is stable under all displacements of magnitude at most $`RU_{Hm+1}`$ by its own collars.

## Choosing frequencies backwards

Choose $`k`$ distinct columns per stage, in order $`H,H-1,\ldots,1`$, from the second sequence. Write $`V_{h,j}`$ for the chosen scales. Set

```math
F_{h,0}=0,\qquad F_{h,i}=\sum_{j=1}^k d_{i,j}/V_{h,j}.
```

Choose $`V_{h,1}<U_{Hm+1}`$ so small that

```math
RV_{h,1}\sum_{l>h}\max_i F_{l,i}<\delta.
```

Within each stage choose the remaining scales successively smaller so that

```math
RV_{h,j}\sum_{s<j}\max D/V_{h,s}<\delta.
```

Define $`F(y)=\sum_h F_{h,I_h(y)}`$. For uniform $`\gamma\in\mathbb T`$ the set of $`y\in[0,1]`$ with $`F(y)y+\gamma\in B`$ has expected measure $`|B|`$. Fix a shift giving cost below $`p`$ and delete that set.

Suppose a configuration survives. Use the zero stage $`h`$ of $`x`$ and put $`A=\sum_{l<h}F_{l,I_l(x)}`$. At this stage choose digits in order $`k,k-1,\ldots,1`$. Write $`V_j=V_{h,j}`$. At slot $`j`$ apply the simultaneous circle test to all entries $`z`$ in the chosen column's menu, with phases and speeds

```math
c_z=j/k+z\left(A+\sum_{s>j}d_s/V_s\right),\qquad d_z'=z/V_j.
```

The test supplies $`d_j\in D`$ that places all these phases, after adding $`d_j d_z'`$, inside $`B`$ with margin greater than $`4\delta`$. The digits yet to be chosen cost less than $`\delta`$ at this column. The resulting vector has a row index $`i`$. At its actual center $`w`$ the later stages add less than another $`\delta`$ to each phase. Consequently for every chosen column $`j`$ and every one of its options $`z`$,

```math
j/k+zF(w)\ \text{lies in }B\text{ with margin greater than }2\delta.
```

Choose $`j`$ so that $`j/k`$ is within $`\delta`$ of $`F(w)w+\gamma`$ on the circle. Then **every** option $`w+z`$ in that column either lies outside the unit interval or was deleted, since $`F(w+z)=F(w)`$ by stability. This contradicts the required incidence.

The total cost was below $`3p`$. To cover arbitrary bounds take countably many positive rational lower and upper bounds enclosing them, multiply both sequences by the lower bound, and use their ratio for $`R`$. Sum the costs also over $`K`$ and pairs of tails. Inner regularity gives the stated compact set.

The second index is substantive. A single sequence with only one accumulation point need not contain these repeated rows.
