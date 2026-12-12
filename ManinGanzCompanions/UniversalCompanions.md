# A single companion class with universal rational isomorphism

*Research draft for independent verification. This extends [the companion phenomenon](Companions.md) to a computability statement by a separate construction. Its extra inputs are the group and K3 realization results specified below. The shorter companion argument does not require this paper.*

## 1. Proposed theorem

There are a single smooth projective variety $Y_0/\mathbb Q$ and a computable sequence of smooth projective geometrically integral varieties $Y_i/\mathbb Q$ with the following properties.

* Every $Y_i$ is isomorphic to $Y_0$ over **every completion** of $\mathbb Q$. All become isomorphic over the fixed biquadratic extension $\mathbb Q(\sqrt{13},\sqrt{17})$. They are birational over $\mathbb Q$.
* Rational isomorphism on the sequence realizes a universal computably enumerable equivalence relation $E$, with c.e.-complete comparison to $Y_0$.
* More precisely for any characteristic-zero field $k$,
$$
 (Y_i)_k\simeq (Y_j)_k
 \iff i\,E\,j\quad\text{or at least one of }13,17,221\text{ is a square in }k .
$$
* The common geometric variety is simply connected of Kodaira dimension zero with finitely generated full geometric automorphism group. After inverting a single integer one can take smooth projective models that are isomorphic over $\mathbb Z_p$ for each remaining prime $p$, hence modulo every integer supported on these primes.

Thus even on one fixed set of companions in the sense of [Mazur, §5](https://arxiv.org/pdf/math/9307231#page=10), comparing the rational varieties could encode arbitrary computably enumerable equivalences. The local comparison really takes place over fields. Compatible isomorphisms at every good prime are available.

## 2. Three normal subgroups

We need a free group $K$ of rank two, three finitely normally generated subgroups $N_1,N_2,N_3$ and computable words $u_i$ with $u_0=1$. Write $w=u_j u_i^{-1}$. The necessary properties are
$$
 w\in N_1N_3\cap N_2N_3,\qquad
 w\in (N_1\cap N_2)N_3\iff i\,E\,j .
 \tag{1}
$$
In addition all three presentations must have exactly the restricted form available in the K3 construction. Notice that pairwise solvability of
$$
 k\in N_1,\qquad k\in N_2,\qquad k\in wN_3
 \tag{2}
$$
is automatic from (1). Simultaneous solvability will give the sought equivalence relation.

### A presentation before substitution

Use a product $D$ of two free groups and a finitely generated subgroup $J$ such that on computable inputs $g_i\in D$,
$$
 g_j^{-1}g_i\in J\iff i\,E\,j .
$$
For instance take the fibre product over a finitely presented group with universal word equality as in [the transfer paper, §6](Transfer.md), using $(h_i,1)$, and choose the complete reference class at index zero as in [the group paper, §2](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md). Left translating all the $g_i$ makes $g_0=1$.

Use the paired-letter construction of [the transfer paper, §3](Transfer.md). More explicitly, embed each free factor as the even subgroup of a free product of groups of order two, and denote the product of these larger groups by $D_0$. For each involution $c$ take partners $b,b'$ and write $c=b'b^{-1}$. With $\iota$ exchanging partners impose the equations $w=\iota(w)$ for $w=c$, and for $w=b^{-1}e b$ with $e$ in another factor. These give $c^2=1$ and the cross commutations. Thus the $c$ letters are fixed under $\iota$ in the quotient.

Add two free pairs $v_a,v_a'$ for $a=1,2$ and write $\tau_a=v_a'v_a^{-1}$. After just the common relations above the group is
$$
 P_* = P_0*F(\tau_1,\tau_2),\qquad
 P_0=D_0*F(\text{unprimed } b,\ v_1,v_2).
$$
The projection to $P_0$ kills the two $\tau$ letters. Use three separate lists of additional relations.

1. Kill $\tau_1$ by using $w=v_1$.
2. Kill $\tau_2$ by using $w=v_2$.
3. Identify $\tau_1=\tau_2$ by using $w=v_1^{-1}v_2$, and centralize $J$ with $\tau_1$ by using $w=v_1^{-1}m v_1$ for each listed generator $m$ of $J$.

These descriptions follow by substituting $v_a'=\tau_a v_a$. Take $u_i$ provisionally to be the word $g_i\tau_1g_i^{-1}\tau_1^{-1}$. In the third quotient these words agree when $g_j^{-1}g_i\in J$. They are killed upon imposing the third list together with either of the first two.

It remains essential to prove the converse in (1) **after substitution**. Merely embedding each quotient separately need not control the intersection of normal subgroups of the larger free group.

### Preserving the two independent modules

Use the same paired small cancellation words throughout, as in [the finite generation paper, §4.2](Generation.md). In the free group on $X,Y$ they are $W_i$ and $\psi(W_i)$ for the two letters of each pair. They are cyclic $C'(1/12)$ and lie in the kernel of $\chi(X)=1,\chi(Y)=-1$. First substitute into just the common relations, giving $Q_*$, and then impose both killing lists, giving $Q_0$. Thus $P_*$ embeds in $Q_*$ and $P_0$ in $Q_0$ by congruence extension. Adjoin to both the stable letter $z$ with $z^{-1}Xz=Y$, writing the resulting groups as $B_*,B_0$. Both base groups embed since $\chi$ survives. Write $R=\ker(B_*\to B_0)$.

**Module claim.** The abelianization of $R$, with conjugation action of $B_0$, is
$$
 R_{\rm ab}\simeq\mathbb Z[B_0]e_1\oplus\mathbb Z[B_0]e_2,
 \tag{3}
$$
where $e_a$ is the substituted $\tau_a$. Here $\mathbb Z[B_0]$ denotes the integral group ring.

To prove it, choose classifying spaces $A_0$ for $P_0$ and $A_*=A_0\vee S^1\vee S^1$ for $P_*$. Use the two circles for the $\tau_a$. Collapse them for the map to $A_0$. Choose the old paired generator loops compatibly, so the primed $v_a'$ loops are the corresponding circle followed by $v_a$. To each $A$ attach the two new loops $X,Y$ and one disk identifying each old letter with its substituted word. Finally attach the loop $z$ and the stable-letter disk. Denote the resulting spaces by $Z_*,Z_0$ with fundamental groups $B_*,B_0$. The second space $Z_0$ is aspherical by the collapsed-cover argument of [§4.2](Generation.md) and the cyclic HNN gluing. That argument uses only injectivity of $P_0$ and the cyclic overlap bound on the new words, so identifying some of the old generator loops presents no problem.

Pull the universal cover of $Z_0$ back along $Z_*\to Z_0$ and call this connected cover $\bar Z_*$. Its fundamental group is $R$. Denote by $\bar A_*$ the inverse image of $A_*$ there, and by $\widetilde A_0$ the full inverse image of $A_0$ in $\widetilde Z_0$. The relative cellular complexes for these two covered pairs are isomorphic. Indeed all new loops and disks correspond one-to-one with their lifts indexed by $B_0$, and the map is degree one on each corresponding relative cell. One can parametrize the old boundary arcs with constant intervals on the target for the collapsed circles. The relative boundary maps therefore agree, including the stable-letter cell.

The components of $\widetilde A_0$ are contractible by injectivity of $P_0\to B_0$. Thus $H_2(\widetilde Z_0,\widetilde A_0)=0$ and the same holds on the starred pair. It follows that $H_1(\bar A_*)\to H_1(\bar Z_*)$ is injective. Each component of $\bar A_*$ is a universal cover of $A_0$ with two lifted circles at each lift of the basepoint, since $P_*\to B_0$ factors through the embedded $P_0$. Over all components their first homology is precisely the free module in (3). It surjects onto $H_1(\bar Z_*)$ because $R$ is normally generated by the two substituted $\tau_a$. This proves (3).

### Detecting joint solvability

Eliminating $Y$ and writing $X=x^{-1}$ leaves the rank-two free group on $x,z$ before imposing the substituted relations. Identify it as usual with $K=\langle d,d'\rangle$ by $x\mapsto d'd,\ z\mapsto d$. Let $N_a$ be the normal closure in $K$ of the substituted common list and additional list $a$. These are all allowed shifts by the condition on $\chi$. Take the substituted $u_i$ in $K$.

Map the three normal subgroups to $B_*$. All their images lie in $R$. In (3) the images of the first two lie in the first and second summands respectively. Thus $N_1\cap N_2$ has zero image in (3). The image of $N_3$ is annihilated by the module map
$$
 \mathbb Z[B_0]^2\longrightarrow \mathbb Z[B_0/J],
 \qquad e_1,e_2\longmapsto [J]
$$
using left cosets. Indeed it kills the difference of the two generators and their commutator relations with $J$. But the word $w$ maps to $[g_j J]-[g_i J]$. This is nonzero when $g_j^{-1}g_i\notin J$ since $D$ embeds in $B_0$. Hence $w$ cannot belong to $(N_1\cap N_2)N_3$ in that case. All forward implications already follow from the explicit relations before substitution. This proves (1).

## 3. From three subgroups to three commuting involutions

Take three independent unpinned systems from [the group paper, §3](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md), using the three lists of relators above. Identify their initial values by two identity graph constraints and leave their terminal values separate. The possible common initial value $k$ and terminal values $l_a$ are exactly
$$
 l_a k^{-1}\in N_a,\qquad a=1,2,3 .
 \tag{4}
$$
Indeed each arm realizes the entire corresponding fibre product and the remaining choices are independent. Every simultaneous diagonal value has a homomorphic lift. The resulting group is finitely generated. Start with the common $K$ and append the steps of the arms successively. Every new step adds one killed generator besides lifts of the old generators, since the relevant endpoint still has a diagonal section, as in the group paper.

At each of the three terminal values use the two doubled paths of [the involution paper, §§2–4](Swaps.md). Thus for each $a$ there are two new inputs $b_{a1},b_{a2}\in L$ with
$$
 p_j(b_{aj})=l_a,\qquad j=1,2 .
$$
Here $L,p_j,\sigma_j,R$ have the meanings in that paper. In particular $R$ is the order-two change on an input, $p_jR=p_j$, $\sigma_j$ is a section of $p_j$ and the two images of $\operatorname{Fix}(R)$ intersect trivially. The independent path switches act by $R$ in their own coordinates. Write $H$ for the ordered group and $G=H\rtimes(C_2)^6$ for the full group. Denote the product of the two switches at terminal $a$ by $\beta_a$. Let $\Delta$ lift the common diagonal with the new inputs given by the sections.

The construction of [§4 of the involution paper](Swaps.md) gives a fixed $W$ with full geometric automorphism group $G$. Use a single auxiliary K3 for the levels and distinct levels for every constraint, including the two identifications at the start. The old factors are marked separately and the new factors in their individual matched pairs. Thus no permutation interchanging arms is introduced. The graph products synchronize each path switch as in that proof. All automorphisms are rational. The same generator argument there proves finite generation. The complex variety is simply connected of Kodaira dimension zero.

For a word $u$ define the three involutions
$$
 B_1(u)=\beta_1,\qquad B_2(u)=\beta_2,\qquad
 B_3(u)=\Delta(u)\beta_3\Delta(u)^{-1}.
$$
They commute by disjoint support in the new coordinates, and they have trivial components in the old solution group. For a subset $I$ of the three indices let $B_I(u)$ be their product over $I$.

**Conjugacy test.** Given any collection of subsets $I$, one element of $G$ conjugates all the corresponding $B_I(u)$ to $B_I(v)$ precisely when (2), with $w=vu^{-1}$, can be solved for the constraints whose indices lie in the union of those subsets.

Indeed one may remove the permutation component of a candidate conjugator by multiplying on the right by elements centralizing all source involutions. Take the individual switches at the first two terminals and the individual switches conjugated by $\Delta(u)$ at the third. These commute with each other and project onto all the switch bits. For an ordered conjugator the comparison at an active terminal $a=1,2$ requires both inputs there fixed by $R$, so $l_a=1$. At an active third terminal it requires
$$
 \sigma_j(v)^{-1}b_{3j}\sigma_j(u)\in\operatorname{Fix}(R)
$$
for both $j$, so $l_3=vu^{-1}$. These tests follow by projection to each individual input semidirect product, even for a switch appearing only in a product. For sufficiency take the identity inputs in the first two active positions and the section lifts of $vu^{-1}$ in the third if active. At an inactive terminal use $l_a=k$ and its section lifts. Equations (4) are exactly the selected conditions of (2), using normality. This proves the test.

## 4. Descent, local isomorphisms and integral models

Use the three quadratic characters $\chi_1,\chi_2,\chi_3$ of the biquadratic extension in §1, ordered by $13,17,221$. Twist $W$ by the homomorphism
$$
 \gamma\longmapsto\prod_{a=1}^3 B_a(u_i)^{\chi_a(\gamma)}
$$
to obtain $Y_i$. This gives projective varieties by finite Galois descent. To obtain equations from the words, embed $W$ by a fixed projective embedding, use its composites with all four group elements into a product, and take the Segre embedding. Galois acts by permuting the four blocks together with its action on coefficients. Descent reduces to linear algebra on the coordinate space and taking invariant generators degree by degree in the finite list of degrees of the defining ideal generators.

Over a characteristic-zero field $k$, an isomorphism between two twists is a simultaneous conjugator for the restricted homomorphisms, since all geometric automorphisms are rational. A terminal is active precisely when the corresponding character remains nontrivial. If any one is trivial, at most two constraints occur and the test always succeeds. Otherwise all three occur and (1) proves the required equivalence. The elementary computation with $13,17,221$ in [the companion paper, §1](Companions.md) gives the assertion over every completion. In particular there is **one fixed reference** for the c.e.-complete comparison, even with everywhere local isomorphism promised in advance.

For birationality, descend first to the unmodified product of K3 surfaces. Conjugate only the paths at the third terminal by their part of $\Delta(u_i)$, acting identically on the remaining factors. On the product this intertwines all three switches simultaneously. The action is rational over $\mathbb Q$ and no matching of the final graph centers is needed for birational maps. Hence the descended forms are birational over $\mathbb Q$.

Finally spread out $W$ and a finite list of generators of $G$ and their inverses over a single $\mathbb Z[1/D]$, inverting the ramified primes as well. All their group identities extend by flatness and separatedness. The biquadratic extension gives a finite étale Galois cover there and all the twisting homomorphisms act integrally. Each twist descends projectively by the tensor product of the translates of an ample bundle with its permutation linearization. At a remaining prime $p$ the decomposition group is cyclic, hence at most two of the characters are active. The simultaneous conjugator of §3 for this subgroup is a word in the fixed generators. It therefore extends integrally and descends to an isomorphism over $\mathbb Z_p$ by finite étale descent, using any one component of the splitting cover there. This yields the simultaneous integral comparison promised in §1.

The general mechanism separates the subgroup question from the field question. With the same three characters for any other triple of square classes the field criterion is unchanged after substituting that triple. What matters for everywhere local agreement is that each completion erases at least one of the three constraints. No claim that each single local isomorphism determines a common global one is used.

## 5. Scope of the transfer

The same proof works with any fixed finitely generated subgroup $J$ in a finite product $D$ of finite-rank free groups. Use the paired presentation of the product of the corresponding groups of involutions in §2 and take $g$ to range over input words of $D$. The field test for a pair $g,h$ becomes
$$
 Y_g\simeq_k Y_h\quad\Longleftrightarrow\quad
 h^{-1}g\in J\quad\text{or some character is trivial over }k .
$$
In particular this realizes the coset relation itself. There is no need to pass through a universal equivalence relation first. For $D$ the product of two free groups and $J$ the fibre product over any finitely presented group, the resulting test on $(g,1)$ and $(h,1)$ over $\mathbb Q$ is exactly equality in the presented group. The same local conclusion holds independently of that group's finite quotients.
