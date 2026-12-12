# A six-dimensional test for finiteness of companions

*Proposed counterexample for independent review. This proof uses one nodal triquadric, Galois action on its divisor classes and two blowups of a product of three surfaces. It requires neither a Picard number computation nor a description of the full automorphism group of a K3 surface.*

## 1. Statement

Two varieties over $\mathbb Q$ are companions if they become isomorphic over every completion, including the real one. [Mazur, On the passage from local to global in number theory, §5, Conjecture 1](https://arxiv.org/pdf/math/9307231#page=10) asks for finiteness of the set of rational isomorphism classes of companions of a smooth projective variety.

**Proposed theorem.** There is a smooth projective family $X_a$ over $\mathbb G_{m,\mathbb Q}$ with geometrically integral fibres of dimension six and an infinite sequence
$$
 X_1,\ X_2,\ X_4,\ldots,\ X_{2^n},\ldots
$$
of pairwise nonisomorphic companions over $\mathbb Q$. Every member has a rational point. They are birational over $\mathbb Q$, and simply connected of Kodaira dimension zero over $\mathbb C$. Over a common biquadratic extension they are isomorphic.

The same construction works over every number field. The sequence stays pairwise nonisomorphic over every finite extension of odd degree of the chosen ground field.

Every completion untwists at least one of three K3 factors. This supplies a local isomorphism. Globally the Galois action separately constrains all three factors. Two coordinate pencils then force their actions on a distinguished curve to have finite order.

## 2. One K3 surface

On $(\mathbb P^1)^3$ take a hypersurface of multidegree $(2,2,2)$ with prescribed two-jet at the origin
$$
 q(x,y,z)=x^2+(y+2z)(y+z).
$$
Its affine equation is $q$ plus an arbitrary linear combination of monomials of total degree at least three and individual degrees at most two. There is a nonempty rational parameter open on which the only singularity is the ordinary node at the origin and the three projections forgetting one coordinate are finite.

Indeed the common zero set of the varying sections consists of the three coordinate axes through the origin, including their points at infinity. Outside the axes at least two coordinates are nonzero, so setting exponent two on every nonzero coordinate and zero on every zero coordinate gives a nonvanishing section. On each axis the fixed equation is a nonzero pure square with its only zero at the origin. Bertini applied after adding the fixed section to the span gives smoothness away from the origin. On a line in direction $x$ with $y,z$ both nonzero, the sections $x^i y^2z^2$, $0\le i\le 2$, impose three independent conditions for the line to be contained, including when a fixed coordinate is infinite, by separate homogenization. These lines have only two parameters. With one fixed coordinate zero the line meets an axis away from the origin or is itself an axis. The other directions are identical. Thus one may choose a rational member.

The hypersurface is connected by its exact sequence and normal by the isolated singularity, hence geometrically integral. Blowing up the node resolves it with a single exceptional conic $D$. Denote the resolution by $S$. It is K3 by adjunction, crepancy of the ordinary double point, the hypersurface sequence and rationality of the singularity. Write $H_1,H_2,H_3$ for its coordinate pencils. They have square zero, pairwise intersection two, and intersection zero with $D$, which has square $-2$. Their sum is the pullback of a very ample class on the nodal surface.

The finite double projections on the nodal model give involutions lifting to rationally defined involutions $\tau_1,\tau_2,\tau_3$ on $S$. A normal double cover admits its field involution as a regular automorphism, and each fixes the unique singularity. Their actions on the projectivized tangent cone are the three quadratic root exchanges for $q$. Indeed the leading coefficient of each coordinate square is a unit near the origin, and the linear part of root exchange comes from the quadratic term alone.

Identify $D$ with the projective line by sending a nilpotent direction in the space of trace-zero matrices to its kernel. In the following basis the negative determinant is precisely $q$.
$$
 \begin{pmatrix}-1&0\\0&1\end{pmatrix},\qquad
 \begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 \begin{pmatrix}0&2\\1&0\end{pmatrix}
$$
Each coordinate exchange is reflection in its corresponding basis vector. Projectively this equals conjugation by that matrix, as diagonalization shows, so in this parametrization the actions are
$$
 -t,\qquad 1/t,\qquad 2/t .
$$
In particular $j=\tau_1$ acts by $-t$ and $h=\tau_3\tau_2$ acts by $2t$ on $D$. These are actions on the conic. We do not assume $j,h$ commute on the surface.

## 3. The invariant pencils

Let $L=\operatorname{NS}(S_{\overline{\mathbb Q}})\otimes\mathbb Q$. The following identity holds regardless of the Picard number.
$$
 L^{j^*}\cap D^\perp=\mathbb Q H_2+\mathbb Q H_3 .
 \tag{1}
$$
Indeed write $\pi\colon S\to\mathbb P^1\times\mathbb P^1$ for the double projection omitting $x$ after resolution. Off $D$ the push-pull formula on divisors is $\pi^*\pi_*A=A+j^*A$. This follows prime divisor by prime divisor for the finite double cover, including ramified primes with multiplicity two. Globally there can only be an error supported on $D$. For $A\cdot D=0$ both sides have intersection zero with $D$, so the error vanishes by $D^2=-2$. If $A$ is invariant in $L$, this shows that twice its class lies in the asserted span. The reverse inclusion is immediate.

The action of $j^*$ on $L$ is nontrivial since the three independent coordinate classes are perpendicular to $D$, while (1) has dimension two. Furthermore **every geometric automorphism $f$ preserving $D$ and commuting with $j^*$ on $L$ has finite order**. Indeed $f^*$ preserves the plane (1), hence permutes its two isotropic rays in the positive cone. On each ray the primitive integral lattice vector must be taken to the primitive integral vector on the image ray. Therefore $(f^2)^*$ fixes $H_2+H_3$ as well as $D$. For large $r$ the class $r(H_2+H_3)-D$ is ample. It comes from a high power of an ample class on the finite double cover twisted by the relatively ample exceptional ideal of the blowup. Since the K3 Picard group has no connected part or torsion, $f^2$ preserves this line bundle. Its polarized automorphism group is finite, being a closed linear algebraic subgroup in a very ample embedding with zero tangent space. The tangent space vanishes because a K3 surface has no global vector fields, by contraction with its two-form. This proves the finite order assertion.

More precisely, the automorphisms with these two properties form a finite group. The subgroup fixing both rays has index at most two and preserves the same ample bundle. Only this limited control of the automorphism group is needed below.

## 4. Two disjoint centers

Take $Z=S^3$. In $D^3$ with the three line coordinates $t_1,t_2,t_3$ use the point $o=(0,0,0)$ and the surface $B_a$ given by
$$
 t_1 t_2 t_3=a,\qquad a\in\mathbb G_m ,
$$
where one equates the product of numerators to $a$ times the product of denominators. These centers are disjoint. On the torus the surface is smooth and irreducible. A boundary point has both a zero and an infinite coordinate, and singularity would require at least two of each, which is impossible. The boundary has dimension one. Thus the surface is smooth and geometrically integral, also relatively smooth in this family. Each projection to an individual factor has image $D$.

Let $W_a$ be the blowup at the union of these centers. We use the action of the group
$$
 B=\{(\epsilon_1,\epsilon_2,\epsilon_3)\in(\mathbb Z/2)^3
       \mid \epsilon_1+\epsilon_2+\epsilon_3=0\}
$$
by $j^{\epsilon_i}$ on factor $i$. The product of signs is one and the point $o$ is fixed. The action lifts canonically to the blowup family.

### Recovery without any markings

Over an algebraically closed field of characteristic zero an isomorphism $W_a\to W_{a'}$ induces a birational self-map of $Z$. Such a map is a regular product automorphism up to permutation. Indeed it acts invertibly on the space of global two-forms by extension across codimension two from the domain of definition, using properness of the target in codimension one. The three factor forms give a basis since a K3 has no one-forms. Their lines are precisely the lines of nonzero forms with exterior square zero, by independence of the three pairwise products. Thus the map permutes these lines. Their kernels show on a dense open that each projected map has zero differential along the other two source factors. In characteristic zero this makes it constant on the geometric generic fibre of the relevant projection. The fibre is geometrically integral, so the projected map depends rationally on that single factor. Applying the argument to the inverse yields birational K3 maps, regular by minimality of K3 surfaces.

The resulting automorphism of $Z$ commutes with the blowdowns by separatedness. The locus of positive-dimensional fibres is the union of the two centers. Their dimensions distinguish them. In particular each factor map $f_i$ from source position $i$ to target position $\sigma(i)$ preserves $D$ and fixes its point $0$.

Write $F_i=f_i|_D$ in the chosen coordinates. Matching the moving centers gives
$$
 F_1(x) F_2(y) F_3(a/(xy))=a'
$$
as rational functions. All $F_i$ are scalings. For example, fixing a general $y$ shows that a pole of $F_1(x)$ in the punctured affine line would have to be cancelled by a zero of $F_3(a/(xy))$, which is impossible since $F_3$ vanishes only at zero. All three transformations therefore fix infinity as well as zero. Write $F_i(t)=c_i t$. Then
$$
 a'/a=c_1c_2c_3 .
 \tag{2}
$$
If each $f_i^*$ commutes with $j^*$ on $L$, §3 makes the right hand side a root of unity. This is the role of the point center, which excludes simultaneous inversion.

## 5. Galois action and local comparisons

Let $K$ be the chosen number field. Take a finite Galois extension $E/\mathbb Q$ containing the normal closure of $K$ over which the geometric divisor lattice of $S$ has trivial Galois action. This exists by finite generation of the Néron–Severi group, taking defining fields of representatives of generators. We do not need the individual automorphisms of $S$ to be defined over $E$.

Choose odd rational primes $p,r$ unramified in $E$, with $p\equiv1\bmod 8$ and $r\equiv1\bmod 8p$, using Dirichlet's theorem. Then
$$
 F=\mathbb Q(\sqrt p,\sqrt r)
$$
is linearly disjoint from $E$ since each quadratic subfield ramifies at $p$ or $r$. At every completion of $\mathbb Q$ one of $p,r,pr$ is a square. At an odd prime away from $p,r$, two nonsquare units have square product by reduction and Hensel lifting. At $p,r$ use the congruence and quadratic reciprocity. At two and at the real place the claim is immediate. This property persists at every completion of $K$.

For the three corresponding quadratic characters $\chi_i$, twist $W_a$ by
$$
 J_\gamma=\big(j^{\chi_1(\gamma)},j^{\chi_2(\gamma)},j^{\chi_3(\gamma)}\big)
$$
multiplying the ordinary Galois action. Their sum is zero, so this is an action of the type in §4 throughout the family. It descends projectively by finite Galois descent, for example by taking the tensor product of the translates of a relatively ample bundle with its permutation linearization. Denote the result by $X_a$. Equivalently, twist each factor separately, then blow up the descended centers.

Wherever some $\chi_i$ vanishes, act by $h^{m-n}$ in that factor and by identity elsewhere. This transformation takes $B_{2^n}$ to $B_{2^m}$ and fixes $o$. It commutes with the restricted twisting action since the affected position is untwisted. It consequently gives an isomorphism over that field. This proves agreement over every completion and over $KF$.

Conversely let $K'/K$ be finite of odd degree and suppose that a $K'$-isomorphism exists. After untwisting, let $f_i,\sigma$ be its recovered factor maps and permutation. Over $EK'$ the three characters remain distinct and nontrivial. Indeed $[EK':E]$ divides $[K':K]$ since $E/K$ is Galois, so the biquadratic extension $EF/E$ remains disjoint from $EK'/E$. For every $\gamma$ fixing $EK'$ the descent condition on the product gives
$$
 f_i\circ j^{\chi_i(\gamma)}
   = j^{\chi_{\sigma(i)}(\gamma)}\circ {}^\gamma f_i .
$$
Recovery commutes with Galois because the product map is defined uniquely on a dense open before extension. On the divisor lattice the pullback by the conjugate of $f_i$ agrees with that by $f_i$, since $\gamma$ acts trivially there. Thus
$$
 (j^*)^{\chi_i(\gamma)} f_i^*
   = f_i^* (j^*)^{\chi_{\sigma(i)}(\gamma)} .
$$
As $j^*\ne1$ and $f_i^*$ is invertible, the two characters agree on this subgroup. They are distinct for different positions, so $\sigma(i)=i$. Their nontriviality now gives commutation with $j^*$ for every $i$. Equation (2) makes $2^{m-n}$ a root of unity. Thus $m=n$.

In particular for $K=\mathbb Q$ one may choose any distinct odd primes with the local square property unramified in the splitting field of the lattice. The [second explicit model in §6](GeoCheck.md) allows $p=13,r=17$ by checking good reduction at both primes, so the choice can be made without knowing that splitting field.

All the varieties contain a common dense open over $K$, by removing $D^3$ before twisting. They have a rational point as well. On the twisted copy of $D^3$ use $(\infty,\infty,\infty)$, fixed by the signs and outside both centers. Simple connectivity over $\mathbb C$ follows from that of K3 surfaces and invariance under smooth blowups of codimension at least two, and Kodaira dimension zero by birational invariance of the plurigenera.

## 6. Scope of the argument

For the rational example, local isomorphisms persist over the completions of any finite extension. Every even degree is represented by some extension making the entire sequence isomorphic, by extending a splitting quadratic field. No odd-degree extension does so. The argument makes no assertion that all even-degree fields split the family.

Neither marked centers nor a polarization are part of the input to the isomorphism test. The proof recovers the centers from an arbitrary isomorphism and obtains the polarized stabilizer bound only after descent to the divisor lattice. This distinction is why the sixfold avoids the projective bundle in [the earlier companion construction](https://github.com/Dugongue/MathProofs/blob/fe1d721f30656cb310e44d90e80e78737e96fd42/ManinGanzCompanions/Companions.md).
