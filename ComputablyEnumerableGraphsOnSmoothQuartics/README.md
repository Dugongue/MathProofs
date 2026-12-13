# Every computably enumerable graph as rational lines on a smooth Fano quartic

**Theorem.** Assume the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ of [Bhargava and Burungale](https://arxiv.org/abs/2611.16130). Let $G$ be any computably enumerable simple graph on the nonnegative integers. There are a smooth quartic hypersurface $X/\mathbb Q$ and a plane conic $p : \mathbb P^1\hookrightarrow X$ such that

$$
 d_X(p([1:i]),p([1:j]))=4d_G(i,j)
$$

including infinite distances. Here $d_X$ counts rational lines with rational junctions. Each graph edge is replaced by one or more internally disjoint four-edge paths. Extra lines at state vertices end in leaves. One may take the ambient dimension arbitrarily large, so that $X$ is Fano and satisfies weak approximation.

In particular one fixed smooth Fano quartic can have computably enumerable complete **four-line reachability**, even from one fixed point along a fixed conic. Infinite geodesic rays on the very same conic can have $\Sigma^1_1$-complete existence. All the marked points are directly related by the conic itself.

## 1. A smooth quartic for affine bilinear relations on unit spheres

Let $a,d$ denote two real coordinate vectors of prescribed finite dimensions. Let $L(a,d)$ be a finite list of rational polynomials affine in each block separately. We first construct a smooth quartic whose rational lines are exactly the joins of pairs

$$
 \|a\|=\|d\|=1,\qquad L(a,d)=0.
$$

Add extra coordinates to the two blocks, writing $x=(a,u)$ and $y=(d,v)$. Extend the list of constraints by $u=0$ and $v=0$ and homogenize to bidegree $(1,1)$ using coordinates $s,t$. Denote the resulting list by $B((s,x),(t,y))$. Choose smooth quartic forms $P(x)$ and $Q(y)$ as in Section 2 of *A smooth Fano quartic with undecidable line chains and direct conics*. They equal the fourth power of the Euclidean norm on the original coordinates, are at least half the fourth power everywhere over the reals, and satisfy

$$
 [s^2t^2]P(sA+tB')\ge\|A\|^2\|B'\|^2
$$

and likewise for $Q$. To recall the construction, perturb $\|x\|^4$ by a small nonzero rational multiple of $\sum u_i a_i^3$ and a small general quartic in $u$, using at least one extra coordinate per original one. Smoothness along $u=0$ follows from normal derivatives and off it from Bertini. The inequalities persist by compactness on unit spheres. Do the same for $Q$.

For sufficiently small rational $\delta>0$ and then sufficiently small rational $\varepsilon>0$ take the equation

$$
 P(x)+Q(y)+\delta(s^2\|x\|^2+t^2\|y\|^2)
 +\varepsilon\|B((s,x),(t,y))\|^2=(1+\delta)(s^4+t^4).
$$

At both parameters zero smoothness follows from the disjoint blocks and smoothness of the individual forms. It persists for these small choices. Take $\delta<1$.

On any rational line the coordinates $s,t$ are independent since their common zero set has no real point on $X$. Write $x=sA+tB'$, $y=sC+tD$. At the coordinate endpoints all terms on the left are nonnegative and the quartic lower bounds give $\|A\|,\|D\|\le2$. If $M\ge1$ bounds the operator norm of the bilinear list, the mixed coefficient of its squared norm is at least

$$
 -2\|B((1,A),(0,C))\|\cdot\|B((0,B'),(1,D))\|
 \ \ge\ -10M^2\|B'\|\|C\|.
$$

The omitted term is a squared norm. Thus the total mixed coefficient is at least

$$
 (\delta-5\varepsilon M^2)(\|B'\|^2+\|C\|^2).
$$

It must vanish, so for $\varepsilon<\delta/(5M^2)$ we get $B'=C=0$. The remaining mixed coefficient forces $B((1,A),(1,D))=0$. In particular the extra coordinates vanish. The endpoint equations give unit norms since $r^4+\delta r^2=1+\delta$ for $r\ge0$ forces $r=1$. Conversely every listed pair gives a line by substitution.

These lines are straight joins in disjoint coordinate blocks. Their interiors are disjoint unless both endpoints agree. Thus chains between endpoints are exactly paths in the bipartite graph of the prescribed affine bilinear relation on rational unit vectors.

## 2. A projective family and its two endpoint coordinates

Orient each edge of $G$ from the smaller index to the larger. By Davis–Putnam–Robinson–Matiyasevich and the stated Diophantine input, this relation is the exact rational image of an affine variety under two coordinate functions. Include nonnegative integer conditions on both. Take its projective closure over $(\mathbb P^1)^2$ and apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the original affine open. This gives a projective scheme $Y$ with maps $f,g:Y\to\mathbb P^1$ whose joint image on rational points is exactly the oriented edge set.

For a nonzero vector $r$ put $R(r)=rr^{\mathsf T}/\|r\|^2$ with the Frobenius norm on matrix coordinates. This is a unit vector depending only on $[r]$. Embed $Y$ into $\mathbb P^1\times\mathbb P^1\times\mathbb P^h$ using the two maps and any projective embedding, then use Segre coordinates followed by a sufficiently high Veronese. Keep ordered tensor coordinates, so its points have representatives

$$
 b=(r\otimes s\otimes w)^{\otimes e}
$$

where $[r]=f(y)$ and $[s]=g(y)$. Repeated coordinates are allowed. Choose $e$ large enough that the image is cut out by quadrics. Indeed each equation before the Veronese can be multiplied by monomials of complementary degree to give linear equations afterwards, then by single coordinates to become quadratic. The Veronese itself is cut out by quadrics.

Use unit witness vectors

$$
 z=(3/5,(4/5)R(b)).
$$

Their rational set is cut out by affine equations of degree at most two, denoted $Q_j(z)=0$. Require the first coordinate to be $3/5$. On the rescaled matrix require symmetry, trace one, vanishing of all two-by-two minors, and the linear equations induced by the quadrics on $b$. Any such matrix is $R(b)$ by rank one and trace one, and any nonzero column recovers the projective point.

There are fixed rational linear maps $S,T$ on these vectors giving $R(r),R(s)$ respectively. In fact $R(b)$ is the tensor product of the individual normalized matrices. Take the partial trace on all factors except the desired one. Every traced factor has trace one. The outputs therefore have unit norm and record the two endpoint states injectively.

## 3. Verifying the witness by passage through a second vertex

Use left unit vectors $a=(A,B')$ in the direct sum of the state and witness spaces. On the right write a unit vector as $d=((3/5)z,(4/5)z')$ with both parts in the witness space. Use $\lambda=(5/3)B'_0$, where coordinate zero refers to the distinguished first coordinate of the witness. Impose

$$
\begin{aligned}
 B' &=\lambda z, &\langle B',z\rangle&=\lambda, & B'\wedge z'&=0,\\
 A &=(1-\lambda)\frac{(S+T)z+(S-T)z'}2 .
\end{aligned}
$$

Also impose $\lambda Q_j(z)=0$, written **bilinearly** by replacing each product $\lambda z_i z_h$ with $B'_i z_h$. These equations are affine in each block separately. The first equation makes the replacement exact.

For any fixed right vertex there is at most one neighbour with $\lambda=0$. It has $B'=0$ and $A$ completely determined by the displayed equation. Such a left vertex is called a state.

If a neighbour has $\lambda\ne0$, then $z$ is a valid witness and $\|z\|=1$. The wedge condition gives $z'=\rho z$. Since the right vector is a unit, $\rho=\pm1$. The last equation reads $A=(1-\lambda)Sz$ or $(1-\lambda)Tz$. The left norm now gives

$$
 1=(1-\lambda)^2+\lambda^2,
$$

so $\lambda=1$ and the left neighbour is $(0,z)$. For each valid witness $z$ there are exactly two neighbours of this latter vertex, obtained with $z'=\pm z$. Each has as its other neighbour the corresponding state $(Sz,0)$ or $(Tz,0)$. In short, the non-leaf paths are precisely

$$
 (Sz,0)\;-\;((3/5)z,(4/5)z)\;-\;(0,z)
 \;-\;((3/5)z,-(4/5)z)\;-\;(Tz,0).
$$

The interior vertices are private to that witness. Every other right vertex incident with a state has degree one. This proves the graph description and the exact distance formula. The state points $(R(r),0)$ in the left affine chart lie on the plane conic parametrized in homogeneous coordinates by $[\|r\|^2:rr^{\mathsf T}]$. In particular the marks are defined on the entire projective line.

## 4. Two complexities on the same conic

Take as one part of $G$ a star with a fixed central vertex and a leaf attached for each element of a computably enumerable complete set, with the other possible leaves isolated. As a disjoint part take the uniformly computable forest of *Infinite geodesics of rational lines on one smooth Fano hypersurface*. Equivalently, take trees on finite sequences of natural numbers with a universal list of primitive recursive prefix tests. The indices of trees with an infinite branch are $\Sigma^1_1$-complete by Kleene's tree normal form. Use disjoint computable codes for the two parts.

The star gives the four-line assertion. In a tree component every infinite simple chain of rational lines starting at the root passes through state vertices and witness paths. Consecutive distinct lines can meet only at their endpoints. No right leaf can be used internally, and no state can be repeated. Therefore the sequence of states follows an infinite branch. Conversely choose a witness for each edge of a branch. The resulting path is a geodesic ray, since all distances between its state vertices are exact by the formula in the theorem. A shortcut between any two intermediate vertices would shorten a segment between state vertices as well. Thus existence of an infinite simple chain and existence of a geodesic ray are both $\Sigma^1_1$-hard and both analytic by existential quantification over sequences of coded rational lines and junctions.

For any fixed computable tree the passage from a branch to its witness paths is computable relative to the branch by enumeration of rational witnesses. Conversely every infinite simple chain computes its branch. Including a computable Kleene tree without hyperarithmetic branches gives a root with geodesic rays but no hyperarithmetic infinite simple chain.

The comparison uses only rational points. In every sufficiently large ambient dimension the smooth quartic is Fano by adjunction and satisfies weak approximation by [Frei and Madritsch, Theorem 1.4](https://arxiv.org/pdf/1412.6419#page=4).
