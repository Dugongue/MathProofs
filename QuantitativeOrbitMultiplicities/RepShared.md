# Simultaneous heights give an eighth-power unpadded comparison

In [the quantitative unpadded theorem](RepUnpaddedQuant.md) one can take
$$
                             s=\lceil C m^8\rceil .
$$
Thus every orbit of an individual degree-$m$ form on at most $m^2$ variables is dominated in all coordinate-ring multiplicities by this Waring secant, and by the corresponding homogeneous matrix-powering orbit closure in the appropriate ambient space. We retain complex coefficients. The proof uses the constructions in the linked theorem and the [underlying unpadded proof](../PoweringAndDeterminantMultiplicities/RepUnpadded.md).

Again use $r=m^2$, assume $m$ large and take $S>C_0m^8$, since for smaller $S$ the low-direction derivative argument suffices. For bounded $m$ use spanning in $r$ variables and enlarge $C$. Section 1 of the quantitative theorem gives
$$
                         M_{Z_p}(\lambda)\le D_\beta S^{12r^2}
$$
when the multiplicity is positive, since $B\le m^{60}$ and $S>m^8$. Write $\lambda=\beta+\eta$ as there. For the numbers $c_h$ of columns of $\eta$ at heights $6\le h\le r$ we have
$$
                    \sum_{h=6}^r c_h\ge S/r .
$$

Use a common test space containing all of the spaces $\mathcal L$ in Section 3 of the underlying proof. Include all pure powers of single coordinate variables, all monomials on the first six variables, all mixed binary monomials in any two of the $r$ variables, and $x_j M_j$ for $j>6$ with distinct non-pure degree-$(m-1)$ monomials $M_j$ in the first six variables. This is contained in a Waring secant of order $O(m^7)$ as before, since whole binary forms cost at most $m+1$ powers each.

## 1. A cheaper residue construction

At any chosen $h\ge6$ consider any diagram $\rho$ of at most $r$ rows and size divisible by $m$. We can realize $\rho+(L^h)$ nontrivially on the common test space with $L$ divisible by $2m$ and
$$
                           L=O(m|\rho|+m^4).                 \tag{1}
$$
As in Section 3 of the quantitative proof, it suffices to prescribe $(m-1)|\rho|$ upper indices at leading order in the perturbation $f=a+\tau H$. We need cost $O(|\rho|+m^3)$ in powers of the invariant $I$.

Set the binary mixed components of $H$ as follows, using the cyclic order of the $h$ indices.

* Choose the components with exponents $(2,m-2)$ so the leading $D_*=\lim_{\tau\to0}\tau^{-m}D$ is the first coordinate projector. By the row-sum formula one may set just $H_{1^2 2^{m-2}}=1$ in this list.
* Among components with exponents $(4,m-4)$ in this order, set $H_{i^4 j^{m-4}}=1$ exactly when $j$ is the successor of $i$, zero otherwise.
* Set all components with exponents between $5$ and $m-5$ on the pair of indices $i,1$ for $i>1$ to one. Use zero elsewhere.

The formula $f-f_0=\tau H+O(\tau^2)$ holds as before, since no perturbation term has $m-1$ equal indices. The three lists are disjoint for large $m$. For (1) the test point may depend on $h$.

Let $A_i$ be the count of the requested index $i$. For each $i>1$ choose two integers in $[5,m-5]$ whose sum is $-A_i$ modulo $m$, possible since the interval of sums covers all residues for large $m$. For each such integer $t$ plan one copy of $\tau^{-1}(f-f_0)$ receiving $t$ ports from group $i$ and $m-t$ from group one. Plan also one copy per directed cycle edge receiving four ports from its source and $m-4$ from its target. Thus each group supplies $m$ ports to cycle edges. Its total count of ports, including the requested $A_i$ outputs, is now divisible by $m$, also for group one by the total count.

For each group use the connected upper tensor of Section 3 of the quantitative proof with this many ports and no lower ports. At leading order all indices in that group are equal. Apply $\tau^{-m}D$ to one outgoing cycle port of group one, forcing the value one there. Contract according to the plan. The cycle factors force successive groups to take exactly their own indices, and the remaining factors have nonzero value there. Thus the requested upper tensor is obtained at leading order. The connected tensors cost $O(|\rho|+h)$ occurrences of $P$ altogether, the factors $f-f_0$ cost $O(hm)$, and the single projector costs $O(m^2)$. This proves the required budget since $h\le m^2$. As before, pair with the lower tensor for the columns of $\rho$ using a nonzero entry at Fermat, specialize $\tau$ and clear denominators. This proves (1).

## 2. Sharing the menus

Use $K=10000m^4$, $R=\lfloor\sqrt m\rfloor$ and the same disjoint menus of complementary pairs as in Section 4 of the quantitative proof. Distribute the menus in batches of $m$ among heights $6\le h\le r$, writing $K_h$ for the number at height $h$. The construction at each used height costs a common rectangular width
$$
                         J_h=O(m^2K_h+m^4)                 \tag{2}
$$
divisible by $2m$. Indeed the upper index counts $K_h\delta_i$ are all divisible by $m$. Thus the connected tensors need $O(K_h+1)$ copies of $P$ and at most six short projectors of cost $O(m^2\log m)$ each, with no remainder transfers. The $2K_h$ copies of $f-f_0$ cost $O(mK_h)$. Multiply the denominator bound by $2m$ for (2).

Use one common perturbation of the full Fermat form, taking binary entries general so the short projector argument holds for the restrictions at **every** used height. Each individual condition is dense open in the full binary data, so this is possible. Include the same freely varying six-variable mixed entries in all restrictions. The leading monomial argument therefore applies to the combined product exactly as at one height, since no menu monomial is repeated. For
$$
                         l=\lfloor S/(C_0m^8)\rfloor
$$
repetitions this supplies $\binom{l+R-1}{l}^K>S^{12r^2}$ functions independent over the low coefficient field, using $lJ_h$ columns at each used height. The counting and specialization argument is that of Sections 4–5 of the quantitative theorem, using $\log S\le9\log m+\log(l+1)$. The specialization justifying (1) need not be shared since residue multipliers only need to be nonzero on the irreducible common test space.

## 3. Allocation and completion

First remove the residue $\gamma$ of the column counts of $\eta$ modulo $2m$ at all heights. It has at most $2mr^2=2m^5$ boxes and size divisible by $m$. Partition its columns into groups of at most $m$ columns, each group having area divisible by $m$. Indeed among any $m$ columns the partial sums of heights including zero repeat a residue. Remove that consecutive group and iterate, keeping the final shorter remainder together. A group has at most $mr=m^3$ boxes.

Treat these groups and the batches of $m$ menus as items. Charge a group of area $a$ a budget $A ma$ and a menu batch a budget $A l m^3$, for a sufficiently large absolute $A$. At each height reserve also $A(1+l)m^4$ units of overhead. If any set of items is assigned to one height, apply (1) once to the union of the assigned groups and (2) once to all its menus. Their widths fit the budget including overhead.

The available columns of heights at least six after the residue removal total at least $S/r-2mr$. Total item budgets and all overheads are $O((1+l)m^6)$. Moreover each single item costs $O((1+l)m^4)$, so wasting that many columns at every height still costs only $O((1+l)m^6)$. Since $S/r\ge l C_0m^6$, a sufficiently large $C_0$ permits the allocation. Explicitly, visit heights in order, skipping those unable to pay the overhead, and fill after overhead until the next item does not fit. The unused capacity is bounded by the largest item at each visited height after overhead.

The unfilled column counts are multiples of $2m$. Complete them by the earlier Fermat-nonvanishing invariants, and multiply by the basis of $D_\beta$ low functions, exactly as in the quantitative proof. All common multipliers are nonzero on the test space. We obtain more than $D_\beta S^{12r^2}$ independent functions of weight $\lambda$, as required.
