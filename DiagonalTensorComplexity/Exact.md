# Exact symmetric subrank of cubics and quadratic feasibility

*Written proof for review. No formal verification or priority claim.*

**Theorem.** For every characteristic-zero field $K$, deciding whether an explicitly listed integer cubic has symmetric subrank at least a given threshold over $K$ is polynomial-time equivalent, by deterministic many-one reductions, to the existential theory of $K$ in the ring language. The same holds for deciding whether a rational symmetric matrix space after extension to $K$ is spanned by rank-one matrices over $K$.

In particular, the first problem is complete for the existential theory of the reals over $\mathbb R$. Over $\mathbb Q$ it is equivalent to Hilbert's tenth problem over the rationals. These statements concern exact restrictions. The proof does not give these equivalences for limiting restrictions.

We adapt the construction of the [cubic symmetric subrank proof](Cubics.md). The extra ingredient converts one arbitrary solution of a quadratic system into a spanning family of solutions.

## 1. Preliminary reductions

For a cubic $P$ on $N$ coordinates, symmetric subrank at least $s$ means that some linear map $H:K^s\to K^N$ satisfies

$$
P(Hu)=\Phi_s(u),\qquad \Phi_s(u)=\sum_{j=1}^s u_j^3 .
$$

Restrictions of larger diagonal cubics give smaller ones by setting coordinates to zero. The map $H$ must be injective, since the directional derivative of $\Phi_s$ vanishes identically only in the zero direction. Reject immediately if $s>N$. Otherwise equating coefficients is a polynomial-size existential formula.

For a matrix space of dimension $r$, ask for $r$ independent matrices in the space with all two-by-two minors zero. Their coordinate matrix in a basis can be required to have an inverse using additional variables. Independence excludes zero matrices. Rational coefficients can be cleared in each equation.

Conversely, it suffices to start with affine quadratic equations with integer coefficients. For an atomic equality $g=0$ a Boolean variable $b$ can record its truth by imposing $b(b-1)=0$, $bg=0$ and $gh=1-b$ with an auxiliary $h$. Use Boolean negation $1-b$, conjunction by multiplication and disjunction by complementing the conjunction of complements. Force the final truth value to be one. Introducing a variable for each arithmetic operation keeps the equations quadratic and the size polynomial. Over the rationals an entire conjunction can also be combined into one polynomial equation by a sum of squares.

## 2. Making the affine solution set span

Begin with affine quadratic equations in $X_1,\ldots,X_m$ with $m\ge1$, adjoining a free variable if needed. Remove identically zero equations. A nonzero constant equation gives an immediate negative instance, for which one can use the span of the identity matrix of size two or the zero cubic at threshold one.

Use split indices $p=(i,a)$ with $1\le i\le m$ and $a=1,2$. Introduce coordinates $u_p,v_p$ and, for every unordered pair $p,q$ including repeated indices, coordinates $Y_{pq},Z_{pq}$. Impose

$$
Y_{pq}=u_pu_q,\qquad Z_{pq}=v_pv_q.
$$

In each original equation replace a linear occurrence of $X_i$ by $\sum_a u_{ia}v_{ia}$ and each quadratic monomial $X_iX_j$ by

$$
\sum_{a,b=1}^2 Y_{(i,a),(j,b)} Z_{(i,a),(j,b)}.
$$

The replacements agree with multiplication on solutions. Write $x$ for the resulting coordinates and $g_j(x)=0$ for all the equations, including the defining ones. Each $g_j$ has nonzero homogeneous quadratic part. Indeed distinct original nonconstant monomials have disjoint sets of replacement monomials after like terms are combined. The possible coefficient two from repeated indices is nonzero.

Every new solution gives an original solution by substitution. Conversely, at any original solution write each $X_i$ as a sum of two nonzero field elements, possible since $K$ is infinite. Let these be the products $u_{ia}v_{ia}$. This gives a new solution with every coordinate nonzero. Now vary independent parameters $\lambda_p\in K^\times$, replacing $u_p$ by $\lambda_p u_p$ and $v_p$ by $\lambda_p^{-1}v_p$ and updating $Y,Z$ accordingly. All equations still hold. The coordinates vary as nonzero constants times the Laurent monomials

$$
\lambda_p,\quad \lambda_p^{-1},\quad
\lambda_p\lambda_q,\quad (\lambda_p\lambda_q)^{-1}
\quad (p\le q\text{ for the last two families}).
$$

They are distinct from each other and from one. Laurent monomials with distinct exponents are independent as functions on a torus over an infinite field, by clearing powers and using the polynomial identity principle. Hence no nonzero affine linear form vanishes on this family. The new system is equivalent for feasibility and its solutions affinely span the entire $x$-space whenever it is feasible.

## 3. From affine span to spanning by squares

Homogenize the $g_j$ to degree two with coordinate $t$, writing $f_j(t,x)$ for the results and $h_j(x)=f_j(0,x)\ne0$. Introduce two further variables $a_j,b_j$ for each equation. On the coordinates $w=(t,x,a,b)$ impose

$$
f_j(t,x)+a_j b_j=0,\qquad t a_j=0
\quad\text{for all }j .
$$

Let $L$ be the symmetric matrix space defined by these linear constraints on its entries, interpreting each monomial $w_iw_j$ as the entry in position $(i,j)$. Thus $ww^{\mathsf{T}}$ belongs to $L$ exactly at a solution. Every symmetric rank-one matrix over $K$ is a nonzero scalar multiple of some $ww^{\mathsf{T}}$ over $K$, since its two factors are proportional. Consequently spanning by rank-one matrices is equivalent to spanning by such squares even when the field has nonsquares.

If the original system is infeasible, every vector solution has $t=0$ by dehomogenization. All rank-one matrices in $L$ therefore have zero $(t,t)$ entry. Yet $L$ contains a matrix with this entry one. Set all entries on the $t,x$ block to zero except that entry and use each independent $(a_j,b_j)$ entry to cancel its equation's constant contribution, setting the other entries to zero. This proves failure of spanning.

Suppose instead the original system is feasible. Let $Q(w)$ be any homogeneous quadratic vanishing on all vector solutions. We show it is a linear combination of the displayed equations. This proves spanning by taking annihilators under the coefficient-entry pairing.

First set $t=0$. Every $x$ and every list of nonzero $a_j$ gives a solution via

$$
b_j=-h_j(x)/a_j.
$$

Subtract multiples of the first equations from $Q$ to eliminate all monomials $a_j b_j$. In the restriction at $t=0$, each remaining term involving $a$ or $b$ has a distinct nonzero Laurent exponent in the $a_j$ after grouping together its possible factors linear in $x$. In detail, the squared terms have exponents $\pm2e_j$, terms involving two different indices have exponents $\pm e_i\pm e_j$, and terms linear in $x$ and in one auxiliary variable have exponents $\pm e_j$. The coefficients after substitution differ from the original grouped coefficients only by signs and products of nonzero polynomials $h_j(x)$. The Laurent identity forces each coefficient polynomial to vanish, so all those original terms vanish. The exponent-zero term, a quadratic in $x$ alone, vanishes as well.

The remaining quadratic is divisible by $t$. Subtract multiples of $t a_j$ to leave a form $t(\alpha t+\ell(x)+m(b))$ with $\ell,m$ linear. At $t=1$, $a=0$, the $b$ variables are free and the $x$ solutions affinely span by §2. Therefore $m=0$, $\alpha=0$ and $\ell=0$, completing the proof of spanning.

## 4. From a matrix space to a cubic

Let $r=\dim L$ and let $V$ be the sum of the images of its matrices, of dimension $n$. Work in a rational basis of $V$ to view $L$ as a space of quadratics on $V^*$. In fact, with $B$ a matrix of basis columns and $C$ a left inverse, $M=B(CMC^{\mathsf{T}})B^{\mathsf{T}}$ for each $M\in L$ by symmetry. The smaller coordinates preserve rank, and all dimensions agree after extending the field. Here $r,n>0$ by the $(t,t)$ entry example. If $r<n$ then spanning by $r$ rank-one matrices is impossible by the dimension of the sum of their images. Output a fixed negative cubic in this case.

For $r\ge n$ put $k=2r-n$, choose a rational basis $q_1,\ldots,q_r$ of $L$ scaled individually to have integer coefficients, and use

$$
P(x,z,y)=\sum_{i=1}^r z_i q_i(x)+
\sum_{1\le a\le b\le k} y_{ab}z_a z_b
$$

with $x\in V^*$, $k$ coordinates $z$ and independent variables $y_{ab}$. Use threshold $2r$.

If $L$ is spanned by squares over $K$, choose a square basis $\ell_1^2,\ldots,\ell_r^2$. Their factors span $V$ by its definition, so $A:x\mapsto(\ell_1(x),-\ell_1(x),\ldots,\ell_r(x),-\ell_r(x))$ is injective. The Fermat cubic $\Phi_{2r}$ vanishes on its image. The derivative map

$$
u\longmapsto (D_u\Phi_{2r})(Ax)
=3\sum_{i=1}^r(u_{2i-1}+u_{2i})\ell_i(x)^2
$$

maps onto $L$ and kills the image of $A$. Choose a basis of a complement mapping to $q_1,\ldots,q_r$ followed by zeros. In these coordinates the Fermat cubic has the prescribed terms linear in $z$ and all remaining terms are divisible by products $z_a z_b$. They are realized by substituting linear forms in $x,z$ for the $y_{ab}$. Reversing the coordinate change gives an exact restriction.

Conversely let $P(X,Z,Y)=\Phi_{2r}$ for linear substitutions. The joint map $(X,Z)$ is injective, since along a kernel vector $v$ the second derivative is zero, whereas $D_v^2\Phi_{2r}=6\sum_i v_i^2 u_i$ is nonzero for every nonzero $v$. It is square and hence invertible. Write $A x=(X,Z)^{-1}(x,0)$. For arbitrary $u$ we have

$$
(D_u\Phi_{2r})(Ax)=\sum_{i=1}^r (Zu)_i q_i(x).
$$

As $Z$ is surjective, these derivatives span all of $L$. Taking coordinate directions for $u$ gives scalar multiples of squares of the rows of $A$. Thus $L$ is spanned by squares, proving the converse. Exact invertibility is essential to this surjectivity argument. A limiting normalized map may lose rank.

The system transformations have polynomial size. The rational bases, coordinate compression and denominator clearings have polynomial bit length by determinant bounds in rational linear algebra. The cubic has polynomially many variables and fixed degree. This proves both equivalences. $\square$
