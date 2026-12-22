# Exact clipping and scalar intervals starting at zero

Fix a prime $p$. A tower on a finitely generated group $\Delta$ means a descending chain of normal subgroups of $p$-power index with trivial intersection. For a matrix $M$ over $\mathbb F_p[\Delta]$ write $r(M)$ and $v(M)$ for the limiting rank and nullity on the finite regular representations, divided by the group order. Use $(gf)(x)=f(xg)$. These limits exist by monotonicity. At an index-$p$ refinement the order-$p$ kernel acting by left translations fixes precisely the solutions downstairs. Its generator minus identity has $p$-th power zero, so the upstairs nullity is at most $p$ times the downstairs one. Refine larger steps by central order-$p$ factors as in [the fixed-space argument](../ResidualSpectra/Scalar.md). Thus normalized rank increases weakly.

**Transfer theorem.** On $\Delta*F_2$ there is a tower extending the given one, with the following simultaneous rules for all finite matrices $M$ and all positive integers $a$. Let $Y$ be a matrix of the required shape with distinct entries from the list $s^it s^{-i}$, $i\ge0$, where $s,t$ freely generate $F_2$.

* With $a$ rows and the same column count as $M$, stacking $Y$ under $M$ gives nullity $\max(v(M)-a,0)$.
* With $a$ rows and as many columns as $M$ has rows, $r(YM)=\min(a,r(M))$.
* With $a$ columns and as many rows as $M$ has columns, $r(MY)=\min(a,r(M))$.

These statements also hold with the free entries inverted. The extension restricts at every level to the original chain on $\Delta$ and preserves levelwise inclusions between chains. Consequently it preserves common refinements of nested families with an attained smallest member. No claim about arbitrary intersections is needed.

For a rational cutoff $c=u/d\ge0$, clipping $d$ copies by $u$ rows gives $d(v(M)-c)_+$, with no added rows when $u=0$. Iterating twice, one obtains a scalar $yMz$ of rank $\min(1,r(M))$ using a fresh pair of free generators in each step. Both operations preserve finite presentability of the host when available.

## Positionwise generic equations

Fix one finite quotient $Q$ of $\Delta$ of $p$-power order. Let $V$ be a left-translation invariant subspace of functions $Q\to\mathbb F_p^b$, of dimension $D$. Let $U_x\subset V^*$ be the span of coordinate evaluations at $x$. Then
$$
\dim\sum_{x\in S} U_x\ \ge\ D|S|/|Q|.
$$
Take a basis from the coordinate evaluations and translate it uniformly by the group. Each translate is a basis, and the right side is the average number with position in $S$.

Taking $a$ generic functionals from each $U_x$ therefore gives rank $\min(D,a|Q|)$. Here generic means independent indeterminates for the coefficients in the spanning lists. Use $a$ copies of each subspace. A list of subspaces admits independent representatives if each sublist spans at least its cardinality. This is the linear form of [Rado's theorem](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf). For completeness induct on list length. If a proper nonempty sublist has equality, choose its representatives and then work modulo their span, using the inequality on unions with this sublist. Otherwise take any nonzero representative from the first space and quotient by its line. Strict inequality for proper sublists gives the result, with a singleton immediate.

For $D\ge a|Q|$ the displayed bound suffices. Otherwise adjoin the same extra space of dimension $a|Q|-D$ as a direct summand to every subspace. A nonempty sublist supported on $S$ then spans dimension at least $D|S|/|Q|+a|Q|-D\ge a|S|$. Projecting independent representatives back gives rank at least $D$. In either case some maximal minor is a nonzero polynomial.

## Realizing generic rank by finite p-groups

Initially use one distinct free letter $g_{\alpha i}$ per entry of an $a$ by $b$ matrix. Let $E$ be the direct sum of cyclic groups of order $P=p^h$ with basis indexed by $(x,\alpha,i)$ for $x\in Q$. Form $E\rtimes Q$ with $Q$ translating the first index. Map each free letter to the basis element at the identity in its own list, and keep $Q$. These images generate the group.

In coordinates $(e,x)$ right multiplication by $Q$ keeps $e$ unchanged, while right multiplication by $g_{\alpha i}$ adds the basis element indexed by $(x,\alpha,i)$ to $e$. Thus on $V\otimes \mathbb F_p[E]$ the generic functional matrix is realized with the indeterminates replaced by independent cyclic translations. For inverted letters take the inverse translations as generators.

A nonzero maximal minor polynomial $f$ in $l$ variables acts by multiplication with normalized rank tending to one on this group ring. If its degree in each variable is at most $d$, its products with monomials having each exponent below $P-d$ are linearly independent. Their exponents stay below $P$, so no reduction occurs, and polynomial multiplication by $f$ is injective. These monomials occupy proportion $(1-d/P)^l$ for $P>d$. Applying the adjugate to a maximal square submatrix proves that the rank divided by $|E|$ tends to $\min(D,a|Q|)$. The rank-zero case is immediate.

Use $V=\ker M(Q)$ for stacking and $V=\operatorname{im}M(Q)$ for the left product. Thus at fixed $Q$ we get arbitrarily close to the claimed extremal ranks normalized by $|E||Q|$. For the right product transpose the full operator, transposing matrix indices and inverting each group label, since the group acts by permutations. The generic entries become inverse letters, already covered.

## Two letters and a universal refinement

Choose a power $L$ of $p$ exceeding every index $i$ used by $Y$. In $Q*F_2$ the kernel $K$ of the map to $C_L$ sending $s$ to a generator and killing $Q,t$ splits as the free product of the $L$ copies $s^i Qs^{-i}$, the cyclic groups on $s^it s^{-i}$ for $0\le i<L$, and the cyclic group on $s^L$. Indeed rewriting a presentation by the Schreier transversal $1,s,\ldots,s^{L-1}$ gives precisely these generators and the defining relations of each displayed copy of $Q$. Map $K$ onto the preceding finite semidirect product using $Q$ and the required letters, killing unused factors. Take the core of its kernel in $Q*F_2$. This intersects only $L$ conjugate kernels, all normal in $K$ with $p$-power indices there, hence yields a finite $p$-group quotient. It embeds $Q$ since the original map on $K$ does. Restricted to the image of $K$ the normalized ranks can only increase under this refinement. Restricting the regular action from the full quotient to that image just repeats copies. Thus each approximation from the preceding paragraph still gives a lower bound for normalized rank in the full quotient.

For the input chain with quotients $Q_j$, at level $j\ge1$ intersect kernels of the following maps from $\Delta*F_2$.

* The projection to $Q_j$ killing the free group.
* All maps through $Q_j*F_2$ to finite $p$-groups of order at most $j$.

There are only finitely many kernels at each stage. They give descending $p$-power index subgroups restricting exactly as required and preserving inclusions by factorization. Every nonidentity reduced word survives in some $Q_j*F_2$. This free product is residually $p$ by the free product argument in [Independent residual towers](../DiscreteExtensions/Towers.md), so a map separating the word is included eventually. The tower is residual.

For every fixed $Q_j$ each approximating quotient constructed above is refined by some later stage, since its finite order eventually fits the size bound. Therefore the limiting rank dominates all the finite-stage extremal ranks. Conversely on each new quotient $M$ itself has exactly the normalized rank on $Q_j$ by restriction to its embedded copy. The elementary rank bounds for stacking and multiplication give the opposite inequalities upon taking limits. This proves the simultaneous rules. The size bound is uniform in the matrices even though the stage witnessing a particular approximation need not be.

For comparison with rank approximation in completed group algebras see [Sylvester domains and pro-$p$ groups](https://arxiv.org/abs/2402.14130). The proof here chooses a specific extension of the input tower and uses only finite rank estimates.

## Removing offsets

By [the pure tower construction](../ResidualSpectra/Pure.md) and its [finite presentation](Lamp.md) a single finitely presented residually $p$ group has matrices with simultaneous limiting nullities $b_k+x_k$ for arbitrary $x_k\in[0,1]$, $k\ge1$, with rational $b_k\ge0$. If $b_k=u_k/d_k$, take $d_k$ copies, stack $u_k$ free rows, then stack $d_k-1$ further free rows in a second extension with new generators. The result has limiting nullity
$$
(d_k x_k-(d_k-1))_+ .
$$
Choosing $x_k=(d_k-1+y_k)/d_k$ realizes every prescribed $y_k\in[0,1]$ without offsets, simultaneously on one tower. All matrices are fixed before the targets. The host has gained just four generators. Intermediate normal subgroups may now be inserted so that the indices are exactly $p^j$ starting at $j=0$, since monotonicity preserves all these limits by squeezing.

## Scalar intervals of nearly full width

Take one of these matrices $M$ with $n$ columns and limiting nullity $x\in[0,1]$. Pad by an identity to have $P\ge n$ columns with $P$ a power of $p$. Adjoin the finite factor $C_P$ and retain the whole factor in every quotient. Multiply every entry of the padded matrix by the sum of the elements of $C_P$. This norm element acts with rank one on the regular module even in characteristic $p$. Tensoring gives normalized rank $(P-x)/P$. The two successive free compressions in the transfer theorem produce **one scalar** with this same limiting rank.

Take the direct product of $h$ copies of the resulting group and the product of the $h$ scalar elements, one per factor. On levelwise product quotients along the same tower in each copy, the normalized ranks multiply. Thus this one element realizes every limiting nullity in
$$
[0,1-(1-1/P)^h].
$$
Given any $\varepsilon>0$ one may arrange the interval to include $[0,1-\varepsilon]$ with $h$ fixed before choosing the target. Again every index $p^j$ is possible by refinement. The construction preserves finite presentability whenever one starts with a finitely presented example of the translated interval.

The excluded endpoint is necessary for every nonzero scalar with finite support of size $s$. On large enough quotients its support still has size $s$. A basis selected from the translates must cover every coordinate by the union of its supports, since the entire orbit does. Consequently the normalized rank is at least $1/s$. Moreover the scalar having zero limiting nullity has no nonzero right annihilator in the group algebra. Otherwise the regular image of that annihilator would lie in the kernel and the same support argument would give a strictly positive lower bound. Applying the rank argument to transposes also rules out left annihilators.
