# Undecidability of degeneration from a fixed unit tensor over the rationals

## 1. Two consecutive ranks, with identical answers everywhere locally

Let $U_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i$. Write $b_K(T)$ for the least $r$ for which a sum of $r$ simple tensors over $K((t))$ is regular at zero with constant term $T$. This is degeneration from $U_r$ by three possibly rectangular matrices over the Laurent field. It is equivalent to using three polynomial matrices with leading tensor coefficient $T$ at some order. Indeed one can truncate each Laurent factor high enough to preserve all terms through order zero, then clear powers of $t$ separately on each mode. Call this the **curve rank** here to keep track of the field of the curves. Ordinary rank is denoted by $R_K$. Neither limit over the reals nor geometric Zariski closure defines $b_{\mathbb Q}$.

**Theorem.** There are fixed integers $a,b,r$ and an integral affine line $T_n=T_0+nT_1'$ of $a\times b\times r$ tensors, with only the last slice varying, such that

* the third flattening has rank $r$ and the first $r-1$ slices are fixed rational rank-one matrices,
* $b_{\mathbb Q}(T_n)=R_{\mathbb Q}(T_n)\in\{r,r+1\}$,
* the set of nonnegative $n$ giving the smaller value is computably enumerable complete under many-one reductions,
* over every completion of $\mathbb Q$, and over $\overline{\mathbb Q}$, ordinary rank and curve rank are exactly $r$ for **every** $n$.

In particular, the unit source, the format, the candidate ranks, and the local answers can all be specified in advance. The same is true with a supplied decomposition of length $r+1$. The geometric border rank is always $r$ by the flattening and the geometric upper bound. The obstruction is entirely in the field of definition.

The arithmetic input is the [Bhargava–Burungale Diophantine definition of the integers](https://arxiv.org/abs/2611.16130v2), combined with the universal Diophantine equation and [Poonen's projective construction, Lemma 8.1](https://math.mit.edu/~poonen/papers/chatelet.pdf#page=9). The matrix constructions below do not depend on undecidability theorems.

Section 7 proves the same result with symmetric slices. Requiring the first two factors of each term to agree leaves both ranks unchanged on that family.

## 2. Why rank-one points cannot all collide

For a matrix subspace $W$, call a nonzero rank-one matrix $xy^t\in W$ transverse here if
$$
 W\cap\{xv^t+uy^t:u,v\text{ arbitrary}\}=Kxy^t.
$$
Equivalently the projective linear section of the rank-one variety has zero tangent space at its point. This definition concerns the tangent space of the intersection.

**Lemma 1.** Let $W$ be the $r$-dimensional slice space of a tensor with $r$ slices. If every rational rank-one point of $\mathbb P(W)$ is transverse, then $b_K(T)=r$ requires at least $r$ distinct $K$-rational rank-one points.

**Proof.** The moving tensor, assumed to have $r$ simple terms, still has independent slices since one flattening minor is a unit of $K[[t]]$. The moving slices span a direct summand over $K[[t]]$, seen by using that minor as coordinates. Hence every integral matrix in their Laurent span reduces into $W$. The $r$ rank-one matrices furnished by the terms must be independent and span the moving slice space over the Laurent field. Scale each by a power of $t$ to give a nonzero reduction. Its reduction is rank one by the minors.

If two reductions agree projectively, normalize both matrices to have the same selected entry equal to one. Their difference is nonzero. Divide by its first nonzero power of $t$ and reduce. This gives a nonzero matrix in $W$ with selected entry zero. It lies in the tangent space of the rank-one cone at the common reduction: subtract the vanishing minors, divide by the same power and specialize, giving the linearized minors. In coordinates where the reduction is a matrix unit these allow only its row and column. This contradicts transversality. $\square$

The argument also works for a common reduction over any extension field. The rational residue field is what forces rational points in the theorem.

## 3. A linear relation with isolated rank-one summands

We need to replace each matrix in a basis by a sum of rank-one matrices with extra rows and columns. The extra coordinates must cancel in the sum, but prevent two summands in an approximating decomposition from colliding.

**Lemma 2.** For $s$ a multiple of eight with $s\ge256$ and $m=3s$, there exist rational $s\times m$ matrices $U,V$ with columns $u_i,v_i$, such that

1. $UV^t=0$, and every $s$ columns of either are independent.
2. If $U\operatorname{diag}(c)V^t$ has rank at most two over $\overline{\mathbb Q}$, then after subtracting one constant from all $c_i$, at most two entries remain nonzero. The rank is the number of these entries.
3. The span of the $u_i v_i^t$ has just the indicated projective rank-one points, and its intersection with the affine tangent space at any one of them is that point's line.

**Proof.** Work first over an algebraically closed field of characteristic zero. Write
$$
 U=[I_s\ X],\qquad V^t=\binom{-X}{I_{2s}}B
$$
with independent rectangular parameters $X$ of size $s\times2s$ and $B$ of size $2s\times s$. The full independence conditions hold on a nonempty open set. For $U$ this follows from the minors of $X$. For fixed such $U$, any $s$ rows of the kernel basis in the formula for $V^t$ are independent because the other $2s$ columns of $U$ span. A general $B$ therefore works for each of the finitely many subsets simultaneously.

If some value occurs in $c$ all but at most $s$ times, subtract that value. The rank is then the support size by column independence. Otherwise write $c=(p,q)$ in parts of length $s,2s$. The matrix before the final multiplication by $B$ is
$$
 D_{ij}=(q_j-p_i)X_{ij}.
$$
There is a rectangle with $s/4$ rows and $s/4$ columns on which all multipliers are nonzero. If one value labels at least $s/4$ rows, at least $s/4$ columns avoid it since it occurs fewer than $2s$ times overall. Otherwise group entire row labels greedily until reaching $s/4$ rows, using fewer than $s/2$. Repeat on the remaining labels. The two resulting disjoint sets of labels cannot both meet more than $s$ columns each. Use the one meeting at most $s$ columns, and columns avoiding it.

For fixed such $c$, requiring $\operatorname{rank}D<s/8$ has codimension at least $(s/8)^2$ in $X$, by the ordinary determinantal dimension formula on this rectangle. This exceeds $3s$. Allowing all $3s$ coordinates to vary still leaves a bad incidence of dimension less than the parameter space. For fixed $X,c$ with $\operatorname{rank}D=t\ge s/8$, the condition $\operatorname{rank}(DB)\le2$ has codimension $(t-2)(s-2)>3s$ in $B$ since its columns map freely to the $t$-dimensional image. The same incidence bound applies over the joint space of $X,B$. These are constructible incidences, split into finitely many equality patterns and rank strata. Avoiding their projection closures and the vanishing minors leaves a nonempty open set. Rational choices exist by Zariski density. This proves 1 and 2.

For 3, a tangent vector has rank at most two. A sum with two nonzero coefficients on distinct indices has column and row spaces spanned by those two pairs of columns. To be tangent at index $i$, a rank-two matrix must have $u_i$ in its column space and $v_i$ in its row space, forcing $i$ to be one of the indices. Subtracting that summand would leave a different rank-one point tangent at $i$, impossible by independence of both pairs. The rank-one case itself follows by the same independence. $\square$

This existence argument is sufficient for a fixed format. If effective selection is desired, all the failures above admit finite polynomial descriptions with inequations, and algebraically closed field elimination decides whether a proposed rational pair has the properties. No search for numerical examples is used in the proof.

## 4. Realizing an arbitrary hyperplane by isolated summands

Take a rational space $W$ of $k\times k$ matrices and a hyperplane $H$ with basis $M_1,\ldots,M_l$. Take $s\ge k$ as in Lemma 2. There are $k\times m$ matrices $P,Q$ such that
$$
 PV^t=0,\qquad UQ^t=0,\qquad PQ^t=I_k.
$$
Indeed the pairing between $\ker V$ and $\ker U$ induced by the dot product has rank $m-2s=s$. Its left radical is the row space of $U$, and the right radical is the row space of $V$. Choose dual systems.

For each $M_j$ adjoin private row and column spaces of dimension $s$ and put
$$
 A_j=\binom{M_jP}{U},\qquad B_j=\binom{Q}{V},\qquad
 R_{ji}=(A_je_i)(B_je_i)^t.
$$
The top coordinates mean the old spaces and the bottom coordinates the private ones, with zero elsewhere. Thus $\sum_iR_{ji}$ is exactly $M_j$ in the old rectangle. Let $\widetilde W$ be the span of all these matrices and the old $W$.

Projection to private diagonal rectangles shows that any combination supported in the old rectangle has coefficients constant within each group, by Lemma 2. Hence all $lm$ matrices $R_{ji}$ are independent, their span meets the old rectangle in exactly $H$, and $\dim\widetilde W=lm+1$.

**Rank-one classification.** A rank-one member with a nonzero private diagonal rectangle has just one such rectangle, since all off-diagonal private rectangles vanish. In that group the coefficients are constant except for one spike by Lemma 2. All other groups have constant coefficients. The matrix is therefore one nonzero multiple of $R_{ji}$ plus an old matrix. A rank-one matrix is determined by the row and column of any nonzero entry, and a nonzero private entry has its entire row and column unchanged by the old matrix. The old addition must be zero. If all private rectangles vanish, only an old member of $W$ remains.

**Transversality.** A tangent vector in $\widetilde W$ at $R_{ji}$ projects to zero on every other private diagonal rectangle and to a tangent vector in the $j$-th. Lemma 2 lets us subtract a multiple of $R_{ji}$ to leave a tangent vector supported in the old rectangle. Such a vector is zero. Indeed use the linearized minors with a nonzero private pivot, whose row and column in the putative tangent vector are zero. Thus all the new points satisfy Lemma 1.

It follows that whenever the old space has no rational rank-one point, a tensor with basis slices for $\widetilde W$ has curve rank strictly above its third flattening rank. Whenever $W$ has a rational rank-one member outside $H$, that member completes a rank-one basis, giving equality already for ordinary rank. In the latter implication no transversality of the old point is necessary.

## 5. An affine line of old spaces

Start with a fixed system of polynomial equations over $\mathbb Q$ whose rational solutions, projected onto one coordinate $p$, encode a computably enumerable complete subset of the nonnegative integers. Such a system follows from the universal integer polynomial, four squares and the Diophantine definition of $\mathbb Z$ in $\mathbb Q$. Include $p$ among the variables.

Homogenize the affine equations with coordinate $x_0$. Take the graph of the fixed projective morphism of Poonen's Lemma 8.1 to the ambient projective space whose image on rational points is exactly the chart $x_0\ne0$. Impose the homogeneous equations on the projective coordinates $x$. This gives a fixed system of multihomogeneous equations on a product of projective spaces, and every rational point has $x_0\ne0$.

Choose a positive multidegree large enough to dominate every equation componentwise. Introduce coordinates $Y$ for all monomials of this multidegree. Multiply each equation by all monomials completing its degree and impose the resulting linear equations in $Y$, multiplied by each $Y_j$ to make quadratics. Impose also the quadratic binomials identifying pairs of products of two coordinates with the same combined exponents. These quadrics describe the required projective points over the ground field. Indeed equal products in the monomial parametrization are related by swapping single variables between two monomials in the same factor. This follows by filling the desired monomials successively. From a nonzero coordinate, take a power divisible by all the chosen degrees and redistribute to obtain a product of coordinates pure in every factor. Some pure coordinate is therefore nonzero. Normalize it to one. Single replacements in the pure monomial recover affine coordinates in each factor, and swapping with copies of the pure monomial recovers all other coordinates. Since some completing monomial is nonzero, the original equations follow.

There are two quadratic forms $A,B$ on $Y$ with $A(Y)\ne0$ and $B(Y)/A(Y)=p$ at every rational point. Namely, let $M$ run over all monomials of multidegree one less in the $x$ factor and unchanged elsewhere. Use
$$
 A=\sum_M Y_{x_0 M}^2,\qquad B=\sum_M Y_{x_0 M}Y_{x_p M}.
$$
The nonvanishing follows over $\mathbb Q$ from the sum of squares. Write the fixed equations as $q_i(Y)=0$.

For each $D\in\{13,17,221\}$ adjoin four coordinates $(a_D,b_D,c_D,d_D)$ with extra quadrics
$$
 a_D^2-D b_D^2=0,\qquad c_D^2-D d_D^2=0.
$$
Extend $A,B$ by adding $\sum_D b_D^2,\sum_D b_Dd_D$ respectively. All these extra coordinates vanish at rational solutions. At every completion at least one $D$ has a square root. For odd primes away from 13 and 17 this follows from the two unit square classes. At 13 use $17\equiv4$, at 17 use $13\equiv8^2$, and at 2 use $17\equiv1\bmod8$. The real assertion is immediate. In any field with such a square root the single tuple $(\sqrt D,1,n\sqrt D,n)$ with every other coordinate zero gives a solution of the quadrics with $A=1,B=n$.

Interpret quadrics as linear forms on symmetric matrices by $Y_iY_j\mapsto X_{ij}$, now including the added coordinates. Let $L$ be the kernel of the fixed equations there, and define
$$
 W_n=L\cap\ker(B-nA),\qquad H=L\cap\ker A\cap\ker B.
$$
Every nonzero rational rank-one symmetric matrix is a scalar multiple of $yy^t$ for a rational vector $y$, as seen from a nonzero diagonal pivot. Thus on no inputs $W_n$ has no rational rank-one point at all. On yes inputs it has one outside $H$. Over every completion there is always one outside $H$.

There is an explicit rank-at-most-two matrix $G_n$ with entries affine in $n$ lying in $L$ with $A=1,B=n$. In the four coordinates for $D=13$ use
$$
 u=(13,1,0,0)^t,\qquad v=(1,1,0,2n)^t,\qquad
 G_n=(uv^t+vu^t)/2
$$
and set the remaining entries to zero. Its diagonal begins with $13,1,0,0$ and its $b,d$ entry is $n$. Hence $W_n=H\oplus\mathbb Q G_n$ for all $n$.

## 6. Assembly and consequences

Apply §4 once to a basis of the fixed $H$, and take as slices the resulting $lm$ fixed products and $G_n$. Clear all fixed denominators by a common integer. Put $r=lm+1$. The flattening bound, the two-product expansion of $G_n$, the rank-one classification and Lemma 1 prove all assertions. Scalar extension preserves the basis relations used for the local upper bounds.

Membership in the computably enumerable sets follows by enumerating finite polynomial witnesses, including their order. More precisely,

* A single integer parameter controls a pair of consecutive exact and curve ranks with no gap between them. The no instances admit no rational approximation of any degree by $r$ terms. All yes instances admit constant witnesses.
* No computable coefficient-height bound in the input length exists for exact $r$-term rational decompositions on yes instances. For any fixed degree cap the same holds for polynomial curve witnesses, since the leading order is bounded by three times the cap. A finite search under such a bound would decide the set.
* The rational question remains undecidable with an exact rank-$r$ decomposition over the **fixed** quadratic field $\mathbb Q(\sqrt{13})$ supplied as part of the input. The local tuple above gives the extra slice, and a change of slice basis over that extension gives the decomposition.
* Requiring the third map from the unit tensor to be generically invertible makes no difference since the third flattening has full rank. In the yes case it can be constant invertible. The same proof separates rational curve degeneration from geometric border rank under this promise.

## 7. Symmetric slices and simultaneous decompositions of quadrics

**Strengthening.** The theorem also holds with $a=b$ and every slice symmetric. In this version the same two consecutive values describe **all four** ranks obtained by allowing exact or Laurent decompositions and by allowing arbitrary simple terms or requiring terms $x\otimes x\otimes z$. In particular the exact upper bound over each completion can use squares of linear forms with vector coefficients.

The issue is to keep the known points isolated even in the full variety of rank-one matrices. Merely replacing a matrix by its symmetric part can lose this property. We construct private columns with a single prescribed weighted relation among their symmetric squares.

Choose $s$ as in Lemma 2 with $s\ge2k+4$. On the $3s$ coordinates use a diagonal matrix $J$ with signs $+1$ on the first $s$, $-1$ on the next $s$, and equally many positive and negative entries on the rest. Choose the rational $U,V$ of Lemma 2 so that
$$
 UJU^t>0,\qquad VJV^t<0
$$
as real quadratic forms. Indeed the systematic parameters in that proof with $X=0$ and $B$ selecting the first $s$ of the last $2s$ coordinates give the two strict inequalities. They persist on a real open neighborhood meeting the nonempty Zariski open set of the proof in rational points.

Choose rational invertible $s\times s$ matrices $C,D$ and invertible diagonal matrices $J_C,J_D$ such that
$$
 CJ_C C^t=-UJU^t,\qquad DJ_D D^t=-VJV^t.
$$
We may require that the union of any at most two columns of $U$ and any at most four of $C$ be independent. To see this, take the columns of $C$ to be an orthogonal basis for the positive form $(UJU^t)^{-1}$ and define $J_C$ by the equation. Orthogonalize a general ordered basis by rational Gram–Schmidt. For any one required independence condition, start with an orthogonal basis in which the specified positions lie in the perpendicular space of the indicated columns of $U$, possible by dimension. Thus each condition is a nonempty open condition on the original ordered basis. Finitely many such conditions hold simultaneously over $\mathbb Q$. No additional genericity of $D$ is required.

Set
$$
 Z=\begin{pmatrix}U&C&0\\ VJ&0&D\end{pmatrix},
 \qquad \Delta=\operatorname{diag}(J,J_C,J_D).
$$
Then $Z\Delta Z^t=0$ by $UV^t=0$. Write $z_i$ for the $5s$ columns of $Z$ and $\delta_i$ for the diagonal of $\Delta$.

**Low ranks.** Suppose $Z\operatorname{diag}(c)Z^t$ has rank at most two. Its upper-right block is $U\operatorname{diag}(c_{\rm first})JV^t$, where the subscript indicates the first $3s$ entries. By Lemma 2 we can subtract a multiple of the vector $\delta$ from $c$ so that at most two of these first entries survive. This changes no part of the matrix. The terms from the last $2s$ entries now have rank at most four by subtraction, and this rank is exactly the number of their nonzero coefficients since the corresponding columns form a basis. All surviving columns together are independent. Project to the first $s$ rows to use the condition on $U,C$, then use invertibility of $D$. Hence the rank equals the total surviving support size, which is at most two.

In particular the kernel of the coefficient map is the line through $\delta$, and the only projective rank-one points are the indicated squares. Every three columns of $Z$ are independent. For three among the first $3s$ use independence in $U$, and otherwise use the same projection argument. The tangent argument in Lemma 2 therefore applies without change, even to tangency in the full matrix space.

**Fitting the old matrices.** The rows of $U,VJ$ span orthogonal nondegenerate subspaces of opposite signatures for $J$. Their common orthogonal complement has signature $(s/2,s/2)$. It contains $k$ rational hyperbolic planes. Indeed [Meyer's theorem](https://www.math.purdue.edu/~jlipman/MA598/Serre-Course%20in%20Arithmetic.pdf#page=53) supplies a rational isotropic vector at each step while the indefinite rank is at least five. Pair it with a vector of pairing one, subtract a multiple of the first to make the second isotropic, and split off their plane. The size condition ensures that all $k$ steps are possible.

Extend these planes by zeros on the last $2s$ coordinates. Their vectors are orthogonal to the rows of $Z$ for $\Delta$. Write $E,F$ for matrices of first and second hyperbolic basis vectors, so $E\Delta F^t=I_k$ and both self-pairing matrices are zero. For each symmetric basis matrix $M_j$ of $H$ take $P_j=E+\tfrac12 M_j F$. Then
$$
 P_j\Delta P_j^t=M_j,\qquad P_j\Delta Z^t=0.
$$
Use the columns of $\binom{P_j}{Z}$ with a private copy of the bottom space for each $j$. Their ordinary symmetric squares, weighted by the $\delta_i$, sum to $M_j$ supported on the old rectangle. The proofs of independence, classification and transversality in §4 use only the one relation, now with coefficients $\delta_i$, and the private rank-one and tangent descriptions just proved.

With $r=5sl+1$, take the resulting squares and the same $G_n$ as slices. The latter is a difference of two squares by polarization, using $(u+v)/2$ and $(u-v)/2$. Signs and denominator clearing can be absorbed in the third factor. A rank-one symmetric matrix outside $H$ over any of the indicated fields is also a square up to a scalar. The upper bounds therefore hold under the square constraint. The lower bound in Lemma 1 holds even without it. This proves the strengthening. $\square$
