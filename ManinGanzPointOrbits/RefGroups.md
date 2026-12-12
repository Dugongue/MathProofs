# Conjugacy of automorphisms on one smooth projective variety

*Research draft. This uses the K3 and group lemmas from [the ordinary isomorphism papers](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism). It requires no conjectural arithmetic.*

## 1. Results

**Theorem A.** There is a single smooth projective geometrically integral variety $W/\mathbb Q$ and a computable sequence of infinite-order automorphisms of $W$ such that conjugacy in the full automorphism group realizes every computably enumerable equivalence relation. Conjugacy to one fixed automorphism is c.e.-complete. All answers agree over every characteristic-zero field. The variety is simply connected over $\mathbb C$ and has Kodaira dimension zero. All the displayed automorphisms are birationally conjugate over $\mathbb Q$.

There is a natural description of the entire automorphism group as a subgroup of a fixed finite product of rank-two free groups. Membership in this subgroup is decidable on tuples of words. It is an iterated split extension by free groups of countably infinite rank. Conjugacy is considered on this explicit word presentation of the elements. No finite generation of the group is assumed.

**Theorem B.** In the [projective-line construction](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md) one can take $W$ as the variety before the last blowup. **All rational fibres then have the same geometric automorphism group**, canonically identified by descent to the same subgroup of $\operatorname{Aut}(W)$. This common group surjects onto a free group of countably infinite rank. Isomorphism between the fibres still realizes a universal computably enumerable equivalence relation.

Both results use only two choices of K3 surface with paired curves, each repeated finitely many times, and the auxiliary K3 surface for the levels. In particular the product birational model has at most three K3 isomorphism types. We give the reduction to two choices first.

## 2. Two choices of vertex

Use the matrices and notation from [Imposing group relators, §§2–4](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitGroups.md). Write
$$
 \Gamma=\langle a,b\rangle,\quad
 a(t)=t+2,\quad b(t)=t/(1-2t),\quad
 L=\langle x=b,\ y=aba^{-1},\ z=a^2\rangle.
$$
Here $\Gamma$ is free on $a,b$, and $L$ is its index-two subgroup of even $a$ exponent. Take vertices for the graphs of the following two homomorphisms on $\Gamma$.
$$
 A(a)=a,\quad A(b)=ab,\qquad
 \phi(a)=c,\quad\phi(b)=d,\qquad c(t)=-1/t,\quad d(t)=t+4 .
$$
These satisfy the no-common-fixed-point test in [the geometric construction, Theorem 2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitSurfaces.md). Constant edges impose conjugations in $\mathrm{PGL}_2(\mathbb Q)$, so the following operations require no additional vertex types.

* The operation $V$ is $A^2$ on $L$. Conjugation by $t\mapsto 1-t$ sends $a,b$ to $a^{-1},ab$. Following this by $A^{-1}$ gives inversion of $a$ alone. Following that inversion by conjugation by $a$ gives $J$, and following the inversion instead by conjugation by $t\mapsto -t$ gives $I$. Use the ambient $\Gamma$ at the intermediate steps, since $A$ need not preserve $L$.
* Conjugation by $s(t)=2/t$ gives $R$ on $L$. The domain restriction is itself available. For $g\in\Gamma$ require $\phi(g)\in\Gamma$ by attaching a fresh vertex with this value at its input and its output unconstrained. Indeed $\phi(L)=K=\langle d,d'\rangle$ with $d'=cdc$, and $d=a^2,d'=b^2$. Odd $a$ exponent gives nonidentity reduction modulo two, whereas $\Gamma$ reduces trivially. Thus the test selects precisely $L$.
* The quotient $q_0=\phi|_L$ has values in $K$. Use $q=q_0 R J$ with its **actual** output matrix. It kills $y$ and sends $x,z$ to $d'd,d$, a free basis of $K$. Write $\theta:F(x,z)\to K$ for this identification. Every comparison of outputs in the group construction can be made directly inside $K$.

Consequently the relation in [the main paper, §2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md) can be realized on $K$ using just these two types. Let $Q$ denote the quotient of the main paper with universal word problem and put $N=\ker(K\xrightarrow{\theta^{-1}} F(x,z)\to Q)$. Pin the initial value to the identity. The final value ranges over exactly $N$.

## 3. The whole solution group

On each repeated K3 vertex use the marks, repeated-factor diagonals and two-form quadrics of the geometric construction with the auxiliary K3 levels of the projective-line construction. Every abstract automorphism recovers the individual factors and acts identically on the three copies at a vertex. Its symplectic action on the first marked curve is an element of $\Gamma$. **The first label determines the automorphism uniquely.** Indeed all symplectic actions are even words in the three deck involutions, hence generated by the two successive products with the first involution. On the first curve these products freely generate $\Gamma$. A word acting trivially there therefore reduces to the empty word in the two generators. This argument does not need faithfulness of the second label. Each allowed first label has a lift over $\mathbb Q$.

Thus the entire geometric automorphism group is the group of solutions in the input labels, with componentwise product. Membership of a tuple of words is decidable by testing the finitely many matrix equations. Each auxiliary vertex used only as a domain test is uniquely determined by its prescribed input. Reading an $A$-vertex backwards is also deterministic.

For precision, take the sequence of shifts $M_i$ of the main construction imposing the finite presentation of $Q$. A step from $k_{i-1}$ to $k_i$ is implemented by one variable $l_i\in L$ with
$$
 q(l_i)=k_{i-1},\qquad k_i=q(M_i(l_i)).
$$
Use fresh vertices in each operation and identify only the required labels. For any fixed $l_i$ all intermediate labels are uniquely determined, since its two paths to the outputs consist of the operations just described. The pin imposes $k_0=1$. Each $M_i$ is an automorphism of $L$ fixing $x,z$ and can use the two types in §2. For every $k_{i-1}\in K$ the next choice exists because $q$ is onto. If there are $r$ steps, attach one **additional** vertex of type $\phi$ with input $l\in\Gamma$ and output $k_r$. Necessarily $l\in L$ by parity. This adds just the equation $q_0(l)=k_r$ and leaves every previous solution extendible. Let $W$ denote the resulting fixed model.

Forgetting the last variable at any stage is a split surjection of solution groups. Indeed both $q$ and $q_0$ have homomorphic sections obtained by lifting a free basis. For a new step the kernel is $\ker q$, and for the additional vertex it is $\ker q_0$. These are both free groups of countably infinite rank. In each case the map kills one element of a free basis of $L$ and sends the others to a free basis, so the conjugates of the killed generator by the complementary free factor form a free basis of the kernel by free-product normal form. Starting with the trivial group proves the iterated extension assertion.

## 4. Conjugacy

Projection of $\operatorname{Aut}(W)$ to the additional vertex has image exactly $q_0^{-1}(N)$ inside $L$. Fix a homomorphic section $\sigma:K\to L$ of $q_0$ and for $u\in K$ let $\alpha_u$ have trivial action at every earlier vertex and input
$$
 \sigma(u)z\sigma(u)^{-1}
$$
at the additional one. This is allowed since $q_0(z)=1$. All these automorphisms have infinite order. They are effective as compositions of fixed deck maps lifted through fixed blowups. On the product before the blowups they are conjugate by acting only at the additional triple of copies, hence they are birationally conjugate on $W$.

For an ordinary conjugacy from $\alpha_u$ to $\alpha_v$, the additional input $l$ of the conjugator must satisfy
$$
 \sigma(v)^{-1}l\sigma(u)\in C_L(z)=\langle z\rangle .
$$
The centralizer equality follows directly from the free basis. Applying $q_0$ gives $vu^{-1}\in N$. Conversely, if this holds, $l=\sigma(v)\sigma(u)^{-1}$ occurs at that vertex and any completion to a solution gives the required conjugacy. Indeed all earlier coordinates conjugate the identity to itself. Hence conjugacy is exactly equality in $K/N$. This gives both completeness assertions including the fixed reference $\alpha_1$. The same argument would work if conjugacy of the **cyclic subgroups** were requested, since $z$ and $z^{-1}$ are not conjugate in $L$ by abelianization.

Conjugacy among all admissible word tuples is c.e. by enumerating conjugators and testing equality. For the displayed inputs the reductions are unchanged over any characteristic-zero field, by rationality and uniqueness of the lifts. The geometric properties of $W$ follow from its construction as a smooth blowup sequence on a product of K3 surfaces.

## 5. Automorphisms of all rational fibres

The action of $N$ on the rational projective line is free. In fact every nonidentity element of $N$ is hyperbolic as a real projective transformation. To prove this, first consider a cyclically reduced mixed word in $d,d'$ up to cyclic permutation. One can arrange that it acts first by a nonzero upper power and then alternately by lower and upper powers, ending at a lower one. Starting on a column $(u,v)$ with $|u|<|v|$, the upper power replaces $u$ by $u+4jv$ for $j\ne0$, increasing the sup norm by a factor at least three and reversing the dominant coordinate. The analogous statement holds for the lower powers. Iterating the whole word gives exponential growth, proving hyperbolicity by the Jordan form. Thus the only possible nonidentity exceptions in $K$ are conjugates of powers of $d,d'$.

Both have infinite order modulo $N$. Under $\theta^{-1}$ they give $z,xz^{-1}$. In $Q$ the exponent of the stable letter $z$ defines a homomorphism to $\mathbb Z$ since all relators use $x^{-1}$ and $z^{-1}x^{-1}z$. These two elements have exponents $1,-1$. This excludes the exceptions. Finally, a determinant-one integral hyperbolic matrix cannot preserve a rational direction, since on a primitive integral representative its eigenvalue would have to be $\pm1$.

At a new level use the output $k_r$ to move the center according to the projective-line construction. The rational parameters give
$$
 X_p\simeq X_{p'}\iff p'=n(p)\text{ for some }n\in N .
$$
Universality persists, using $u(1)$ as parameters for $u\in K$. The point $1$ has trivial stabilizer even in $K$. Indeed it is fixed by no hyperbolic matrix as above, and it lies in neither the orbit of $0$ nor that of $\infty$ by reduction modulo two. These are the only two possible orbits of parabolic fixed points.

For every rational $p$, all geometric automorphisms of $X_p$ descend to the very same subgroup $\ker(k_r)$ of $\operatorname{Aut}(W)$ and every element of that subgroup lifts, since $N$ acts freely on rational points. Projection to the last input gives a split surjection of this common subgroup onto $\ker q_0$, by taking every earlier input trivial. Thus it surjects onto a free group of countably infinite rank. In fact the same common-group description holds for all geometric parameters outside the real quadratic fixed points of hyperbolic elements, using a complex embedding for algebraic parameters.

The conjugacy calculation of §4 takes place in the larger group $\operatorname{Aut}(W)$. It should not be transferred to $\ker(k_r)$, where the extra coordinate is restricted to $\ker q_0$.
