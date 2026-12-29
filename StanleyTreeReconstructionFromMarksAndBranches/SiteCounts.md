# Reading two repeated leaf counts through collisions of orders

Attach $a-1$ or $b-1$ leaves at each vertex of a tree $K$ of order at least two, with $a,b\ge2$ distinct. Denote the numbers of sites by $N,h$ respectively and call the latter sites marked. Write $T$ for the resulting tree.

**Theorem.** The ordinary chromatic symmetric function of $T$ determines the spanning-forest polynomial of $K$ recording both site counts in every component in these ranges.

* $b>a$ and $h\le2a-2$.
* $b\ge a+2$ and $h=2a-1$.
* $b<a$ and $h\le2a-r-1$, where $r$ is the least positive integer for which $(a-b)r$ is a nonnegative integer combination of $a-1$ and $a$.

One can interchange the two kinds throughout. In the third case $r\le a-1$, so $h\le a$ always works. There is no bound on $N$. Rivals need no specified core or leaf counts. Reconstruction from that polynomial is a separate step, for example by [three arms](Triple.md), [several arms](Arms.md) or [two marks](../StanleyTreeMethods/TwoMarks.md).

For instance take $b=2a$ and up to $2a-1$ marked sites. One marked site with its leaves has the same order as two ordinary sites with theirs. The proof uses forests in which leaves detach to recover both counts.

## Linear forms

Write $U_T$ for the sum over edge subsets with a factor $x_s$ per component of order $s$. [Stanley's formula](https://doi.org/10.1006/aima.1995.1020) recovers it by removing the sign $(-1)^{|T|-k}$ from the power-sum coefficient at a partition with $k$ parts. The singleton edge splits count the leaves since $|T|>2$. Thus the nonleaf core order $N+h$ is known. Every nonsingleton component uses at least one core vertex. A forest of $N+h$ nonsingleton components and no singletons keeps all leaf edges and cuts all core edges. Its existence forces each core site in a rival to have a leaf. Its indices recover the site orders.

For a core component with $i$ ordinary and $j$ marked sites put $w=ai+bj$ and $l=w-i-j$. Its contribution at fixed core edges is

$$
G_{i,j}=\sum_{d=0}^l\binom ld x_{w-d}x_1^d
$$

by choosing which leaves to detach. Keep the part with $w-d\ge2$ and specialize $x_1=1$, obtaining a linear form $H_{i,j}$ in $x_2,x_3,\ldots$.

For fixed component count $k$, product independence over multisets of $k$ nonzero pairs summing to $(N,h)$ suffices. Start at $k=N+h$ and descend. Subtract the known higher-component terms using the full $G$ substitution. The part of degree $k$ in variables of index at least two, evaluated at $x_1=1$, gives the desired combination of products of $H$. This is the [core extraction argument](../StanleyTreeMethods/Core.md). The individual forms can have linear relations.

## A basis

Identify linear forms with polynomials in $t$ modulo the **linear span** of $1,t$ by sending $x_s$ to $t^s$. Products of forms still belong to the symmetric algebra of this space. We never test product independence by multiplying the univariate images.

Put $y=1+t$, $A=(y-1)y^{a-1}$ and $B=(y-1)y^{b-1}$. The form $H_{i,j}$ corresponds to $A^iB^j$. Before projection every nonempty monomial vanishes at both $t=0$ and $t=-1$, so the quotient loses no information on their span.

The extension $\mathbb Q(y)/\mathbb Q(A)$ has degree $a$ by irreducibility of $y^a-y^{a-1}-A$, using the linear occurrence of $A$ with unit coefficient and Gauss's lemma. Also $B$ generates this extension. A conjugate $y'$ with the same $A,B$ has $y'=\zeta y$ for a root of unity by $B/A=y^{b-a}$. Equality of $(y'-1)(y')^{a-1}$ and $(y-1)y^{a-1}$ forces $\zeta^a=\zeta^{a-1}=1$ by transcendence.

Let $F(Z)=\prod_{\alpha=1}^a(Z-B_\alpha)$ for the conjugates of $B$. Its coefficients are in $\mathbb Q[A]$ by symmetry in the roots $y_\alpha$ of $y^a-y^{a-1}-A$. It is monic and $F(Z)|_{A=0}=Z^a$. Reduction of $B^j$ by $F$ therefore uses polynomial coefficients in $A$ with no scalar constant monomial for $j>0$. The forms

$$
H_{i,d},\qquad i\ge0,\quad 0\le d<a,\quad i+d>0
$$

are a basis of the span by the field degree and the two vanishing evaluations. Call $d$ their index.

## A high index survives reduction

Set $r=1$ for $b>a$ and use the stated $r$ otherwise. For any $j\ge a$ some index in the remainder of $B^j$ is at least $a-r$. Let $H_s^*$ be the complete homogeneous symmetric function of degree $s$ in the $B_\alpha$. The coefficient of $Z^{a-1}$ in the remainder of $Z^{a-1+s}$ modulo $F$ is $H_s^*$, by the recurrence from $F$ with initial value one at $s=0$ and zero for the $a-1$ preceding powers.

For $b>a$, specialize $A=1$. Then $B_\alpha=y_\alpha^{b-a}$. All positive-degree power sums of the $y_\alpha$ are positive by

$$
\sum_{j\ge1}\frac{\sum_\alpha y_\alpha^j}{j}z^j
=-\log(1-z-z^a).
$$

Thus all positive-degree power sums of $B_\alpha$ are positive, as are their complete homogeneous functions by exponentiation of the corresponding series.

For $b<a$, specialize $A=(-1)^a$ and put $u_\alpha=-1/y_\alpha$. Then $\prod_\alpha(1-u_\alpha z)=1-z^{a-1}-z^a$ by the defining polynomial of $y_\alpha$. Also $B_\alpha=(-1)^b u_\alpha^{a-b}$. The same logarithmic expansion shows the power sums of $(-1)^b B_\alpha$ are nonnegative and the one of degree $r$ is positive. Exponentiating gives a positive coefficient at every positive multiple of $r$. The common sign change affects only the sign in each degree.

In both cases $H_s^*$ is nonzero for positive multiples of $r$. Choose $0\le v<r$ so that $j+v-a+1$ is such a multiple. Multiplying the remainder by $B^v$ and reducing gives a nonzero coefficient at index $a-1$. A remainder supported strictly below $a-r$ could not do this.

## Independence of products

Assume $h\le2a-r-1$. Products without any $j\ge a$ are distinct basis monomials of index sum $h$. All others have exactly one factor with $j\ge a$, and reduce to index sum strictly smaller than $h$. Thus all coefficients of the first kind in a relation vanish.

In the second kind the remaining factors together have index sum at most $h-a<a-r$. Keep just output monomials having a factor of index at least $a-r$. This factor is unique and must come from the exceptional reduction. The other factors give their original pairs exactly. Subtract these pairs from $(N,h)$ to recover the last pair. Different input products thus have disjoint supports on this projection, each nonzero by the preceding paragraph. This proves independence.

## The extra site

Suppose $b\ge a+2$ and $h=2a-1$. Give a basis factor $H_{i,d}$ total degree $i+d$ for this paragraph. For $j\ge a$ the reduction of $B^j$ has just one term of lowest total degree, namely $A^{j-a+1}B^{a-1}$. Indeed with $c=b-a$ one has $B_\alpha=A y_\alpha^c$. At $A=0$ the list $y_\alpha^c$ consists of one unit and $a-1$ zeros. The lowest total-degree part of $F(Z)$ is therefore $Z^a-AZ^{a-1}$. Repeated reduction proves the claim.

In a relation the products without a large index vanish as before. Take degree $N+h$ in the remaining products. Each output has one distinguished factor of index $a-1$ from reduction. If this index is unique the original product is forced. The only possible ambiguity comes from original indices $a,a-1$ with all others zero. Fix the other factors for the moment and let $M$ be the remaining ordinary count.

If $c\ge a$ the coefficient of $B^{a-1}$ in the reduction of $B^a$ is $p(A)=A\sum_\alpha y_\alpha^c$, with at least two nonzero powers. Indeed in degree $c$ the series $-\log(1-z-Az^a)$ has a nonzero constant and linear term in $A$. Project to two index-$a-1$ factors, now using all degrees. Encode such a pair with ordinary counts $i,j$ by $u^iv^j+u^jv^i$, an injective linear encoding including the diagonal. The relation becomes

$$
p(u)R(u,v)+p(v)R(v,u)=0,\qquad R(u,v)=\sum_{i=0}^M c_i u^iv^{M-i}.
$$

Two distinct powers $s$ in $p$ give two equations $u^sR(u,v)+v^sR(v,u)=0$ by total degree. Their determinant is nonzero, forcing all $c_i=0$.

If $2\le c<a$, put $l=\lceil a/c\rceil$, so $2\le l\le a-1$. The power sums of $y_\alpha^c$ through degree $l-1$ are one, while the one in degree $l$ differs from one by the same logarithmic series. By Newton's identities their elementary function of degree $l$ is nonzero, since the comparison list $(1,0,\ldots,0)$ has that function zero. Hence the reduction of $B^a$ has a nonzero coefficient at index $a-l$ strictly between zero and $a-1$. Project to that index and a single index $a-1$. The latter gives the untouched factor, so the missing original pair is forced and every coefficient vanishes.

## An actual obstruction to this extraction method

For $b=a+1$ the identity $B^a=AB^{a-1}+A^{a+1}$ gives

$$
H_{i,a}=H_{i+1,a-1}+H_{i+a+1,0}.
$$

Choose three distinct nonnegative integers $i$. Form a three-row matrix with one row per $i$ and the three displayed forms as its columns. Its determinant vanishes, although the six formal products are distinct and all have the same totals $(\sum i+a+2,2a-1)$. This dependence holds even for the full $G$ substitution. Indeed the row identity becomes $G_{i,a}=x_1G_{i+1,a-1}+G_{i+a+1,0}$ by homogenizing the weights. No linear term in $t$ was lost, since the smallest power in any of the three polynomials is at least two. Thus the ambiguity persists before taking large-variable parts.

This gives a sharp boundary for uniform product independence in this direction. The six signed terms need not be a difference of two forest polynomials of actual trees. It gives no counterexample to Stanley's conjecture. The uniform decoration in [Orellana and Tomba](https://arxiv.org/abs/2611.18940) supplies only one kind of site, so this extraction alone cannot settle their equivalent case.

## A second transfer using the joint distribution of degree and order

A different consequence allows arbitrarily many leaf counts and does not require full forest extraction. Let $T$ be any proper tree with at least two nonleaf vertices. For a vertex of the core $K$, let $w$ be one plus its attached leaf count and $d$ its degree **in the core**.

**Theorem.** Choose two occurrences in the multiset of pairs $(w,d)$. Suppose that for any two submultisets of the same cardinality, total weight and total degree, their numbers of chosen occurrences agree. Then the ordinary chromatic symmetric function distinguishes $T$ from all trees.

For instance suppose every core vertex satisfies $w+d\equiv0\pmod 3$ except for two satisfying $w+d\equiv1\pmod 3$. These two sites can be detected together by the residue. The theorem allows them to be arbitrarily far apart. The test on singletons forces equal pairs to be selected alike.

**Proof.** We recall the [two-color extraction for proper trees](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/proper-diameter-six/). The core size $n$ and properness are already known. For any fixed core forest the contribution of a block with cardinality $j$ and weight $w$ after the triangular substitution
$x_i\mapsto\sum_{l=0}^{i-1}(-1)^l\binom{i-1}l x_1^l x_{i-l}$
is

$$
\sum_{l=0}^{j-1}(-1)^l\binom{j-1}l x_1^l x_{w-l}.
$$

This follows from the coefficient identity $(1-t)^{w-1}(1+t/(1-t))^{w-j}=(1-t)^{j-1}$. All residual indices are at least two. Set $x_1=-z$ and $x_i=A t^i+B$ for $i\ge2$. For the coefficient of $A^rB^s$, choose red and blue blocks, $r$ and $s$ respectively. If the red union has size $i$ and weight $m$, its contribution divided by $(1+z)^{n-r-s}$ is

$$
t^m\left(\frac{1+z/t}{1+z}\right)^{i-r}.
$$

These two base variables are algebraically independent since $u=(1+z/t)/(1+z)$ gives $z=t(1-u)/(tu-1)$. Thus the numbers are known for each $i,m,r,s$. A red vertex set inducing $e$ edges with $f$ edges on its complement contributes $\binom{e}{i-r}\binom f{n-i-s}$. The two triangular binomial inversions recover the counts for every $i,m,e,f$. In particular the individual pairs are recovered from singletons. The boundary is $n-1-e-f$ and the degree sum is twice $e$ plus that boundary.

The hypothesis now supplies the number of chosen sites in each recorded subset type. Apply [the induced-subset two-site proof](../StanleyUnmarked/Degrees.md), retaining weight as an extra variable. Explicitly, weight every set $S$ there by an additional $t^{\sum_{v\in S}w_v}$. The product rules for disjoint, adjacent and overlapping intervals are unchanged, because overlaps on the two sides are counted twice. In particular the product of the two one-site connected sums is still $F-J+(L-1)z^2W+WI$ in that proof's notation. The correction $J$ uses the same extra variable in its sums over each off-path branch. All these sums are known once the branches have been factored out of the two-site sum $W$.

To check that step, a rooted connected sum satisfies $S_H=y t^{w_{\rm root}}\prod_D(z+S_D)$. Each child factor is Eisenstein at $z$ in the cardinality variable $y$ over $\mathbb Q(t)[z]$ and is normalized to constant coefficient $z$. Thus the factors reveal the weighted child trees recursively and the remaining monomial gives the root weight. The least cardinality in $W$ gives $L$, the path order. The two recovered one-site sums each become a rooted sum on adding $W$, and either reconstructs the weighted core. Restoring its leaves concludes the proof.
