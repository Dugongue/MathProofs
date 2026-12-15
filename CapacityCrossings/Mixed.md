# How many Shannon capacities can a fixed set of graphs generate?

Let $G_1,\ldots,G_d$ be a fixed list of finite nonempty graphs. Starting with these graphs and one vertex, allow strong products and substitution into any finite nonempty perfect graph. Substitution replaces each vertex by a graph, completely joining two blocks when their template vertices are adjacent and leaving them separate otherwise. In particular we allow disjoint unions and complete joins. Denote this family by $\mathcal C$.

Write $\Theta$ for Shannon capacity in multiplicative units. Let $D(N)$ count the different capacities of graphs in $\mathcal C$ of order at most $N$. Let $B(N)$ count the different capacities at most $N$ in the same family, with **no restriction on order**. All logarithms are natural. Constants may depend on the fixed list.

## 1. Results

**Theorem A.** Always

$$
D(N)\le B(N)\le\exp\!\big(O((\log N)^{d+1})\big).
$$

In particular the values are locally finite. The following conditions are equivalent.

1. $D(N)$ is polynomially bounded.
2. $B(N)$ is polynomially bounded.
3. Each $\Theta(G_i)$ is algebraic and
$$
\Theta(G_1\boxtimes\cdots\boxtimes G_d)=\prod_i\Theta(G_i).
$$

Whenever condition 3 fails, $D(N)\ge\exp(c(\log N)^2)$ for some $c>0$ and all sufficiently large $N$. Thus even if every graph capacity is algebraic, the failure of multiplicativity alone forces superpolynomial growth. This lower bound needs only products, disjoint unions and one join.

For sharper results write $G^a=\boxtimes_i G_i^{\boxtimes a_i}$, with empty product one vertex. Extend $h(a)=\log\Theta(G^a)$ by homogeneity and continuity from integer vectors to the nonnegative orthant. Define the region of admissible log prices

$$
K=\{w\in\mathbb R^d:w\cdot x\ge h(x)\text{ for every }x\ge0\}.
$$

In Theorem B assume $h$ is piecewise linear with finitely many pieces, equivalently $K$ is polyhedral. Consider its nonempty faces $F$ on which a strictly positive linear functional attains its minimum, taking the full minimizer face for each functional. Write $T_F$ for the vector space parallel to the affine hull of $F$ and define

$$
k_F=\dim T_F,\quad
\Lambda_F=\{a\in\mathbb Z^d:a\perp T_F\},\quad
r_F=d-\operatorname{rank}_{\mathbb Z}\Lambda_F,\quad
z_F=\operatorname{trdeg}_{\mathbb Q}\mathbb Q\big(e^{a\cdot w}:a\in\Lambda_F\big),\quad w\in F.
$$

The exponential constants do not depend on the choice of $w$. The number $r_F$ is the rational linear rank of the coordinate functions restricted to $T_F$. It satisfies $k_F\le r_F$, with equality for rational direction spaces.

**Theorem B.** Put $t_0=\max_F(k_F+z_F)$ and $t=\max_F(r_F+z_F)$. Unconditionally,

$$
\exp\!\big(c(\log N)^{1+t_0}\big)
\le D(N)\le B(N)\le
\exp\!\big(C(\log N)^{1+t}\big)
$$

for all sufficiently large $N$. The lower exponent can be replaced by $1+t$ under real Schanuel. This replacement is unconditional for $d\le2$, and also whenever $t_0=t$, in particular when all the direction spaces are rational.

For curved regions, Theorem C in Section 7 gives the unconditional exponent $1+k$ whenever the region of prices $\exp K$ is semialgebraic over the real algebraic numbers and its coordinatewise minimal points have dimension $k$.

**Two generators.** For a nonlinear piecewise affine profile $h(p,1-p)$ with finitely many pieces the two counts obey the following unconditional law.

* If every interior corner has rational $p$ and algebraic $\exp h(p,1-p)$, the logarithms of both counts have order $(\log N)^2$.
* If any interior corner fails either condition, the logarithms of both counts have order $(\log N)^3$.

Indeed the decreasing edges of $K$ correspond to these interior corners. On such an edge $k_F=1$. An irrational $p$ gives $r_F=2$, while a rational $p$ gives $r_F=1$ and $z_F$ is zero or one according as the exponential height is algebraic or transcendental. If all interior corners satisfy the first condition, every minimizing vertex lies on one of the indicated edges and its prices satisfy at least one nonconstant algebraic monomial equation, giving $z_F\le1$ there. If $h$ is linear, the only minimizing face is a single point and the exponent is one plus the transcendence degree of the two capacities.

**Corollary.** A bound of the form $D(N)\ge\exp(c(\log N)^{1+u})$ with $u>0$ gives at least $\exp(c'(\log N)^{1+u})$ distinct capacities on connected diameter-two graphs of order exactly $N$ sharing all the initial independence numbers through length $\lfloor c''(\log N)^{u/2}\rfloor$. Start at order at most $N/2$, omit the complete graphs, and pad with universal vertices adjacent also to each other. Replacing each universal letter by any old letter preserves distinctions in all powers, so all independence numbers are unchanged. This padding is allowed by perfect substitution. The first $L$ numbers have at most $N^{L(L+1)/2}$ possible lists. Pigeonholing proves the claim with sufficiently small positive constants.

## 2. The minimization formula

We include a proof to specify exactly which graph properties are needed. For background see [Zuiddam](https://arxiv.org/abs/1807.00169) and [Vrana](https://arxiv.org/abs/1903.01857).

A code on a graph is an independent set, and in a strong product two words are distinguished by distinct nonadjacent symbols in some coordinate. Concatenation and repetition give $\Theta(X)=\lim_n\alpha(X^{\boxtimes n})^{1/n}=\sup_n\alpha(X^{\boxtimes n})^{1/n}$. Here $\alpha$ denotes independence number. We suppress product symbols in powers below.

The function $h$ is homogeneous on integer multiples and superadditive. Adding one copy of $G_i$ changes $h$ by between zero and $\log v_i$, with $v_i=|V(G_i)|$, by fixing the extra letters or partitioning a code according to them. These facts give the asserted continuous homogeneous extension, which is concave. The same coordinate bounds apply to $\log\alpha(G^a)$. Hence, for nonnegative integer vectors with $a(n)/n\to x$,

$$
n^{-1}\log\alpha(G^{a(n)})\to h(x).
$$

For rational $x$ this follows by repeating a fixed product and allowing sublinear rounding. Approximate general $x$ by rational vectors.

For any $x\ge0$ we have $h(x)=\min_{w\in K}w\cdot x$. At an interior point take an affine supporting majorant of $h$. Homogeneity makes the constant zero and the coordinate bounds put its slopes in the box $0\le w_i\le\log v_i$. Boundary points follow by compactness. Moreover truncating any $w\in K$ at these upper limits preserves membership, by first setting the corresponding coordinates of $x$ to zero and then using the coordinate bounds.

Assign a price $e^{w_i}$ to each generator and one to a single vertex. Multiply at products. At each substitution use the maximum, over independent sets of the template, of the sum of the corresponding child prices. Distributing over finite maxima gives the price $f_X(w)$ of the resulting expression $X$ as a maximum of nonzero polynomials $P(e^w)$ with nonnegative integer coefficients. Each polynomial describes an induced subgraph using disjoint union for addition and strong product for multiplication. We claim

$$
\Theta(X)=\min_{w\in K} f_X(w). \tag{1}
$$

For the upper bound first consider codes on a fixed list of typed generator positions allowing blanks. Each pair must still be distinguished in a position specified by both. Let $a(u)$ count specified positions by type in a word $u$. Then

$$
\sum_u e^{-w\cdot a(u)}\le1\qquad(w\in K).
$$

Indeed for a code of size $M$ with constant counts $a$, remove unused types and add blank slots so the layout has counts $ba$ for an integer $b\ge2$. Concatenate $n$ words and fill each resulting word's blanks in order by type with a maximum code on $G^{n(b-1)a}$. Distinctions between outer words are preserved. Thus $M^n\alpha(G^{n(b-1)a})\le\alpha(G^{nba})$. Taking roots yields $M\le e^{h(a)}$, also immediate for $a=0$. In the $n$-fold concatenation of a variable-count code there are polynomially many count classes, each with weighted sum at most one. Taking roots proves the inequality.

Independently in each substitution node of the unfolded expression tree choose a random clique of the template. Include child $j$ with probability its price divided by the node price. These marginals exist by [the perfect graph polytope theorem, Theorem 3.4](https://web.math.princeton.edu/~pds/papers/perfectprogress/paper.pdf#page=3) applied to the complement, since the marginals sum to at most one on every independent set. Retain a codeword when every visited substitution selects its chosen child. Products visit both children. Retained words are partial words on generator leaves. Distinctions still arise at common leaves because different selected children at a substitution are completely joined. The retention probability is $e^{w\cdot a(u)}/f_X(w)$ by cancellation. Taking expectations in the partial word inequality bounds code size by $f_X(w)$. Apply to all powers.

For the lower bound minimize at $w_0$, possible by truncation. The gradients of the active $\log P(e^w)$ at $w_0$ have a convex combination $x$ satisfying $x\cdot(w-w_0)\ge0$ for every $w\in K$. Indeed the maximum of their directional derivatives is nonnegative in every such direction. Apply bilinear minimax on the convex hull of the gradients and the compact set $\{w-w_0:w\in K,\ w_i\le\log v_i\}$. Coordinatewise nonnegativity of the gradients gives the result on the whole region. Hence $h(x)=x\cdot w_0$. By Carathéodory at most $d+1$ active polynomials are needed.

Use these active induced subgraphs in $n$ factors in the prescribed proportions up to bounded rounding. Put $T=f_X(w_0)$. In each factor independently sample a labeled term of exponent $a$ with probability $e^{w_0\cdot a}/T$, with multiplicities. Its mean exponent is the corresponding gradient. The product splits as a disjoint union over patterns, so with aggregate exponent $A$,

$$
\alpha(X^n)\ge T^n\,\mathbb E[\alpha(G^A)e^{-w_0\cdot A}].
$$

With probability tending to one $A/n$ is within $n^{-1/3}$ of $x$ coordinatewise by bounded variances. The bracket is $\exp(o(n))$ uniformly there, since a violating subsequence would contradict the mixed-product limit above. This proves (1). It also shows that selecting only the indicated $d+1$ or fewer polynomials preserves the minimum. Equivalently, their maximum of logarithms has the same supporting vector $x$.

## 3. Counting minima from above

Complete generators can be discarded. In every expression replacing one by a single vertex preserves capacity, since the replacement preserves distinctions and one can also select an original letter. Correspondingly its log price is fixed at zero at every coordinatewise minimal point, so its omission preserves the face parameters. If no generators remain, the values are just the positive integers.

Assume now all generators are noncomplete. The prices are at least two. At a minimum of value at most $N$, every polynomial in the maximum has total degree at most $\log_2 N$ and coefficient sum at most $N$. Thus there are at most $\exp(O((\log N)^{d+1}))$ choices for a polynomial. By (1) at most $d+1$ choices suffice to specify the capacity, proving the first bound of Theorem A.

In the polyhedral case choose a coordinatewise minimal minimizer by minimizing the coordinate sum among minimizers. The smallest face $F$ containing it is exposed by a strictly positive functional. In fact each coordinate must occur with positive coefficient in some active defining inequality, or that coordinate could be decreased slightly. Add all the active normals. Conversely every point in a face exposed by a strictly positive functional is coordinatewise minimal. All these faces are bounded by the box bounds.

Fix one such face. Write $k,r,z,\Lambda$ for its parameters. The subgroup $\Lambda$ of $\mathbb Z^d$ is saturated since a nonzero multiple annihilates $T_F$ only if the vector itself does. Thus a basis extends to an integral basis of $\mathbb Z^d$ by the elementary divisor theorem. Take the first $d-r$ vectors to be the basis of $\Lambda$. In these monomial coordinates each polynomial restricted to $F$ is a Laurent polynomial in $r$ varying quantities with coefficients in a fixed field generated by the $d-r$ constant positive monomial prices. All exponents are $O(\log N)$ in absolute value.

Each coefficient has at most $\exp(O((\log N)^{z+1}))$ possibilities. To see this, choose $z$ of the constants as a transcendence basis. The field generated by all the constants is finite over the resulting rational function field. Choose a linear basis starting with one. The multiplication matrices of the constants and their inverses have entries which become integer polynomials after multiplication by a common nonzero polynomial $Q$ with integer coefficients. Each monomial coefficient uses $O(\log N)$ such matrices. Use a common denominator $Q^L$ with $L=O(\log N)$ by inserting extra powers of $Q$ in numerators. Each basis coordinate in a sum of at most $N$ terms then has numerator of degree $O(\log N)$ with coefficient absolute sum at most $N^{O(1)}$. This follows by submultiplicativity of coefficient absolute sums and fixed matrix size. There are $O((1+\log N)^z)$ integer coefficients, as required.

There are $O((1+\log N)^r)$ varying monomials. Specifying at most $d+1$ such restricted polynomials and the face determines the capacity, since their maximum on the face has the original minimum. The number of faces is fixed. This proves the upper bound in Theorem B.

## 4. Polynomial growth or at least a quadratic logarithm

Write $\lambda_i=\Theta(G_i)$. If the product equality in Theorem A holds then $h(a)=\sum_i a_i\log\lambda_i$ everywhere. Indeed add the complementary exponents up to an equal multiplicity of all generators and use superadditivity in both comparisons. Thus $K$ has a least point $(\log\lambda_i)_i$. If the $\lambda_i$ are algebraic, the upper bound in Section 3 has $r=z=0$ and gives polynomial growth.

If some $\lambda_i$ is transcendental then distinct nonnegative integer polynomials in $G_i$ have distinct capacities by (1). Polynomials of degree $L$ with digits in $[0,2^L)$ have order at most $\exp(O(L))$ and give $\exp(\Omega(L^2))$ values after discarding zero.

Suppose now the product equality fails. In a sequence of partial products some step first gives strict supermultiplicativity, yielding graphs $A,B$ with $\Theta(AB)>\Theta(A)\Theta(B)$. Use just these two generators. The continuous concave profile $g(p)=\log\Theta(A^pB^{1-p})$ uses the homogeneous extension convention, and lies strictly above its endpoint chord at $1/2$. At $t_* =g(1)-g(0)$ the maximizers of $g(p)-pt_*$ are therefore interior. By compactness there is an interval around $t_*$ and a fixed $\epsilon>0$ such that all maximizers for $t$ in this interval are in $[\epsilon,1-\epsilon]$.

Choose a positive rational $a/b$ whose logarithm is in that interval. For large $L$ take
$$
t=\log(a/b)+(\log2)/L,\qquad
w_2=\max_p(g(p)-pt),\qquad w_1=w_2+t.
$$

Then $w=(w_1,w_2)$ is feasible and $(p,1-p)$ for a maximizer is a supporting normal pointing into $K$. Write $X=e^{w_1},Y=e^{w_2}$. At this point $b^L X^L=2a^L Y^L$. Use the expression

$$
P(X,Y)+M\max(b^L X^L,2a^L Y^L),\qquad
P(X,Y)=\sum_{i=0}^{L-1}c_i X^i Y^{L-i},\qquad 0\le c_i<2^L
$$

with integral digits, omitting a zero summand. Here and below a maximum is a complete join. Take $M$ a sufficiently large positive integer of size $\exp(O(L))$, uniformly in the digits. In log coordinates both active branches have the same added gradient $\nabla P$ of norm at most $\exp(O(L))$, since the prices stay bounded above. The two other gradient contributions are $S(1,0)$ and $S(0,1)$ with $S=ML b^L X^L$. Thus a convex combination of the gradients is a positive multiple of $(p,1-p)$, by taking $M$ so that $\|\nabla P\|/S$ is sufficiently small relative to $\epsilon$. The supporting inequality for convex functions proves minimality at $w$.

All digit choices give distinct values there. After factoring $Y^L$ the powers of $(a/b)2^{1/L}$ through degree $L-1$ are rationally independent by Eisenstein's criterion. The graph expressions have order $\exp(O(L))$, since the multiplicity $M$ can be put inside both join blocks in the price formula. This proves the remaining assertion of Theorem A by taking $L$ proportional to $\log N$.

## 5. Fixing prices on a face

Return to a polyhedral $K$. Fix a face $F$ as in Theorem B and let $k,r,z$ be its parameters. Permute coordinates so that $w_1,\ldots,w_k$ are free affine coordinates on $F$. In a relative interior neighborhood these variables range over an open box. Take fixed positive rationals $f_i$ whose log vector is inside the box. For arbitrarily large odd primes $L$ prescribe

$$
w_i=\log f_i+L^{-1}\log\ell_i\qquad(1\le i\le k),
$$

where the $\ell_i$ are distinct primes from a fixed finite list to be chosen below. These prescriptions give points in the relative interior for all sufficiently large $L$. When $k=0$ just take the vertex.

The prices $e^{w_i}$ with $i\le k$ have linearly independent monomials with exponents in $\{0,\ldots,L-1\}^k$ over the rationals. Indeed adjoin a primitive $L$th root of unity and then the $L$th roots of the $\ell_i$. The relative Galois group embeds in $(\mathbb Z/L)^k$ through the root multipliers. If the group were proper, a nonzero orthogonal vector with entries $a_i$ between zero and $L-1$ would give $\prod_i\ell_i^{a_i/L}$ in the cyclotomic field. Taking its field norm to the rationals and raising to $L$ shows $L\mid (L-1)a_i$ for every $i$, a contradiction. The extension thus has degree $L^k$ and the indicated monomials span it over the cyclotomic field, proving independence.

Suppose we have $b$ fixed integer vectors $u_j$ such that $e^{u_j\cdot w}$ are algebraically independent at the chosen point. They may have negative coordinates. Form a polynomial $P(e^w)$ with one digit in $\{0,\ldots,2^L-1\}$ for each exponent vector

$$
a_*+\sum_{i=1}^k n_i e_i+\sum_{j=1}^b m_j u_j,\qquad
0\le n_i,m_j<L ,
$$

where $e_i$ are coordinate vectors and $a_*$ is a common nonnegative integral shift of size $O(L)$ making every coordinate nonnegative. The values are distinct across all digit choices. Divide out the common shift, use algebraic independence over the algebraic numbers for the last $b$ prices, then the rational linear independence just proved for the first $k$. In particular there are no repeated exponent vectors. This gives $\exp(\Omega(L^{1+k+b}))$ values.

We must keep the minimizer at the chosen point despite all digit changes. Let $\mathcal N$ be the cone generated by the normals of the active lower inequalities at this relative interior point. Its span is $T_F^\perp$ and it contains a strictly positive vector $\nu$ in its relative interior, by summing the active normals. Rescale $\nu$ so all coordinates exceed two. With $e_0=0$ put

$$
a=\left\lfloor L\left(\nu-\frac1{k+1}\sum_{i=1}^k e_i\right)\right\rfloor
$$

coordinatewise. Adjoin to $P$ the term
$$
M\max_{0\le i\le k} C_i\exp((a+L e_i)\cdot w).
$$

Here the positive integers $C_i$ make all the terms equal before multiplication by $M$ at the chosen point. We need $C_i=C_0/(f_i^L\ell_i)$, so clearing denominators costs at most $\exp(O(L))$. Write $S$ for their common value. It is at least one.

There is a convex combination of the active gradients in log coordinates lying in $\mathcal N$. Indeed after division by $MLS$ the combinations have the form

$$
a/L+\sum_{i=1}^k \gamma_i e_i + \nabla P/(MLS),
\qquad \gamma_i\ge0,\quad \sum_{i=1}^k\gamma_i\le1 .
$$

The gradient is taken with respect to $w$. It is bounded by $\exp(O(L))$ since the prices stay in a bounded set. A common integer $M=\exp(O(L))$ can thus make the final perturbation tend to zero. Modulo $T_F^\perp$ the vectors $e_i$ for $1\le i\le k$ form a basis by the choice of coordinates. Hence there are $\gamma_i=1/(k+1)+o(1)$ making the vector lie in $T_F^\perp$. It tends to $\nu$, so lies in $\mathcal N$ for large $L$. This includes $k=0$ with no adjustment. By convexity the chosen point is a minimizer.

The expression is realized by one join and disjoint union of products, with order $\exp(O(L))$. The added price is the same for all digit choices, so all the capacities remain distinct. Taking as $u_j$ a selection of $z$ lattice vectors from $\Lambda_F$ giving algebraically independent constant prices proves the unconditional lower bound. For every sufficiently large $N$, Bertrand's postulate supplies an odd prime $L$ comparable to $\log N$ with the order bound at most $N$.

## 6. Irrational directions

First take $d=2$. The only case with $r>k$ is an edge with $k=1,r=2,z=0$. On it write $w_2=c+\beta w_1$ with $\beta$ irrational. Use four distinct primes $\ell$ in place of $\ell_1$ in Section 5. At least one corresponding $e^{w_2}$ is transcendental. Otherwise division by the first value and raising to $L$ makes all three $(\ell/\ell_{\rm first})^\beta$ algebraic. This contradicts the [six exponentials theorem](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/SurveyTrdceEllipt2006.pdf#page=4) applied to $1,\beta$ and the three rationally independent logarithms of prime ratios. Thus Section 5 works with $b=1$ on this edge unconditionally.

For arbitrary $d$ now assume **real Schanuel**, the real instance of the assertion in OpenAI, *Schanuel's conjecture*, December 11, 2026 edition. For $n$ rationally linearly independent real numbers, those numbers and their exponentials generate a field of transcendence degree at least $n$ over $\mathbb Q$.

Suppose $s=r-k>0$. Extend the first $k$ coordinate linear forms on $T_F$ by $s$ other coordinate linear forms giving a rational basis of the span of all coordinate forms. Reorder so these additional coordinates follow the first $k$. On the affine hull write

$$
w_{k+j}=c_j+\sum_{i=1}^k \beta_{ji} w_i\qquad(1\le j\le s).
$$

The $k$ coordinate row vectors in $\mathbb R^k$ and the $s$ rows of $\beta$ are rationally linearly independent by construction.

Let $E$ be the field generated over the real algebraic numbers by the $c_j,\beta_{ji},\log f_i$ and the $z$ independent constant prices chosen in Section 5. Its transcendence degree $e$ over $\mathbb Q$ is finite. Choose $m>e$. We can select $mk$ distinct primes $\ell_{ai}$ with logarithms algebraically independent over $E$. Indeed logarithms of any finite list of distinct primes are algebraically independent over the rationals by real Schanuel. Adjoining the fixed field $E$ loses at most $e$ degrees, so start with $mk+e$ primes and extract a basis of sufficient size.

For each sufficiently large prime $L$, use these primes in $m$ batches in Section 5, obtaining $m$ points $w^{(a)}$. The $m(k+s)$ numbers $w_i^{(a)}$ for $1\le i\le k+s$ are rationally linearly independent. In a putative relation compare the coefficients of the independent prime logarithms over $E$. Within each batch we obtain a rational relation among the $k+s$ row vectors just described, forcing all coefficients to vanish.

Real Schanuel gives at least $m(k+s)$ degrees of transcendence among these numbers and their exponentials. The numbers themselves lie in the field obtained by adjoining the $mk$ prime logarithms to $E$, and the first $k$ exponentials in each batch are algebraic. Thus the other $ms$ exponentials together contribute at least $ms-e$ degrees over $E$. If in each batch its $s$ additional prices were algebraically dependent over $E$, their total contribution would be at most $m(s-1)<ms-e$. At least one batch supplies $s$ prices independent over $E$. Together with the $z$ independent constant prices these give $b=s+z$ in Section 5. The list of primes is fixed independently of $L$. This proves the asserted exponent $1+k+s+z=1+r+z$ and finishes Theorem B.

## 7. Curved semialgebraic regions

**Theorem C.** No polyhedrality is needed if $X=\exp K$ is semialgebraic over the real algebraic numbers. Let $k$ be the real dimension of its set of coordinatewise minimal points. Then unconditionally

$$
\log D(N)\asymp\log B(N)\asymp(\log N)^{1+k}.
$$

Every capacity in this class is algebraic. If only semialgebraicity over the reals is assumed, the lower bound still holds.

We use real closed field elimination and the standard dimension, fiber and differentiable cell theorems for semialgebraic sets, as in [Coste, An Introduction to O-minimal Geometry](https://arxiv.org/abs/2611.32426). Write $Y$ for the minimal set. It is semialgebraic in the same field of definition, since minimality uses only order and quantifiers. Equation (1) proves algebraicity under the algebraic data hypothesis by specifying the attained minimum over $X$ in the ordered field. All minima may be taken in $Y$ by truncation and minimization of the coordinate sum.

For the count from above, every projection of $Y$ onto $k+1$ coordinates has empty interior. It therefore satisfies a nonzero rational polynomial equation in those coordinates. Indeed write the projection by a quantifier-free formula with algebraic coefficients. At each point a nonzero polynomial in the formula must vanish, since otherwise all signs persist in a neighborhood. Take the product of these polynomials and then its field norm to clear algebraic coefficients.

Choose positive integral weights on the variables making each of these finitely many equations have a unique leading monomial by weight. Use these equations to replace any monomial divisible by one of the leading monomials, reducing weight by at least one along every branch. For inputs of degree $O(\log N)$ this takes $O(\log N)$ parallel stages. Clear a common fixed integer denominator per stage. The resulting numerator has coefficient absolute sum at most $N^{O(1)}$ since each step costs a constant factor. The remaining monomials have weight $O(\log N)$ and at most $k$ exponents above a fixed bound, since otherwise one of the leading monomials divides them. Hence $O((1+\log N)^k)$ monomials suffice. Counting their integer coefficients for the bounded number of supporting polynomials in (1) proves the upper bound.

For the lower bound, consider the pairs $(x,p)$ with $x\in X$, $p$ strictly positive and

$$
p\cdot(w-\log x)\ge0\qquad(w\in K).
$$

Their set $\mathcal I$ is semialgebraic. Indeed this inequality is equivalent to $\sum_i p_i(x'_i/x_i-1)\ge0$ for all $x'\in X$. One implication follows from $e^a\ge1+a$ and the other by differentiating along the log segment from $x$ to $x'$.

The set $Y_+$ of first coordinates in $\mathcal I$ is dense in $Y$. To see this, for $w_0\in\log Y$ minimize

$$
\max_i(w_i-w_{0i})+\epsilon\sum_i w_i
$$

on $K$. A positive supporting normal exists at each minimizer by the same directional derivative argument as in Section 2. The minimizers stay in the truncation box and converge to $w_0$ as $\epsilon$ decreases to zero by coordinatewise minimality. Thus $\dim Y_+=k$.

Every nonempty relatively open semialgebraic part of $\mathcal I$ has dimension $d$. In fact the semialgebraic map $(x,p)\mapsto x-p$ is a homeomorphism onto an open set. For any $y\in\mathbb R^d$ minimize $\sum_i e^{w_i}-y\cdot w$ over $K$. Strict convexity gives a unique minimizer. Exponential growth and lower coordinate bounds give compact sublevel sets locally uniformly in $y$, so the solution varies continuously. Its exponential $x$ satisfies the first-order inequality with $p=x-y$. Positivity of $p$ cuts out an open set of $y$ and gives precisely the claimed inverse.

Choose a relatively open smooth patch of $Y_+$ of dimension $k$ with the first $k$ coordinates, after reordering, as local coordinates. Shrink it so this projection is a diffeomorphism onto an open set. At each point the normals $p$ in the fiber annihilate the tangent of this patch in log coordinates, so span at most $d-k$ dimensions. They form a convex cone without zero. The fiber dimension theorem and the preceding open-set assertion give a subpatch on which the fibers have dimension $d-k$. On it there are $d-k$ independent positive normals $p_j$ whose columns together with $e_1,\ldots,e_k$ give an invertible matrix, since the first $k$ coordinates parametrize the tangent.

After shrinking again one may require the normal entries to lie between $1/M$ and $M$ and the absolute determinant to exceed $1/M$ for a fixed $M$. Indeed the sets admitting such choices are semialgebraic and their countable union over positive integers $M$ covers the subpatch. At least one has interior, since lower-dimensional semialgebraic sets have measure zero in the chart.

Prescribe the free prices $x_i=f_i\ell_i^{1/L}$ inside this open coordinate region as in Section 5. Repeat the construction there with $b=0$ and $\nu$ a sufficiently large fixed multiple of the sum of the chosen normals at the point. The bounds just obtained ensure that $\nu$ stays bounded with entries above two. In the convex combination of gradients, express the rounding and digit perturbation in the basis of normals and free coordinate vectors. The coefficients tend uniformly to zero by the determinant bound. Adjust the $k$ free coefficients as before, leaving a strictly positive combination of the normals. Thus each digit choice is still minimized at the prescribed point. The $L^k$ independent monomials give the required lower bound. This proves Theorem C.

The results concern a fixed finite generating list. They do not bound how capacities accumulate when the generating graphs themselves are allowed to vary with $N$.
