# Signed reductions and all downward classes

Use $G$ for graph isomorphism and $T,S$ for ordinary and special-linear isomorphism of dense three-tensors with named slots. Use the same explicit finite field within a comparison, varying across inputs, represented by a binary prime and a dense monic irreducible polynomial. Each of the three determinants for $S$ is one. Include rectangular and nonconcise formats. Dimensions are charged explicitly. Reject malformed inputs.

We use $G\le_m T\le_m S$ under polynomial-time many-one reductions. For the first arrow see [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and the [algebra proof](../TensorUnambiguityWorlds/Graphs.md). For the second, pad one zero coordinate in each mode. An ordinary witness extends by correcting its determinant on each new line. A padded witness maps the intrinsic contraction supports onto each other, so its restrictions extend by arbitrary complement isomorphisms in the original spaces. This preserves the tensors since they lie on their supports. For the reverse question see [Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135).

## 1. Signed reductions

Take any chain of $n$ nontrivial languages. Merge equal many-one degrees. These form consecutive blocks. Call the resulting strict chain $X_1,\ldots,X_k$, and write $\bar X$ for complement. Define

$$
 h_j=\max(\{i: \bar X_i\le_m X_j\}\cup\{0\}).
$$

**Theorem 1.** All reductions among the $2k$ signed languages are specified by the ordinary order on each sign and the sequence

$$
 0\le h_1\le\cdots\le h_k,\qquad h_j\le j.
$$

In particular $X_i\le_m\bar X_j$ and $\bar X_i\le_m X_j$ are each equivalent to $i\le h_j$. Self-complementarity at level $j$ is equivalent to $h_j=j$. It need not descend to earlier levels.

Indeed complementing both languages preserves the reducing function. For fixed $j$ the eligible indices form a prefix increasing with $j$. If $i>j$ and $X_i\le_m\bar X_j$, then $X_i\le_m\bar X_j\le_m\bar X_i\le_m X_j$, impossible. These are all the constraints on the abstract chain by [Realization](Realization.md).

For example if $\bar T\le_m S$ then $G,T$ are in coNP since $S$ is in NP. This alone gives no such inference for $S$.

## 2. All classes with a specified downward closure

For a class $\mathcal C$ closed under polynomial many-one preimages let $a$ be the last index in $\mathcal C$ and $b$ the last index whose complement is in $\mathcal C$, allowing zero. Write $h_0=0$.

**Theorem 2.** The exact list of attainable pairs over all such classes containing P is

$$
 a,b\ge p,\qquad b\ge h_a,\qquad a\ge h_b,\qquad 0\le a,b\le k,
$$

where $p$ is the last index in P. One always has $p\le1$. For complement-closed classes impose $a=b$.

Necessity follows by composing reductions. For sufficiency take P together with all many-one preimages of the selected signed languages. A new chain member could enter only by a reduction already accounted for by these inequalities. When $a=b$ the union is complement closed. This proves sufficiency with the **actual languages fixed** and the class allowed to vary. A named class may obey extra laws.

The number of attainable pairs is consequently

$$
 (k-p+1)^2-2\sum_{i=p}^k\max(0,h_i-p).
$$

The two forbidden regions cannot intersect since $h_i\le i$. With three distinct degrees outside P the number ranges from four to sixteen. A class can contain $X_j$ but omit $\bar X_i$ exactly when $i>h_j$ for $j\ge1$.

For any number of classes with prescribed inclusions impose these conditions per class and coordinatewise order for each inclusion. A demand $\mathcal C\subseteq\operatorname{co}\mathcal E$ swaps the two coordinates of $\mathcal E$. Equalities impose both directions. The same construction realizes all demands simultaneously since unions of principal lower sets respect inclusion and conjugation. It also respects equations for nonempty unions of classes whenever their pairs are coordinatewise maxima. Intersections always act by minima **on the tracked list**. An intersection of two principal lower sets may contain additional common lower degrees, so we make no realization claim for intersection equations between whole classes.

## 3. Parallel and adaptive queries

Use polynomial-time truth-table reductions $\le_{tt}$ and polynomial-time Turing reductions $\le_T$. A truth table here is an efficiently evaluated Boolean function of a nonadaptive list. At either level complementation costs one output flip or negating answers. The degrees form consecutive blocks obtained by further merging, first for truth tables, then for adaptive access. At either strength the spectrum for downward classes containing P is precisely

$$
 a=b,\quad a\ge p,\quad a\text{ ends a block or is zero}.
$$

For sufficiency take the principal lower set at the chosen endpoint, or P at zero.

For any comparable pair $X\le_m Y$ in the original chain and any of the three reductions $R$, we obtain

$$
 Y\le_R X
 \iff \forall\mathcal C\text{ downward under }R,\quad
 X\in\mathcal C\Longrightarrow Y\in\mathcal C .
$$

The converse tests the lower set generated by $X$. Thus an exact difference of status in even one appropriately closed class certifies the corresponding strict degree gap.

## 4. How many degree diagrams?

For a strict chain of length $k$ the sequences $h$ are counted by the Catalan number $C_{k+1}$. Start with zero and then use $h_1,\ldots,h_k$ as the successive heights before the $k+1$ horizontal steps in a square lattice path from $(0,0)$ to $(k+1,k+1)$ staying on or below the diagonal. The missing vertical steps are forced. Reflection at the first violation gives $C_m=\binom{2m}{m}-\binom{2m}{m-1}$ for $m=k+1$.

Choose $k-1$ boundaries among the $n-1$ original gaps. Each chosen boundary disappears under truth tables, disappears only under adaptive queries, or persists under both. Hence the total number of signed many-one diagrams with both additional partitions is

$$
 \sum_{k=1}^n \binom{n-1}{k-1} C_{k+1}3^{k-1}.
$$

For $n=3$ this is $2+30+126=158$. Ignoring the two oracle partitions leaves $2+10+14=26$. [Realization](Realization.md) proves that none can be removed for abstract chains even under additional conditions. These numbers do not settle which diagram describes actual tensors.
