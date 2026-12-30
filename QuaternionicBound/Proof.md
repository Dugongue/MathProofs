# A uniform bound of eight via a quaternionic fourfold

**Theorem.** Over $F=\mathbb Q(i)$ there are geometrically simple abelian fourfolds $B,B'$ with
$$
B^2\simeq B\times B'\simeq (B')^2,\qquad
B_{\overline{\mathbb Q}}\not\simeq B'_{\overline{\mathbb Q}},\qquad
\operatorname{Hom}_{\overline{\mathbb Q}}(B,B^c)=0
$$
where $c$ denotes complex conjugation. Their rational geometric endomorphism algebra is the Hamilton quaternion algebra and all geometric endomorphisms are defined over $F$.

Consequently the least dimension $d(k)$ of an abelian variety with non-Hermite endomorphism ring satisfies
$$
d(k)\le 4[k(i) : k]\le8
$$
over every field of characteristic zero. This answers the uniform-bound part of [Ganz, *The Grothendieck ring of varieties is not reduced in characteristic zero*](https://hexagonmath.org/pdf/2612.01162v1), Question 12.6. The universal bound is sharp since $d(\mathbb R)=8$ by Theorem 4.5 there. The order used here is different from the discriminant-eleven order specified in Question 5.21. The possible intermediate values of $d(k)$ are a separate question.

## 1. A family with Hamilton multiplication

Write $D=(-1,-1)_{\mathbb Q}$ and $O=\mathbb Z[ I,J ]$ with $I^2=J^2=-1$, $IJ=-JI$. Take the genus-four family
$$
C_t\colon\quad y^2=x(x^4-1)(x^2-t^2)(x^2-t^{-2})
$$
with distinct branch points. This is the pullback of the family of [Cantoral-Farfán, Lombardo and Voight, Section 4.4](https://jvoight.github.io/articles/TypeIIIExample-081623.pdf#page=24) by $2a=-(t^2+t^{-2})$. Write $X_t$ for its Jacobian. The maps
$$
I:(x,y)\mapsto(-x,iy),\qquad J:(x,y)\mapsto(1/x,iy/x^5)
$$
square to the hyperelliptic involution and anticommute up to that involution. Their induced actions give $O\subset\operatorname{End}_F(X_t)$ for $t\in F$.

Here is a geometric proof of the generic endomorphism assertion for this family. At $t=1$ the stable limit after base change has a genus-two central component
$$
Y\colon\quad y^2=x(x^4-1)
$$
and two elliptic tails with $j=1728$. Indeed the two triples around $1,-1$ separate on the base by blowing up these two points. On the new components the three sections have limiting coordinates $0,1,-1$ using $(x\mp1)/(t-1)$. Each node is branched in the admissible double cover because the number of markings on that tail is odd. Thus the covers of the tails have fourth branch point at infinity, and the central branch set is $0,\infty,\pm1,\pm i$. Equivalently, normalize the double cover after adjoining a square root of $t-1$. At a node the base equation $uv=t-1$ has local cover $u=U^2,v=V^2,UV=\sqrt{t-1}$ after absorbing units étale locally, by the odd multiplicity of the triple. This gives the stated compact-type limit. Its Jacobian is the product of the three Jacobians and the generic endomorphism algebra injects into the endomorphism algebra of this good reduction, by specialization on Tate modules.

The Jacobian of $Y$ is isogenous to the square of a CM elliptic curve for $\mathbb Q(\sqrt{-2})$. Indeed the automorphism $(x,y)\mapsto(ix,\zeta_8 y)$ with $\zeta_8^2=i$ acts on differentials with eigenvalues $\zeta_8,\zeta_8^3$. Its sum with its cube acts by the scalar $\sqrt{-2}$ up to sign. The rational homology is therefore two-dimensional over that imaginary quadratic field with complex structure given by the field action. Splitting into two field lines gives the asserted isogeny. Hence the geometric generic endomorphism algebra $A$ satisfies
$$
D\subseteq A\hookrightarrow M_2(\mathbb Q(i))\times M_2(\mathbb Q(\sqrt{-2})).
$$

Each projection of $A$ contains $D$ and is either $D$ or the whole factor by dimension as a left $D$-space. If $A$ is simple it embeds in both, so must equal $D$, since the two larger algebras have different centers. Otherwise semisimplicity and simplicity of both images show that $A$ is the product of its images. Its two central projectors split the geometric generic Jacobian up to isogeny into two surfaces carrying $D$ (each has rational homology of dimension divisible by four).

Such a complex surface is isogenous to a square of a CM elliptic curve. To see this, identify rational homology with the left module $D$. Average a polarization over the eight signed basis units. Relative to the usual norm inner product the resulting alternating form is given by an invertible skew operator commuting with these left multiplications, hence by right multiplication by a nonzero rational pure quaternion $b$. The complex structure is right multiplication by a real unit quaternion of square $-1$. It preserves both forms and therefore commutes with $b$. It lies in $\mathbb R[b]$, so splitting into two right $\mathbb Q[b]$-lines proves the assertion.

This would make the geometric generic Jacobian isogenous to a constant abelian variety over $\overline{\mathbb Q}$, after embedding with $t$ transcendental in $\mathbb C$. A finite subgroup of a constant abelian variety in characteristic zero is defined over $\overline{\mathbb Q}$, and so is any polarization on a constant abelian variety by rigidity. Torelli would then make the curve constant. This contradicts the varying cross ratio of $0,1,\infty,t$ in its hyperelliptic branch set. Thus $A=D$.

## 2. Choosing a parameter and its conjugate

Impose
$$
t=2z^2,\qquad t-1=s^2 .
$$
The conic $2z^2-s^2=1$ is rational with point $(1,1)$. Work over an open of the parameter line on which the family is smooth. The geometric generic algebra stays $D$ under this dominant pullback.

We can choose a point over $F$ such that $X=X_t$ has geometric endomorphism algebra $D$ and $\operatorname{Hom}_{\overline{\mathbb Q}}(X,X^c)=0$. Here are details of the simultaneous specialization. Restrict the open parameter line and the abelian scheme from $F$ to $\mathbb Q$ by Weil restriction. The new base is an open of affine two-space. Over $F$ the scheme is the product family in two independent parameters. The two generic factors are geometrically simple and nonisogenous. Indeed embed their function field into $\mathbb C$ with the two parameters algebraically independent. A variety isogenous to the first would descend to the algebraic closure of its parameter field by the finite-subgroup argument above. Applying rigidity and Torelli to the second then contradicts independence of the cross ratio. Thus the geometric generic endomorphism algebra of the product is $D\times D$.

Apply Hilbert irreducibility to preserve the image on a fixed integral Tate module, as in Section 5.3 of the linked work of Ganz. Briefly the image is a compact $\ell$-adic matrix group with an open normal finitely generated pro-$\ell$ subgroup. The Frattini subgroup of the latter is open and normal in the image. Surjectivity on the finite quotient by this Frattini subgroup forces equality of the closed images, and is achieved by Hilbert irreducibility on the corresponding connected finite étale cover. By the Tate isogeny theorem of Faltings over finitely generated fields of characteristic zero the geometric rational endomorphism algebra tensored with $\mathbb Q_\ell$ is the centralizer of the identity component of the Zariski closure of the image. Indeed one passes to a finite extension defining all endomorphisms and making the closure connected. Thus the specialized geometric algebra still has dimension eight. The visible copy of $D\times D$ exhausts it. A rational point of the restricted base gives the desired $F$-point. All rational geometric endomorphisms of $X$ are defined over $F$ since $I,J$ are.

## 3. A small Galois-stable kernel

Write $e_b$ for the class of the branch point over $b$ minus the point at infinity, for each finite branch coordinate. These nine classes generate $X[2]$ with just the relation that their sum is zero. Put $P=e_t$ and
$$
V=O P=\langle e_t,e_{-t},e_{1/t}+e_0,e_{-1/t}+e_0\rangle_{\mathbb F_2}.
$$
The four displayed vectors are independent. Choose any $Q$ with $2Q=P$ and let $H\subset X[4]$ be generated by all its Galois conjugates over $F$. We claim
$$
W=H\cap X[2]\quad\text{satisfies}\quad W\cap V=\langle P\rangle .
$$

Indeed $W$ is generated by $P$ and the differences $\sigma Q-Q$. By [Zarhin, Theorem 4.5](https://arxiv.org/pdf/1807.07008#page=11) the latter, modulo $P$, are the sums of the $e_b$ for $b\ne t$ at which $\sigma$ changes the sign of $\sqrt{t-b}$. In that formula one may include the index $t$ to make the set of sign changes even, since its root is zero. The halving formula is Galois equivariant, and all two-torsion is rational. Thus the same description works for sums, with a single combined sign character on $F^\times/F^{\times2}$.

The coefficients at $1$ and $-t$ are zero, since $t-1$ and $2t$ are squares. In comparing a vector of $W$ with one in $V$ the coefficient at $1$ therefore rules out use of the all-ones relation. The coefficients at $-1,i,-i$ must then also vanish. So the character vanishes on $t+1,t-i,t+i$. By
$$
t-1/t=(t-1)(t+1)/t,\qquad t+1/t=(t-i)(t+i)/t
$$
the coefficients at $0,1/t,-1/t$ are all equal. In $V$ the first of these is the sum of the latter two, so all three vanish. This proves the claim.

## 4. Moving the kernel

In $(O/4O)^\times$ put
$$
u=[I,1+I+J]=I(1+I+J)I^{-1}(1+I+J)^{-1}.
$$
The second unit has norm three. The commutator is congruent to $1$ modulo two and is nonscalar modulo four, since its numerator before division by three is $(1+I-J)(1-I-J)=1-2J-2IJ$. The subgroup $H'=uH$ is defined over $F$, with the same $W$ and the same doubled subgroup $\langle P\rangle$. Set $B=X/H$ and $B'=X/H'$.

Over any ring, $\operatorname{diag}([a,b],1)$ is elementary for units $a,b$. Indeed it is the product of $\operatorname{diag}(v,v^{-1})$ for $v=a,b,(ba)^{-1}$ in that order. Each such diagonal equals $w(v)w(-1)$ with $w(v)=e_{12}(v)e_{21}(-v^{-1})e_{12}(v)$. Thus $\operatorname{diag}(u,1)$ lifts as a word of elementary automorphisms of $X^2$ over $F$. Interchanging the coordinates gives the other lift. Acting on the product kernels proves all three product isomorphisms.

A geometric isomorphism $B\to B'$ preserving zero would induce a quasi-endomorphism $a$ of $X$ of degree one by the quotient isogenies. It belongs to $O[1/2]$. In fact four times $a$ is integral as an endomorphism, and every element of the endomorphism order has half-integral Lipschitz coordinates by integrality of its reduced traces after multiplication by the four basis elements. The reduced norm of $a$ is one, since its determinant on rational homology $D^2$ is the fourth power of this positive norm. A sum of four squares of dyadic rationals equal to one has either integral coordinates or all four coordinates odd halves. To see this, clear a least common power of two in the denominators. If it is greater than one, reduction modulo four forces all four numerators odd, and reduction modulo eight then excludes a denominator divisible by four.

The odd-half case is impossible. Write $a=b/2$ with $b\in O$ having all coefficients odd. For the quotient maps $\pi,\pi'$ and the putative isomorphism $f$, we have $\pi'b=2f\pi$. Hence $bQ\in H'$ and $bP\in 2H'=\langle P\rangle$, contradicting independence of the four orbit vectors. Thus $a$ is a signed basis element taking $H$ to $H'$. It fixes $P$ and therefore equals $\pm1$. But $uQ-Q$ is in $V$ and outside $\langle P\rangle$, since $(u-1)/2$ modulo two has a nonzero nonscalar coordinate. It cannot lie in $W$, so $H'\ne H$. This proves geometric nonisomorphism. Isogeny transfers the rational endomorphism and conjugate-vanishing statements to the quotients. Galois invariance of the rational endomorphisms implies invariance of integral endomorphisms by torsion-freeness.

## 5. Descent and the bound

For $i\in k$ take the base changes of $B,B'$ directly. Otherwise take the Weil restrictions from $k(i)$ to $k$. Products are preserved, and over an algebraic closure the two factors coming from conjugate embeddings have no homomorphisms between their isogeny classes. Thus an isomorphism between the restricted varieties would give an isomorphism on each factor, which is impossible. These assertions survive algebraically closed extensions by rigidity.

Writing $Y,Y'$ for the resulting varieties, the module $\operatorname{Hom}_k(Y,Y')$ over $\operatorname{End}_k(Y)$ is stably free of rank one by $Y\times Y'\simeq Y^2$. It cannot be free since $\operatorname{Hom}_k(Y,-)$ is fully faithful on summands of powers of $Y$. This proves the dimension bound. The class $[Y]-[Y']$ has square zero and remains nonzero modulo the affine line after every field extension, by the stable birational measure and Albanese.

## 6. All real closed fields

**Corollary.** One has $d(k)=8$ for every real closed field $k$, including those that do not embed in $\mathbb R$. This settles the real closed case in Questions 4.21 and 12.6 of the linked work.

Indeed let $A/k$ be any abelian variety and descend it to an abelian variety $A_0$ over a finitely generated subfield $K_0\subset k$. All endomorphisms over $k(i)$ are defined over the algebraic closure of $K_0$ there, by rigidity. Choose a finite Galois extension $K/K_0$ inside $k(i)$ containing $i$ and defining a basis of the geometric endomorphism group. Complex conjugation over $k$ restricts to an involution $\sigma$ of $K$. Its fixed field $K_1$ lies in $k$ and $K=K_1(i)$.

The finitely generated field $K_1$ embeds as a field in $\mathbb R$. To see this, take a transcendence basis and a primitive element for the remaining finite separable extension. Clear denominators in its minimal polynomial. The existence of parameter values with nonvanishing leading coefficient and a simple real root holds in $k$ and hence in $\mathbb R$ by the transfer principle for real closed fields. It holds on a nonempty open set of real parameters by the implicit function theorem. This open set contains an algebraically independent tuple, as the countable union of the zero sets of nonzero rational polynomials has empty interior by Baire. For an empty transcendence basis one just uses the real root. This constructs the embedding without requiring preservation of the original ordering.

Extend to $K\hookrightarrow\mathbb C$ by sending $i$ to $i$. The new complex conjugation restricts to precisely $\sigma$. Since all geometric endomorphisms are defined over $K$ and unchanged by algebraically closed extension, taking fixed rings gives
$$
\operatorname{End}_k(A)\simeq\operatorname{End}_{\mathbb R}(A_0\otimes_{K_0}\mathbb R).
$$
The real lower bound of Ganz, Theorem 4.6, therefore applies in every dimension below eight. Section 5 supplies the matching upper bound.

## 7. A point obstruction for torsors

The last question of Ganz, Question 12.6, concerning a difference $[A]-[Y]$ with $A$ abelian and $Y$ a nontrivial torsor under an abelian variety, has a negative answer in every dimension over any field of characteristic zero.

On smooth projective varieties count the connected components having a rational point. This defines a ring homomorphism $K_0(\mathrm{Var}_k)\to\mathbb Z$ by Bittner's presentation. For the blowup relation, a connected smooth component remains connected on blowing up a proper smooth center, and existence of a rational point is unchanged since the fibers over rational points are points or split projective spaces. The exceptional projective bundle contributes exactly the count for the center. Components wholly in the center cancel separately. Multiplicativity holds since a connected smooth projective variety with a rational point is geometrically connected by its finite étale algebra of constants, and a rational point of a product projects to rational points in both factors.

Such a torsor $Y$ is smooth projective, as is seen over a finite Galois splitting field and by descent of an ample bundle using the tensor product of its conjugates. It has no rational point, whereas $A$ has the identity. The homomorphism takes $[A]-[Y]$ to one, so the difference cannot be nilpotent.
