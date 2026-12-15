# Dynamic special-linear equivalence inside one ordinary orbit

The link between dictionary queries and determinant-constrained tensor isomorphism is a single entry of a sparse matrix. We first prove the algebraic statements so that the reductions require no prior results on transporters. Throughout, vectors are columns. A transporter means an invertible linear map, or a tuple of such maps, taking one object to another. Special-linear means determinant one in each slot.

## 1. The determinant triples of an algebra multiplication

Let $B,C\in\mathrm{GL}_m(F)$ over a field $F$, $m\ge1$, and set $\Delta=\det B/\det C$. Define the unital associative algebra

$$
A_B=F1\oplus U\oplus V\oplus Fz,\qquad U=V=F^m,
\qquad uv=(u^{\mathsf T}Bv)z.
$$

All other products between the indicated radical summands vanish, in particular $vu=0$. Products of three radical elements vanish, proving associativity. Write $n=2m+2$.

**Theorem 12.** For the multiplication tensors of $A_B,A_C$, the exact set of triples $(\det f,\det g,\det h)$ with $f(x)g(y)=h(xy)$ is

$$
\left\{(a^n e,b^n e,(ab)^n e):
a,b\in F^\times,\quad e\in\Delta(F^\times)^{m+1}\right\}.
$$

In particular independent determinant-one maps exist exactly when a determinant-one algebra isomorphism exists, equivalently $\Delta\in(F^\times)^{m+1}$.

**Proof.** The nonunits are precisely $J=U\oplus V\oplus Fz$, since $J^3=0$ and a nonzero scalar part permits a finite geometric inverse. Also $J^2=Fz$. The spaces of elements of $J$ annihilating $J$ on the left and right are respectively $V\oplus Fz$ and $U\oplus Fz$. The induced maps on $U,V$ modulo $J^2$ of any algebra isomorphism $\phi$ are thus separate maps $P,Q$. Writing $\phi(z)=\lambda z$ gives

$$
P^{\mathsf T} C Q=\lambda B,\qquad
\det\phi=\lambda\det P\det Q=\lambda^{m+1}\Delta .
$$

Every $\lambda\ne0$ occurs by taking $P=I$, $Q=\lambda C^{-1}B$ and no extra central components.

For the general triple set $u=f(1)$ and $v=g(1)$. Left multiplication by $u$ and right multiplication by $v$ are onto since $h$ is onto, so both are units. The map $\phi(x)=u^{-1}h(x)v^{-1}$ sends $1$ to $1$. From the equations at either input $1$ one gets $f(x)=u\phi(x)$ and $g(y)=\phi(y)v$. Substitution proves multiplicativity. Conversely these formulas with $h(x)=u\phi(x)v$ always work. Multiplication on either side by a unit of scalar part $a$ is triangular in the radical filtration with constant diagonal $a$. Taking determinants gives the full set, since scalar units suffice for realization. Finally $\det\phi=\det f\det g/\det h$. $\square$

In particular over $\mathbb F_3$ for odd $m$, every triple has all three determinants equal to $\Delta$. The ordinary isomorphism to $A_I$ is explicitly $\operatorname{diag}(1,I,B,1)$.

## 2. A commutative algebra, a cubic and its polarization

Allow $vu=uv$ as well, retaining zero products within $U$ and within $V$. Denote this algebra by $D_B$. Its socle, the annihilator of $J$, equals $Fz$. In particular this is a commutative local Gorenstein algebra. Let $\ell$ extract the coefficient of $z$ and set

$$
T_B(x,y,z')=\ell(xyz'),\qquad
f_B(a,u,v,c)=a(ac+2u^{\mathsf T}Bv).
$$

Here $(a,u,v,c)$ denotes $a1+u+v+cz$. Then $T_B(x,x,x)=3f_B(x)$.

**Theorem 13.** Over a field of characteristic different from two and three the following conditions are equivalent.

1. $\Delta\in\{\pm1\}(F^\times)^{m+1}$.
2. The algebras $D_B,D_C$ admit a determinant-one isomorphism.
3. Their multiplication tensors admit independent special-linear equivalence.
4. There is an $S\in\mathrm{SL}_n(F)$ with $f_C(Sx)=f_B(x)$ as polynomials.
5. There are three independent special-linear maps $P,Q,R$ with $T_C(Px,Qy,Rz')=T_B(x,y,z')$.

**Proof.** The product on $J/J^2$ has symmetric matrix

$$
H_B=\begin{pmatrix}0&B\\ B^{\mathsf T}&0\end{pmatrix}.
$$

An isomorphism sending $z$ to $\lambda z$ induces $P^{\mathsf T}H_C P=\lambda H_B$, hence full determinant $\pm\lambda^{m+1}\Delta$. The block map from Theorem 12 and a swap of one hyperbolic pair in coordinates where the target pairing is standard realize both signs. This proves the first two conditions equivalent. The unit argument of Theorem 12 applies to any such isotopy and proves equivalence with the third.

If condition 1 holds, the map

$$
(a,u,v,c)\longmapsto(sa,u,s^{-1}C^{-1}Bv,s^{-2}c)
$$

takes $f_C$ back to $f_B$ and has determinant $s^{-(m+1)}\Delta$. Choose $s$ and, if needed, the same determinant-minus-one hyperbolic swap to make the determinant one. Polarization of the cubic gives condition 5 using the same map in every slot.

Finally the Gram matrix $J_B$ of $\ell(xy)$ consists, after reordering, of a hyperbolic plane and $H_B$. Its determinant is $(-1)^{m+1}(\det B)^2$. From condition 5 and nondegeneracy we obtain

$$
(Px)(Qy)=K(xy),\qquad K=J_C^{-1}R^{-\mathsf T}J_B,
\qquad \det K=\Delta^2 .
$$

But $K$ is $P$ followed by multiplication by the unit $Q(1)$. If its scalar part is $b$, then $\Delta^2=b^{2m+2}$, giving condition 1. $\square$

Thus independent maps descend to one common map in this family. The cubic is the product of a linear form and a nonsingular split quadric. Its hyperplane $a=0$ is tangent at the point with only $c$ nonzero, by the gradient of the quadratic factor. For $\mathbb F_5$ and odd $m$, the permitted determinant ratios are squares at most, and in particular exclude $2$.

## 3. Alternating forms

For $m\ge2$ in characteristic different from two let $E=Fe\oplus U\oplus V$, let $\alpha$ be the first coordinate, and write

$$
\Omega_B=\sum_{i,j} B_{ij}u_i^*\wedge v_j^*,\qquad
\omega_B=\alpha\wedge\Omega_B .
$$

**Theorem 14.** The determinants of maps $S$ with $S^*\omega_C=\omega_B$ are exactly $\Delta(F^\times)^{m-1}$. Over $\mathbb F_3$ independent special-linear equivalence of these trilinear forms is equivalent to diagonal special-linear equivalence.

**Proof.** The hyperplane $\ker\alpha$ is precisely the set of vectors whose contractions have rank at most two. Inside it the contraction factors through $\alpha$ as a wedge. Outside it the restriction to the hyperplane is symplectic of rank $2m$ and the contracting vector is in the kernel. Thus $\alpha S=s\alpha$ for some nonzero $s$, and the restriction $P$ to the hyperplane satisfies $P^*\Omega_C=s^{-1}\Omega_B$. The Pfaffian transformation rule gives $\det P=s^{-m}\Delta$. Indeed the Pfaffians in the ordered basis are $(-1)^{m(m-1)/2}\det B$ and the corresponding expression for $C$. The transformation rule follows by taking the top exterior power over the rationals and canceling $m!$, then specializing the resulting integral polynomial identity to the field. Multiplying by $s$ and taking $S=\operatorname{diag}(s,I,s^{-1}C^{-1}B)$ proves both directions.

For independent maps $P,Q,R$ from the source form to the target in the pullback convention, alternation in the first two slots gives $\omega_B(Lx,y,z)=\omega_B(x,Ly,z)$ for $L=P^{-1}Q$. Taking $x=y$ implies $\omega_B(Lx,x,z)=0$. For $x$ outside the hyperplane the contraction kernel is exactly $Fx$, hence these vectors are eigenvectors of $L$. Comparing $e,e+v,e-v$ for each nonzero $v$ in the hyperplane shows they have a common eigenvalue by adding the last two eigenvector equations. Thus $L$ is scalar. Over $\mathbb F_3$ in odd dimension its determinant being one forces $L=I$. Comparing the first and third slots gives $P=R$ as well. $\square$

## 4. Dynamic consequences with an ordinary equivalence supplied

**Theorem 15.** In the linear-space model of [Theorem 9](Networks.md), each of the following sensitivity problems requires $\Omega(N\log\log\log N)$ deterministic probes on some $O(N)$ operations.

* Multiplication tensors of the algebras $A_B$ over $\mathbb F_3$.
* Commutative algebras $D_B$, their multiplication tensors, the cubics $f_B$ and the symmetric forms $T_B$ over $\mathbb F_5$.
* Alternating forms $\omega_B$ over $\mathbb F_3$.

The question is special-linear equivalence to the fixed object for $I$ after a specified hypothetical feedback edit. For the trilinear forms one may ask either the independent or diagonal question. Every object, including the hypothetical one, belongs to the same ordinary orbit. An explicit ordinary map to the fixed object may be supplied and maintained by the same edits.

**Proof.** Use $B=I+P$ from Corollary 10 and pad with an isolated diagonal slot if necessary to make $m$ odd. A query proposes $B'=B+e_t e_s^{\mathsf T}$. The determinant is $1+x$ for the membership bit $x$. Both values are units. Theorems 12–14 accept $1$ and reject $2$ over their specified fields, since $m+1$ and $m-1$ are even and $2$ is a nonsquare in both fields. Negating the equivalence answer recovers membership.

The ordinary map in each case acts by $B$ on $V$ and by the identity elsewhere, with $B'$ substituted for the hypothetical object. Its entries change locally. It is given as part of the maintained data with ordinary charged access. Neither its inverse nor its determinant is supplied. A single matrix edit affects one radical product in $A_B$, two in $D_B$, one cubic monomial, or a bounded number of permuted trilinear coefficients. Unit products and all fixed coefficients require only $O(m)$ entries, as do the variable ones by sparsity. Thus one dictionary insertion uses a constant number of edits and constant auxiliary work. The query indices are fixed root labels. This proves the reduction. $\square$

For a global equivalence test the same amortized bound holds by applying the edit, testing and undoing it. For symmetric or alternating objects an edit changes the required symmetry class of coefficients together. For a single sensitivity test with a fixed deadline, the polynomial update bound of Corollary 10 also transfers. These statements concern dynamic access to the objects. They imply no lower bound on the static arithmetic complexity of tensor isomorphism.
