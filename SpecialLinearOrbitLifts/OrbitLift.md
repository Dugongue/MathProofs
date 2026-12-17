# One scalar for the actual special-linear orbit

Over the complex numbers every general-linear tensor orbit admits a single scalar coordinate separating its special-linear orbits, including on the null cone. The coordinate can be chosen by a **common finite stratification of the entire tensor space**. Locally on each stratum it is a ratio of homogeneous polynomials with nonvanishing denominator. Its weight is the exact order of the scalar stabilizer whenever that order is finite.

The key bound is intrinsic. If the affine special-linear orbit closure has degree $D$ and the scalar stabilizer has order $p$, two homogeneous degrees $d,d+p\le 2D^2$ already have a nonzero common matrix coefficient on the orbit. The least positive gap giving such a coincidence is exactly $p$. This statement also holds for other connected linear algebraic groups.

## 1. The orbit coordinate

Let $V=\bigotimes_{i=1}^k\mathbb C^{n_i}$, $G=\prod_i\mathrm{GL}_{n_i}$ and $H=\prod_i\mathrm{SL}_{n_i}$. For $x\in V$ write
$$
B_x=\{t\in\mathbb C^*:tx\in Hx\},\qquad
E_j(x)=\{h\mapsto F(hx): F\in\mathbb C[V]_j\}\subset\mathbb C[H],
$$
where the subscript denotes homogeneous degree and $E_0$ consists of constants. Every element of $G$ acts as a scalar times an element of $H$. The group $B_x$ is either $\mathbb C^*$ or $\mu_p$, the group of $p$th roots of unity. Indeed it is a constructible subgroup by the orbit condition, and an infinite constructible subgroup of the multiplicative line is cofinite and hence the full group.

**Theorem.** There is a finite partition into $G$-invariant locally closed pieces, each equipped with a regular function $c$ taking values in $\mathbb C^*$. On a piece with $B_x=\mathbb C^*$ take $c=1$. Otherwise the order $p$ is constant on the piece and
$$
c(thx)=t^p c(x)\qquad(t\ne0,\ h\in H).
$$
Consequently for all complex tensors of the given format,
$$
x\sim_H y\quad\Longleftrightarrow\quad x\sim_G y\text{ and }c(x)=c(y).
$$

The scalar is obtained from coefficient minors on a common list of degrees. No orbit representative or transport map enters its definition. A sufficient upper endpoint for that list is $2D_0^2$, where
$$
D_0=k^{\sum_i(n_i^2-1)}\prod_i n_i.
$$
This is a geometric statement about actual orbits. The number and size of the minors can be very large. It gives no polynomial-size reduction for the complexity question of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

## 2. A bounded pair of homogeneous degrees

For this section $H$ may be any connected complex linear algebraic group acting linearly on a finite-dimensional vector space. Put $Z=\overline{Hx}$ and $D=\deg Z$, using affine degree via projective closure.

**Lemma.** If $B_x=\mathbb C^*$ then distinct degrees have zero intersection in the spaces $E_j(x)$. If $B_x=\mu_p$, then
$$
p=\min\{b-a:0\le a<b\le 2D^2,\ E_a(x)\cap E_b(x)\ne0\},\qquad p\le D .
$$

**Proof.** A common nonzero function in degrees $a,b$ gives forms agreeing on $Hx$ and nonzero at some point there. Scaling that point by any element of $B_x$ stays on the orbit, hence $t^{b-a}=1$ for all $t\in B_x$. This proves the first assertion and divisibility in the second. Assume from now on that $B_x$ is finite.

We use two geometric facts. First,
$$
\{t\in\mathbb C^*:tx\in Z\}=B_x .
$$
Indeed an algebraic group orbit is open in its closure. The boundary has smaller dimension, while the orbit of $tx$ has the same dimension as the orbit of $x$. Second, the polynomials of degree at most $D$ vanishing on $Z$ cut it out set-theoretically. To recall the projection argument, given an exterior point, pass to the projective closure of dimension $r$. A general linear space of codimension $r+1$ through that point misses the closure, by the incidence dimension bound. Project to $\mathbb P^{r+1}$ from a hyperplane of this space missing the point. The restriction to the closure is finite, since a positive-dimensional projective fibre would meet the center. The image is a hypersurface of degree at most $D$ by intersecting with a general line. Its pulled-back equation excludes the exterior point. In codimension one use the hypersurface itself. Dehomogenizing gives the assertion.

Take a basis $F_1,\ldots,F_s$ of these bounded equations, allowing inhomogeneous polynomials. For a variable point $z$ consider
$$
q_j(u;z)=F_j(uz).
$$
For $z=x$ their monic gcd is nonzero and has exactly $\mu_p$ as its nonzero roots. Indeed some restriction is nonzero since the whole punctured line does not lie in $Z$. The root multiplicities on $\mu_p$ are identical because scalar multiplication by $\mu_p$ preserves $Z$ and its space of bounded equations. Hence the monic gcd is
$$
P(u)=u^a(u^p-1)^b,\qquad b\ge1,\qquad e=a+bp\le D .
$$
This already proves $p\le D$. For $z=hx$ the space spanned by the $q_j$ is unchanged by $H$-invariance of $Z$. For $z=thx$ the monic gcd becomes $u^a(u^p-t^{-p})^b$.

We show that two homogeneous minors of degrees differing by $p$ realize the required equality. Form rows of coefficients of
$$
u^v q_j(u;z),\qquad 0\le v<D,
$$
using columns $0,\ldots,2D-1$ indexed by powers of $u$. Their span contains the monic gcd at $x$. In fact, after dividing the $q_j$ by the gcd, the resulting polynomials are relatively prime. Choose one nonzero polynomial from their span. If constant, the assertion follows at once. Otherwise a second linear combination can avoid all its roots by avoiding finitely many proper hyperplanes. The univariate Bézout identity for these two coprime polynomials uses multipliers of degree less than $D$ by the Euclidean algorithm. Multiplication back by the gcd proves the assertion.

Let the row rank at $x$ be $r$. The columns of index at least $e$ separate these rows in the sense that projection of the row space onto those columns is injective, since a nonzero multiple of the gcd has degree at least $e$. The columns strictly above $e$ have rank $r-1$, since the multiples of degree at most $e$ in the row span form precisely the gcd line. Choose $r-1$ such columns $J$ independent, and choose $r$ rows giving a nonzero minor $M_e$ on columns $(J,e)$. Keep the order and replace the last column by $e-p$ to obtain $M_{e-p}$.

Throughout $Hx$ the row space is fixed. Where $M_e\ne0$, the row combination vanishing on $J$ with coefficient one at $e$ is the monic gcd, as those columns span all columns above $e$ on this row space. Cramer's rule therefore gives
$$
M_{e-p}/M_e=-b.
$$
This equality after clearing denominators holds throughout $Hx$ by irreducibility and nonvanishing of $M_e$ at $x$. In a row with shift $v$, entry $j$ is homogeneous of degree $j-v$ or zero. Each nonzero determinant thus has degree equal to the sum of its column indices minus the sum of its row shifts. Consequently $M_e$ has degree exactly $p$ greater than $M_{e-p}$, and both degrees are at most $\sum_{j=0}^{2D-1}j<2D^2$. The two polynomials $M_e$ and $-M_{e-p}/b$ agree on $Hx$ and are nonzero at $x$. This proves the lemma. $\square$

The equations of $Z$ were used only to prove existence. The following construction dispenses with them in the definition of the scalar.

## 3. A common choice on the entire space

For the tensor action, $H$ in its matrix coordinates has dimension $h=\sum_i(n_i^2-1)$ and degree at most $\prod_i n_i$ by the determinant equations and Bézout. The orbit map has coordinate degrees at most $k$. Thus $\deg\overline{Hx}\le k^h\prod_i n_i$. For detail, let the image dimension be $r$. A general affine codimension-$r$ section of the image closure consists of $\deg\overline{Hx}$ distinct orbit points. Their fibres have dimension $h-r$. Intersect the inverse image with another $h-r$ general affine hyperplanes in the source, cutting each of these finitely many fibres to a nonempty finite set. The $r$ pulled-back linear equations have degree at most $k$, giving the bound $k^r\prod_i n_i$ and hence $D_0$.

Fix monomial bases in all degrees through $2D_0^2$. For every pair $a<b$ in that range, list the functions on $H$
$$
h\longmapsto m(hx)
$$
for monomials $m$ first of degree $a$ and then of degree $b$, in fixed orders. Write them as columns in a fixed basis of the finite-dimensional space of restrictions of polynomials in the matrix entries of degree at most $kb$. Each column has polynomial entries in $x$, homogeneous of the indicated degree. Replacing $x$ by $h_0x$ acts simultaneously by invertible right translation on the function space. Replacing $x$ by $tx$ rescales the two sets of columns by $t^a,t^b$.

The ranks of all sublists are consequently constant on each $G$-orbit. Their joint rank conditions give a finite locally closed partition. On each piece the dimension of every $E_a\cap E_b$ follows by the sum formula. If none is positive, the lemma gives $B_x=\mathbb C^*$. Otherwise choose a pair of least positive gap, resolving ties by least $a$. The gap equals $p$.

Greedily select a column basis in the displayed order. Some unselected degree-$b$ column has a nonzero coefficient on a selected degree-$a$ column in its unique expansion. Otherwise all degree-$b$ columns lie in the span of just the selected degree-$b$ columns, contrary to the positive intersection. The nonzero positions in each expansion are specified by ranks, since deleting a basis column detects whether the expanded vector needs that column. Take the first such coefficient in fixed order as $c(x)$. It is regular on the piece. On every chart with an invertible basis minor it is the corresponding ratio of Cramer minors, and the formulas agree where charts overlap by uniqueness. It is nowhere zero and transforms by $t^{b-a}=t^p$ under scaling, while right translation preserves it. This proves the theorem.

In particular if $y=tx$ up to an $H$ action, equality of the chosen scalars forces $t\in B_x$. The same proof shows that the actual scalar period is a constructible function, including the infinite value. The prior [Bell-pair calculation](../ComplexSpecialLinearTensorOrbits/ComplexInvariants.md) shows exactly how the finite gap changes under graph padding. It becomes the lcm of this gap and the enlarged mode dimensions.

## 4. An example invisible to all positive-degree invariants

Take nine binary parties in three labelled groups of three. Write $[abc]$ for the basis word $aaa\,bbb\,ccc$ and put
$$
x=[000]+[100]+[010]+[001].
$$
Acting at every party by $\operatorname{diag}(s,s^{-1})$ multiplies the first term by $s^9$ and each other term by $s^3$. Thus zero is in the orbit closure and every positive-degree special-linear invariant vanishes at $x$.

Nevertheless $B_x=\mu_2$. For any two parties in the same group the two-party support, the image of the complementary flattening, is exactly $\langle00,11\rangle$. Its only simple lines are the displayed two. Any product of local maps sending $x$ to a nonzero multiple of itself preserves each such support, so its maps are monomial with identical bit permutations in each group. No nonzero translation of the three-bit cube preserves the four indicated words. A translation preserving the set would send zero to a unit word, then a different unit word to a word of weight two. All factors must therefore be diagonal.

For determinant-one factors let $a_i$ be the product of the first diagonal entries in group $i$. Equality of the four resulting coefficients gives $a_i^2=1$ for all three groups. The common multiplier is $a_1a_2a_3$, and either sign occurs. The theorem consequently distinguishes $x$ from $2x$ within their common general-linear orbit despite their equal affine quotient points.

## Relation to prior work

[Rosenlicht's theorem and its constructive variants](https://www.math.cit.tum.de/fileadmin/w00ccg/algebra/people/kemper/kemper.rosenlicht.pdf) provide rational orbit separation on suitable strata. [Bürgisser and Ikenmeyer](https://arxiv.org/abs/1511.02927) study stabilizer periods and invariant degrees on orbit closures. [Hexagon 2612.00981v1, p. 70](https://hexagonmath.org/pdf/2612.00981v1#page=70) discusses special-linear canonization on a restricted graph family. The statement here singles out the least positive gap between homogeneous matrix-coefficient spaces and bounds the two degrees using the degree of an individual orbit closure. It applies to every complex tensor, including unstable tensors. This is a written proof and priority has not been established.
