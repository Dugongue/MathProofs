# Exact integral descent with a shared diagonal

Let $K\subset L$ be an isometric extension of fields with nonarchimedean absolute value. Write $\mathcal O_K,\mathcal O_L$ for the valuation rings. Include the trivial absolute value. An integral restriction $T\to S$ of $d$-tensors over a field means
$$
 S=(A_1\otimes\cdots\otimes A_d)T
$$
with all entries of the maps in that field's valuation ring. Here $d\ge2$. The tensors themselves need not be integral. A size-$a$ shared diagonal is $\Delta_a=\sum_{j=1}^a e_j^{\otimes d}$ and products group corresponding legs.

**Theorem 1.** Fix finitely many pairs $(T_j,S_j)$ over $K$ having integral restrictions over $L$. There is a positive integer $D$ depending only on the list of dimensions, independent of all fields and entries, such that for every nonempty word $w$ in these labels there is an integral restriction **over $K$**
$$
 \Delta_{D^{d-1}}\boxtimes\bigboxtimes_{j\in w}T_j
 \quad\longrightarrow\quad
 \bigboxtimes_{j\in w}S_j .\tag{1}
$$
If the original maps are available over one finite extension of degree $e$, one can take $e$ in place of $D$.

Without using any field transfer theorem there is an explicit bound polynomial in $k=|w|$. For $b_i$ the sum of the numbers of entries in all the maps at leg $i$, one may take a diagonal of size
$$
 \min_l \prod_{i\ne l}(k+1)^{b_i}.\tag{2}
$$
Both versions give an exact tensor identity with integral maps and no increase in their allowed norm. Completeness, discrete valuation and separability are unnecessary.

## 1. Two finite linear algebra facts

Let $v_1,\ldots,v_m$ be elements of $L$. There is a $K$-basis of their span consisting of some of these elements, in which all $v_j$ have integral coordinates. Take an independent subset with determinant of largest absolute value in any reference basis. Replacing a basis column by $v_j$ and expanding the determinant proves the assertion.

Another fact permits **different** bounds for different entries. Given any finite list $u_1,\ldots,u_b$ of elements of $L$, there is a $K$-linear map
$$
 \lambda:\operatorname{span}_K(1,u_1,\ldots,u_b)\to K,
 \qquad \lambda(1)=1,\quad |\lambda(u_j)|\le |u_j|\quad(1\le j\le b).
 \tag{3}
$$
Ignore zeros and include one in the list. Choose a basis $h_1,\ldots,h_a$ from it maximizing
$$
 |\det(h_1,\ldots,h_a)|\big/\prod_s |h_s|
$$
in a reference basis. Replacing column $s$ by $u$ from the list shows that its coordinate $c_s(u)$ has $|c_s(u)|\,|h_s|\le |u|$. In the expansion of one, equality holds at some $s$ by the ultrametric inequality. Use $\lambda(u)=c_s(u)/c_s(1)$. This proves (3). In particular the map is required to be bounded only on a specified finite list.

## 2. Descending the maps

Write $T_w,S_w$ for the two products and $A_i$ for their given product maps. Use the first fact on the entries of $A_i$ to write
$$
 A_i=\sum_{s=1}^{a_i} h_{is}B_{is}
$$
where $|h_{is}|\le1$ and $B_{is}$ have entries in $\mathcal O_K$. Here $a_i\le (k+1)^{b_i}$, since the entries are commutative monomials of degree $k$ in $b_i$ fixed elements. Also $a_i\le e$ in the finite-extension case. A zero map gives a zero target, which is immediate, so take all $a_i>0$.

Choose $\lambda$ by (3) for the products of one $h_{is}$ per leg. Since the two tensors have coefficients in $K$, applying $\lambda$ entrywise to the restriction gives
$$
 S_w=\sum_{s_1,\ldots,s_d}
 \lambda\left(\prod_i h_{i s_i}\right)
 (B_{1s_1}\otimes\cdots\otimes B_{ds_d})T_w .
$$
Fix $l$ and use a shared label for the tuple $(s_i)_{i\ne l}$. On leg $l$ use the corresponding linear combination over $s_l$ of $B_{l s_l}$ with coefficients $\lambda(\prod_i h_{i s_i})$, integral by (3). Every other leg uses its indicated $B_{i s_i}$. This proves (2) and the statement for degree $e$. Extra labels may always be suppressed.

## 3. Uniform bounded degree

We record why one may replace the original maps by maps defined over a bounded finite extension. For any fixed finite system of polynomial equations with coefficient parameters, if there are integral solutions over a valued extension of the parameter field, there are such solutions over a finite valued extension of degree bounded just in terms of the system. Here a variable coordinate is called integral when its absolute value is at most one. For this auxiliary assertion we may also work with valuations in arbitrary ordered groups.

Suppose otherwise and take for each $n$ data over $K_n$ needing extension degree greater than $n$. Enlarge a witnessing valued extension to an algebraically closed valued field $L_n$, using [extension of valuations, Theorem 3.3](https://math.huji.ac.il/~temkin/teach/math599/2010/Independence_of_valuations.pdf#page=4). Form the field ultraproducts $K_*,L_*$ along a nonprincipal ultrafilter, keeping the valuation ring predicate. By Łoś's theorem the latter field is algebraically closed and the system with the resulting parameters has an integral solution there.

Let $A$ be the relative algebraic closure of $K_*$ inside $L_*$. This is an algebraically closed field. If the valuation on $K_*$ is nontrivial, so is that on $A$, and the system has an integral solution in $A$ by [Robinson's model completeness theorem for algebraically closed valued fields](https://www.math.ens.psl.eu/~rideau/teaching/val/vf.pdf#page=22). If it is trivial, reduce the original integral solution modulo the maximal ideal in $L_*$. The residue field contains $K_*$, so the Nullstellensatz gives a solution over $A$, on which the valuation is trivial.

For each coordinate of this solution choose a monic polynomial over $K_*$ vanishing at it. Represent the coefficients by sequences from the $K_n$. The assertion that the system has an integral solution satisfying also these monic polynomials transfers back by Łoś's theorem on an ultrafilter set of indices. In each such field the chosen solution generates an extension of degree at most the product of the finitely many polynomial degrees, contradicting the unbounded requirement. This proves the auxiliary assertion.

Apply it to the simultaneous equations for the original finitely many local restrictions. Their shape is fixed by the list of dimensions. Section 2 now proves (1). $\square$

## 4. Returning geometric costs to ground-field bases

The linear algebra of Section 1 also controls a quantitative issue where the auxiliary assertion does not directly apply. A real upper bound for an absolute value need not lie in the value group of the ground field.

Use the costs $G_{\alpha,K}$ and $\mathcal G_\alpha$ of [Geometric marginal costs](ValuedMarginals.md), respectively optimizing in integral invertible bases over $K$ and over $\overline K$. Thus for active legs $\alpha_i>0$ the cost of a presentation is
$$
 \prod_i\left(\sum_x e^{u_{ix}/\alpha_i}\right)^{\alpha_i},
 \qquad |T'_x|\le\exp\left(\sum_i u_{i x_i}\right).
$$
The product and sum are over active legs only. Write $r=\sum_i\alpha_i>0$. For a finite list of tensors $T_j$ over $K$, let $n_{ij}$ be the dimension of active leg $i$ of $T_j$ and set $b'_i=\sum_j n_{ij}^2$.

**Theorem 2.** For every word of length $k\ge1$ in the list,
$$
 \prod_{j\in w}\mathcal G_\alpha(T_j)
 \ \le\ G_{\alpha,K}(T_w)
 \ \le\ (k+1)^{\sum_i\alpha_i b'_i}
             \prod_{j\in w}\mathcal G_\alpha(T_j).
 \tag{4}
$$
If the geometric costs can all be approached arbitrarily closely in a common extension of degree at most $e$, the loss factor can instead be $e^r$. In particular
$$
 \lim_{k\to\infty} G_{\alpha,K}(T^{\boxtimes k})^{1/k}=\mathcal G_\alpha(T).
$$
The polynomial applies uniformly in the fields, entries and active weights at fixed dimensions and fixed $r$.

The left bound is geometric multiplicativity. For the right bound fix a feasible geometric presentation for each tensor, and take the product presentation over $\overline K$. The same argument works over any common valued extension. Inactive changes can be omitted. In the expansion back in the ground-field coordinate spaces, the list on active leg $i$ consists of basis words built from columns of the inverse changes. Their entries have absolute value at most one, and belong to a $K$-span of dimension at most $(k+1)^{b'_i}$ by monomial counting. In the finite-extension case one can also bound this by $e$.

On each active leg apply the first fact of Section 1 to the entries of **all** its words together. Each vector becomes a sum of at most that dimension of integral vectors over $K$ with multipliers of absolute value at most one. Expand using these sums, duplicating the assigned weight of a word for each of its new vectors. The new coefficients are products of old coefficients and these multipliers, so they retain the corresponding exponential bounds. Apply (3) simultaneously to all new coefficients. The target tensor is unchanged, since it is defined over $K$. We now have an expansion entirely over $K$ on lists of integral vectors.

As in Section 1 of the geometric cost proof, process these vectors in decreasing weight order by integral pivot elimination. Each new pivot gets the weight of the processed vector, so every vector is supported on coordinates of at least its assigned weight. The ultrametric inequality preserves the coefficient bounds. Unused coordinates can be given arbitrarily negative weights. Thus the cost increases by at most the product of the list duplication bounds raised to their respective $\alpha_i$. Taking infima proves (4). The assertion about a common finite extension follows in the same way. $\square$

For trivial valuations this is related to [*Tensor semistability and asymptotic slice rank over arbitrary fields*, Theorem C](https://hexagonmath.org/pdf/2612.01299v1#page=3). In that case there are only finitely many basis support patterns, so one common finite extension suffices even as the weights vary. For nontrivial valuations (4) gives a finite-power comparison to the geometric functionals used in the weighted sample model of the anonymous project *gln*, [asymptotic restrictions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean). The integral linear restrictions in Theorem 1 are a separate algebraic comparison. We do not identify them with exact box simulation. The proofs are informal.
