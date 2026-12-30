# Symmetric powers with exact rank, local decoding and controlled decomposition size

Let $d\ge3$ and let $T$ be any $d$-way array with positive mode sizes $n_i$. Work over $\mathbb Q$-algebras. A list of length $r$ for an array expresses it as a sum of $r$ pure tensors. For forms use the symmetric tensor with that diagonal polynomial. Waring lists express a form as a sum of powers with scalar weights. Ranks are minimum lengths, using ordinary lists unless Waring is specified. Lists are ordered and zero terms are allowed.

The degree-three construction over fields is due to [Shitov, Definitions 17–18 and Lemmas 22–23](https://arxiv.org/pdf/1611.01559). We give an arbitrary-order version and keep track of the maps on lists, including their behavior over nonreduced rings and the sizes of their terms. The size question is motivated by [Alter on tensor ill-posedness](https://hexagonmath.org/2612.12331v3) and [optimizer geometry](https://hexagonmath.org/2612.12537v1).

## 1. The transfer

In variables $x$ grouped in $d$ blocks of sizes $n_i$, let $W$ be spanned by all degree-$(d-1)$ monomials using at most $d-2$ blocks. Put $h=\dim W$. Choose a rational basis $\ell_j^{d-1}$, $1\le j\le h$, of powers of linear forms, each supported in at most $d-2$ blocks. This is possible by polarization separately on each allowed set of blocks. In new variables $y_1,\dots,y_h$ form
$$
             G_T(x,y)=d!\,T(x_1,\dots,x_d)+\sum_j y_j\ell_j(x)^{d-1}.
$$
Here $x_i$ in the argument of $T$ means a whole block.

**Theorem 1.** Over every nonzero commutative local $\mathbb Q$-algebra, including fields,
$$
              R_{\rm W}(G_T)=R(G_T)=dh+R(T).
$$
Over fields the form is concise and absolutely irreducible. The construction has the following further properties.

* For any $r$ there is a polynomial map from length-$r$ lists for $T$ to length-$(dh+r)$ Waring lists for $G_T$. In the other direction the ordinary lists for $G_T$ of this length admit regular decoders on a Zariski open cover. One open contains the entire image of the polynomial map and there the composite is the identity. These statements hold for families with variable $T$.
* For real or complex tensors use the Euclidean norm on each factor. Let $\mu_r$ be the infimum over length-$r$ lists of the sum of the products of factor norms, counting scalar weights in absolute value. Use $+\infty$ if impossible. Then for positive constants depending only on format and the chosen basis,
$$
       c\,\mu_r(T)\le\mu_{dh+r}(G_T)\le\mu^{\rm W}_{dh+r}(G_T)
                    \le C(1+\mu_r(T)).
$$
The first inequality holds even when the given list for $G_T$ is nonsymmetric.

### Encoding

Given a term $\bigotimes_i a_i$, subtract the power $(\sum_i a_i(x_i))^d$ from the corresponding factorial-scaled multilinear polynomial. Every surviving monomial misses some block. Deleting a suitable single variable leaves a monomial using at most $d-2$ blocks. Indeed if $d-1$ blocks occur, remove a singleton block. Thus the difference is in $W$ times the space of linear forms. Fix a rational linear right inverse for this multiplication onto its image. Summing gives the $r$ powers and a remainder
$$
                    \sum_j L_j\ell_j^{d-1},\qquad L_j=y_j+b_j(x).
$$
Choose $d$ distinct nonzero rational numbers $t_k$ whose reciprocals sum to zero, for instance by taking reciprocals $1,\ldots,d-1,-d(d-1)/2$. The derivative at zero of a polynomial of degree at most $d$ is a fixed linear combination of its values at the $d$ nodes, since the monic polynomial of the nodes has derivative zero at zero.
 Apply this to $(\ell_j+tL_j)^d$ and divide by $d$. This gives $d$ weighted powers per index. The weights are nonzero since the derivative of the Lagrange basis polynomial at zero is its nonzero value there times $1/t_k$.

### Decoding

In each mode successively remove the $h$ slices indexed by $y$. Their array entries on the other $x$ coordinates are the independent tensors $\ell_j^{\otimes(d-1)}/d$. At the first step the coefficient matrix on the $y$ coordinates of the terms therefore has rank $h$ modulo the maximal ideal. Pick $h$ pivot terms with invertible minor. Map the factor space in this mode onto its $x$ coordinates by the identity on the $x$ subspace and the unique map on the $y$ subspace killing the pivot vectors. Discard the killed terms.

All future $y$ slices are unchanged on their remaining coordinates, since no initial entry contains two $y$ indices. This justifies every subsequent step. In the final array each correction from a $y$ slice has $d-1$ factors supported on at most $d-2$ original blocks. Thus restricting mode $i$ to block $i$ kills every correction. On this rectangle the initial symmetric array is exactly $T$, including the factorial normalization. The argument also rules out any list shorter than $dh$, since the next pivot step always requires $h$ terms.

All operations are regular on the opens where the respective minors are units. On encoded lists choose at step $k$ the terms of node $t_k$ for all $j$. Their $y$ coefficients form an invertible diagonal matrix, absorbing scalar weights in the first mode. The original $r$ powers have no $y$ coordinates and give the starting list in its original order after restriction. Thus the decoder is a left inverse at the level of schemes.

The coefficients of $y$ span a space containing all single-coordinate powers, hence have no common factor and have no common null direction for directional differentiation. Linearity in $y$ gives absolute irreducibility, and comparing first the $y$ terms in a vanishing directional derivative and then the remaining terms proves concision.

### Costs

For each nonzero input term balance the norms of its factors by rescaling so they equal the geometric mean. Zero terms can be set to zero. The encoded power then has mass at most $d^{d/2}$ times that of the term. The fixed linear right inverse gives $\sum_j\|L_j\|$ bounded by a constant times one plus the total input mass. In the interpolation formula replace $L_j$ by its unit normalization and multiply the weights by its norm. This bounds the total Waring cost as claimed. The encoding used for the regular section need not be this balanced choice.

In decoding, normalize the current-mode vectors of all nonzero terms to unit length, transferring the scalar into another factor. Choose a minor of maximum absolute determinant on the $y$ coordinates. By Cramer's rule each remaining $y$ vector is a combination of the pivot $y$ vectors with every coefficient of modulus at most one. Its corrected $x$ part has norm at most $1+h$. The total mass therefore increases by a factor at most $(1+h)^d$ through all steps, and final restriction is contractive. This proves the first inequality with $c=(1+h)^{-d}$ independently of list length.

## 2. Universal local lifting

**Theorem 2.** Given any affine scheme of finite presentation $X$ over a rational affine parameter space, there is a family of concise absolutely irreducible forms in each fixed degree $d\ge3$ with coefficients constant except for one affine coefficient per parameter. There is a fixed integer $N$ such that over every nonzero local $\mathbb Q$-algebra with given parameter values, both ordinary and weighted Waring ranks are
$$
                     N+\mathbf 1_{X\text{ has no point over that algebra}}.
$$
The length-$N$ list schemes in both models admit open covers with maps to $X$ over the parameter space. Each model has a polynomial encoding from $X$ into one such open on which decoding recovers the input. Thus every affine scheme of finite type over $\mathbb Q$ occurs as a retract of an open of an optimal list scheme when it has geometric points. We do not assert that the decoder is smooth.

Use [the boundary construction, §1](../ArithmeticRankAndLocalDimension/Pencil38.md), first with three modes. Here are the scheme details. Present $X$ using gates of degree at most two with each parameter pinned once, and use two copies of the variables tied by equality. For bilinear equations $f_i(x,y)$ on $x_0=y_0=1$, the matrix space $U$ is defined in product notation by
$$
          a_i y_0=x_0 d_i=0,\qquad f_i(x,y)+a_i b_i+c_i d_i=0
$$
with auxiliary rows $a_i,c_i$ and columns $b_i,d_i$. The entry-$00$ hyperplane in $U$ has a constant rational rank-one basis as proved there, and the last slice $P$ has entry $00$ equal to one and remaining entries $-f_i(e_0,e_0)$ at $a_i b_i$ only. This is a free direct summand over any base since the boundary is constant and the last entry pivot is one. Denote its rank by $r$.

Any list of length $r$ yields $r$ product matrices. Its matrix of expansion coefficients is invertible over the local ring, by reduction to the residue field and independence of the slices. Consequently all products lie in $U$, and at least one has unit $00$ entry. Divide both factors by their initial coordinates. The auxiliary constraints force $a_i=d_i=0$, recovering a solution of every original equation, including nilpotent data. These are regular operations on the open given by the two unit tests. Conversely, extend any solution by zero auxiliary variables, taking the resulting normalized product as last generator after the fixed boundary basis. Expressing $P$ in these generators requires only subtracting the normalized product and reading constant boundary coordinates. This gives the asserted polynomial section, decoded using the last term. The upper list of length $r+1$ follows over every ring by the product-minus-product identity in that same construction at auxiliary parameter one.

Append $d-3$ singleton modes, with encoding by unit factors and decoding by scalar multiplication. Apply Theorem 1 with $N=dh+r$. For $d=3$ this works without appending modes. Comparison with the [local algebra identity](../ExactRankAndFieldTests/Algebra39.md) also gives the same local two-cost test for ordinary and symmetric unital multiplication, with its own threshold. Indeed the elimination pivots exist by reduction modulo the maximal ideal. After the eliminations a minimum list at the lower cost has exactly $\dim W$ terms in that note's symmetric block space $W$. They form a basis by the same unit determinant argument. Projection to the mixed block spans $U$, so one product has unit $00$ entry, as required. For the upper algorithms the boundary generators plus the one normalized product or the two fallback products lift to squares with pure block corrections over any such ring.

## 3. Consequences at constant geometric rank

**Arbitrary nilpotence.** For $X=\operatorname{Spec}\mathbb Q[u]/(u^k)$, $k\ge2$, each of the two optimal form list schemes has a rational point whose local ring contains an element of nilpotence order exactly $k$. Pull back $u$ along the decoder and use the pointed section to see that the $(k-1)$st power survives even in the completion.

**Arbitrary ramification.** Take $u^k=t$. All geometric ranks are $N$. Along $t=z^q$ with positive integral $q$, a list of length $N$ over $\mathbb C[[z]]$ exists exactly when $k\mid q$, by valuation and the explicit monomial solution. This tests existence among all lists. In particular no choice of optimal list above zero lifts along $t=z$ even modulo $z^2$. More generally the possible orders of nonconstant formal arcs in the parameter line from optimal lists above zero can be any finite union of positive multiples of prescribed integers, by taking disjoint unions of these covers. Local rings select a single summand by idempotents.

**Arbitrary integral escape exponent.** For any $k\ge1$ use
$$
                         t(t^k u-1)=0.
$$
The optimal ranks over both $\mathbb R$ and $\mathbb C$ are constant on the whole line. For $0<|t|\le1$ the minimum masses (interpreted as infima) in **both** models are
$$
                            \Theta(|t|^{-2k}).
$$
Indeed use gates computing powers of $t$ first and then $t^k u$ and the remaining operations, retaining $u$ in both copies. At nonzero $t$ all gate values are $O(|t|^{-k})$. The normalized solution product has norm $O(|t|^{-2k})$. The other basis matrices are fixed, and reading the boundary coefficients of $P$ minus this product costs at most a constant times $1+|t|^{-2k}$ in norm. Thus the original array has a length-$r$ list of that mass, since the coefficient of the solution product is just the last slice unit vector.

Conversely in any length-$r$ list for that array, some contribution to entry $00$ of the last slice has magnitude at least $1/r$. Its product normalized there reads $u=t^{-k}$ on both sides. Thus its norm after weighting by the last-slice coefficient is at least $|t|^{-2k}/r$. Appended singleton factors do not affect this bound. Theorem 1 transfers both estimates. At $t=0$ the solution with $u=0$ has finite cost, and allowing just one extra term gives uniformly bounded cost on the entire unit disk by the fallback list. Hence the escape occurs even when the limiting input admits an exact optimum at the same rank.

Finally all field predicates for minimum rank in [the conic tower](../ExactRankAndFieldTests/Tower39.md) transfer in every fixed degree by Theorem 2, with one varying coefficient. This last application depends on the arithmetic inputs there. The local lifting and mass results above do not.
