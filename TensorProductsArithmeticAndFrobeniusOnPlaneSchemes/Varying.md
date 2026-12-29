# Varying the scheme and the tensor within a single motivic class

**Theorem.** Fix a prime $p$, a list format of homogeneous quadratic equations in $w$ over $k=\mathbb F_p$, and a three-tensor format over a fixed finite extension. For every list $b$ and tensor $T$ there is an explicit smooth degree-$p+1$ Fano hypersurface $X_{b,T}$ with the following properties.

1. A plane is intrinsically recovered, and the **entire scheme of one-step enlargements** of this plane is the zero scheme $Z_b$ of the list. The prescription only uses the fixed format and the unmarked hypersurface.
2. Two hosts are abstractly isomorphic, even geometrically, exactly when the **ordered coefficient lists agree** and the tensors compare over their prescribed field. Every tensor comparison lifts, and the decoder respects composition.
3. Throughout this one format the suspension spectra of the hosts are isomorphic in $\mathrm{SH}(k)[1/p]$ and their Chow motive algebras agree over $\mathbb Z[1/p]$, with hyperplane and trace. Their zeta functions agree.
4. For $p=2$ the hosts are rational cubics, and the Chow motive algebras of their varieties of lines also agree with 2 inverted.
5. The construction has deterministic polynomial size and time in the dense input for fixed $p$.

This varies the actual incidence scheme while keeping the ambient motive fixed. The incidence condition matters. For the **entire unmarked** large-plane scheme the proved motivic result [here](Motives.md) varies the tensor with that scheme fixed. Equality of presentations in assertion 2 deliberately retains more data than abstract isomorphism of $Z_b$.

## 1. Making the comparison term a balanced pair

Use the [earlier intrinsic construction](../SimultaneousPlaneSchemesAndTensorIsomorphism/incidence.md) and its [tensor encoder](../SimultaneousPlaneSchemesAndTensorIsomorphism/comparison.md). Append to the tensor diagram a separate space with a named ordered basis and one specified vector listing the coefficients. Write $b=(1,b_1,\ldots,b_m)$ with dummy initial coordinate one, so the vector uniquely determines the presentation. Diagrams are compared with names fixed. Apply symmetric-power descent as there. Write $J=P_{b,T}$ for the encoder on $n$ variables. Its polarization has zero radical and scalar centroid, and every similarity decodes the vector and the tensor comparison. Preferred lifts are prime-field polynomial isometries.

Use columns $x,y,U,V$ of length $n$ and take
$$
          y^t U^{[p]}+x^t V^{[p]}+
          y^{[p]t}V+x^{[p]t}U+J(y)-J(x) .                       \tag{1}
$$
This replaces the previous tensor block. Use a further column $w'$ specified below, paired with $z$, and put $s=(w',z,x,y)$. For equal columns write $[A,B]=A^{[p]t}B-B^{[p]t}A$. Add to (1)
$$
 [A,B]+[w',z]+[d,g]+G(A,w',z)+
       \alpha^{p-1}x^t c+g_1^{p-1}Q_1(B)+g_2^{p-1}Q_2(B,s).       \tag{2}
$$
Here $d,g$ have length two, and $\alpha,c$ are one scalar and a column of length $n$ in $A$, independent of all controls used in $G$. All $A$ variables are paired with $B$. Use the following arrangements.

* $G$ starts with $\sum M_l(A)z_l$ with distinct mixed degree-$p$ monomials on disjoint pairs of fresh coordinates, e.g. $A_i^{p-1}A_j$ for $i\ne j$. The remaining terms are given below. Increase $n$ by the encoder's rank padding until it exceeds the number of variables of $G$.
* $Q_1$ is a nondegenerate split form on all of $B$ using disjoint pairs. Include a block $B_s$ paired with a matching block, and two large independent blocks $B',B''$ internally split. $Q_2=B_s^t s$ plus the same split form on $B''$. Pair the $B$ partners of $c$ with a separate fresh block in $Q_1$. All $A$ partners of the auxiliary blocks are unused in $G$, and its controls have their own paired coordinates. Take the dimensions of $B',B''$ each larger than $3n+1+\#\mathrm{variables}(G)+4$.

The plane $L$ with free coordinates $A,d,U,V$ lies on the hypersurface. The $d$ derivatives at a common critical point force $g=0$ and then the $B$ derivatives force $A=0$. The $U,V$ derivatives give $x=y=0$. The $z$ derivatives force $w'=0$ and then the $w'$ derivatives give $z=0$ for the terms below. The $x,y$ derivatives give $U=V=0$, and the remaining $A,g$ derivatives kill $B,d$. This proves smoothness, also for arbitrary pairs of variable forms in place of the difference in (1). The size ensures the Fano property.

## 2. Intrinsic recovery and comparisons

Let $S$ be the full polarization. The locus where $S(t,\ldots,t,-,-)$ has rank at most $3n+1+\#\mathrm{variables}(G)+4$ is $W=\{g=0\}$. Indeed on this locus of coordinates the two tags contribute at most four by restriction to $W\times W$, and all other visible terms are supported on $y,x,\alpha,c$ and the variables of $G$. Off $W$, the rank on $B'$ if $g_1\ne0$, or $B''$ if only $g_2\ne0$, exceeds the threshold by the invertible factor $(p-1)!$. Write $R$ for the radical of $S$ restricted to $W$. It contains the whole $B$ block. The subspace
$$
        \{w_0\in W:S(t,\ldots,t,r,w_0)=0
                              \text{ for every }t\text{ and }r\in R\}
$$
is exactly $L$. The untagged terms vanish in this test by projecting $t$ to $W$. Testing the two separate $g$ axes and $B$ rows detects all of $B$ by $Q_1$ and then all of $s$ by $Q_2$. Conversely $L$ passes.

On $W/R$ the orthogonal summands come from $J(y)$, the polynomial $-J(x)+\alpha^{p-1}x^tc$ and the small block $G$ modulo its radical. The middle summand has dimension $2n+1$ and scalar centroid. To check this, put $H=x\oplus c$ with the nondegenerate polar pairing $P$ of $x^tc$ and let $e$ be the scalar axis of $\alpha$. Tests on $p-1$ axes and two $H$ vectors give $(p-1)!P$, and those on $p$ axes vanish. These tests imply zero radical. Moving a centroid element $D$ from an axis to the $H$ slot on a list of $p$ axes and one $H$ vector forces $De=\beta e$. Tests with $p-1$ axes show that the $H$ projection of $D|_H$ is $\beta I$. Its remaining scalar component $\ell$ satisfies $\ell(u)P(v,w)=\ell(v)P(u,w)$ by moving $D$ between two $H$ slots on $p-2$ axes and three $H$ vectors, after canceling the scalar contributions. Hence $\ell=0$.

Thus the $n$-dimensional indecomposable summand is unique. Its similarities recover the diagram from the unmarked hypersurface by the earlier Picard and centroid arguments. Conversely if $h$ is a preferred lift on the comparison coordinates, act by $h$ on $x,y$ and $h^{-t}$ on $U,V,c$. Put the inverse dual of the action on $s$ on $B_s$ and its dual on the matching block. On $B$ partners of $c$ use $h$, on their split partners $h^{-t}$, and on the corresponding $A$ coordinates use inverse duals. All other coordinates can be fixed. This gives the promised section.

## 3. A family of planes that can be read intrinsically

Choose $l\ge2$ equations by zero padding. Write each as $\sum_{j=0}^m b_j q_{ij}(w)$ with fixed forms $q_{ij}$, using separate coefficient slots, and a dummy initial zero term. Pad to at least two rows in $b$. Use matrix variables $D$ of size $(m+1)\times l$. First include in $G$, besides the mixed terms,
$$
          \sum_\nu a_\nu^{p-1}\operatorname{minor}_\nu(D)
               + a_*^{p-2}\sum_{ij} D_{ji}q_{ij}(w)
$$
for all two-by-two minors and fresh controls in $A$.

Take lines $\ell_i$ spanned by individual matrix units and by sums of pairs in the same row or column. They are rank-one directions. Add blocks $R_i$ of pairwise distinct dimensions greater than $\dim(D\oplus w)$, and put $w'=(D,w,(R_i)_i)$. Include **each** of the following quadrics multiplied by its own fresh $a^{p-1}$ in $G$.

* every product of coordinates from two distinct $R$ blocks,
* every product of an $R_i$ coordinate and a $w$ coordinate,
* every product of an $R_i$ coordinate and a member of a basis of the linear forms on $D$ killing $\ell_i$.

The reduced support of the one-step extension scheme of $L$ lies in $\mathbb P(w')$. Indeed for a new direction the coefficient linear in it forces $B,g,x,y,z$ to vanish, against independent pure powers and the mixed $M_l$. The extra $\alpha^{p-1}x^tc$ does not interfere with the pure powers. The remaining equations are the listed quadrics and $\sum D_{ji}q_{ij}(w)=0$, from the quadratic and cubic orders in the new direction. This calculation of the equations is scheme-theoretic.

The support is the old locus on $D,w$ with all $R_i=0$, together with the large linear components $\mathbb P(\ell_i\oplus R_i)$. Indeed any nonzero $R_i$ kills every other block, kills $w$ and puts $D$ in $\ell_i$. Conversely these spaces work. Each large component has its own dimension greater than every old component and meets the union of the old components exactly at $\mathbb P(\ell_i)$. The old locus contains the positive-dimensional Segre of rank-one matrices at $w=0$, so none of these points is lost when taking the union of the smaller irreducible components.

Thus all those lines in the quotient by $L$ are intrinsically distinguished by dimensions and intersections. The individual axes and the indicated sums determine a coordinate system on $D$ up to one common scalar, since the row and column adjacency graph is connected. Fix the labeling by the distinct dimensions as part of the format. The diagram gives $b$ in its named frame. We obtain an intrinsic plane
$$
                         L_b=L\oplus(b\otimes k^l)
$$
by taking the inverse image of this subspace in the quotient. The correspondence between dimension labels and coefficient positions is fixed before the input.

On extending $L_b$ by one direction, the previous linear tests at $L$ still apply. For each $\ell_i$ there is a linear form killing it and nonzero on some column direction of $b\otimes k^l$ since $l\ge2$. Locally one such value is a unit, so the new mixed coefficients kill every $R_i$ entry of the extra direction over arbitrary test rings. The linearization of the minors along the ruling forces each new column into the line of $b$. Indeed compare with a different column of $b$ and use $b_0=1$. Subtract these directions already in the plane. What remains in the restriction is
$$
                     t^2 a_*^{p-2}\sum_i u_i\sum_j b_j q_{ij}(w)
$$
for independent column parameters $u_i$ and extension parameter $t$. Projection onto $w$ and inclusion back are inverse functorially. This is the entire claimed scheme.

## 4. Common invariants and size

All $b,T$ dependence is in $J$. The column $V$ occurs only as $y^{[p]t}V+x^t V^{[p]}$. Thus [the balanced-pair theorem](Motives.md) applies, twisting the coefficients on the second copy across the parameter space and keeping the same prime-field endpoints. Alternatively summing first over $V$ in the character sum gives $x=-a^{p-1}y^{[p^2]}$ for a nonzero character multiplier $a$, so the two variable terms cancel under the trace. The earlier finite-algebra point functor argument applies as well.

For $p=2$, color $x,y$ by the same encoder colors and $U,V,c$ opposite their corresponding entries, with $\alpha$ arbitrary. Take $D,R_i$ red, $w$ blue, all quadratic controls blue, $z$ opposite its partners and the two factors of each $M_l$ opposite $z_l$. Choose opposite colors on all split pairs and on $B_s$ versus $s$. The spare coordinates allow these choices independently. Every monomial is mixed. The two complementary coordinate planes give a rational parametrization by the residual point of a general secant, as both mixed bidegrees occur. The number of labels and all the auxiliary block dimensions can be chosen polynomial in the list size, using consecutive dimensions for $R_i$. The encoder and the total dense form are polynomial for fixed $p$.

Consequently, within each sufficiently padded common format, an arbitrary finite collection of projective schemes over the prime field can be exhibited in one such motivic class. The construction can also frame a list of several presentations at once by including several named vectors in the diagram. The same matrix coordinates then supply all the corresponding $L_b$ on **one host**, with an independent tensor comparison.
