# Exact power laws for matrix spaces and extremal support isometries

A matrix space has an increasing list of expansion ratios. The weighted noncommutative rank curve of a product is obtained by multiplying the ratios and convolving their multiplicities. This works at every finite power over any field. For rank-one generators the rule computes maximum matrix rank, tensor subrank, partition rank and slice rank simultaneously.

We also determine the maximum number of inequivalent pointwise support-preserving isometries in every ambient matrix format, and the entire interval of code dimensions attaining a nontrivial maximum. The square maximizer is unique up to basis changes. Its subranks at all powers follow from a three-term formula.

## 1. Expansion and products

Let $\mathcal M\subseteq\operatorname{Hom}(V,U)$ be a nonzero matrix space over any field, with $U,V$ finite dimensional. Write $\mathcal M X$ for the span of all $Ax$ with $A\in\mathcal M,x\in X$. Factor out the common kernel and restrict the codomain to $\mathcal M V$. Neither operation changes the minimum for $z>0$

$$
P_{\mathcal M}(z)=\min_{X\le V} \big[\dim\mathcal M X+z(\dim V-\dim X)\big].
$$

Indeed adding the common kernel to $X$ can only improve the objective. These reductions commute with products since tensoring injective maps into direct sums of outputs over bases of the spaces preserves injectivity. The value at one is noncommutative rank in the shrunk-subspace formulation. For background see [Christandl, Lysikov and Zuiddam, Section 1.4](https://arxiv.org/abs/2012.14412), and for related block decompositions in operator scaling see [Hirai and Sakabe](https://arxiv.org/abs/2404.09746).

Construct a flag $0=V_0\subsetneq\cdots\subsetneq V_\ell=V$, $U_i=\mathcal M V_i$. On the current quotient take the largest nonzero subspace minimizing the ratio of output span dimension to input dimension. Lift it as the next term. This largest minimizer exists because output dimension is submodular and subtracting the minimum ratio times input dimension leaves a nonnegative submodular function vanishing on the sum of any two minimizers. Put

$$
a_i=\dim U_i-\dim U_{i-1},\quad b_i=\dim V_i-\dim V_{i-1},\quad c_i=a_i/b_i .
$$

All ratios are positive and strictly increase. Otherwise a minimizing subspace on the next quotient lifts to a larger subspace of no greater ratio on the previous one by averaging. The induced space on each graded block satisfies $\dim\mathcal M_i X\ge c_i\dim X$.

**Product theorem.** For any finite list of spaces $\mathcal M_j$ with block pairs $(a_{ji},b_{ji})$ one has

$$
P_{\bigotimes_j\mathcal M_j}(z)=
\sum_{(i_j)} \min\left(\prod_j a_{ji_j},\ z\prod_j b_{ji_j}\right).
\tag{1}
$$

The product space is the linear span of the pure products. The one-factor formula recovers the pairs from the breakpoints and drops in slope. Equal product ratios merge by adding dimensions.

**Proof.** Expansion by a factor $c$ persists on tensoring with the identity on an auxiliary space. Filter the latter by a complete flag. For each successive piece of an input subspace $Y$, take its image in the corresponding graded copy of the original domain. The corresponding piece of the output span contains the original space applied to this piece, by lifting vectors from $Y$ and applying the maps. Sum dimensions. Applying this successively on different factors proves that expansion constants multiply.

Filter the tensor product by block tuples in order of increasing product ratio, breaking ties arbitrarily. Choose complements along each flag to represent the filtration. Each tuple maps into itself and coordinatewise predecessors, preserving prefixes. On a graded piece the induced space is the product of the corresponding graded spaces. Denote the dimensions of the output and input pieces by $A,B$. For an arbitrary input subspace whose piece has dimension $d$, the output piece has dimension at least $Ad/B$ by the lifting argument. Its contribution to the objective is at least

$$
Ad/B+z(B-d)\ge\min(A,zB).
$$

Taking the prefix of ratio at most $z$ gives the reverse inequality. $\square$

Ordering the blocks of a direct sum similarly gives the union of the lists. Thus for $0\le p\le1$ the functions $\sum_i a_i^p b_i^{1-p}$ add and multiply exactly.

## 2. Rank and subrank

Consider

$$
T=\sum_{i=1}^N e_i\otimes u_i\otimes v_i,\qquad
\mathcal M=\operatorname{span}\{u_i v_i^T\},
$$

where $e_i$ form a basis and the other factors are arbitrary nonzero vectors. Write $r_U,r_V$ for ranks of sublists of $u_i,v_i$. Then

$$
P_{\mathcal M}(z)=\min_{S\subseteq[N]}[r_U(S)+z r_V(S^c)].
\tag{2}
$$

In fact take $S$ to be the indices of right functionals nonvanishing somewhere on $X$, and conversely take $X$ to be the common annihilator of the complement. Thus the curve requires only the two labelled matroids.

At $z=1$ the [matroid intersection theorem of Edmonds](https://csclub.uwaterloo.ca/~krmatthe/CO/450/2.pdf#page=6) identifies (2) with the largest size of a sublist independent on both sides. Summing the corresponding matrices gives that rank, and the sublist yields a diagonal tensor by projection on the first mode and basis changes on the others. Conversely the cut in (2) covers the tensor by $r_U(S)$ left slices and $r_V(S^c)$ right slices and bounds every matrix rank. Subrank is at most slice rank by the [diagonal theorem](https://arxiv.org/abs/1701.04475), and slice rank equals partition rank in order three. This one-copy use of common independence also appears in [Arithmetic tensor geometry and algebraic topology](https://hexagonmath.org/pdf/2612.06018v1).

Every grouped power has the same presentation with the product list. Hence at **every** $k\ge1$ all four quantities, maximum matrix rank, subrank, slice rank and partition rank, equal

$$
Q(T^{\otimes k})=\sum_{i_1,\ldots,i_k}\min\left(\prod_j a_{i_j},\prod_j b_{i_j}\right).
\tag{3}
$$

These sequences agree with those of the direct sum of two-leaf stars of dimensions $(a_i,b_i)$, since the full rectangular matrix space of that size has just one block. No linear equivalence to the sum of stars is asserted. This extends the finite-power calculations in *Sharp loss of subrank information in all bipartition ranks* to arbitrary rank-one generators.

For every matrix space the exponential rate of $P_{\mathcal M^{\otimes k}}(1)$ is

$$
A=\min_{0\le p\le1}\sum_i a_i^p b_i^{1-p}.
\tag{4}
$$

For the upper bound use $\min(x,y)\le x^p y^{1-p}$. At a minimizer take probabilities proportional to $a_i^p b_i^{1-p}$. In the interior their mean log ratio is zero, at the left endpoint it is nonnegative and at the right endpoint nonpositive. Rounding counts to the closest type with denominator $k$ changes total log ratios by $O(1)$. This type alone contributes $A^k$ up to polynomial factors by the multinomial estimate. Formula (4) thus gives asymptotic subrank in the rank-one case. The two-leaf estimate of Theorem 1 in [How many powers does asymptotic subrank cost on sums of tree tensors?](delay.md) transfers verbatim by (3), giving $Q(T^{\otimes k})\ge A^{k-1}/(8k^2)$ for every $k\ge1$. The same bound applies to $P_{\mathcal M^{\otimes k}}(1)$ for arbitrary spaces by (1).

For arbitrary spaces (4) is also the rate of maximum matrix rank. For any space $\mathcal B$ over an infinite field choose a member $B$ of maximum rank $r$. Then $\mathcal B\ker B\subseteq\operatorname{im}B$ since the minors of order $r+1$ of $B+xD$ vanish identically for every $D\in\mathcal B$. Take the linear coefficients in bases making $B$ a padded identity. Thus $r\le P_{\mathcal B}(1)\le2r$. Over finite fields work in an extension of size greater than both matrix dimensions plus one so the same minor argument applies. The minimum defining $P(1)$ does not change. Its largest minimizer is unique by submodularity and Frobenius invariant, so its reduced echelon basis descends. Expanding an extension matrix in a base-field basis of the extension shows that its rank is at most the extension degree times the base maximum rank. The degree needed on the $k$th power is $O(k)$, proving the rate.

The asymptotic problem has earlier solutions and related formulas. See [Li, Qiao, Wang and Duan](https://arxiv.org/abs/1612.06491) for special matrix spaces, [Christandl, Lysikov and Zuiddam](https://arxiv.org/abs/2012.14412) for complex weighted asymptotic slice ranks, and [Tensor semistability and asymptotic slice rank over arbitrary fields](https://hexagonmath.org/pdf/2612.01299v1) for later results. The focus of (1) is a finite-product rule from a single curve per factor.

## 3. The ambient extremal problem

Fix $F=\mathbb F_q$, $q>2$, $K=\mathbb F_{q^h}$, $h\ge1$, and put $t=1+q+\cdots+q^h$. For a nonzero rank-one generated matrix space $C\subseteq F^{m\times n}$ let $G$ consist of the linear automorphisms preserving the actual row and column spaces of each individual word on extending scalars to $K$. Let $E$ be the subgroup induced by ambient linear rank isometries over $F$. See [Gorla and Salizzoni, Question 2.10](https://arxiv.org/pdf/2304.13341#page=6) for the underlying extension question. We use the earlier written proof *The maximum number of inequivalent support-preserving isometries* (here called the dimension theorem), which optimizes by code dimension alone.

**Ambient theorem.** For $m\le n$ put $r=m-t-h+1$. Then

$$
\max_C[G:E]=(q-1)^{\max(0,r)}.
\tag{5}
$$

When $r>0$ the code dimensions attaining this maximum are exactly the integers

$$
2t+r-1\ \le\ N\ \le\ 2t+r-1+(h+1)(n-m).
\tag{6}
$$

With an additional upper bound $N_0\ge1$ on code dimension the maximum exponent in (5) becomes $\max(0,\min(r,N_0-2t+1))$. For $m=n$ and $r>0$ there is a unique maximizing code up to left and right basis changes.

### Counting independent lists

Take a rank-one basis $u_i v_i^T$ of $C$. Recall the circuit argument of the dimension theorem. A left circuit is a minimally dependent left list. It is visible if some $K$-functional is nonzero at every corresponding right vector. Define right visibility symmetrically. Group indices by identifying members of each visible circuit of either side, and closing transitively. Let $g$ be the number of classes. Then $G$ consists of arbitrary nonzero multipliers per class. Indeed the individual supports force scalings on the basis. For any right evaluation the active left vectors have their relations generated by circuit relations, each unique up to scalar on its circuit. Preserving the kernel of evaluation means precisely that these scalings agree on each active circuit. Apply also the transpose argument. In particular $[G:E]\le(q-1)^{g-1}$ by common scalars.

Call a list blocking if no single $K$-functional avoids zero on all entries. Every left circuit meeting multiple classes has blocking right factors within at least one of the classes it meets. Indeed its full right list blocks by invisibility. Every right circuit in this list has independent or minimally dependent opposite vectors and so is visible. For a minimally dependent list prescribe values making the terms of its relation nonzero and summing to zero, using opposite pairs and if needed a triple $1,c,-1-c$ with $c\ne0,-1$. Thus the right spans in the circuit split by class, and nonvanishing functionals could otherwise be combined.

For each class $J$ let $p_J$ be the largest size of a left independent sublist with nonblocking right factors. Define $d_J$ by exchanging sides. Taking one maximizing sublist in every class simultaneously gives

$$
\sum_J p_J\le m,\qquad \sum_J d_J\le n.
\tag{7}
$$

Indeed any dependence produces a circuit crossing classes in violation of the preceding paragraph. The functionals used to achieve these maxima may differ between classes.

Assume $G\ne E$. Mixed circuits exist on both sides, since otherwise on one side the class spans split directly and all multipliers extend. Some class $A$ has blocking right factors on every left basis. Otherwise (7)'s independent union would include a full basis of every class. Likewise some $B$ has blocking left factors on every right basis.

We use two elementary estimates and one finite-geometric result. A blocking list has rank at least $h+1$, since a basis of size at most $h$ can be mapped to $F$-independent elements of $K$. For any $b$ vectors there is a functional missing strictly fewer than $b/q^h$ of them, by averaging uniformly over nonzero $K$-functionals. Here missing means evaluating to zero. Finally, writing $w=t-q^h$, a blocking list has size at least $t$ and at size at most $t+w$ contains every point of a projective $h$-flat. This is the small blocking set lemma used in the dimension theorem. In brief, the list meets all codimension-$h$ base subspaces by expanding evaluations in a basis of $K$. Apply [Bose–Burton and Beutelspacher–Heim, Theorems 1 and 2](https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1). Without a flat the bound is at least $t+2q^{h-1}>t+w$. Indeed a planar blocking set of size $q+2$ containing no line could have at most two points on any line, by counting through a missing point on that line. It would have no tangents, hence meet only $\binom{q+2}2<q^2+q+1$ lines. The smaller sizes follow from Bose–Burton.

If $A\ne B$, we have $p_A\ge t-1$ by taking $t-1$ members of a left basis, and $p_B\ge h+1$ by extracting left independent vectors from a right basis. Thus $m\ge t+h+g-2$.

If $A=B$, the left rank of $A$ is at least $t+h+1$. Otherwise every left basis of the class has a fixed full projective $h$-flat among its right factors. Indeed $h\le w$ and a single basis exchange cannot change the flat since two distinct flats share at most $w$ points and $t+w+1<2t-w$. Bases are connected by exchanges. Take a minimal blocking left sublist $T$ of a right basis of $A$. No left vector of $T$ is indispensable to its span, since a functional avoiding the others could then be extended to avoid it too. For each point of the fixed flat choose a nonzero functional on the left span of $A$ vanishing on every left vector whose partner is not that point. Such a functional exists because those vectors contain no left basis. These $t$ functionals are independent by disjoint nonempty evaluation supports. Each vanishes on the left span of $T$, since it can be nonzero at at most one of its entries by right independence, and that entry is dispensable. This forces left rank at least $t+h+1$ as claimed. Apply the averaging estimate to the right partners of $t+h+1\le2q^h$ independent left vectors. Thus $p_A\ge t+h$, giving $m\ge t+h+g-1$ in this case. This proves the upper bound (5).

### How much room is left at equality?

Suppose the positive exponent $r$ is attained. Then $g=r+1$, $A\ne B$, $p_A=t-1$, $p_B=h+1$ and all other $p_J=1$. The left rank of $A$ is exactly $t$, since averaging on $t+1$ independent vectors would otherwise give $p_A\ge t$. Every left basis of $A$ has all right points of an $h$-flat once each. No additional index is possible. Expand its left vector in that basis. Every nonzero coefficient permits a basis exchange, forcing the new right point to be the deleted one since the remaining points still span the flat. This forces one coefficient only and a proportional matrix, impossible. Hence $|A|=t$ and $d_A=h+1$. Every other class besides $B$ and $A$ has left rank one, since two indices cannot block. Thus $|J|=d_J$ for those classes by independence of the rank-one matrices.

The left rank of $B$ is exactly $h+1$ since $h+2<t$ and $p_B=h+1$. Its left factors cover all $t$ projective points in that space. Let $b$ be its right rank, and for each left point $x$ let $b_x$ be the drop in right rank on deleting the indices at $x$. Every $b_x\ge1$, since every right basis represents all points. With $b_*=\min_x b_x$ we have $d_B=b-b_*$, because blocking in dimension $h+1$ means covering all points.

Project the right span onto the direct sum of the $t$ quotients by the respective deletion spans. This map is onto since each group of vectors at a point spans its own quotient and vanishes in all others. In the projected matrix space each point group has dimension $b_x$ because its left line is fixed. The kernel has dimension at most $(h+1)(b-\sum_x b_x)$. Therefore

$$
|B|\le(h+1)b-h\sum_x b_x
\le t+(h+1)(d_B-t+1),
$$

where the last step uses $h\sum_x(b_x-1)\ge (h+1)(b_*-1)$. Also $d_B\ge t-1$. Set $s=r-1$. By (7),

$$
(d_B-t+1)+\sum_{J\ne A,B}(d_J-1)\le n-(t+h+s)=n-m .
$$

This proves (6), including its lower bound.

### Attainment

Start with the dimension theorem's example. In spaces of dimension $m=t+s+h$ with bases $e_i,f_i$ take

$$
P=\left\langle\sum_{i=1}^{t+s}e_i,e_{t+s+1},\ldots,e_{t+s+h}\right\rangle
$$

and similarly $Q$ on the right. Choose representatives $p_i,z_i$ of all projective points of $P,Q$ respectively. Use

$$
A_i=e_i z_i^T,\quad B_i=p_i f_i^T\quad(1\le i\le t),\qquad D_j=e_{t+j}f_{t+j}^T\quad(1\le j\le s).
$$

The generators are independent. A combination of $A,D$ in the span of $B$ has identical first $t+s$ rows, hence zero since the first $t$ rows lie on distinct lines. Now append any desired number of generators up to $(h+1)(n-m)$ from a product basis of $P\otimes\langle f_{m+1},\ldots,f_n\rangle$, assigning these to family $B$.

Scale each family $A,B$ by its own multiplier and each $D_j$ separately. At right evaluation over $K$, some $z_i$ evaluates to zero by dimension, so the $A,D$ output lies in a proper coordinate subspace of the first $t+s$ coordinates disjoint from $P$. If the evaluation vanishes, each individual $A,D$ contribution vanishes and the full $B$ contribution vanishes. At left evaluation one $p_i$ vanishes, and the appended contributions are confined to new right coordinates. The same argument proves preservation of both kernels.

An ambient extension forces the multipliers to be common. By the ambient classification in Gorla and Salizzoni, a transpose extension would send the $t$ lines of $Q$ to $t$ independent lines. An ordinary extension preserves all coordinate lines among the first $t+s$ on each side and also all lines of $P,Q$. The sum lines force the coordinate eigenvalues to agree, and each flat space has scalar action. This forces common scaling on the old generators. Thus the index is at least $(q-1)^{s+1}$ as needed. In square format (6) now forces the minimum dimension, where the dimension theorem gives uniqueness. Adding a code dimension cap uses the same construction at the smaller exponent, padding zeros, and the upper bound from the dimension theorem.

## 4. Exact extraction from the square maximizer

Associate to the square maximizing space the tensor from Section 2 using the displayed basis of generators. A change of matrix-space basis merely changes coordinates on the label. Its block pairs from Section 1, before sorting, are

$$
(t-1,h+1),\quad (h+1,t-1),\quad (s,s),
$$

omitting the last when $s=0$.

**Proof.** Filter the output in the order $B,D,A$ by taking $P$, then adding all $D$ left vectors, then the full space. Filter the right factors in reverse order by taking $Q$, then adding the $D$ right vectors, then the full space. The annihilators in reverse give the domain flag. Each generator maps the domain filtration into the output filtration. On the $B$ block the left list consists of all projective points of an $h$-flat and the right list is a circuit of size $t$, since the first $t$ coordinates modulo the sum line after removing the $D$ coordinates have only the sum relation. For $A$ the two roles reverse. For $D$ both lists are bases.

In each block of dimensions $(a,b)$ the two lists separately admit transitive permutations preserving their respective ranks, by projective symmetry or by the circuit or basis description. For a list of rank $a$ and length $l$ this gives $r(S)\ge a|S|/l$ by averaging the intersection of $S$ with a translate of a basis. Thus (2) at $z=a/b$ gives $P_{\rm block}(a/b)=a$, exactly the expansion inequality of Section 1. The ratios increase in order $B,D,A$. The filtration proof of (1) applies. $\square$

Consequently for all $k\ge1$, with $x=t-1$, $y=h+1$,

$$
Q(T^{\otimes k})=\sum_{i+j+l=k}\binom{k}{i,j,l}s^l
\min(x^iy^j,y^ix^j),\qquad
\widetilde Q(T)=s+2\sqrt{xy}.
$$

Use $0^0=1$. In particular $Q(T)=s+2y$. The asymptotic formula follows from (4) by symmetry. The finite value is $\Theta_{q,h,s}(\widetilde Q(T)^k/\sqrt{k})$. Indeed divide by the exponential factor to obtain the expectation of $(y/x)^{|Z|/2}$ where $Z$ is the sum of $k$ independent steps with probabilities proportional to $\sqrt{xy},s,\sqrt{xy}$ on $-1,0,1$. Conditional on $j$ moving steps, central binomial estimates bound the expectation above and below by constant multiples of $(1+j)^{-1/2}$, using the largest point mass for the upper bound times a convergent geometric series and a central mass for the lower. The number of moves has mean linear in $k$ and variance $O(k)$, so Chebyshev gives the assertion.

At the minimal square size $s=0$, all one-site flattening ranks are at least $t$, but the asymptotic rate is just $2\sqrt{(t-1)(h+1)}$. With $h$ fixed and $q$ growing this yields square-root growth on the same family where support-preserving maps first fail to extend.
