# Tensor determinants near the space of alternating matrices

**Result.** Let $k=\mathbb F_q$ be fixed, in any characteristic. Present a tensor as a trilinear form $T:X\times Y\times Z\to k$, with $\dim X=\dim Y=n$. For $H:X\to Y$ invertible, write
$$
 L_H=\{T(-,H-,z): z\in Z\}\subseteq\operatorname{Bil}(X),\qquad
 M_H=L_H\cap\operatorname{Alt}(X),
$$
where alternating means zero on the diagonal, including in characteristic two. Define
$$
 s(T)=\min_H\big(\operatorname{codim}_{\operatorname{Alt}(X)}M_H+
                  \operatorname{codim}_{L_H}M_H\big).
$$

**Theorem.** On raw tensor pairs, given an upper bound $s$ on the source parameter, all simultaneous determinant triples of comparisons are computable in deterministic time $q^{O(s)}\operatorname{poly}(N)$ with ordinary three-tensor isomorphism queries over $k$, where $N$ is the dense input length. The identification $H$ and the two error subspaces are **not** supplied. In the large dimension regime the successful identification is unique up to scalar and recovered in deterministic polynomial time even without the oracle.

Thus $s=O(\log N)$ gives a polynomial reduction for a high-rank class in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). Both the tensor and its ordinary flattening complement can have analytic rank $n-O(\log N)$. The parameter can be large for general tensors. This is a written proof.

## 1. Reduction to finding the identification

Use $T'(gx,hy,lz)=T(x,y,z)$. First remove the $Z$-kernel. Check its dimension at both ends and take quotients using explicit splittings. A nonzero kernel makes the third determinant completely free, because comparisons on the quotients lift with an arbitrary kernel isomorphism. Restore basis determinants in all modes. We use the resulting concise label space below.

If $n\le 3s+2$, fix the entire first map by successive quotient pins with $W_X=0$, $W_Y=Y$, $W_Z=Z$ in [the pinned-quotient lemma](Pinned.md). The total quotient dimension is $n$, giving the bound. Otherwise take $n>3s+2$. Suppose an identification $H$ has the stated bound and abbreviate $L=L_H,M=M_H$. Write
$$
 c=\dim\operatorname{Alt}(X)-\dim M,\qquad
 r=\dim L-\dim M,\qquad c+r\le s.
$$

This identification is unique up to scalar. In fact if $H'=HB$ is another, the rank of the map
$$
 \operatorname{Alt}(X)\longrightarrow\operatorname{Quad}(X),\qquad
 A\longmapsto (x\mapsto A(x,Bx))
$$
is at most $c+s$, by restriction to $M$ and then the defect of $H'$. Quadratic forms are formal homogeneous polynomials. If $B$ is nonscalar, there is $x$ with $Bx$ independent of $x$. The dual span contains all $x\wedge By+y\wedge Bx$ by polarizing evaluations. After quotienting by $kx$ these elements span a space of dimension $n-2$, a contradiction. The same argument works for a possibly singular $B$ when all members of $M$ become alternating. In particular once the original subspace of labels producing $M$ is known, the homogeneous linear equations on $H$ have exactly a one-dimensional solution space.

Define the error space and the missing alternating directions by
$$
 D=\operatorname{span}\{T(x,Hx,-):x\in X\}\subseteq Z^*,\qquad
 K=M^\perp\subseteq\bigwedge^2 X.
$$
Then $\dim D=r$, $\dim K=c$. Evaluating on basis vectors and their pairwise sums detects every quadratic coefficient, including over $\mathbb F_2$. Restricting the output to $D^\perp\subseteq Z$ identifies $Z^*/D$ with $\bigwedge^2 X/K$, under which $T(x,Hy,-)$ maps to $x\wedge y$ modulo $K$.

## 2. Recovering the error space by three intersections

For $U\subseteq X$ let $S(U)=\operatorname{span}T(U,Y,-)$, computable without $H$. Work temporarily over an extension of polynomial cardinality. If $U_1,U_2,U_3$ of dimension $r$ have direct sum $U$, and
$$
 \operatorname{span}\{T(x,Hx,-):x\in U_j\}=D\quad(1\le j\le3),
 \qquad K\cap(U\wedge X)=0,
 \tag{1}
$$
then
$$
 D=S(U_1)\cap S(U_2)\cap S(U_3).
$$
Indeed all three contain $D$. Modulo $D$, a common member lifts to three elements of $U_j\wedge X$ agreeing modulo $K$. Their differences must vanish by (1), and the triple intersection of the three exterior spaces is zero by using a basis respecting the direct sum.

Here is a polynomial list of triples guaranteed to include such a choice. It uses no coordinates of $H,D,K$ as data. Try all feasible $r,c$ with $r+c\le s$. When $r=0$ simply try $D=0$.

We use an elementary polynomial fact. Given $b$ independent univariate polynomials $p_i$ and positive integers $j_1<\cdots<j_b$, the matrix $p_i(t^{j_l})$ has nonzero determinant as a polynomial in $t$. Row reduction gives distinct leading degrees, and strict rearrangement gives a unique term of largest degree. All uses below have polynomial degrees in $n$.

First choose at most $2c$ covectors whose joint evaluations on bivectors separate $K$. In coordinates indexed $i=1,\ldots,n$, use $a(t)_i=t^i$, $b(t)_i=t^{(n+1)i}$. The polynomial
$$
 w\longmapsto \langle a(t)\wedge b(t),w\rangle
$$
is injective on $\bigwedge^2 X$ as a linear map to polynomials, since the ordered exponents are distinct. Apply the polynomial fact on a basis of $K$ using powers $1,\ldots,c$. For some trial $t$, the covectors $a(t^j),b(t^j)$ therefore span a space $E$ with the required property. For $c=0$ take $E=0$. Compute a projection $\pi:X\to E^\perp$ onto the common kernel along any complement. The rank of $\pi$ is at least $n-2c\ge3r$.

Next set $v(u)_i=u^{e_i}$ with $e_i=(2n+1)i^2+i$. The sums $e_i+e_j$ for unordered pairs including repeats are distinct. The remainder mod $2n+1$ determines $i+j$, and then the sum of squares determines the pair. Consequently $Q\mapsto Q(v(u))$ is injective on homogeneous quadratics. Use the $3r$ vectors $v(u^j)$ for $j=1,\ldots,3r$, grouped in three consecutive groups of size $r$. By the polynomial fact applied to $r$ independent coordinate quadratics of $T(x,Hx,-)$, in each group their output determinant is nonzero as a polynomial. By the same fact on $3r$ independent linear coordinates of $\pi v$, the projected vectors have full rank for a nonzero minor. A common $u$ avoiding the roots of these four polynomials exists.

Finally replace those vectors $w$ by $\pi w+\tau(1-\pi)w$. At $\tau=0$ the vectors are independent and $K$ injects after quotienting $X$ by their span, since all covectors of $E$ annihilate them. Equivalently $K$ misses the wedge of that span with $X$. This is a nonzero minor condition: append a basis of $K$ to the columns $w_j\wedge x_i$ for the changing vectors and a fixed basis of $X$, requiring rank $c+\binom n2-\binom{n-3r}2$. At $\tau=1$ the three output determinants are nonzero. The product of these and the independence and wedge minors is a nonzero polynomial. Some $\tau$ thus works simultaneously.

All existential minor arguments serve only to prove success of exhaustive enumeration of $t,u,\tau$ over one extension. For instance take size greater than $100(n+2)^8$. The first polynomial determinant has degree at most $c^2(n^2+2n)$, the four determinants in $u$ have total degree below $100(n+2)^6$, and the minors and determinants in $\tau$ have total degree below $10(n+2)^2$. Construction of the extension and enumeration have polynomial cost at fixed $q$.

For each trial compute the displayed intersection and take its rational part by linear equations, retaining candidates of dimension $r$ over $k$. Solve for $H$ by requiring the labels in the annihilator of this candidate to be alternating. Try a generator when the solution space is a line. Check invertibility and the actual distance bound by linear algebra. A successful trial gives the correct identification by uniqueness. The bounded parameter is invariant under ordinary comparisons, so a target failure after a source success is a valid rejection.

## 3. The small maps to fix

Apply the recovery at both ends. Every comparison satisfies
$$
 hH=\lambda H'g,\qquad
 A_z=\lambda\, g^* A'_{lz},
 \quad A_z(x,y)=T(x,Hy,z),
 \tag{2}
$$
where $g^*$ denotes pullback and $\lambda\in k^\times$. Thus $\bigwedge^2 g$ maps $K$ onto $K'$, and $l$ induces an isomorphism of the $r$-dimensional quotients $Z/D^\perp\to Z'/D'^\perp$.

Pin $\lambda$, the map on $K$ and this quotient map by ordinary TI queries on the original comparison. The line spanned by $H$ is transported by $H\mapsto h H g^{-1}$ via the evaluation map. The exterior map is forced by the bilinear wedge, and the remaining maps by inclusions and projections. These use a constant number of tensors of order at most three, so [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) applies. For partial basis marks use one map from a space pinned by a first vector and a forward shift.

Fixing one basis image at a time on the source gives a stabilizer chain with at most $q^{O(c+r+1)}\operatorname{poly}(N)$ possibilities summed over all steps. Complete one feasible task per orbit point by greedy TI queries and also do this for one source-to-target task. The determinant images of representatives and the final source subgroup generate the whole source image, and a base tuple translates it to the answer. Thus it suffices to treat a fixed feasible task. Throughout, the final subgroup has $\lambda=1$ and identity induced maps.

## 4. Turning the remaining equations into bilinear isometry

Use source and target bases on $K$ and the label quotients aligned by the prescribed maps. Let $w_i,w_i'$ be the corresponding bivectors, $z_j,z'_j$ arbitrary lifts of the corresponding quotient basis vectors and $C_j=A_{z_j}, C'_j=A'_{z'_j}$.

First require $\bigwedge^2 g(w_i)=w_i'$ and
$$
 C_j(x,x)=\lambda C'_j(gx,gx)\quad\text{for all }j .
 \tag{3}
$$
This enforces transport of $M$ and agreement of the extra forms modulo alternating forms. Write $\Delta_j=\lambda g^*C'_j-C_j$. The only missing conditions are $\Delta_j\in M$, namely $\langle\Delta_j,w_i\rangle=0$ for every $i,j$. Indeed if these hold, each $z'_j$ can be corrected uniquely in $D'^\perp$ to satisfy (2), and (2) uniquely determines the invertible comparison of the alternating labels as well. Conversely the conditions follow from (2).

On source self-comparisons satisfying (3) and fixing the $w_i$, the tuple of those missing pairings is an additive homomorphism. In fact $\Delta_j(gu)=u^*\Delta_j(g)+\Delta_j(u)$ and $\bigwedge^2u$ fixes each $w_i$. Its kernel has the same determinant image since the additive group has characteristic-primary order and $k^\times$ has order prime to the characteristic. Equivalently $g^q$ lies in the kernel with unchanged determinant. A full comparison exists by the original feasibility test and translates both self groups to the respective cross sets. Hence the missing pairings can be discarded **for determining $\det g$** in this task.

The remaining system is a simultaneous bilinear isometry problem on several named spaces. Use the pairing between $X$ and $X^*$ to force $g^{-t}$ on the dual, and put the bivectors there as alternating forms. For each $j$ take a separate space $X\oplus X^*$ with its projection to $X$ respected. A linear projection is imposed by pairing its output with the moving dual of $X$. Put the bilinear matrices
$$
 \begin{pmatrix} C_j&I\\ I&0\end{pmatrix},\qquad
 \begin{pmatrix} \lambda C'_j&I\\ I&0\end{pmatrix}
$$
on the respective copies in characteristic two. A lifted map has shape $\left(\begin{smallmatrix}g&0\\S&g^{-t}\end{smallmatrix}\right)$ by the projection and the pairing blocks. Its top-left equation is $\lambda g^* C'_j+g^t S+S^t g=C_j$. Every alternating matrix in characteristic two has the form $R+R^t$, by taking one strict triangular part. The equation is thus solvable exactly under (3). In odd characteristic simply use the symmetric parts of $C_j,\lambda C'_j$ directly on $X$. This proves exactness in both cases.

For clarity the post-feasibility algebra of [the pinned-quotient lemma, Sections 2–6](Pinned.md) works for arbitrary named bilinear forms, including loops. For each space make two vertices, primal and dual. Each form gives an arrow to the dual of its other space and also its transpose. Repeated occurrences use the same vertices. Dual transpose reverses morphisms and preserves the diagram equations. There is no middle term here, so use zero distinguished vectors with the independent augmentation scalar. A unitary diagram isomorphism of augmentation one is exactly a simultaneous bilinear isometry. The construction of the right generator, characteristic-two refinement, exchange lifts and fixed-factor determinants in that lemma use only this adjoint operation and existence of one isometry, which is guaranteed in the current task. They give the exact determinant set on the primal vertex $X$ alone. No maps on the other vertices need to be recovered.

## 5. Restoring the determinant triple

Work first in bases for $Y,Y'$ transported by $H,H'$ from $X,X'$. Then $\det h=\lambda^n\det g$. Take bases on $Z,Z'$ beginning with their alternating labels and ending with $z_j,z'_j$. Use the corresponding basis of $M$ or $M'$ as the first columns of a full alternating-form basis. Complete by forms pairing with $w_i$ or $w_i'$ as the dual basis. Let $\beta,\beta'$ be the determinants of these completed bases in the respective standard exterior coordinates.

The map $\lambda g^*$ on alternating forms has determinant $\lambda^{\binom n2}(\det g)^{n-1}$ in standard coordinates. In the completed bases its determinant is multiplied by $\beta'/\beta$. Its quotient block has determinant $\lambda^c$ by the prescribed matching of the $w_i$. The restriction from $M'$ to $M$ therefore has determinant
$$
 (\beta'/\beta)\lambda^{\binom n2-c}(\det g)^{n-1}.
$$
The label comparison on the alternating block is the inverse of this restriction, and its quotient block is identity in the aligned bases. This determines $\det l$ and completes the algorithm after restoring the ambient bases. The correction to any discarded pairing in Section 4 keeps $\det g$ unchanged and hence preserves both other reported values.

## 6. Large analytic rank on both sides of ordinary complementation

In the identified coordinates the probability that $T(x,Hy,-)=0$ is at most $q^{-n}+q^{1+c-n}$. Indeed for nonzero $x$ this event requires $x\wedge y\in K$, whose solution space in $y$ has dimension at most $1+c$. Now take the ordinary complementary matrix space $L^\perp\subseteq X\otimes X$, evaluated on two dual vectors. A zero pair requires $u\otimes v\in L$. For fixed $u\ne0$, passage to quadratic forms sends this tensor to the polynomial $u v$, injectively in $v$. The image of $L$ has dimension $r$, giving probability at most $q^{-n}+q^{r-n}$. Thus the negative base-$q$ logarithms of both probabilities are $n-O(c+r+1)$. Examples are obtained by deleting $c$ independent directions from the alternating space and adjoining arbitrary forms with $r$ independent diagonal quadratics, then applying independent basis changes. All the data used in the algorithm are recovered from the entries.
