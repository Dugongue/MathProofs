# Entire translation orbits of rank jumps on an elliptic K3 surface

## 1. The result

Let $\pi:X\to\mathbb P^1$ be the elliptic K3 surface over $\mathbb Q$ in [Elkies, Theorem 4](https://arxiv.org/pdf/2608.25406#page=3). Write $E_t$ for a smooth fibre of $\pi$. Its generic Mordell–Weil rank over $\mathbb Q(t)$ is 17.

A subset of $X(\mathbb Q)$ is thin if it is contained in a finite union of rational points of proper closed subsets and images of rational points under dominant generically finite maps of degree greater than one from integral varieties. The Hilbert property means that $X(\mathbb Q)$ is nonthin.

**Theorem.** There are an integer $5\le r\le17$, commuting automorphisms $\tau_1,\ldots,\tau_r$ of $X$ over $\mathbb Q$ generating a free abelian group of rank $r$, and a nonthin set $\mathcal U\subseteq X(\mathbb Q)$ with the following property. For each $x\in\mathcal U$ put
$$
 t_{\mathbf n}(x)=\pi(\tau_1^{n_1}\cdots\tau_r^{n_r}x),
 \qquad \mathbf n\in\mathbb Z^r .
$$
Every $E_{t_{\mathbf n}(x)}$ is smooth, has no complex multiplication and satisfies
$$
 \operatorname{rank} E_{t_{\mathbf n}(x)}(\mathbb Q)\ge18 .
$$
The set $\mathcal U$ is a union of free orbits. For **any two distinct points** $z,z'\in\mathcal U$, including points in different orbits, $E_{\pi(z)}$ and $E_{\pi(z')}$ are nonisogenous over $\overline{\mathbb Q}$. In particular $\pi$ is injective on $\mathcal U$ and $\pi(\mathcal U)$ is nonthin in $\mathbb P^1(\mathbb Q)$.

**Conditional analytic consequence.** Assume the rank equality announced in [OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over* $\mathbb Q$, Theorem 1.1](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture). For every such $x$ and all $\mathbf n\in\mathbb Z^r$,
$$
 \operatorname{ord}_{s=1}L(E_{t_{\mathbf n}(x)},s)\ge18.
$$
In particular the first eighteen Taylor coefficients at the centre vanish simultaneously along an entire free abelian orbit. This conclusion uses only rank equality. It requires no formula for the leading coefficient.

[Pastén and Salgado](https://doi.org/10.1007/s00229-024-01554-2) study nonthin rank jumps on double elliptic K3 surfaces. [Elkies](https://arxiv.org/abs/2608.25406) also gives higher ranks after specific base changes. The issue addressed here is imposing a jump and geometric nonisogeny simultaneously at **all** indices for a common initial point. Merely avoiding a thin set for each finite list of indices would not justify this.

## 2. Another fibration on the rank-17 surface

Let $F$ be the fibre class of $\pi$. We use the following data from [Elkies, §§2.1–2.2](https://arxiv.org/pdf/2608.25406#page=4). The surface has geometric Picard rank 19 with all classes defined over $\mathbb Q$, and $\pi$ has no reducible geometric fibres. Its $j$-function is nonconstant. Indeed, its short Weierstrass coefficient of $x$ is nonzero as a polynomial. With no reducible fibres every singular fibre is nodal or cuspidal, giving a pole of $j$ or the value zero, respectively. There is a singular fibre since a K3 surface has Euler number 24. Thus a constant $j$ is impossible.

In the displayed height matrix for the integral sections $P_i$ the entries at $(2,5),(2,3),(5,3)$ are $0,2,1$. The height formula for distinct integral sections with no reducible fibres is $\langle P_i,P_j\rangle=2-P_i\cdot P_j$. It follows that
$$
 D=P_2+P_5,\qquad D^2=0,\qquad D\cdot P_3=1,\qquad D\cdot F=2 .
$$
Here each section has self-intersection $-2$ by adjunction. Both components of $D$ have intersection zero with $D$, so $D$ is nef.

We detail why $|D|$ defines a second elliptic fibration. Riemann–Roch gives at least two sections of $\mathcal O_X(D)$, since $-D$ is not effective. Any fixed part would be a subdivisor of $P_2+P_5$, leaving at most a single $(-2)$-curve as moving part. Such a curve is rigid by negative self-intersection. There is therefore no fixed part. Two members without common components have intersection zero, so there are no base points. The image has dimension one by $D^2=0$. After Stein factorization the degree of the ample divisor on the base divides $D\cdot P_3=1$, and $P_3$ maps with degree one to that base. Thus the base is $\mathbb P^1$, the fibres are connected and $P_3$ is a section. This construction descends over $\mathbb Q$ because the linear system and section are defined there. Generic smoothness and adjunction give an elliptic fibration
$$
 \nu:X\longrightarrow\mathbb P^1,\qquad C_b=\nu^{-1}(b)
$$
with origin $P_3$.

No curve is vertical for both fibrations. A $\pi$-vertical curve would be a whole reduced fibre since $\pi$ has a section and no reducible fibres, and $D\cdot F=2$. Every component of a reducible $\nu$-fibre consequently has positive $F$-degree. The sum of these degrees with multiplicity is two, so there are exactly two components, each with multiplicity one. Each such fibre contributes at least two to the Euler number. Hence there are at most twelve. By the Shioda–Tate formula,
$$
 r=\operatorname{rank} C_{\eta}(\mathbb Q(b))
   =19-2-\#\{\text{reducible geometric fibres of }\nu\}\ge5 .
$$
The geometric rank equals the rational rank here since the Néron–Severi classes are rational and restriction of divisors, adjusted by the zero section, generates the Mordell–Weil group modulo torsion. For background on these surface formulas see [Schütt and Shioda, *Elliptic surfaces*](https://arxiv.org/abs/0907.0298).

Choose sections $Q_1,\ldots,Q_r$ lifting a basis modulo torsion. Their translations on the generic fibre extend to automorphisms of $X$, since a birational self-map of a smooth projective K3 surface is regular. They give the required commuting $\tau_i$. The infinitely many sections of $\pi$ give Zariski density of $X(\mathbb Q)$. A complex K3 surface is simply connected. The lack of common vertical curves now gives the Hilbert property by [Demeio, Theorem 1.2](https://arxiv.org/pdf/1808.09808#page=2).

## 3. Rank at almost every rational point of a transverse fibre

On each smooth $C_b$ the map $t=\pi|_{C_b}$ has degree two. Denote its deck involution by $\iota_b$. These involutions come from the involution $\iota$ of the quadratic extension $\mathbb Q(X)/\mathbb Q(\pi,\nu)$, again regular on the K3 surface. On the generic $\pi$-fibre the map $\nu$ also has degree two, so $\iota$ acts there as $z\mapsto A-z$ for some point $A$. Indeed any degree-two pencil on a genus-one curve pairs two points whose sum is the fixed divisor class of the pencil.

For $b\in\mathbb P^1(\mathbb Q)$ with $C_b$ smooth and $C_b(\mathbb Q)$ infinite, let $R_b$ be the tautological point on $E_t$ over $\mathbb Q(C_b)$ given by inclusion of $C_b$ in $X$. Except for finitely many such $b$, the difference $R_b-\iota_b R_b$ is nontorsion. To see this, take $M=16!$. If the difference were torsion, its values at rational points over smooth $E_t$ would be killed by $M$ by [Mazur's torsion theorem](https://doi.org/10.1007/BF02684339). These points are dense on $C_b$. The equation
$$
 [M]\big(z-\iota z\big)=0
$$
would hold on its entire smooth-fibre open. On the generic $\pi$-fibre the left side is $[M]\big(2z-A\big)$, a nonconstant map. The closure of its zero locus over the smooth base is therefore a proper closed subset of $X$, containing only finitely many whole $C_b$.

For every remaining $b$, the new point $R_b$ is independent of the seventeen sections pulled back from $\pi$. Any relation involving a nonzero multiple of $R_b$, subtracted from its conjugate, would make the difference torsion. The base-changed curve has nonconstant $j$ since $t$ is finite. [Silverman's specialization theorem, Theorem C.20.3](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf#page=468) implies that all but finitely many $z\in C_b(\mathbb Q)$ give smooth fibres $E_{\pi(z)}$ of rank at least 18. We may also exclude CM fibres at a cost of finitely many points, since there are only finitely many rational CM $j$-invariants.

## 4. Isogeny collisions on a rational elliptic parameter curve

**Lemma.** Let $C/\mathbb Q$ be an elliptic curve, and let $J:C\to\mathbb P^1$ be a nonconstant rational $j$-map satisfying $J(c-z)=J(z)$ for some $c\in C(\mathbb Q)$. Apart from finitely many ordered pairs of rational points, whenever $J(z),J(z')$ are finite non-CM invariants of geometrically isogenous elliptic curves over $\mathbb Q$, one has
$$
 z'-z\in C(\mathbb Q)_{\rm tors}
 \quad\text{or}\quad
 z'+z-c\in C(\mathbb Q)_{\rm tors}.
$$

**Proof.** For two geometrically isogenous non-CM elliptic curves over $\mathbb Q$, their geometric homomorphism group is free of rank one. A generator has cyclic kernel, since a noncyclic kernel contains the entire $\ell$-torsion for some prime $\ell$, forcing divisibility of the homomorphism by $\ell$. Galois acts on the generator by a sign, so its kernel is rational. The quotient is a rational cyclic isogeny with the required target $j$-invariant. By the [Mazur–Kenku bound](https://doi.org/10.1007/s40993-025-00647-5) its degree is at most 163, also allowing degree one.

For each of these finitely many possible degrees $N$, pull back the closed modular correspondence from $\mathbb P^1\times\mathbb P^1$ by $J\times J$. Its projections are finite, so the resulting curves have no vertical or horizontal components. We may discard their finitely many singular and intersection points. An irreducible geometric component with infinitely many rational points is defined over $\mathbb Q$. Its normalization has genus at least one since it maps nontrivially to $C$, and at most one by [Faltings' theorem](https://doi.org/10.1007/BF01388432). Thus it is an elliptic curve over $\mathbb Q$ after choosing a rational origin.

The two projection maps $f,g$ from this elliptic curve to $C$ have equal degree. Indeed the two $j$-maps on $X_0(N)$ have equal degree by the dual-isogeny involution, and the normalization of the component maps finitely onto the normalization of the modular correspondence. Both composites with $J$ therefore have equal degree. Moreover $Jf$ and $Jg$ have the same pole set since the two modular projections have precisely the cusps above infinity.

Subtracting their values at the origin turns $f,g$ into rational isogenies of equal degree. The rational endomorphism algebra over $\mathbb Q$ of any elliptic curve over $\mathbb Q$ is $\mathbb Q$, as seen from its faithful action on the one-dimensional tangent space. Consequently these two isogenies differ by a sign. On the original component $z'=\pm z+a$ for some $a\in C(\mathbb Q)$. This transformation preserves the finite nonempty pole set of $J$ by the pole assertion and surjectivity of $f$. In the plus case $a$ is torsion. In the minus case compose with $z\mapsto c-z$, also preserving that pole set, to conclude that $a-c$ is torsion. The remaining components contribute only finitely many rational pairs. $\square$

Apply the lemma with $C=C_b$ and $J=j\circ\pi|_{C_b}$. The required reflection is $\iota_b$, so $c=\iota_b(0)$.

## 5. Choosing whole orbits while avoiding an arbitrary thin set

We first obtain fibres on which the specialized sections generate a torsion-free subgroup $H_b$ of rank $r$ **and** $C_b(\mathbb Q)/H_b$ has positive rank. Put $K=\mathbb Q(b)$, $C=C_\eta$, and view the generic point $Q_*$ of $C$ as the identity map in $C(K(C))$. The $r+1$ points $Q_*,Q_1,\ldots,Q_r$ are independent modulo 17 in this group. Indeed a relation
$$
 [17]R=aQ_*+\sum_i a_i Q_i,\qquad 0\le a,a_i<17
$$
would give a morphism $R:C\to C$ with $17^2\deg R=a^2$ if $a\ne0$. This is impossible. Otherwise $R$ is constant and lies in $C(K)$, and the chosen basis forces all $a_i=0$.

On the smooth open of $\nu$, pull the elliptic scheme back to $X$. For each nonzero coefficient tuple, the inverse image of the displayed combination under multiplication by 17 is a finite étale cover of that open of $X$ with no component of degree one. The union of their rational images and the omitted closed set is thin. Away from it, the $r$ specialized sections and the initial point remain independent modulo 17. Mazur's theorem excludes rational torsion of order 17, so these points are independent modulo torsion as well.

Now fix any thin set $W\subset X(\mathbb Q)$. Enlarge it by the preceding thin exceptions. We record how to avoid this enlarged set on a general $C_b$. For each defining cover of $X$, take a smooth projective model of its source resolving the map to $X$. Include the images of these models' rational points in the enlargement, together with the closures of the images of the discarded lower-dimensional loci. By generic smoothness, for all but finitely many $b$ the source fibre over $b$ is a disjoint union of smooth projective curves over the algebraic closure. Every component maps nonconstantly to $C_b$ after removing finitely many more $b$, since a generically finite proper surface map contracts only finitely many curves. A component with rational points is defined over $\mathbb Q$, as the geometric components are disjoint. Its genus is at least one. In genus greater than one the rational image is finite by Faltings. In genus one a rational point identifies the map with a translated isogeny, whose rational image is a coset of a finite-index subgroup of $C_b(\mathbb Q)$ by the dual isogeny and finite generation. Proper closed exceptions on $X$ cut out only finitely many points on these fibres.

By the Hilbert property choose $x_0$ outside this entire thin enlargement, also excluding the finitely many base values just discarded and the exceptional values in §3. On $C_b$ for $b=\nu(x_0)$, a whole coset of a finite-index subgroup through $x_0$, minus finitely many points, avoids $W$. Indeed intersect the finite-index subgroups from the genus-one images. Since $C_b(\mathbb Q)/H_b$ has positive rank, this coset meets infinitely many distinct cosets modulo $H_b$.

Only finitely many cosets $z+H_b$ must be discarded. Remove those containing a bad specialization from §3 or a coordinate of one of the finitely many exceptional pairs in §4. Distinct points in a surviving coset cannot differ by torsion because $H_b$ is torsion-free. A collision of reflection type would force
$$
 2z-c\in H_b+C_b(\mathbb Q)_{\rm tors}.
$$
This excludes only finitely many further cosets because the quotient by $H_b$ is finitely generated and its 2-torsion is finite. Choose a point $x$ outside $W$ in a remaining coset. Its entire orbit under the fixed translations is the desired coset, and every index gives a distinct geometric isogeny class.

The construction still works if, after selecting $b$, one excludes any additional finite subset of $C_b(\mathbb Q)$ from the **whole** orbit. Only finitely many more cosets are then lost.

## 6. Separating all orbits at once

First, for a fixed elliptic curve $B/\mathbb Q$, the rational $b$ for which $C_b$ is $\mathbb Q$-isogenous to $B$ form a thin set. By the finiteness of rational isomorphism classes in a rational isogeny class, a consequence of [Faltings' finiteness theorem](https://doi.org/10.1007/BF01388432), it suffices to treat isomorphism to one given curve. If the $j$-map of $\nu$ varies, this gives only finitely many parameters. Otherwise work over a nonempty open of the base with a short Weierstrass equation. An origin-preserving isomorphism from a fixed curve with coefficients $A_0,B_0$ requires
$$
 A(b)=u^4 A_0,\qquad B(b)=u^6 B_0,\qquad u\ne0.
$$
These equations define a generically finite cover when the constant invariants match. No component can have degree one over $\mathbb Q$, since the generic isomorphism would make $X$ birational to a product of an elliptic curve and $\mathbb P^1$. Their irregularities are different, and irregularity is birationally invariant for smooth projective surfaces. This proves thinness also in the constant case.

Second, suppose $C_b$ and $C_{b'}$ are not $\mathbb Q$-isogenous. There are only finitely many pairs $(z,z')\in C_b(\mathbb Q)\times C_{b'}(\mathbb Q)$ giving smooth non-CM, geometrically isogenous $\pi$-fibres. Indeed pull back the same finite list of modular correspondences as in §4, now using the two different parameter curves. Infinitely many rational pairs would again give a component whose normalization is an elliptic curve over $\mathbb Q$. Its two nonconstant projections would induce rational isogenies to both parameter curves, a contradiction.

There are countably many finite lists of thin-set data over $\mathbb Q$. Enumerate the corresponding thin sets $W_1,W_2,\ldots$ so that every thin subset is contained in one of them. At step $i$ apply §5 to $W_i$, first enlarging it by the pullbacks along $\nu$ of the finitely many thin sets of parameters isogenous to previously chosen parameter curves. Here a thin set on the line pulls back to a thin set under either fibration, since the geometrically integral generic fibre preserves integrality and degree of the defining covers at the generic point. After the new $b$ is selected, the second observation permits us to exclude every collision with prior orbits by deleting finitely many additional cosets. We obtain an entire orbit containing a point outside $W_i$.

The union $\mathcal U$ of the selected orbits is nonthin by construction. Its distinct points give pairwise geometrically nonisogenous curves. The pullback observation applied to $\pi$ proves nonthinness of $\pi(\mathcal U)$ as well. This proves the theorem. The analytic consequence follows by applying the stated conditional rank equality to each curve. $\square$
