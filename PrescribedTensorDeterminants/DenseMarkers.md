# Dense array bounds for trilinear determinant markers

We use the fixed marker model of [The exact dimension of a trilinear determinant marker](../TrilinearDeterminantMarkers/README.md), including its proof of torus lifting, the counting of character orbits and the two-coordinate argument in the section removing the dimension cutoff. We refer to those arguments throughout. The designated action is on one named space or an invariant subquotient. All action groups concern ordinary linear changes in the named spaces.

The first section gives the asymptotic costs and the constructions. The second proves the exact minimum for the largest single array for every $n\ge4$. The third strengthens the first section to exact total costs for all sufficiently large $n$. All fields have $q>2$.

## The total number of dense coefficients

Suppose each prescribed tensor costs the product of its factor dimensions, counting every occurrence of a factor, including repeated or dualized ones. This counts the entries in the explicit dense arrays, including zeros. Write $b_q(n)$ for the minimum sum of these costs among markers inducing exactly $\mathrm{SL}_n(\mathbb F_q)$ on one designated space or subquotient. Put $C_j=\binom nj$, $h=\lfloor n/2\rfloor$ and $B=C_h$.

**Theorem.** As $n\to\infty$,
$$
 b_3(n)=(1+o(1))\,nB^2,\qquad
 b_q(n)=(1+o(1))\,\frac n2\binom{2n}{n-1}\quad(q>3).
$$
The second estimate is uniform in the field. Thus the ternary case costs order $4^n$, and larger fields cost order $\sqrt n\,4^n$. These are bounds for the marker problem. They do not charge a conversion to a single ordinary cube.

### Constructions

For $q>3$ take the successive exterior maps through degree $h$. When $n=2h$ close the construction with the volume pairing on two degree-$h$ factors. When $n=2h+1$ use the volume on degrees $1,h,h$. This costs
$$
 n\sum_{j=1}^{h-1} C_j C_{j+1}+O(nB^2)
 = (1+o(1))\,\frac n2\binom{2n}{n-1}
$$
by symmetry, Vandermonde's identity and Stirling's formula.

For $q=3$ retain the volume, but dispense with the chain. In odd dimension use just the volume on degrees $1,h,h$. A map $g$ on $V$ and a map $P$ on the single repeated space $\bigwedge^h V$ preserving that tensor must satisfy
$$
 P=\lambda\bigwedge^h g .
$$
Indeed fixing $v$ in the first slot gives a bilinear form with radical $\ker(v\wedge -)$ by perfect exterior duality. Thus $(\bigwedge^h g)^{-1}P$ preserves all these kernels. Intersecting the kernels for any $h$ independent vectors gives their wedge line, as seen by extending to a basis. A linear map preserving every decomposable line is scalar. It is diagonal in the coordinate wedge basis, and two wedges differing in one index have decomposable sum, forcing equal diagonal entries. The graph of such exchanges is connected. Volume preservation now forces $\lambda^2\det g=1$, hence $\det g=1$ over this field.

In even dimension retain the pairing and just the last multiplication $V\times\bigwedge^{h-1}V\to\bigwedge^h V$. The same kernels argument forces the map on degree $h-1$ to be $\lambda\bigwedge^{h-1}g$. Surjectivity then forces $\lambda\bigwedge^h g$ on degree $h$, and again $\lambda^2\det g=1$. In either parity every special linear map extends. The costs are $nB^2$ and $nC_{h-1}B+B^2$, respectively.

### Removing unused dimensions

For the lower bounds let $W$ denote the given dense cost. We may assume $W=O(n^{3/2} B^2)$ by the upper bounds. To use the torus argument even for large named spaces, replace each space $E$ of dimension $d>0$ by two spaces
$$
 S\subset E,\qquad F\subset E^*,
$$
spanned respectively by all mode supports in its primal and dual occurrences. A mode support is the image obtained by contracting every other factor against arbitrary linear forms. Retain the tensors on these smaller spaces and add the evaluation pairing on $S\times F$. Each occurrence in a tensor of cost $w$ contributes dimension at most $w/d$. Thus each new dimension is at most $\min(d,3W/d)\le\sqrt{3W}$. Zero factors and zero tensors can be omitted.

The original group maps onto the group of this smaller system. Indeed compatible maps on $S,F$ prescribe a map on $S$ and one on $E/F^\perp$ agreeing under the natural projection. They extend to an invertible map of $E$ by choosing bases adapted to $S$ and $F^\perp$. Every such extension preserves the original tensors. For the invariant flag
$$
 0\subset S\subset S+F^\perp\subset E
$$
the middle quotient admits the full general linear action, by arbitrary changes on a complement of $S\cap F^\perp$ in $F^\perp$. The last quotient is a quotient of $F^*$. The designated representation is simple because the special linear action is irreducible, so by the composition series theorem it is isomorphic to a subquotient of one of the three layers. The middle layer is impossible since its full general linear action has determinants other than one. Thus the smaller system retains the designated representation on a subquotient, allowing a dual space as well.

All its dimensions satisfy the lifting argument above, since $2\sqrt{3W}<q^{n-1}-1$ for large $n$. We use the lifted torus $\widetilde T$ and groups $J,K$ on this smaller system. We charge only the original tensors. The diagonal actions below always preserve the extra pairings because the representatives chosen for opposite weights are negatives of each other.

### Weights and costs

Write $m=q-1$. For a weight $u$ modulo constants define $s(u)$ as $n$ minus the largest multiplicity of a coordinate value. This is the smallest support of a representative. For $s(u)<n/2$ its representative of that support is unique, and its orbit has size at least $C_{s(u)}$. Refer to the sum of dimensions in one orbit of weight spaces as its cost. For any one tensor, distinct ordered tuples of such orbits draw disjoint charges equal to the products of their costs. Their sum is at most the original dense cost of that tensor, even when a factor is used repeatedly.

We use two further consequences of the weight argument. If no value has a strict majority, the cost is at least $B/2$. With at least three values and no strict majority, the cost is $\Omega(n B)$. Indeed, writing $M$ for the largest multiplicity and $s=n-h$, the orbit estimate above gives
$$
 \frac M n B\binom sM.
$$
For $2\le M<s$ this is $\Omega(n B)$ since $M\binom sM=s\binom{s-1}{M-1}$. For $M=1$ use $(n-1)!$. For $M=s=h$ and at least three values, only the identity shift preserves the multiset and the orbit has at least $hB$ elements. With a strict majority and at least three values the cost is at least $s(u) C_{s(u)}$, by arranging the nonzero values within the support.

We also use the following elementary minimization. For indices in $[0,k]$ with $k\le h$, the smallest product of binomial coefficients at a given sum is obtained by filling as many indices to $k$ as possible, leaving at most one intermediate index. This follows by transferring units from the smaller positive index to the larger one, using the decreasing successive ratios $C_{i+1}/C_i$.

### Lower bound over the ternary field

Here weights correspond to subsets up to complementation. Use a smallest subset for each weight, resolving ties consistently throughout. Each orbit costs at least $C_{s(u)}$, including for $s(u)=n/2$. In that case the orbit has $B/2$ members but multiplicity one is impossible by the two-coordinate subgroup argument above. Indeed in characteristic three the only possible shifts by multiples of $e_i-e_j$ on opposite sides are zero and the swap, regardless of the other weights present.

Act diagonally by these representatives. More precisely, for $z\in(k^\times)^n$ let a representative $v$ give the scalar $\prod_i z_i^{v_i}$ on its weight space. The induced action on the designated subquotient is the full diagonal action, so some nonzero tensor component must have representative sum the all-ones vector. As always, fixedness under $\widetilde T$ forces the sum to be constant. With only two nonzero weights they would agree and cancel. Thus there are three positive support sizes at most $h$, with sum at least $n$. Minimizing the product of their costs as above, now keeping indices at least one, gives $n B^2$ for odd $n$ and $n B C_{h-1}$ for even $n$. This proves the first asymptotic formula.

### Lower bound over larger fields

Fix a constant $R>0$. For each integer $a$ in the range
$$
 n/2-R\sqrt n\le a\le n/2-2
$$
we will charge a different ordered tuple of orbits of cost at least $nC_a C_{a+1}$. Call weights with $s(u)\le a$ low and all others high. Each high orbit costs $\Omega_R(B)$, by the preceding estimates and the central binomial ratios. A high orbit with at least three distinct values costs $\Omega_R(nB)$.

Use the following exponent vectors for a diagonal action, as above.

* On low weights use twice the unique smallest representative.
* For a high weight with precisely two values $b,c$ in any representative $v$, use $2v-(b+c)\mathbf 1$.
* For all other high weights use zero.

These choices are independent of translation and compatible with negation. On the designated subquotient they act by squared diagonal entries. Since $q>3$, some square is different from one. Thus some nonzero component of an original tensor has exponent vectors with nonzero sum in $(\mathbb Z/m)^n$. Its original weights sum to zero modulo constants. It must have three nonzero weights because opposite weights have opposite exponent vectors.

**Three low weights.** Their smallest representatives must cover every coordinate since their sum is constant and its double is nonzero. The cost is at least $C_a^2 C_{n-2a}=\Omega_R(n^2 B^2)$, exceeding the budget.

**At least two high weights.** Three high weights cost $\Omega_R(B^3)$, so the third weight is low. A nonzero low weight costs at least $n$. Hence both high weights have exactly two values and the low weight has support one, since otherwise the charge would be $\Omega_R(n^2 B^2)$. Let $v,w$ represent the high weights and $u$ be the smallest representative of the low one. We have $v+w+u=d\mathbf 1$ for some $d$. Off the support of $u$ both values of each high weight occur, and the two values of $w$ are those of $v$ subtracted from $d$. The sum of all four values is $2d$. Thus the three chosen exponent vectors sum to zero, a contradiction.

**One high weight.** Let the low support sizes be $j\ge l\ge1$. The smallest support of the high weight is at most $j+l$ by negating the two low representatives and adding. Thus $j+l\ge a+1$. If $l\ge2$, the two low costs multiply to at least $C_{a-1}C_2$, by minimization with lower bound two. This again gives total charge $\Omega_R(n^2 B^2)$. Necessarily $l=1,j=a$ and the high support is $a+1$. This proves the asserted charge.

The three support sizes determine $a$, so charges for different cutoffs do not overlap. Summing gives
$$
 W\ \ge\ n\sum_{n/2-R\sqrt n\le a\le n/2-2} C_a C_{a+1}.
$$
The full sum over $0\le a<n$ without the prefactor is $\binom{2n}{n-1}$ and the summands are symmetric about $(n-1)/2$. The omitted central terms number $O(1)$ and contribute $O(B^2)$. The tails outside distance $R\sqrt n$ contribute an $O(R^{-2})$ fraction for fixed $R\ge1$ as $n\to\infty$, by Chebyshev's inequality for the count from one half in a uniform sample of $n-1$ among $2n$ objects. This count has variance $O(n)$ by negative pairwise covariance of the inclusion indicators. Taking $n\to\infty$ and then $R\to\infty$ proves the second formula. $\square$

## Exact cost of the largest dense array

The maximum cost of a single prescribed tensor has the same optimum for every field with $q>2$. Here the number of named spaces and the number of tensors are unrestricted.

**Theorem.** For $n\ge4$, the minimum possible maximum number of dense entries in a marker for $\mathrm{SL}_n(k)$ is exactly
$$
 M(n)=
 \begin{cases}
 n B^2 & n=2h+1,\\
 n B C_{h-1} & n=2h.
 \end{cases}
$$
The successive exterior multiplications through degree $h$ and the final volume pairing or trilinear volume achieve this bound. In even dimension the last multiplication is the largest array, and in odd dimension the trilinear volume is largest.

**Proof.** Suppose every tensor has cost below $M(n)$. Apply the same compression to primal and dual mode supports used in the total dense bound. The added pairings may be large but play no role in the charge. Call a compressed space small if its dimension is at most $\sqrt{M(n)}$.

The group acts faithfully on the family of small spaces. Indeed each occurrence of a larger space in an original tensor has only small spaces in the other positions, since the product of the compressed dimensions is below $M(n)$. Any automorphism acting trivially on all small spaces fixes each contraction into a larger space pointwise. These contractions span it. This is true also after compression, since all linear functionals on a support extend to the original space.

In the torus lifting argument it is therefore enough to use the small spaces to show that every prime-to-characteristic Sylow factor of $K$ is central in $J$. The required estimate follows from
$$
 2\sqrt{M(n)}\le 2\sqrt n\, B<3^{n-1}-1 .
$$
For the strict inequality, the left side $2\sqrt n\,B$ equals $24$ at $n=4$ and grows by a factor at most $2\sqrt{5/4}<3$ per step. The rest of the lifting argument applies unchanged.

Each factor containing a weight $u$ now has dimension at least
$$
 C_{\min(s(u),h)}.
$$
For a strict majority this is the orbit bound. With no strict majority, a factor of dimension below $B$ is impossible by the two-coordinate subgroup proof above. In that proof the assumption on the dimension of the simple module is used only to put it below $B$, which excludes every no-majority orbit except the antipodal half orbit with multiplicity one. The root groups exclude that case as well.

For each weight choose any smallest representative, making opposite choices for opposite weights. This is possible also for a weight equal to its own negative. After one coordinate is made zero all entries have order dividing two, and a most frequent value can be moved to zero without changing this property. Choose the zero vector for the zero weight. These representatives give a diagonal action as before, preserving the extra pairings and inducing the full diagonal action on the designated subquotient. Thus some nonzero component in an original tensor has a nonzero constant sum of representatives. All three weights must be nonzero because the weight sum is zero modulo constants and opposite representatives cancel.

Write $s_1,s_2,s_3$ for their minimum support sizes. Their sum is at least $n$ since the supports cover all positions. Further, $s_i\le s_j+s_k$ for any ordering of the indices, since negating the sum of the other two representatives gives a representative of the first weight. It follows that
$$
 \sum_{i=1}^3 \min(s_i,h)\ge n .
$$
Indeed if only one size exceeds $h$, the other two sum to at least $h+1$. If at least two exceed $h$, the remaining index contributes at least one. Minimizing the product of the three binomial coefficients with indices between one and $h$ gives exactly $M(n)$ as a lower bound. This contradicts the assumed maximum. $\square$

## Exact total dense cost in sufficiently large dimension

The asymptotic formulas above can be sharpened. For all sufficiently large $n$, uniformly over $q>2$, the displayed constructions minimize the total cost exactly. In particular
$$
 b_3(n)=
 \begin{cases}
 n B^2 & n=2h+1,\\
 n B C_{h-1}+B^2 & n=2h,
 \end{cases}
$$
and for $q>3$,
$$
 b_q(n)=n\sum_{a=1}^{h-1} C_a C_{a+1}
 + \begin{cases}
 nB^2 & n=2h+1,\\
 B^2 & n=2h .
 \end{cases}
$$

**Proof.** Suppose the dense cost is strictly below the proposed optimum, hence $O(n^{3/2} B^2)$. Work in the compressed system above. In each original tensor consider all ordered tuples of weight orbits supporting a nonzero component. We count these tuples separately for each tensor, so that the products of the orbit costs give disjoint charges. Added pairings are excluded. Omitted slots of shorter tensors can be treated as factors of dimension one with weight zero.

### The largest supports

Sort the three support sizes in a tuple as $i\le j\le k$. We have $k\le i+j$ by the weight relation. A tuple with $k\ge h-1$ has a strong restriction. First, for any weight of support size $l$ its orbit costs at least $\frac12 C_{\min(l,h)}$. The two smaller factors together cost $\Omega(nB)$ when $i>0$ and $k\ge h-1$, by minimizing with their indices clipped at $h$, positive and summing to at least $h-1$. Thus in this case the largest support has only two values, since otherwise it alone costs $\Omega(nB)$. In particular $k\le h$. The same exclusion applies to each support at least $h-1$ in this tuple. Also $i\ge2$ is impossible since it gives cost at least a constant times $C_2 C_{h-3} C_{h-1}$.

If $i=0$ then the remaining weights are opposite. For $k\ge h-1$ neither can have three or more values since this would cost $\Omega(n^2 B^2)$ for the pair. Thus every weight occurring in the compressed spaces has support at most $h$, because these spaces are spanned by contractions of the original tensors.

At a balanced two-value orbit with $n=2h$ every compressed space containing it has orbit cost at least $B$. For the exceptional orbit of size $B/2$, the two-coordinate argument applies on a simple composition factor. All shifts other than the two allowed ones introduce a third value with no strict majority, which has just been excluded. Hence the multiplicity is at least two. Consequently every orbit of support $k$ costs at least $C_k$, with a multiplicative gain of at least $k$ for an orbit having more than two values.

### Charging the entire chain when $q>3$

Consider the same doubled and centered exponents for every cutoff $1\le a<h$. At each cutoff choose one ordered tuple with nonzero exponent sum on a nonzero component. Write $w_a=n C_a C_{a+1}$. We will show each tuple covers the sum of the $w_a$ assigned to it.

We must have $i>0$. Also $a<k$, since otherwise a failure would require $i+j+k\ge n$. With $i\ge2$ this costs at least $C_2 C_{h-2} B$ by binomial minimization, exceeding the budget. With $i=1$ it requires $k=h$.

If $i\ge2$, the tuple can pay for *every* cutoff below $k$. For $k=2,3$ this follows directly from $C_i C_j\ge C_2^2$. For $k\ge4$,
$$
 \frac{C_i C_j C_k}{w_{k-1}}\ge
 \frac{C_2 C_{k-2}}{n C_{k-1}}
 =\frac{(n-1)(k-1)}{2(n-k+2)} .
$$
For $k\le n/4$ the right side is at least $3/2$, whereas the sum of the charges divided by $w_{k-1}$ is at most $9/8$ by the successive ratios. For $k>n/4$ the right side is $\Omega(n)$ whereas the same sum of ratios is $O(\sqrt n)$. Indeed $w_a/w_{a+1}=C_a/C_{a+2}$ increases with $a$ up to $h-2$, so the sum of ratios is largest at $k=h$, where Vandermonde's identity and Stirling's formula give the bound.

Now suppose $i=1$, so $j=k$ or $j=k-1$. If both larger weights have two values, the earlier alignment argument excludes every cutoff $a<j$, since both values of each weight still occur outside the lone low coordinate. Thus only $a=j=k-1$ can be charged, and the product of costs is at least $w_{k-1}$. If either larger weight has at least three values the product is at least $j n C_j C_k$, enough for all $k-1$ possible cutoffs.

This proves the chain charge. In particular a tuple of sizes $(1,h,h)$ pays nothing toward it, while one of sizes $(1,h-1,h)$ can pay only $w_{h-1}$. For $q=3$ we omit the entire chain charge.

### Paying for the final volume

Use smallest representatives as exponents, chosen compatibly with negation. Some component has nonzero exponent sum. It needs $i>0$ and $i+j+k\ge n$. As above $i\ge2$ exceeds the budget. For odd $n$ the only possibility is $(1,h,h)$, giving the full additional charge $n B^2$ and finishing the proof.

Let $n=2h$. Either $(1,h,h)$ or $(0,h,h)$ anywhere would pay at least $B^2$ in addition to the chain charge. For $q=3$ the same conclusion follows separately. A tuple $(1,h,h)$ costs $nB^2$, exceeding the proposed optimum since $n/(h+1)>1$. A tuple $(0,h,h)$ would cost $B^2$ in addition to the positive-support tuple needed for the nonzero exponent sum, itself costing at least $n C_{h-1} B$. Thus every tuple involving support $h$ has sizes $(1,h-1,h)$, and at least one such tuple occurs. Each costs at least $w_{h-1}=n C_{h-1}B$. For $q>3$ one such charge was allowed in the chain, and for $q=3$ one is allowed in the proposed optimum. Since $w_{h-1}>2B^2$ for large $n$, only one such tuple exists and all three orbit costs must be minimal. Indeed an increase in any one of them costs at least another $w_{h-1}/2$, since the orbit sizes are $n,C_{h-1},B$ except for the possible size $B/2$ of the last one.

Fix the corresponding ordered tuple. The support-one weight spaces and support-$(h-1)$ weight spaces are lines, each with a fixed nonzero entry on its support after normalization. In a nonzero component of the tuple their supports must be disjoint, since their union has size at least $h$. Their entries must equal the same residue $c$ modulo $q-1$, since their sum is the negative of a weight with two values of multiplicity $h$ each. For every $h$-set $A$ the possible components on this side are therefore indexed by
$$
 \{t\},\quad A\setminus\{t\},\quad t\in A .
$$
The remaining factor has weight $-c\mathbf 1_A$ modulo constants.

For $2c\ne0$ each such $A$ gives its own line in the last factor. For $2c=0$, the subsets $A,A^c$ give the same two-dimensional weight space. We claim that the coefficient vectors obtained by contracting the other two lines for fixed $A$ span at most one line in this space.

To see this, take the subgroup of the normalizer of $\widetilde T$ in $J$ projecting to even permutation matrices supported on $A$. It surjects onto $\operatorname{Alt}(A)$ by complement conjugacy. The kernel of its action on the indicated two-space still surjects onto $\operatorname{Alt}(A)$. Otherwise by simplicity this would exhibit $\operatorname{Alt}(A)$ as a quotient of a subgroup of $\mathrm{GL}_2(\mathbb F_q)$. For an odd prime $\ell\in\{3,5\}$ different from the characteristic, every $\ell$-subgroup of $\mathrm{GL}_2(\mathbb F_q)$ is abelian of rank at most two, by the monomial basis argument. But $\operatorname{Alt}(A)$ contains three independent commuting $\ell$-cycles on disjoint supports for $h\ge15$, contradicting this bound by lifting through a Sylow subgroup. The claimed kernel can therefore permute the indices $t$ transitively while fixing the two-space pointwise. Fixedness of the tensor proves proportionality of the coefficient vectors.

By compression the coefficient vectors span the entire weight space, since no other tuple uses this orbit. Thus we obtain a decomposition into lines indexed by the $h$-sets even in the exceptional case, with the lines for $A$ and $A^c$ independent. Replace the exponent on the line for $A$ by $-c\mathbf 1_A$ itself. This changes the action only on the balanced orbit in that one compressed space. No added pairing couples that orbit to another occurrence. Such a coupling would require the opposite balanced orbit in the other compressed space, hence another original occurrence by the spanning property. In detail, $S$ and $F$ are separate spaces, and each weight in either is obtained by projecting contractions of original tensors. A balanced weight in both spaces would therefore require balanced slots in at least two positions, contrary to uniqueness of the ordered tuple with its single balanced position.

The new action preserves the unique tuple by construction. Every other original component has zero exponent sum because its supports cannot cover all coordinates, or its weights are opposite. Thus for every diagonal parameter the constructed maps belong to the group of the compressed system. They automatically preserve the invariant flag presenting the designated subquotient. They commute with the lifted torus and still act on every standard coordinate weight by its prescribed scalar, since those weights have support one. The same holds for the contragredient action if a dual space was used. By semisimplicity of the torus the induced maps on the designated subquotient include every diagonal matrix. This contradicts the determinant condition, proving the last required charge. $\square$
