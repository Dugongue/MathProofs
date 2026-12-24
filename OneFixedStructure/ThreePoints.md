# The change from two to three starting points

Let $`P_0`$ consist of three incomparable points. Write $`P_{\xi+1}`$ for the inclusion order of all downsets of $`P_\xi`$, including the empty one. Use $`x\mapsto\downarrow x`$ as the transition embedding. At a limit take the direct union along these embeddings. The first uncountable limit ordinal $`\xi`$ for which $`|P_\xi|=|\xi|`$ is the first beth fixed point $`\theta`$. Set
```math
Q=P_\theta,\qquad L=P_{\theta+1}.
```
The first-order theory of $`L`$ in inclusion alone is effectively equivalent to that of $`(H_{\theta^+},\in)`$. With two starting points, at the very same stage $`\theta+1`$ the theory is decidable. No stage predicates occur.

## Growth in intervals

All existing binary meets persist since principal ideals take meets to intersections. Thus any two points of $`Q`$ have a meet, computed at a sufficiently late successor stage. Inside an interval $`[d,m]`$, from a nonempty subset $`B`$ of an antichain at one stage form the next-stage point
```math
u_B=\bigcup_{x\in B}\downarrow x.
```
It belongs to the lifted interval and $`u_B\le u_C`$ exactly when $`B\subseteq C`$. Points from two mutually incomparable families remain mutually incomparable under any number of these constructions, allowing either side to advance just by principal embeddings. Indeed a selected generator on either side is below no generator on the other. At limits any proposed comparison would already occur at a common stage. This argument applies also when the families are enlarged by taking unions of mutually incomparable groups saved from different stages.

Five incomparable points suffice to obtain a countably infinite antichain in another $`\omega`$ stages. Save one and from the other four use five of the six two-element subsets at the next stage. Repeat, keeping all saved points. Such a start is available. The first stage is the three-dimensional Boolean cube. In its downset order four incomparable downsets of size four are the bottom with the three atoms, and the three principal ideals of two-element sets. Two further applications of the two-element subset construction give six and then fifteen incomparable points.

We prove by induction for $`\alpha\le\theta`$ that a countably infinite antichain can yield one of size $`\beth_\alpha`$ in $`\alpha`$ further stages. Only the preceding operations and retention of points are used. At a successor partition the infinite antichain into pairs. Choosing one element of each pair in every possible way supplies $`2^{\beth_\alpha}`$ incomparable subsets at the step from $`\alpha`$ to $`\alpha+1`$.

At a nonzero limit $`\alpha`$ put $`\nu=\operatorname{cf}(\alpha)`$. For $`\nu=\omega`$ use the original countable antichain. Otherwise $`\nu<\theta`$, since $`\theta`$ has countable cofinality. As $`\beth_\nu>\nu`$ and $`\nu`$ is a limit ordinal there exists $`\gamma<\nu`$ with $`\beth_\gamma\ge\nu`$. First apply induction for $`\gamma`$ stages. In both cases split the available antichain into $`\nu`$ disjoint countably infinite families, discarding any excess. From separate families apply induction for lengths $`\alpha_i<\alpha`$ cofinal in $`\alpha`$. They fit since $`\gamma+\alpha=\alpha`$ for $`\gamma<\operatorname{cf}(\alpha)`$ at this limit, taking $`\gamma=0`$ in the countable case. The union of the resulting families, transported to the limit, is an antichain of size $`\beth_\alpha`$. This proves the induction.

Finite stages are finite and $`P_\omega`$ is countably infinite. Successors take at most power set cardinality, and limit unions give $`|P_{\omega+\alpha}|\le\beth_\alpha`$ by induction since $`|\alpha|\le\beth_\alpha`$. The matching lower bound through $`\theta`$ follows from the countable antichain at $`\omega`$. For every uncountable limit $`\xi\le\theta`$ we have $`\omega+\xi=\xi`$. Before $`\theta`$ we have $`\beth_\xi>\xi`$, proving the stopping rule. Moreover **every interval of $`Q`$ containing five incomparable points contains an antichain of size $`\theta`$**. The finite witnesses occur at a common stage below $`\theta`$, and adding $`\omega`$ and then $`\theta`$ to that stage ends at $`\theta`$.

## Reading relations in the final order

In $`L`$ the principal ideals are exactly the elements whose strict lower cone has a greatest element. A principal ideal admits deletion of its greatest point. Conversely a point outside the greatest proper downset generates the entire given downset. This defines $`Q`$ in $`L`$ and allows membership of a point in any downset to be tested. Every antichain in $`Q`$ is the set of maximal points of its downclosure. Thus we can quantify over all antichains and their subsets, reading just the maximal points of each code.

Choose $`d,m_1,m_2`$ with $`m_1\wedge m_2=d`$ such that each $`I_i=[d,m_i]`$ contains five incomparable points. To see existence take ten of the fifteen points constructed above and let $`d`$ be the union of their strict lower cones in that stage. In the next stage form $`m_1,m_2`$ by adding to $`d`$ two disjoint groups of five of the points. Adding one at a time to $`d`$ gives the five incomparable witnesses in each interval.

For $`x_i\in I_i`$ there exists $`u\in Q`$ with $`u\wedge m_i=x_i`$ simultaneously. Take all data at a common stage with the stated meet and use the union of the two principal ideals of the $`x_i`$ at the next stage. The cross intersections are contained in $`\downarrow d`$. For antichains $`A_i\subseteq I_i`$ this gives all relations on $`A_1\times A_2`$. For each desired pair select such a witness and take the downclosure of these witnesses in $`Q`$, an element of $`L`$. Read a pair by existence in this downset of a point with exactly the two required meets. Any point so found lies below a selected witness. Both its projections must agree with the selected projections by incomparability. This excludes extra pairs, including for witnesses selected at different stages.

Choose antichains $`A_i`$ in the intervals, a bijection between them, and require every antichain in $`I_2`$ to inject into $`A_1`$. These are first-order conditions by the preceding construction. They are realizable and force both sizes to be $`\theta`$ by the interval result. Transfer arbitrary cross relations by the bijection. The [rooted collapse argument](Hierarchy.md) now interprets $`H_{\theta^+}`$.

Conversely the largest cardinal in $`H_{\theta^+}`$ is $`\theta`$. The entire direct system through $`\theta`$, including its embeddings, has hereditary size at most $`\theta`$ using ordinary set codes for the orders and direct limits. Indeed there are at most $`\theta`$ stages and maps, each with at most $`\theta`$ entries, and the construction reuses the earlier objects. All subsets needed at each successor before the limit are present. The recursion is therefore absolute in this transitive structure. The last downsets of $`Q`$ are individually available and defined by downward closure, giving the reverse translation.

## Two points at the same height

With two starting points the order at every stage $`\xi`$ is the ordinal sum
```math
\xi^* + \mathbf{2}_{\mathrm{anti}} + \xi^*,
```
where the star reverses order. In a reversed ordinal every nonempty downset is principal. Passing to downsets inserts a new least point into the lower chain (the empty downset), retains the incomparable pair as principal ideals, and inserts a new least point into the upper chain (the downset ending with both incomparable points). All other elements are principal. This proves the formula also at direct limits.

For completeness, in the $`n`$-round order game any two nonzero ordinal multiples $`\omega^n\cdot\eta`$ and $`\omega^n\cdot\zeta`$ are equivalent. The zero-round assertion is automatic. For $`n>0`$ write the chosen left length as $`\omega^{n-1}\cdot q+r`$ with $`r<\omega^{n-1}`$. Respond using the same remainder and quotient zero if $`q=0`$, one otherwise. The two left parts agree for $`n-1`$ rounds by induction and concatenation. Both right parts are still nonzero multiples of $`\omega^n`$ because removing an initial portion through a point of its block leaves a tail of that block of type $`\omega^n`$. Play independently on the two sides. Concatenation and reversal preserve these strategies, which preserve all sentences of quantifier rank at most $`n`$ by induction on formulas.

For $`n>0`$ the uncountable initial ordinal $`\theta`$ satisfies $`\omega^n\cdot\theta=\theta`$ by continuity and cardinality of proper initial products. Thus for a rank $`n`$ sentence replace $`\theta+1`$ in each chain by $`\omega^n+1`$. This order is interpretable by lexicographic $`n`$-tuples of naturals and a final point, with finitely many tags for the sum. The theory of $`(\mathbb N,<)`$ is decidable by recording the order of named points and the finite gaps truncated at $`2^r-1`$ with $`r`$ quantifiers left, keeping the infinite last ray separate. A split into two gaps at the next threshold can always be matched since twice that threshold plus one is the old one. There are finitely many possible updated records, and atomic truth is read from the order. This proves decidability, with rank zero immediate.
