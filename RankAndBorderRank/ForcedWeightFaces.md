# Weight faces forced by a fixed apolar scheme

Let $P_n^{\otimes k}$ have one row slot for each $i\in[n]$ in every copy. Set $m=n-1$ and $D=mk$. In the anchor chart $e_1$, assign the non-anchor coordinate for label $j$ in copy $b$ weight $e_{bj}$. Write $w_0=\mathbf 1_D$ for the permanent weight.

## Independence of the anchor denominators at the top degree

Let $A$ be punctual at the anchor in every row, with maximal ideal $\mathfrak m$ satisfying $\mathfrak m^{D+1}=0$. A chart change with fixed non-anchor covectors and a new anchor covector normalized to take value one at $e_1$ changes each coordinate from $x$ to $x/(1+a)$ for some $a\in\mathfrak m$. Every $D$-fold coordinate product remains unchanged. Indeed the inverse denominators are one modulo $\mathfrak m$, and the numerator product is already in $\mathfrak m^D$. The same statement holds in any fixed linear basis for the non-anchor covectors.

## A full-dimensional face in every chart with fixed non-anchor covectors

Assume $D\ge2$. Take the Boolean algebra $A_0=K[z_1,\ldots,z_D]/(z_h^2:h\in[D])$ with top $y=\prod_hz_h$. If $n\ge3$, attach one chain $K[w]/(w^{D+1})$ at the common residue field and identify $w^D=y$. If $n=2$, attach two chains and identify their top powers with $y$. In the two-chain case use one chain for a nonempty proper subset of copies and the other for the complementary copies. Positive-degree elements in different factors of the fiber product multiply to zero.

In each copy use $z_h$ for label $h$ in every row except the last. Use $z_h+w$ in that row, with the chain appropriate to its copy. Set the anchor to one and take the coefficient of the common top element. In a visible row word, the number of factors from a single chain is at most $k<D$ when $n\ge3$, and less than $D$ when $n=2$ by the split. Thus all contributions involving a chain factor vanish under the evaluation. The Boolean part gives $P_n^{\otimes k}$.

One visible permutation word taking its anchors in the last rows evaluates to $y$. Thus every evaluator has value one on $y$. The $D$-th power of the last-row coordinate for each label $h$ is also $y$ in $A$, since mixed products vanish and $z_h^D=0$. These relations persist in every normalized anchor chart with the same non-anchor covectors. Therefore every full degree-$D$ functional has the weights $D e_h$ in its support. Their simplex has dimension $D-1$ and barycenter $w_0$. The smallest face containing $w_0$ is the full simplex, since every degree-$D$ weight lies in that simplex already.

The coordinate lists generate the glued algebra $A$. Its socle is $Ky$, as each factor had a nondegenerate top-coefficient pairing and the tops were identified. Any nonzero ideal in a finite local algebra meets the socle, by taking its last nonzero product with a power of the maximal ideal. Thus any proper quotient of $A$ kills $y$, and no proper subscheme is apolar. The length is $2^D+q(D-1)$, where $q$ is the number of chains.

## Linear face dimension even after changing common non-anchor bases

Assume $n\ge5$ and let $K$ be algebraically closed of characteristic zero or greater than $m$. There are inclusion-minimal apolar schemes of length
$$
2^{mk}+(2+m(m-1))^k-2
$$
for which the face dimension remains at least $k(m-1)$ after arbitrary anchor denominators and arbitrary common invertible non-anchor basis changes within every copy. These lengths approach Boolean length in ratio because $2+m(m-1)<2^m$ for $m\ge4$.

For one copy define
$$
B_b=K[v_1,\ldots,v_m]/
(v_i v_j\ (i\ne j),\ v_i^{m+1},\ v_i^m-v_1^m).
$$
This is standard graded, has length $2+m(m-1)$, and its socle is the common span of the powers $v_i^m$. Its top functional $\psi_b$ sends each $v_i^m$ to one. Its tensor product $B=\bigotimes_b B_b$ has socle line spanned by the product of the block tops. Form the fiber product of $A_0$ and $B$ over $K$ and quotient by the difference of their top elements. In copy $b$ use $z_{bj}$ in all rows except the last, and $z_{bj}+v_{bj}$ in the last. A visible row word uses at most one $B_b$ variable per copy, so no word detects the $B$ top. The Boolean functional gives the target on every visible word. The listed coordinates generate the algebra and its socle is the common top, so the scheme is inclusion-minimal among apolar subschemes. The length counts first gluing the residues and then identifying the tops.

Apply an arbitrary invertible $m$-dimensional change of non-anchor basis within each copy. Anchor denominators have no effect on degree-$D$ products. For every degree profile of $m$ labels in each copy, compare the product with all those labels taken in the last rows with the same product taken in fixed nonlast rows. Both hidden monomials have the same weight. Their difference lies in the common socle and is evaluated by $\bigotimes_b\psi_b$, since the Boolean part cancels. Thus the weight of every nonzero $B$-coefficient belongs to the support of every evaluator.

In the new basis the single-block coefficient support equals the support of a Fermat form $\sum_{j=1}^m L_j(X)^m$ with $L_j$ linearly independent. Apply $\psi_b$ to the $m$-th power of the linear combination of the new variables with coefficients $X_1,\ldots,X_m$. The multinomial factors are nonzero by the characteristic assumption.

**Claim.** For every smooth degree-$m$ form in $m\ge3$ variables, the all-ones vector belongs to the interior of the weight polytope relative to the full degree-$m$ hyperplane.

If not, a nonzero real weight vector $a$ with $\sum_i a_i=0$ gives nonnegative weight to every monomial in the form. Reorder the coordinates so that $a_1=\min_i a_i<0$. Then $X_1^m$ is absent. Smoothness at the first coordinate point forces a monomial $X_1^{m-1}X_j$, whose weight must be nonnegative. The inequality $a_j\ge-(m-1)a_1$ and the sum of the weights force $a_j=-(m-1)a_1$ and all other weights equal to $a_1$. Every surviving monomial is then divisible by $X_j$. Such a form is singular because the hyperplane $X_j=0$ meets the degree-$(m-1)$ factor over the algebraically closed field, and the gradient vanishes there.

The transformed Fermat form is smooth by the characteristic assumption. The Cartesian product of the block weight polytopes therefore contains $w_0$ in its relative interior and has dimension $k(m-1)$. This product lies in the weight polytope of every evaluator. Any face of the latter polytope that contains a relative-interior point of the product must contain the whole product, by the defining line-segment property of faces. This proves the bound.

The examples concern changes within the supplied scheme. In both cases a different scheme, the Boolean scheme, already gives a shorter invariant replacement.
## A full-dimensional face even after changing common non-anchor bases

Assume $n\ge5$ and $k\ge2$. In every characteristic there are inclusion-minimal apolar schemes of length at most
$$
2^{mk}+(2+m(m-1))^k-2+k(D-1)
$$
for which the face dimension remains $D-1$ after arbitrary anchor denominators and arbitrary common invertible non-anchor basis changes within every copy. These lengths approach Boolean length in ratio because $2+m(m-1)<2^m$ for $m\ge4$.

For one copy define
$$
B_b=K[v_1,\ldots,v_m]/
(v_i v_j\ (i\ne j),\ v_i^{m+1},\ v_i^m-v_1^m).
$$
This is standard graded, has length $2+m(m-1)$, and its socle is the common span of the powers $v_i^m$. Its top functional $\psi_b$ sends each $v_i^m$ to one. Its tensor product $B=\bigotimes_b B_b$ has socle line spanned by the product of the block tops. Form the fiber product over $K$ of $A_0$, $B$, and $k$ chains $K[w_b]/(w_b^{D+1})$, and identify all their top elements with $y$. In copy $b$ use $z_{bj}$ in all rows except the last. In that row use $z_{bj}+v_{bj}$, adding $w_b$ to one designated non-anchor coordinate. A visible row word uses at most one $B_b$ variable per copy and at most one $w_b$ for each chain. Thus it sees only the Boolean top. Take the subalgebra generated by the listed coordinates and give it the restricted top functional. Then quotient by the radical of the restricted pairing $(a,a')\mapsto\phi(aa')$. This yields a standard-graded local Gorenstein evaluation algebra of length at most the displayed length. It retains all products compared below, since their values on the top functional are unchanged. It is inclusion-minimal: the visible permutation monomial still spans its socle, as its degree is $D$ and its evaluation is one. Thus every nonzero ideal of the quotient meets that visible socle line. Its length is at least $2^D$ because all nonlast-row coordinates still generate a Boolean subalgebra and its top survives. The actual length is thus asymptotic to $2^D$ for fixed $n$.

Apply an arbitrary invertible $m$-dimensional change of non-anchor basis within each copy. Anchor denominators have no effect on degree-$D$ products. For every degree profile of $m$ labels in each copy, compare the product with all those labels taken in the last rows with the same product taken in fixed nonlast rows. Both monomials have the same weight. Their difference evaluates by $\bigotimes_b\psi_b$, since the Boolean part cancels and mixed products from two or more chain factors vanish. The resulting algebra element is the corresponding scalar times the common socle. Thus the weight of every nonzero $B$-coefficient belongs to every evaluator's support.

**Claim.** For every basis of $K^m$ with $m\ge3$, the weight support of the diagonal symmetric $m$-linear form
$$
F(u_1,\ldots,u_m)=\sum_{j=1}^m\prod_{\ell=1}^m (u_\ell)_j
$$
contains $\mathbf 1_m$ in the interior of its convex hull relative to the full degree-$m$ hyperplane.

If not, a nonzero real weight vector $a$ with $\sum_i a_i=0$ gives nonnegative weight to all supported monomials in that basis. Order the basis $v_i$ so that $a_1=\min_i a_i<0$. The functional $F(v_1,\ldots,v_1,\cdot)$ is nonzero, because in standard coordinates it is represented by the vector with entries $(v_1)_j^{m-1}$. Thus some $v_j$ gives a supported monomial with weight $(m-1)a_1+a_j\ge0$. Since all other weights are at least $a_1$ and their sum is $-a_j$, they are all equal to $a_1$.

Let $U$ be the span of those $m-1$ low-weight basis vectors. Every product of $m$ low weights is negative, so $F$ vanishes identically on $U^m$. Consequently for every $u\in U$, its componentwise $(m-1)$-st power belongs to the one-dimensional ordinary annihilator of $U$. Choose a nonzero $u\in U$ with its $t$-th coordinate nonzero and a nonzero $u'\in U$ whose $t$-th coordinate is zero. The latter exists because $\dim U=m-1\ge2$. Their componentwise powers are linearly independent, a contradiction. This proves the claim in every characteristic.

The support forced by $B$ is the Cartesian product of these block weight supports, so the convex hull contains $w_0$ in its relative interior and has dimension $k(m-1)$. Each chain gives an additional forced weight supported in just one copy. Indeed the chain coefficient vector in that copy's last row remains nonzero after an invertible basis change. Choose a coordinate with coefficient $c_b\ne0$. Its $D$-th power minus the corresponding nonlast-row power is $c_b^D y$: the $B_b$ contribution vanishes because $D>m$, and the Boolean parts cancel. Thus the pure weight $D e_{b,j_b}$ for this chosen label also survives.

A supporting functional of a face containing $w_0$ must be constant across the labels of each copy, since that face contains the entire product of the block polytopes. Write its copy constants as $d_b$. Its score on $w_0$ is $m\sum_b d_b$ and its score on the forced pure weight in copy $b$ is $Dd_b$. The average of the latter scores is the former. Since all scores are on the same side of the supporting level, equality of the average forces every $d_b$ to coincide. This leaves only the trivial functional on the total degree hyperplane. The minimal target face therefore has full dimension $D-1$.

The examples concern changes within the supplied scheme. In both cases a different scheme, the Boolean scheme, already gives a shorter invariant replacement.
