# Signed sums of surfaces with torsion canonical bundle

Work over the complex numbers in the [monoid ring of maximal rationally connected bases](../MRCOperations/README.md), with basis elements $e_X$ indexed by non-uniruled birational classes. Products are Cartesian products. The normalized symmetric operations on a basis element take the maximal rationally connected base of its symmetric power, and the total series is multiplicative on addition.

**Theorem.** Let the highest dimensional part of an element be
$$
 b=\sum_i c_i e_{S_i}
$$
with distinct minimal surfaces of Kodaira dimension zero and nonzero integer coefficients. The element freely generates a normalized pre-lambda ring in each of the following cases.

* Some $S_i$ is K3 or Enriques.
* Some $S_i$ is abelian.
* All $S_i$ are bielliptic and $\sum_i c_i[\operatorname{Alb}(S_i)]$ is nonzero in the free abelian group on isomorphism classes of elliptic curves.

Consequently the same freeness holds for any lift through a homomorphism respecting these operations. The case left open here consists of purely bielliptic sums with all coefficients cancelling separately at every Albanese isomorphism class.

## 1. Expansions and comparison data

As in the [free forest description](../FreeSymmetricOperations/README.md), a tree is the input or $\sigma^m(F)$ for $m\ge2$ and a nonempty child forest. Forests are commutative products of trees. Weight counts leaves with repetitions, so a node of order $m$ multiplies child weight by $m$. We must prove linear independence of the evaluations of these forests, including the empty product.

For weight $N$ only the terms using surfaces throughout can contribute in dimension $2N$, by the dimension bound for symmetric powers and their rationally connected bases. The surface terms retain their full dimension as explained below. Thus it suffices to work with $b$ alone at the largest weight in a putative relation.

For a basis entry $D$ of coefficient $c$ expand the series
$$
 (1+\sum_{j>0}\sigma^j(D)t^j)^c
$$
by the integral binomial rule. In the product over entries the unsplit choice at order $m$ uses one positive part $m$ from one entry with coefficient $c$. All other choices use several positive parts totalling $m$. This expansion works also with repeated presentations left uncollected, by multiplication of series. Each positive part repeats a single child presentation identically, so at an unsplit node the child coefficient is taken only once.

We use the geometric comparison in [torsion surface operations, §§1–4](../TorsionSurfaceOperations/README.md) and [effective surface sums, §§5–6](../EffectiveSurfaceSums/README.md). For clarity, each presentation has letters $H_a(S)=\operatorname{Hilb}^a S$ from the positive parts at the bottom nodes whose child is one input. A bare input gives $H_1(S)=S$. All higher repetitions act by permutations $G$ on the ordered product $Y$ of these letters. They preserve the letter labels. A higher exchange swaps blocks of total surface weight at least two. Consequently there are no remaining exchanges supported on just two bare inputs. The quotient has terminal singularities and torsion canonical class by the age argument in the cited comparison. It is non-uniruled, justifying the dimension assertion.

Here are the precise data used in comparing birational presentations. Take the product of finite Galois splitting covers of the letters, identical on repeated copies. Each splitting cover is a product of an abelian variety and at most one simply connected nonflat factor. The two covering fields over the common quotient field have a Galois compositum with group $J$ surjecting onto both groups of the form
$$
 (\prod D_i)\rtimes G
$$
where $D_i$ are the individual covering groups. The common cover extends by purity over each smooth splitting product since the terminal models are isomorphic in codimension one. The resulting smooth models agree in codimension one. Further connected finite étale covering only changes the torus by isogeny. Thus the space $V$ of global one-forms and the primitive central tangent projectors vanishing on global vector fields agree equivariantly. Each such projector corresponds to a single nonflat factor, and its rank is the dimension of that factor. The contributions per letter are as follows.

| Surface | Dimension contributed to $V$ | Nonflat rank |
|---|---|---|
| K3 or Enriques | 0 | $2a$ |
| Abelian | 2 | $2a-2$ if $a>1$ |
| Bielliptic, $a=1$ | 2 | none |
| Bielliptic, $a>1$ | 1 | $2a-1$ |

In the abelian row there is no nonflat factor for $a=1$. All one-forms descend to their letters except for the second line on a bare bielliptic cover, on which its cyclic deck group acts by a nontrivial character. The comparison applies with different surfaces on different letters because the product coverings and the tangent projectors are formed factor by factor.

## 2. The part with no one-forms

If K3 or Enriques occurs, retain just presentations with $V=0$. By the table this selects exactly the evaluation using the K3 and Enriques subsum alone. In this section use $b$ for that subsum.

Introduce a variable $X_{a,i}$ for the birational class of $H_a(S_i)$, identifying equal classes at each weight $a$. Form reduced forests from these variables by allowing every node as above except a node applied to a single weight-one variable. Distinct reduced forests represent distinct birational classes.

Indeed all the splitting products are simply connected here. Thus the common cover is birational to each splitting product, with its full set of factor projectors matched. The birational identification is a product after matching factors. For each target factor the differential in all other source directions is zero by the projectors. On general slices in those directions the map is constant in characteristic zero, so it factors rationally through the matched source factor. Applying this to the inverse proves birationality factor by factor. The kernel of the action of $J$ on projectors is precisely the preimage of the individual deck product in either description. Taking its invariants on each matched factor identifies the birational classes of the corresponding letters. The permutation action $G$ on the letters with these colors is therefore recovered.

For detail on the last combinatorial step, split the action into minimal nonempty invariant subsets on which every group element can be restricted and extended by the identity within the group. These are the individual trees. Indeed the subsets are unions of orbits and a root of order $m$ acts by the same arbitrary block permutation on every orbit, preventing a proper nonempty such restriction within a tree. On each orbit the root blocks give the coarsest proper invariant partition, allowing singleton blocks. A block meeting two root blocks must contain both by the independent transitive actions within them, and primitivity of the full symmetric group forces the whole orbit. Thus one recovers $m$ and the common kernel on root blocks. Its action consists of $m$ independent copies of the child forest. Recurse and divide multiplicities by $m$, retaining colors throughout. A fixed singleton is its own labeled variable. This is the recovery argument of [free symmetric operations, §2](../FreeSymmetricOperations/README.md).

The reduced trees consequently give independent polynomial variables. In the polynomial ring of the letter variables alone put
$$
 B(t)=\prod_i(1+\sum_{a\ge1} X_{a,i}t^a)^{c_i},
 \qquad b_n=[t^n]B(t).
$$
These coefficients for $n\ge1$ are algebraically independent over $\mathbb Q$, even when higher letters coincide. The linear form $b_1$ is nonzero. Let $\partial_j$ be the sum of partial derivatives over the distinct weight-$j$ letters, counting each variable once. Then
$$
 \partial_j B(t)=t^j B(t)\sum_i\frac{c_i}{1+\sum_{a\ge1}X_{a,i}t^a}.
$$
If $\sum c_i\ne0$, take $j=n$ to annihilate all earlier coefficients and move $b_n$. If $\sum c_i=0$ and $n\ge2$, take $j=n-1$. Again all earlier coefficients are killed and the derivative of $b_n$ is $-b_1$. In characteristic zero an element algebraic over the field of earlier coefficients would have zero derivative. This proves the claim.

It remains to adjoin the evaluations of trees $\sigma^m(F)$ of child weight at least two. They are algebraically independent over the field of all letter variables. Induct on total weight $N$. The terms involving new reduced trees of weight $N$ are exactly
$$
 \sum_R [R]F(b)\ \sigma^m(R),
$$
where $R$ ranges over reduced forest monomials and $[R]$ denotes coefficient extraction. Every split term uses only reduced trees of smaller weight. For each fixed $m$ the integer coefficient matrix has full row rank because the smaller forest evaluations are linearly independent by induction and the independence of the $b_j$. The displayed symbols are fresh variables since the child weight exceeds one, and different $m$ use disjoint variables. Full row rank persists over the field of letters and all smaller reduced trees. These affine linear expressions are therefore independent over that field. This completes the induction and proves the first case.

## 3. Selecting abelian or bielliptic terms

Suppose now there are no K3 or Enriques terms. If abelian surfaces occur, retain the presentations with no odd nonflat rank and no $g\in J$ fixing the nonflat projectors individually with $\operatorname{rank}((g-1)|_V)=1$. These properties are invariant under the comparison. A larger bielliptic letter contributes odd rank and a bare bielliptic letter admits an independent deck transformation of difference rank one. Purely abelian presentations pass both tests since $V$ is two copies of the permutation representation on letters. This selects exactly the abelian subsum. In the purely bielliptic case keep everything. Below $b$ denotes the selected sum.

For the abelian case the kernel on $V$ is precisely the kernel of $J\to G$. In the bielliptic case take the common fixed space $V_0$ of the elements of difference rank one fixing all nonflat projectors. These elements fix all higher letters and cannot move bare letters because a nontrivial bare permutation moves both the descending lines and the extra lines, giving difference rank at least two. Independent deck transformations remove all extra lines. Thus $V_0$ is exactly the permutation representation on all letters, and its kernel again recovers the kernel of $J\to G$.

In either case taking invariants by this kernel recovers the ordered product $Y$ birationally together with its $G$-action. The permutation character on all letters is known. The ranks of projectors give the permutation characters separately at each $a>1$, hence by subtraction also at $a=1$.

## 4. Extremal terms and their coefficients

Within each forest minimize $\dim V$. Every bottom node must be unsplit. In the abelian case each part costs two dimensions and in the bielliptic case an unsplit node costs one while two or more parts cost at least two. Contributions add under products and multiply by the repetition order, so splitting higher nodes cannot lower this minimum. Among minimizing terms maximize $|G|$. For a higher node with parts $j_1,\ldots,j_s$ of sum $m$, the order is bounded by
$$
 M^m\prod_h j_h!
$$
where $M$ is the maximum child order at minimum dimension of forms. The unsplit order $M^m m!$ is attained, with strict loss for a split, since each block action is faithful and the internal groups are independent. Hence the extremal presentations are exactly the unsplit ones at every node.

They identify the original forest. Indeed the permutation characters evaluated at powers of each element determine its cycle counts by length and letter weight. For a cycle of length $j$ on weight-$a$ letters insert the cycle index of the symmetric group on $a$ symbols with variables $x_j,x_{2j},\ldots$. Multiply these contributions and average over $G$. This restores the ordinary forest cycle index since the product of the independent internal permutations around each cycle is uniform in the symmetric group. The [cycle-index theorem](../CycleIndexForests/README.md) recovers the forest.

To check signed nonvanishing take the fixed abelian subvariety
$$
 \operatorname{Alb}(Y)^{G,0}.
$$
It is intrinsic by the equivariant birational comparison. The Albanese of $H_a(S)$ is $\operatorname{Alb}(S)$. Indeed a map to an abelian variety pulls back to a symmetric rational map on $S^a$, which extends and is up to translation the sum of identical coordinate maps. Conversely the sum map descends through the symmetric product. The fixed variety is thus the product of the Albanese varieties once per orbit, by taking diagonals. For an unsplit presentation each orbit corresponds to one input occurrence in the written forest before repetitions.

Let $k$ be the number of those occurrences. Map each extremal basis class additively to the isomorphism class of this fixed variety in the integral monoid ring of complex abelian varieties under product. Its summed contribution for the forest is
$$
 \left(\sum_i c_i[\operatorname{Alb}(S_i)]\right)^k.
$$
Indeed each occurrence is chosen independently and contributes its coefficient only once. Repeated child factors can be ordered for expansion, giving exactly the ordinary product multiplicities.

The inner sum is nonzero by hypothesis in the bielliptic case and by distinctness of the abelian surfaces in the other case. It cannot be nilpotent. By [The Grothendieck ring of varieties is not reduced in characteristic zero, Proposition 4.4 and Corollary 6.11](https://hexagonmath.org/pdf/2612.01162v1), the nilradical of this monoid ring consists of sums whose coefficients total zero on each separative congruence class, and complex abelian varieties of dimension at most three have singleton classes. All the displayed generators have dimension at most two. This use of the low-dimensional statement avoids any cancellation assumption on products of arbitrarily many abelian varieties.

Thus at least one extremal class has nonzero net coefficient for every forest. In a relation at largest weight take the least attainable dimension of forms, then the largest group order at that dimension. Every presentation attaining those bounds is extremal for its own forest. Different forests have disjoint extremal support there, a contradiction. The empty forest alone gives the unit. This proves the remaining cases.
