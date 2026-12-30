# Locally isomorphic number fields with a motivic difference of order two

**Theorem.** There are number fields $K_0,K_1$ of degree $280$ over $\mathbb Q$ with isomorphic algebras over every completion of $\mathbb Q$ such that
$$
\Delta=[\operatorname{Spec}K_0]-[\operatorname{Spec}K_1]
$$
has exact order two and square zero both in the Grothendieck ring of stacks with affine stabilizers and in the dimension completion of the Lefschetz localization. For each $r\ge1$ there are $2^r$ pairwise locally isomorphic fields of degree $280^r$ with these conclusions for **every pair**. The differences from one base field span a group of rank at least $r$ over $\mathbb F_2$.

The same holds for the corresponding restrictions of scalars of the projective line, giving rational Fano varieties with Picard number one over $\mathbb Q$. There are also two smooth projective rational varieties isomorphic over every completion whose difference has exact order two and square zero already in the ordinary Grothendieck ring of varieties, and remains nonzero in the completion.

We use the [finite étale nilradical theorem](../EtaleNilradical/Proof.md), denoted EN. Its order-two example uses disconnected schemes. The point here is to realize that obstruction by transitive permutation sets. The examples are invisible to ordinary Artin characters and even to permutation modules over every prime field. For general motivic additive torsion by another method see [Becerra and Lupercio](https://arxiv.org/abs/2612.41640).

## 1. Two transitive actions

Use
$$
G=(A\times B)\rtimes P,\qquad A=C_5,\quad B=C_7,\quad P=\langle s\rangle=C_4,
$$
where $s$ acts by squaring on $A$ and inversion on $B$. Write $\delta:G\to\mathbb F_2$ for the parity of the $s$-exponent. Recall from EN that there is a virtual $G$-set $D$ with mark two at $G$ and zero at every proper subgroup, whose class has exact order two in the completion for **any** Galois realization over a characteristic-zero field. Indeed the numerical-cycle detector there uses only the given quotient of the absolute Galois group. The element belongs to the cyclic mark kernel.

Let
$$
N=(A\rtimes\langle u\rangle)\times(B\rtimes\langle v\rangle)\times\langle e\rangle
$$
where $u,v,e$ are involutions, with $u,v$ inverting their respective rotation groups. Thus $|N|=280$. Let $A,B$ in $G$ act by inner automorphisms of their copies in $N$. Let $s$ act on rotations as above and send $u,v,e$ to $ue,ve,e$ respectively. These images preserve the dihedral relations and commutations, the fourth power is identity, and conjugating the inner actions sends them to the required inner actions. This defines an action of $G$.

Put $\Gamma=N\rtimes G$. For $i=0,1$ let $\Omega_i$ be $N$ with action
$$
(n,g)x=n\,g(x)e^{i\delta(g)} .
$$
Centrality and invariance of $e$ give the action law. The translation subgroup is regular.

On $N\rtimes H$ for every proper $H<G$ the two actions are isomorphic. This is immediate if $H$ lies in the kernel of $\delta$. Otherwise it surjects onto $P$, so after conjugating it contains $P$ by Sylow theory. Its intersection with the cyclic group $A\times B$ misses at least one factor. If it misses $A$, take $t=u$, and if it misses $B$, take $t=v$. Then $g(t)=te^{\delta(g)}$ for $g\in H$, so right multiplication by $t$ intertwines the actions. Conjugating back gives the assertion for the original $H$.

On restriction to the standard complement $G$, the difference is exactly $D$. Indeed the proper marks vanish, and fixed points must centralize $A\times B$, hence belong to $A\times B\times\langle e\rangle$. The action of $s$ fixes precisely $1,e$ there in $\Omega_0$ and no point in $\Omega_1$. All marks determine a virtual set.

## 2. Many fields

Now take $\Gamma_r=N^r\rtimes G$ with diagonal action. For $\epsilon\in\mathbb F_2^r$ use the product action on $N^r$ with twists $\epsilon_i$ as above, denoted $\Omega_\epsilon$. It remains transitive. By the [solvable realization with cyclic decomposition groups in Sonn's proof of Theorem 2.2](https://arxiv.org/pdf/math/0612528#page=4), realize $\Gamma_r$ over $\mathbb Q$ with cyclic decomposition groups at every place. Use the fixed fields of point stabilizers. The projection of every cyclic subgroup to $G$ is proper, so all local restrictions agree by Section 1 applied coordinatewise. This proves local isomorphism of the étale algebras.

For any difference $d=\Omega_\epsilon-\Omega_\eta$, all marks at subgroups projecting properly to $G$ vanish. Every hypoelementary subgroup has this property since hypoelementarity passes to quotients and $G$ is not hypoelementary. Thus $d$ belongs to the ideal $J$ of EN. By marks
$$
(\operatorname{Inf}D)d=2d.
$$
The inflated element has all cyclic marks zero. The product theorem of EN now gives $2d=0$ and all pairwise products of such differences zero in both targets.

To detect coordinate $i$ in the completion, use the intermediate subgroup
$$
H_i=\Big(\prod_{j\ne i}N_j\Big)\rtimes G
$$
and base change directly to its fixed field. In the numerical-cycle test of EN, take invariants of the absolute Galois subgroup corresponding to $\prod_{j\ne i}N_j$, namely its full preimage, before applying $\operatorname{Hom}_G(-,\mathcal O_{L_0})$ with the auxiliary cyclotomic lattice from EN. Taking invariants preserves direct sums, which is all that is required for this additive test. On a permutation lattice these invariants have a basis of orbit sums. Since the other translations are transitive on their coordinates, the resulting $G$-set of orbits is exactly $\Omega_{\epsilon_i}$ of Section 1 restricted to $G$. This gives zero on a difference with equal bits and the nonzero order-two determinant class of EN on a difference with distinct bits. Thus every pair differs and single-bit changes from the all-zero vector give $r$ independent classes.

## 3. Rational Fano varieties

For each field take $\operatorname{Res}_{K_\epsilon/\mathbb Q}\mathbb P^1$. Its dense affine chart, geometric product description and ample anticanonical bundle give rationality, smoothness and the Fano property. The invariant geometric Picard lattice has rank one by transitivity and the canonical class gives a nonzero rational class. Local isomorphism follows from the field assertion.

The class is the polynomial in $L$ whose coefficient in degree $j$ is the étale scheme of $j$-subsets of $\Omega_\epsilon$, by stratifying according to the finite coordinates, as in [Modular Artin marks](../ModularArtinMarks/Proof.md). Every coefficient difference still vanishes on restriction to subgroups projecting properly to $G$. Thus the same argument with $\operatorname{Inf}D$ gives order dividing two and pairwise zero products. The degree-one coefficient of the series from the numerical-cycle test detects exactly the original singleton sets, proving all lower bounds.

## 4. An ordinary scissors relation between rational varieties

Take the two fields for $r=1$ and write $d$ for their difference in $R=K_0(\mathrm{Var}_{\mathbb Q})$. By EN and the localization description of the stack ring there is a common denominator annihilating $2d$ and $d^2$ in $R$. Multiplying further we may take
$$
P(t)=t^a\prod_m(t^m-1)^{2b_m}
$$
with nonnegative exponents and finite product. The class $P(L)d$ has exact order two and square zero in $R$, since the denominator is a unit in the completion.

Put $h=2a+\sum_m 2mb_m$. The polynomial $P$ is symmetric in degrees zero through $h$, allowing zero end coefficients. It is therefore an integral linear combination of
$$
(1+\cdots+t^j)(1+\cdots+t^{h-j}),\qquad 0\le j\le h/2,
$$
where each sum begins with $1$ and includes all intermediate powers. Indeed subtracting consecutive products gives $t^j(1+\cdots+t^{h-2j})$, a triangular basis together with the first product.

Realize $P(L)d$ as a difference of smooth projective equidimensional centers $Z_0,Z_1$ by using the indicated products of projective spaces over the two fields, repeating terms with multiplicity and exchanging fields for negative signs. Equip each component with the Segre bundle. The centers are locally isomorphic as polarized schemes. Embed by the complete systems in projective spaces of the same dimension, enlarging both by linear inclusion into $\mathbb P^M$ with $M-h\ge2$. The local polarized isomorphisms induce projective linear transformations, extended to the ambient spaces. The two blowups are thus locally isomorphic and rational over $\mathbb Q$. Their difference is
$$
(L+\cdots+L^{M-h-1})P(L)d.
$$
The additional factor is a unit in the completion by its leading coefficient. Hence the difference is still nonzero there and in $R$, has exact order two, and squares to zero in $R$.
