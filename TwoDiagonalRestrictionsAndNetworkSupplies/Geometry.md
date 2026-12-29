# Extracting two wires from a low slice-rank locus

Use the [comparison conventions](Duality.md), $S=X_{2^k}$, $k\ge1$, and $D=2^{kn}$. Write $a,a',b,b'$ for the legs, paired $aa',bb'$. Helper outputs are one-dimensional. Everything below concerns the image $M$ **before** the two errors are added. We use the ordinary slice rank of a trilinear tensor, the least number of terms each factoring off one leg. Geometric loci and ranks are over $\overline{\mathbb Q}$.

**Theorem.** Fix $c\ge6k$. Suppose for arbitrarily small $\epsilon>0$ there are witnesses with $J\le 2^{\epsilon n}$ at this precision along unbounded lengths, with the prescribed height bound for each sequence. Suppose along each sequence, for some leg $a$, $h=2^{o(n)}$, and a fixed $\eta>0$,
$$
 \operatorname{codim}\{x\in(\overline{\mathbb Q}^{D})^*:
       \operatorname{slice\,rank}(M_x)\le h\}\le D^{1-\eta}.
$$
Then $S\lesssim T$. The same conclusion holds for geometric border partition rank $2^{o(n)}$. Partition rank allows all three balanced pairings as well as the four singleton splits.

This extends the [crossed flattening criterion](../TensorProductsArithmeticAndFrobeniusOnPlaneSchemes/Forests.md). A nonzero matrix product on a different pairing can already have crossed rank $D^2$. The theorem uses both the arithmetic hypothesis and the geometric hypothesis.

## 1. Passing from the locus to products

The slice rank locus is closed. For each distribution of the rank budget among the three legs, quotient those legs by subspaces of the prescribed dimensions and require the quotient tensor to vanish. Projection from the product of Grassmannians is proper. Take the finite union.

Let a component of the locus have codimension $q$. At its generic point $x$, over a finite extension of the function field, write $M_x$ as at most $h$ terms $u(x)\otimes B(x)$, with the vector on any of the three legs. The existence over a finite extension follows by taking a closed point of the nonempty decomposition fiber. Choose a transcendence basis from the coordinates of $x$. The corresponding partial derivations extend over the algebraic extension in characteristic zero. The $D-q$ vectors $\partial x$ are independent because their entries on these coordinates form an identity. For each such derivation,
$$
 M_{\partial x}=\sum[(\partial u)\otimes B+u\otimes(\partial B)].
$$
Collecting these directions as one leg, each first term gives a product on a balanced split, and each second term is a slice. Extend the directions to a basis, accounting for the missing coordinates by $q$ more slices. This gives at most $h$ balanced products and $h+q$ slices for $M$. The decomposition equations are polynomial over $\overline{\mathbb Q}$, so solvability in the extension gives solvability over $\overline{\mathbb Q}$ itself. For related differentiation methods see [Cohen and Moshkovitz](https://arxiv.org/abs/2102.10509).

If partition rank is at most $H$ with $s$ slices on $a$, then on a subspace of codimension at most $s$ every contraction has slice rank at most $H-s$. This condition is closed by the Grassmannian incidence for containment of a linear space in a closed locus (restrict its defining polynomials identically to the subspace). Take the finite union over $s$. The same assertion follows for border partition rank at most $H$. In particular the differentiation proof gives ordinary partition rank at most $2H$ in this four-leg situation.

## 2. Why one large matrix product must survive

Fix a modular flat on the Euclidean plane. Use the square with vertices $(1,0),(-1,0),(0,1),(0,-1)$ in the stated order. Measure values $F$ in bits. We use the following external inputs.

* The wire value is distance times log dimension. Values add on products and are monotone under rational restrictions. A sum of $m$ tensors costs at most the largest summand value plus $w\log m$, where $w$ is half the convex hull perimeter, here $2\sqrt2$. A tensor of leg dimensions $d_i$ costs at most $\sum_i\log d_i$ by creation at the origin. See [Eto, Sections 3 and 7](https://arxiv.org/pdf/2612.39031#page=12).
* A modular flat exists. The square lemma of Alpöge, as given in [Eto, Theorem 5.11 and Section 8](https://arxiv.org/pdf/2612.39031#page=30), gives $F(M)\ge 4\log D-o(n)$. Indeed $M/2$ differs from $X_D/2$ by an integral tensor and an error at most $D^{-6}$, and its sup norm is bounded by a fixed power of $D$ by the witness hypotheses. Scaling by a nonzero rational preserves value. For existence see also [Arithmetic tensor geometry, Theorem 5.8](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=16).

We explain carefully the use of algebraic coefficients. If a rational tensor is a restriction of another rational tensor over a number field of degree $d$, its $m$-th power is a rational restriction of at most $d^v$ copies of the other $m$-th power, with $v$ the number of legs. Expand each powered local matrix in a fixed rational basis of the field and apply to the tensor identity a rational functional sending $1$ to $1$. The constant disappears on dividing by $m$. Thus such restrictions imply both the flat inequality and exact asymptotic comparison. The field may depend on the fixed block $n$.

Write $M$ as the sum of the slices, the two side pairings, and the diagonal pairing $\sum_{j=1}^{l} A_j\otimes B_j$ with $l\le h$. First project each leg off the span of the vectors of its own slices and lift by a splitting. By telescoping the difference between $M$ and the lifted projection, there are four discarded tensors each supported on dimension at most $h+q$ on one leg. Only balanced products remain in the projection. Retain the same notation for their projected factors and use $D$ as an upper dimension bound. Each discarded tensor can be supplied by a rational star of wires from the origin of dimensions $h+q,D,D,D$ (omit zero groups). Each side term is supplied by two rational side wires of dimension $D$, costing $2\sqrt2\log D$. Tensor generation at the origin uses one extra trivial output there. A direct sum of these rational supplies can realize the sum over a number field, so the preceding descent and sum bound apply without extending $F$ to algebraic coefficients.

Orient $A_j$ as maps from the dual of $a$ to $a'$. Choose an integer $s=D\,2^{-o(n)}$ so $\log(D/s)$ dominates $\log(h+1)+1$ and the nonnegative deficit $4\log D-F(M)$ by a factor tending to infinity. While their current span has a nonzero matrix of rank less than $s$, quotient $a'$ by that image and rewrite with independent first matrices. At most $h$ steps occur. Split the final quotient linearly. The difference from its lift is supported on at most $hs$ dimensions of $a'$.

At least one surviving $B_j$ has rank at least $s$. Otherwise the lost part has star cost at most $3\log D+\log(hs)$ and each remaining product has cost at most $2\log D+2\log s$. Together with the earlier bounds, the rational direct sum of all the supplies has value strictly less than $F(M)$ for large $n$, even after the $O(\log(h+1))$ sum cost. This contradicts descent. All later operations on the surviving pairing can be performed by first projecting $a'$ to the final quotient.

## 3. Separating the remaining terms

Let the final first-matrix span have dimension $l$. Choose $m=\lfloor s/(4(h+1))\rfloor$ covectors $x_i$ on $a$ so all $A_j x_i$ are independent jointly. Inductively quotient the range by the span of the previous batches. Every nonzero matrix still has rank at least $s-(m-1)l\ge l$. Pick $x$ maximizing the rank of evaluation on the span. If that rank is $b<l$, take a nonzero $A$ in the kernel and $b$ matrices giving independent values. Evaluate them and $A$ at $x+ty$. The coefficient of $t$ in the identically vanishing exterior product implies $Ay$ is always in the old $b$-space, a contradiction. This proves the selection.

Map $a'$ to retain only the chosen $j$ with large $B_j$, sending $A_jx_i$ to $e_i$ and the others to zero. Each remaining side product pairs $a$ with $b$ or $b'$. Its evaluations on the $m$ covectors span at most $m$ vectors there. Quotient those legs by all these spans, of total dimension at most $hm$. This kills the side products and leaves the selected $B_j$ of rank at least $s-hm\ge m$. We obtain $X_m$.

Thus $J$ copies give $X_m$ over a number field. At most $\lceil D/m\rceil^2$ translated copies give $X_D$ by splitting both identities into blocks. Descent at fixed $n$, then the infimum formula for $\rho$, give $\rho\le\epsilon+o(1)$. Let $\epsilon$ decrease. $\square$

**Consequence.** If the exact cost exponent is positive, every sufficiently cheap high-precision sequence must have exponentially large generic contraction slice rank. Even on loci of codimension $D^{1-\eta}$ the minimum achievable uniform slice-rank bound must grow exponentially, for every fixed $\eta>0$. Otherwise take a subsequence with subexponential bound and apply the proof for copy rate strictly below $\rho$.
