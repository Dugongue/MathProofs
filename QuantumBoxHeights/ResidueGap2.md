# First-order obstructions invisible to weighted box functionals

Fix an infinite field $k$ and a finite separable extension $E/k$ of degree $h\ge2$. Put $K=k((t))$ with its $t$-adic absolute value and $\mathcal O=k[[t]]$. Write $\to$ for exact restriction by local linear maps over $\mathcal O$, and group corresponding tensor legs in products $\boxtimes$. Let $d\ge3$ be the number of legs. On $d$ copies of $E$ take the tensor of the multilinear form
$$
 B(x_1,\ldots,x_d)=\operatorname{Tr}_{E/k}(x_1\cdots x_d)
$$
in any fixed $k$-basis. Let $\Delta_h=\sum_{j=1}^h e_j^{\otimes d}$ and set
$$
 T=\Delta_1\oplus t\Delta_h,\qquad S=\Delta_1\oplus tB.
$$
Direct sum adds a separate coordinate on every leg.

**Theorem.** The following conclusions hold.

1. The tensors become isomorphic by integral invertible maps over a finite unramified extension. Over $\mathcal O$ itself, in the weighted box comparison of the anonymous project *gln*, they approximate one another at equal charge for **every** allowed height seminorm. Consequently every such functional gives them the same value.
2. For every $n,m\ge1$ there is an exact criterion
$$
 T^{\boxtimes n}\to S^{\boxtimes m}
 \quad\Longleftrightarrow\quad
 hn\ge \big((d-1)(h-1)+1\big)m.
 \tag{1}
$$
3. When $d-1$ divides $h-1$ the reverse criterion is also exact,
$$
 S^{\boxtimes n}\to T^{\boxtimes m}
 \quad\Longleftrightarrow\quad
 (h+d-2)n\ge (d-1)hm.
 \tag{2}
$$

For example with $E=\mathbb C$, $k=\mathbb R$ the exact forward rate, the supremum of $m/n$ without an auxiliary tensor, is $2/d$. It tends to zero with the number of legs, even though each local dimension is only three and the extension rate is one. With three legs and any odd degree $h\ge3$ one gets strict loss in both directions. For instance one may use $k=\mathbb Q$ and adjoin an $h$th root of two, by Eisenstein's criterion.

## 1. The weighted comparison

For a finite normal splitting field $L/k$, the algebra $E\otimes_k L$ is $L^h$. In the resulting coordinates the trace of a product is the sum of coordinate products. Thus there are invertible maps in both directions over $L$ between $B$ and $\Delta_h$. They give the claimed isomorphism over $L[[t]]$, keeping the first coordinate fixed. Since a one-leg flattening has rank $h+1$ on both tensors, no rate above one is possible even over the extension.

For clarity we give the exact implication for weighted box tests. Use the definitions of [images](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean), [hulls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean) and [asymptotic restrictions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean). Each coordinate tuple is a sample point weighted by its tensor entry. The local partition labels are the individual coordinates. A box reading sums entries using local subsets given as functions of the local questions, possibly after merging sites.

In general let $U\to V$ by integral maps over a valued extension, with both tensors over $\mathcal O$. For any question list and any attainable answer $v$ using $V^{\boxtimes j}$, pull the local selections back through the product maps to $U^{\boxtimes j}$. Each pulled-back selection vector is a sum of polynomially many zero-one selections with integral scalar coefficients in the extension, common across the questions, as follows.

Its entries are sums of at most exponentially many commutative monomials of degree $O(j)$ in the fixed map entries. There are polynomially many distinct formal monomials. For each monomial and each binary digit of its multiplicity, take as the local subset those input labels where this digit is one, and take the scalar coefficient to be that monomial multiplied by the corresponding power of two. This is a legal choice depending only on the local question. The multiplicities have $O(j+1)$ digits uniformly in the question list. The number of nonempty groups of sites is bounded by $d$ and empty groups introduce only scalar selections. Expanding over the groups thus gives
$$
 v=\sum_{a=1}^{P(j)} c_a u_a,\qquad |c_a|\le1,
$$
for a polynomial bound $P$, with each $u_a$ attainable from $U^{\boxtimes j}$ in the same experiment. This is the integral map argument also used in [Weighted box functionals on a sharp triangle equality](../WeightedBoxSpectra/TriangleEquality.md#2-integral-maps-normalization-and-edge-values), here allowing the maps to be defined over an extension.

In particular every test $\phi$ over $\mathcal O$ satisfies $|\phi v|\le\max_a|\phi u_a|$, regardless of its height. For $j\le N$ the list length is at most $e^{\epsilon N}$ for every fixed $\epsilon>0$ and all large $N$. Thus the comparison holds at equal charges. Applying this in both directions proves the first assertion for [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean), taking arbitrarily negative charges if a value is zero.

## 2. A necessary restriction over the residue field

For any tensor $A$ over $k$ on $d\ge2$ legs put $J(A)=\Delta_1\oplus tA$. Designate the first coordinate by zero on each leg. A tensor power has a decomposition indexed by subsets of the copy positions. On every leg a subset specifies which positions have a nonzero label. Only blocks with a common subset across the legs can contribute. On a subset of size $j$ the tensor is $t^j A^{\boxtimes j}$, using the scalar unit for $j=0$.

We claim
$$
 J(A)^{\boxtimes n}\to J(C)^{\boxtimes m}
 \quad\Longrightarrow\quad
 A^{\oplus n}\to_k C^{\oplus m},\tag{3}
$$
where the last relation uses ordinary local linear maps over $k$. Reducing the given maps modulo $t$ sends the single all-zero input product vector to the all-zero output product vector. Thus each local all-zero vector maps modulo $t$ to a multiple of its counterpart. Project every output leg onto the span of words with exactly one nonzero label. The all-zero input term then contributes a multiple of $t^d$. All terms from subsets of size at least two contribute multiples of $t^2$. Divide by $t$ and reduce. The surviving input and output are precisely the stated direct sums, and the maps between them are the indicated submatrices reduced modulo $t$.

We will use a converse construction for special cases. Blocks of a fixed size $j$ can be handled independently of all other sizes because their coordinate spaces are disjoint on every leg. Any restrictions over $k$ on these direct sums of blocks therefore combine into an integral restriction of the full tensor powers, provided one uses the same size on both sides.

## 3. Rank of the trace form in direct sums

We give the required rank argument explicitly. For $d\ge2$ and $m\ge1$,
$$
 \operatorname{rank}_k(B^{\oplus m})
 =m\big((d-1)(h-1)+1\big).
 \tag{4}
$$
Here rank is the least number of products of linear forms, equivalently the least diagonal size admitting the tensor as a restriction. For $d=3$ the lower bound is the familiar Alder–Strassen bound for the product algebra $E^m$.

For the upper bound on one copy, choose a primitive element of $E/k$ and represent each of the first $d-1$ inputs by a polynomial of degree at most $h-1$. The polynomial product has degree at most $(d-1)(h-1)$. Interpolate at that degree plus one distinct scalars of $k$, then evaluate at the primitive element and pair with the last input by trace. This gives the desired number of terms. Sum over copies.

For the lower bound the base case $d=2$ is the nondegenerate trace pairing, of rank $mh$. Take a decomposition in order $d\ge3$. Its first-leg linear forms span the full dual of $E^m$, by nondegeneracy of the trace pairing after fixing the other $d-2$ appropriate inputs at the unit. Select $mh$ independent ones. Among the elements of the corresponding dual basis of $E^m$ choose at most $m$ whose supports together meet every field coordinate. There is a combination $x$ of these elements nonzero in all field coordinates, since a finite union of proper linear subspaces does not fill the coefficient space over an infinite field.

Evaluating the first input at $x$ kills at least $mh-m$ of the selected terms. The remaining tensor is the order-$(d-1)$ trace form on $E^m$ up to multiplication of one input by the unit $x$ of this algebra. Thus the rank increases by at least $m(h-1)$ per additional leg. This proves (4).

For (1), write $a=(d-1)(h-1)+1$. Formula (3) and (4) force $nh\ge ma$. Conversely assume this inequality, so $n\ge m$. The size-$j$ layer of the source, apart from $t^j$, is a diagonal of size $\binom nj h^j$. The corresponding layer of the target has rank at most $\binom mj a^j$. For $j\le m$ the former dominates the latter since
$$
 (n-i)h\ge(m-i)a\qquad(0\le i<j).
$$
Suppress all unused source labels. The construction at the end of Section 2 now proves (1).

## 4. Subrank in all orders

The subrank of a tensor is the largest size of a diagonal obtainable by restriction. We show
$$
 Q_k(B^{\oplus n})\le n(h+d-2)/(d-1),
 \tag{5}
$$
with equality when $d-1$ divides $h-1$.

Suppose $\Delta_b$ is obtained, so there are $d$ maps $A_i:k^b\to E^n$ on inputs giving the diagonal multilinear form by substitution. Discard any field coordinate where one of the maps has zero projection, leaving $l\le n$ coordinates. All maps into $E^l$ are injective by the full individual ranks of the diagonal. For each leg $i$ choose $x_i\in k^b$ supported on at most $l$ standard coordinates such that $A_i x_i$ is nonzero in every field coordinate. Indeed choose one basis vector witnessing each nonzero projection and take a suitable combination.

Put $U_i=A_i(k^b)$, and let $P_j\subseteq E^l$ be the linear span of products of one element from each of $U_1,\ldots,U_j$. For $1\le j\le d-1$ consider the map
$$
 P_j\longrightarrow ((k^b)^*)^{\otimes(d-j)},\qquad
 z\longmapsto\left[(y_{j+1},\ldots,y_d)\mapsto
 \operatorname{Tr}_{E^l/k}\left(z\prod_{i=j+1}^d A_i y_i\right)\right].
$$
The trace of the product algebra is the sum of the field traces. This map has rank $b$ by the diagonal identity. Indeed its image is exactly the span of the $b$ pure coordinate forms with all remaining indices equal, by substituting the first $j$ inputs.

For $2\le j\le d-1$ multiplication by the unit $A_j x_j$ embeds $P_{j-1}$ into $P_j$. On this embedded subspace the map just displayed has rank at most $l$, since the $j$th input is now fixed to $x_j$ and only its occupied diagonal labels contribute. Consequently
$$
 \dim P_j\ge\dim P_{j-1}+b-l.
$$
Starting with $\dim P_1=b$ gives $lh\ge\dim P_{d-1}\ge(d-1)b-(d-2)l$, proving (5).

When $u=1+(h-1)/(d-1)$ is integral, use polynomials of degree less than $u$ on the first $d-1$ legs. Interpolation on $u$ distinct points identifies their inputs with $k^u$. The product has degree at most $h-1$, so its value at the primitive element retains all its coefficients. By nondegeneracy of trace, taking the last input appropriately gives any linear combination of the $u$ evaluations of that product, with the combination coefficients as the last input in $k^u$. This produces the size-$u$ diagonal. Summing over $n$ copies proves equality.

In this divisibility case (3) forces $nu\ge mh$ in the reverse direction. If that inequality holds, $\binom nj u^j\ge\binom mj h^j$ for $j\le m$ by the same factorwise comparison as before. At each layer the diagonal on the left is obtainable from the source by the subrank construction, and maps to the corresponding target layer. This proves (2). $\square$

The loss concerns exact integral maps without assistance at each power. A single shared diagonal of bounded size allows the extension maps to descend on all powers by [Exact integral descent](IntegralDescent.md). The weighted comparisons in Section 1 use the permitted list of competing answers and do not give an exact single linear restriction. These are informal arguments.
