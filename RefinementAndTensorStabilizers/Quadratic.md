# Orthogonal actions and exact tensor stabilizers

Let $K=\mathbf F_q$, and let $Q$ be a quadratic form on $V$ with nondegenerate polar form $B$. Use $n=\dim V\ge6$, even if $q$ is even. Write $O=O(Q)$, $\Omega=[O,O]$ and $P\Omega$ for its projective image. We give an elementary degree bound and realize the full similitude group up to a single scalar factor in a concise tensor, including in characteristic two.

## 1. Degree bounds

Split off a hyperbolic plane $V=Ke\oplus W\oplus Kf$ with $Q(ae+w+bf)=ab+Q(w)$. For $c\in K$ put $N_c=|\{w\in W:Q(w)=c\}|$ and
$$
D=\min\left\{N_0-1,\ \frac{q-1}{\gcd(2,q-1)}\min_{c\ne0}N_c\right\}.
$$
Every faithful complex linear representation of $\Omega$ or $P\Omega$ has dimension at least $D$. Every faithful permutation action has degree at least $D+1$. For simple $P\Omega$ the linear conclusion holds for every nontrivial representation. The formulas below do not assume simplicity or a classification of finite simple groups.

Here are explicit values, writing $r=m-1$.

| Dimension and type | $D$ |
|---|---|
| $2m+1$, odd $q=3$ | $q^r(q^r-1)$ |
| $2m+1$, odd $q\ge5$ | $q^{2r}-1$ |
| $2m$, split, $q=2,3$ | $q^{r-1}(q^r-1)$ |
| $2m$, split, $q\ge4$ | $(q^r-1)(q^{r-1}+1)$ |
| $2m$, nonsplit | $(q^r+1)(q^{r-1}-1)$ |

To check the counts, any nonsingular binary plane represents all field elements. A plane with an isotropic line splits as a hyperbolic plane by adjusting a dual vector. An anisotropic binary form is a scalar multiple of a quadratic extension norm by factoring over that extension, and each nonzero norm has $q+1$ preimages by cyclicity. Any polar-nondegenerate space of dimension at least three contains a nondegenerate plane (use diagonalization in odd characteristic and a polar pair otherwise), hence has an isotropic vector by representing the negative norm of a nonzero perpendicular vector. This proves the splittings used here. Adding a hyperbolic plane to a space of dimension $b$ replaces each count $N_c$ by $(q-1)q^b+qN_c$, by separating zero and nonzero products. Starting from the zero space or an anisotropic plane gives in dimension $2r$ the counts
$$
N_0=q^{2r-1}+\epsilon(q-1)q^{r-1},\quad
N_{c\ne0}=q^{2r-1}-\epsilon q^{r-1},
$$
where $\epsilon=1$ in the split case and $-1$ otherwise. Starting from a line gives $N_0=q^{2r}$ and nonzero counts $q^{2r}\pm q^r$ in dimension $2r+1$. Substitution gives the table.

### The normalizer action inside the derived group

For $v\in W$ use the isometries
$$
t_v(e)=e,\qquad t_v(w)=w+B(w,v)e,\qquad
t_v(f)=f-v-Q(v)e.
$$
Substitution gives $t_vt_u=t_{v+u}$. They survive faithfully on projectivizing. Each lies in $\Omega$. Indeed conjugation by $h\in O(W)$ gives $t_{hv}$, so the differences $(h-I)W$ suffice. For the reflection
$$
s_y(x)=x-B(x,y)y/Q(y)
$$
with $Q(y)\ne0$ this image is $Ky$. Such vectors span $W$. For nonzero isotropic $x$ choose a nonsingular $y$ in the perpendicular of a hyperbolic plane containing $x$, then $x=y+(x-y)$ works. Here $\dim W\ge4$.

We detail the orbit argument because replacing a normalizer in $O$ by one in $\Omega$ requires justification. On any hyperbolic plane plus a nondegenerate complement, the transformations just displayed, swaps of the two hyperbolic basis vectors and reciprocal rescalings act transitively on the nonzero vectors of each fixed norm. For a vector with $f$ coefficient $b\ne0$, use $t_{w/b}$ to kill its perpendicular component $w$, then normalize $b$. If only its $e$ coefficient among the two is nonzero, swap first. For a nonzero vector entirely in the complement first create a nonzero $e$ coefficient by a polar pairing. This gives transitivity in both $V$ and $W$.

For this reduction **inside $W$**, each of its translations already lies in $\Omega$ by applying the preceding commutator proof to the inner hyperbolic plane in the whole $V$, whose complement now includes the outer plane. The inner swap and scalings are products of reflections in that inner plane, as is seen from $s_{e'+a f'}$ sending $e'$ to $-a f'$ and $f'$ to $-a^{-1}e'$. Each reflection step taking $w$ to $w'$ can be followed by a reflection in $W$ fixing $w'$ of the same norm square class. Indeed for isotropic $w'$ the perpendicular contains a nondegenerate complement of dimension at least two. For nonsingular $w'$ in odd characteristic its perpendicular has dimension at least three and is nondegenerate. In even characteristic there is only one nonzero square class and $w'$ itself works for nonsingular $w'$. The two reflections are conjugate in $O$ by the norm transitivity in $V$ after rescaling their defining vectors. As involutions their product belongs to $\Omega$. Thus $\Omega$ contains a subgroup acting trivially on the outer plane and transitively on the nonzero vectors of each norm in $W$.

Finally each reciprocal scaling $e\mapsto a e,\ f\mapsto a^{-1}f$ on the outer plane is a product of reflections. Pair each with a reflection of matching norm class in $W$ to obtain an element of $\Omega$ inducing $v\mapsto a h v$ on the translation parameters, with $h\in O(W)$. Hence the action covers each nonzero norm square class and all nonzero isotropic vectors.

Pair the additive character group of $W$ with $W$ via $B$ and any fixed nontrivial additive character of $K$. The dual action replaces $a$ by $a^{-1}$, giving the same orbit sizes. Restriction of a faithful representation to the translations has some nontrivial character, and its entire normalizer orbit occurs, giving at least $D$ dimensions. For a permutation representation an additional trivial character is supplied by the constants. This proves the bounds. Compare the [linear, symplectic and unitary arguments](../TensorIsomorphismOneCoefficient/Symmetry.md).

## 2. Encoding the quadratic form itself

For this section let $n\ge3$ and allow any nonzero quadratic form over any field. Let $\ell_Q$ be the linear functional on symmetric matrices specified by $\ell_Q(xx^t)=Q(x)$, using the coefficients of $x_i^2$ on diagonal units and of $x_ix_j$ on $E_{ij}+E_{ji}$ for $i<j$. This definition needs no division by two. Take a basis of $S_Q=\ker\ell_Q$ in the symmetric matrices as the third-mode slices of $T_Q$. Its format is $(n,n,n(n+1)/2-1)$.

**Theorem.** These tensors are concise with scalar centroid over every extension. Their ordinary equivalences are precisely the pairs $(P,\lambda P)$ with $\lambda\ne0$ and
$$
Q'(Px)=\mu Q(x)\quad(\mu\ne0),
$$
together with the forced inverse transpose of the slice map. In particular the full ordinary stabilizer is $K^\times\times\mathrm{GO}(Q)$, also in characteristic two.

**Proof.** If rows or columns lacked full support, symmetry would put the space in symmetric matrices on a hyperplane, of dimension at most $n(n-1)/2$. The chosen basis gives full third support.

Suppose $XM=MY^t$ on $S_Q$. The linear map $M\mapsto XM-MY^t$ on all symmetric matrices has rank at most one. We justify separately the case of two different matrices. On $vv^t$ the image is
$$
(Xv)v^t-v(Yv)^t.
$$
If $X\ne Y$, its diagonal entries are $v_i((X-Y)v)_i$. Extend scalars to an infinite field, which preserves all linear ranks. For generic $v$ this matrix is nonzero, and its column or row space contains $v$. Indeed if $Xv$ is proportional to $v$, its column space contains $v$. Otherwise if $Yv$ is proportional to $v$, its row space contains $v$. In the remaining case it has rank two and both contain $v$. All nonzero images would be proportional to one fixed matrix of rank at most two. The union of its column and row spaces cannot contain a generic vector in dimension at least three. Thus $X=Y$. The very same argument for a nonscalar $X=Y$ uses generic $Xv$ independent of $v$. Hence both matrices are a common scalar. This proves the centroid assertion by conciseness.

If $PS_Q R^t=S_{Q'}$, symmetry gives the preceding equation with $X=Y=R^{-1}P$. Thus $R=\lambda P$. Congruence now carries one hyperplane onto the other precisely when the nonzero defining functionals are proportional after pullback. Testing $xx^t$ suffices because these matrices span, by subtracting diagonal units from $(e_i+e_j)(e_i+e_j)^t$. This proves the assertion. $\square$

Put $b=n(n+1)/2-1$. For these stabilizers, the determinant triple is exactly
$$
\big(\det P,\ \lambda^n\det P,\ \mu\,\lambda^{-b}(\det P)^{-(n+1)}\big).
$$
Indeed congruence on all symmetric matrices has determinant $(\det P)^{n+1}$ by triangularizing $P$ over a splitting field, and its quotient on the defining line of values acts by $\mu$. Thus the special stabilizer is obtained by imposing $\det P=1,\ \lambda^n=1,\ \mu=\lambda^b$. In particular the derived orthogonal subgroup occurs faithfully even in the special stabilizer. The degree bounds in Section 1 apply to faithful permutation models retaining this action.

## 3. The smaller symmetric realization

For a nondegenerate symmetric bilinear form $B$ in dimension $n\ge3$, consider
$$
\tau((a,u),(b,v),(c,w))=aB(v,w)+bB(u,w)+cB(u,v).
$$
The slices at nonzero $(0,u)$ have rank two while $a\ne0$ gives rank at least $n$. Thus $\tau$ is concise and each component of a trilinear automorphism preserves the old hyperplane. Write its three input maps as
$$
(a,u)\mapsto \alpha_i(a,M_i u+a v_i),\qquad C=\prod_i\alpha_i.
$$
Testing one scalar input and two old inputs gives $B(M_i u,M_j v)=C^{-1}B(u,v)$ for each distinct pair. Consequently all $M_i=M$ agree, with multiplier $C^{-1}$. Two scalar inputs give $v_i+v_j=0$ for every pair. In odd characteristic the translations vanish, so the full stabilizer is a product of two scalar groups and the bilinear similitude group. Explicitly the unnormalized second old block $R=\alpha_2 M$ has multiplier $\mu(R)=\alpha_2/(\alpha_1\alpha_3)$, leaving $\alpha_1,\alpha_3,R$ free. With identical input maps the group is the similitude group via $R$ and scalar $\mu(R)^{-1}$.

In characteristic two for a polar form $B$ the three translations can be any common vector. The last test with three scalar inputs holds because $B(v,v)=0$. These equations suffice by trilinearity. This compact tensor retains the polar form, so in characteristic two it admits all symplectic isometries and the common translations. Section 2 retains the quadratic refinement as well.
