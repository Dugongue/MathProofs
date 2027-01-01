# Rank-one abelian Stark from the integral Artin orientation

**Scope.** This is a conditional deduction for [ProofAtlas, version 36, status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), problem 133. It uses the signed and integral assertions of OpenAI's December 31 release as external hypotheses. Those assertions have not been independently verified here. The deduction needs the integral assertion for the regular representation, including at 2. Separate bases of the character lines would leave a gap at primes dividing the group order.

**Theorem.** Assume the *Signed Artin values* and *One orientation* theorems of [OpenAI, The arithmetic tensor curve, XV.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV.A/paper.pdf) at the integer zero, with the compact comparison and functoriality specified there and in [XV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.pdf). Let $K/F$ be finite abelian with group $G$. Let $S$ contain the infinite and ramified places, with $|S|\ge 2$, and let $v\in S$ split completely. Fix $w\mid v$ and put $e=|\mu(K)|$. Then there exists $u\in U_{v,S}$ such that

$$
\zeta'_{K/F,S}(g,0)=-e^{-1}\log |g u|_w\qquad(g\in G),
\qquad K(u^{1/e})/F\ \text{is abelian}.
$$

Here the partial zeta functions use arithmetic Artin symbols and absolute values satisfy the product formula. The group $U_{v,S}$ consists of $S$-units whose absolute values away from $v$ are one if $|S|>2$. When $|S|=2$ the absolute values over the other place must be constant.

## 1. The integral statement to prove

Use [Rubin, *A Stark conjecture “over $\mathbb Z$” for abelian $L$-functions with multiple zeros*](https://www.numdam.org/article/AIF_1996__46_1_33_0.pdf), Hypotheses 2.1 with $r=1$. Take any admissible auxiliary set $T$ disjoint from $S$, so the group $U_{S,T}$ of $S$-units of $K$ congruent to one at all places above $T$ is torsion free. Write $U_S$ for the unmodified group. We write these groups additively when taking tensor products.

For an arithmetic character $\chi$ write

$$
L_{S,T}(\chi,s)=L_S(\chi,s)
 \prod_{t\in T}(1-\chi(\mathrm{Fr}_t)(Nt)^{1-s}).
$$

Here $\mathrm{Fr}_t$ is arithmetic Frobenius and $L_S$ omits the finite factors in $S$. Put $r_\chi=\operatorname{ord}_{s=0}L_{S,T}(\chi,s)$. Let $Y$ be freely generated over $\mathbb Z$ by the places of $K$ over $S$, and put $H=Y/\mathbb Z\sum_z z$. The transpose of the Dirichlet regulator is the isomorphism

$$
 B\colon\mathbb R H\longrightarrow
       \operatorname{Hom}_{\mathbb Z}(U_{S,T},\mathbb R),
 \qquad B(z)(a)=-\log |a|_z .
$$

The product formula kills the diagonal. For $e_\chi=|G|^{-1}\sum_g\chi(g)g^{-1}$ the order formula gives

$$
 r_\chi=\dim e_\chi\mathbb C H
       =\#\{t\in S: \chi|_{D_t}=1\}-\mathbf1_{\chi=1}\ \ge 1 ,
$$

where $D_t$ is a decomposition subgroup. The class $y$ of $w$ generates every component of dimension one. For the trivial character this uses the existence of a second place.

It suffices to produce $a_T\in U_{S,T}$ supported on the components of order one and satisfying

$$
 \sum_{g\in G}\chi(g)\big(-\log |g a_T|_w\big)
     =L'_{S,T}(\chi,0) \qquad (\chi\in\widehat G).                 \tag{1}
$$

Applying $g\mapsto g^{-1}$ to the group-ring equality (1) and replacing $a_T$ by $-a_T$ gives Rubin's Conjecture B′ with $\eta=w^*$, since Rubin's Lemma 2.2 uses positive logarithms. The rank-one exterior lattice is the unit group itself by Rubin's Lemma 1.2(ii). Rubin's Proposition 2.5, applied for **all** such $T$, gives the theorem, including the abelian radical condition.

## 2. Extracting a unit from an integral determinant

Fix $p$ and set $R=\mathbb Z_p[G]$. Use [Burns, Kurihara and Sano, *On zeta elements for $\mathbb G_m$*](https://arxiv.org/pdf/1407.6409) (BKS), Proposition 2.4 and the proof of Lemma 2.8. Write $W_T(S)$ for their compact Weil–étale complex with modification at $T$, tensored with $\mathbb Z_p$ and shifted by $[1]$, and $W(S)$ for its unmodified version. The modified complex has a presentation

$$
 P\xrightarrow{d}Q \quad\text{in degrees }0,1,
 \qquad H^0=H\otimes\mathbb Z_p,\qquad
 H^1/\mathrm{tors}=\operatorname{Hom}_{\mathbb Z}(U_{S,T},\mathbb Z_p).
$$

Indeed the top cohomology disappears by the torsion hypothesis. The terms are projective and have equal ranks on each local factor of $R$ by the regulator. The dual action is contragredient.

There is an $R$-linear map $\alpha:P\to R$ with $\alpha(y)=1$. First $Ry$ is free of rank one and saturated over $\mathbb Z_p$ in $H^0$. After removing the orbit of $w$ the remaining diagonal is still primitive. Also $H^0=\ker d$ is saturated in $P$. Extend the identity-coefficient functional on $Ry$ to a $\mathbb Z_p$-linear functional $\ell$ on $P$ and use $\alpha(x)=\sum_g\ell(g^{-1}x)g$.

Let $z_p$ be a basis of $\det P\otimes(\det Q)^{-1}$ to be specified below. On each local factor choose bases realizing $z_p$ and take the adjugate $J:Q\to P$ of $d$ in these bases. Equivalently $\operatorname{Tr}(J M)$ is the coefficient of $X$ in $\det(d+XM)$ evaluated on $z_p$, for any $M:P\to Q$. This defines $J$ independently of those choices. Since $r_\chi\ge1$ for every character, $\det d=0$ by injectivity into the product of characteristic-zero components. Thus $J$ factors through $H^1/\mathrm{tors}$ with image in $H^0$. Its component at $\chi$ is zero for $r_\chi>1$.

Take the coefficient of the identity in $\alpha J$. Dualizing the displayed description of $H^1/\mathrm{tors}$ gives $a_p\in\mathbb Z_p\otimes U_{S,T}$. For any functional $h$ in that description,

$$
 \alpha J(h)=\sum_g h(g a_p)\,g.
$$

In particular $a_p$ has no components of order greater than one. Fix a field isomorphism $j: \mathbb C\to\mathbb C_p$ and extend the regulator through $j$. On a component of dimension one, $\chi(\alpha J B(y))$ is precisely the contraction of $z_p$ with $B$ on cohomology. Indeed $\alpha$ takes the generator $e_\chi y$ to $1$ there, so this scalar is $\operatorname{Tr}(J B)$ on the kernel. In bases splitting off the invertible part of $d$, the coefficient of $X$ is its determinant times the induced one-dimensional entry of $B$. This is the graded determinant convention of XV, §6.1, in degrees zero and one. In particular each invertible block contracts by its determinant. This argument uses the adjugate **over $R$** before evaluating any character.

## 3. Transport of the integral basis

Use $S^+=S\cup\{t:t\mid 2p\}$. On $R$ let the absolute Galois group of $F$ act by multiplication by the inverse image in $G$, that is, $\gamma$ acts by $\bar\gamma^{-1}$. The shifted compact complex for these coefficients and $S^+$ is $W(S^+)$. Here and below the infinite places are implicit in the compact comparison in XV.A.

To see the identification, the cone of the unmodified comparison in BKS Proposition 2.4(i) is a shifted rational vector space. Derived reduction modulo $p^m$ kills it. Take inverse limits, using perfection, and use the comparison with Galois cochains for $p$ invertible on the open arithmetic scheme, as in XV.A, *Compact supports and the two terms*. The sheet indexed by $x\in G$ has delta function identified with $x^{-1}\in R$. Pullback by $g$ acts by $g$ and Galois transport acts by $\bar\gamma^{-1}$. Shapiro for the local terms uses ordinary cochains at infinity. For a real place a fixed sheet uses its full stabilizer and a pair of exchanged sheets has trivial stabilizer, by XV, Theorem 7.3. This requires no averaging at 2.

In this identification, a place generator in $H^0$ is positive local insertion. On $H^1$ use compact-first duality against Kummer classes. Indeed at finite level XV, Lemma 6.2 pairs compact degree two with $H^1(K,S^+,\mu_{p^m})$. The latter contains $U_{S^+}/p^m$ with quotient the $p^m$-torsion in the $S^+$-class group. Dualizing and taking limits gives precisely the free quotient dual to $U_{S^+}$, since the class group is finite. This is the dual-unit map of BKS Proposition 2.4, whose comparison (6) uses reduction of rational unit functionals modulo $\mathbb Z$. In particular the finite-level restriction to a Kummer class is evaluation of the unit functional modulo $p^m$. The local sign can also be fixed directly. A cocycle of value $+1$ on arithmetic Frobenius, inserted positively, pairs with the Kummer class of $a$ by $\operatorname{ord}(a)$, as in XV.A, *The finite comparison*. Removing places restricts these functionals to the smaller unit group. Modification at $T$ restricts them to $U_{S,T}$ by BKS (6) and (11).

Apply *One orientation* at zero to the inverse-action regular module over $F$. It supplies a single $R$-basis of $\det W(S^+)$. Its $\chi$-specialization uses the Galois representation $\chi^{-1}$. Geometric Frobenius on that representation evaluates as $\chi(\mathrm{Fr}_t)$, yielding the arithmetic convention above.

To obtain a basis on $W(S)$, remove the residue determinants at the added places $t\in S^+\setminus S$. The localization triangle in BKS (10), after completion, rotation and shift, has the residue complex mapping into $W(S^+)$ with quotient $W(S)$. All added places are unramified. Each residue complex is represented in degrees zero and one by

$$
 R\xrightarrow{1-\mathrm{Fr}_t}R
$$

using geometric Frobenius on the inverse-action coefficients. Use the identity volume, the same basis on both terms. This residue calculation also works in residue characteristic $p$ by taking cochains of the procyclic residue group at finite levels. We remove a **basis of a line**, even when the Euler factor vanishes.

For clarity, the comparison with XV.A after removal retains precisely the local pairs for the finite places of $S$. Away from $p$ this follows by inflation of the residue pair. At $t\mid p$ the finite pair in XV.A is crystalline. On the nonfixed part its acyclic contraction is the same Euler determinant. On the fixed line the two pairs have a constant in degree zero and an unramified character of value one on arithmetic Frobenius in degree one. Indeed the crystalline cokernel uses the trace to $\mathbb Q_p$, which cancels the determinant of $1-\varphi$ on the nonconstant part of the residue cycle. This is the comparison in XV.A, *Induction of the signed element*, paragraph *Finite places*. These descriptions identify the maps to local cochains on cohomology and hence over a field in the derived category. For the cohomology maps in the localization triangle see also BKS (18) and the exact sequence immediately after it. Thus the same positive insertions and the same identity volumes are removed. In the resulting cone the degree-zero slot for a deleted place is omitted and its valuation functional disappears on restricting to the smaller unit group.

Finally use the modification triangle in BKS (6) and the resolution (9). Insert for each $t\in T$ the identity volume of

$$
 R\xrightarrow{1-Nt\,\mathrm{Fr}_t}R
$$

in degrees zero and one. The cokernel is the contragredient Pontryagin dual of the residue multiplicative groups above $t$, tensored with $\mathbb Z_p$. This gives the required integral $z_p$ on $W_T(S)$, including when $T$ meets the places over $p$. Rationally these pairs are acyclic. Their contribution is exactly the smoothing multiplier in (1).

## 4. Contraction on the components of order one

Fix $\chi$ with $r_\chi=1$. Let $b$ be the number of infinite places whose decomposition group fixes $\chi$, $c=\mathbf1_{\chi=1}$, and $f$ the number of such fixed finite places in $S$. Then $b-c+f=1$. All acyclic local pairs have degree zero as determinant objects. Apart from the smoothing multiplier, their product is

$$
 \prod_{\substack{t\in S_{\rm fin},\ \chi\ {\rm unramified\ at}\ t\\
                    \chi(\mathrm{Fr}_t)\ne 1}}
              (1-\chi(\mathrm{Fr}_t)).
$$

The complete finite $L$-function contributes its first nonzero coefficient at zero by *Signed Artin values*. Its order there is $b-c$. We check how the real comparison on this line becomes the contraction with $B$.

The normalization on a fixed orbit can be checked before taking determinants. For a place $z$ above $t$ choose its home sheet. The place generator is the sum over its stabilizer $D_t$ of sheet vectors. In the $\chi$-coordinate it therefore has coefficient $|D_t|$. In the dual Kummer coordinate, restriction followed by projection to the home sheet recovers the unit vector with no factor, since the dual character row has value one at the identity. At infinity the logarithms on a complex pair are both counted, exactly as in XV.A's formula for the real regulator on sheets. At a finite place the valuation of a descended local class is multiplied on restriction by the ramification index, and $\log Nz$ is the residue degree times $\log Nt$. Their product supplies $|D_t|$. These local comparisons are on rational coefficients, so descent on an invariant line follows by restriction and corestriction. Thus the archimedean comparison on ordinary units is the negative transpose of the logarithm matrix, and the finite slot maps to the positive valuation functional times $\log Nt$, with the same place normalization on both sides.

If $f=0$, the remaining degree sequence is the one in XV.A, *The two evaluations*. In degrees $-1,0,1$ the constants map by negative diagonal inclusion to the archimedean slots and the real comparison uses the negative transpose of the ordinary unit regulator. This is precisely $B$ on the quotient. Cancellation of a constant introduces no extra sign, since moving its inverse volume across its image cancels the sign of the negative inclusion.

If $f=1$ write $t$ for that place. When $\chi$ is nontrivial there is just the finite pair with zero differential. Its two generators are the place slot and the positive valuation functional. Contracting its identity volume with $B$ gives $\log Nt$.

When $\chi$ is trivial and $f=1$, there is also one archimedean slot and a constant. Write $A,D$ for the finite slots in degrees zero and one, $C$ for the constant and $H_\infty$ for the archimedean slot. In the comparison cone of XV.A the differential sends $C$ to $-A-H_\infty$. The prescribed order of volumes is

$$
 [A][D]^{-1}[C]^{-1}[H_\infty].
$$

Moving the constant to the front and $D$ to the end gives a minus sign. Cancelling the negative diagonal then gives $-[H_\infty][D]^{-1}=[A][D]^{-1}$ on the quotient. Thus the multiplier is again $\log Nt$. This handles the case when the other place above the base is not split.

This multiplier is exactly the leading coefficient of $1-(Nt)^{-s}$ at zero. Consequently the contraction in Section 2 gives $j(L'_{S,T}(\chi,0))$. If $r_\chi>1$, both the derivative and the adjugate component vanish. We have obtained (1) after scalar transport for every character.

## 5. A single integral unit

On a component of order one the left side of (1) is an isomorphism from the $\chi^{-1}$-line of units to the scalar field after extending to $\mathbb C$. This follows from the isomorphism $B$ and the generator $e_\chi y$. Together with zero support on all higher-order components, (1) therefore defines a unique vector in $\mathbb R\otimes U_{S,T}$ by complex conjugation.

This vector is rational. Indeed the signed vector of XV.A is defined over the character field simultaneously for all its embeddings. On an order-one component its real comparison, after the finite insertions above, is the contraction by $B$. Before real evaluation, all the identifications of the determinant lines used here are defined over the character field. They use the place vectors, the duals of units, the valuation maps and the arithmetic Euler factors. In the case $f=1$ the factor $\log Nt$ belongs to the real evaluation and cancels from the quotient. Equivalently one can use Rubin's Propositions 2.3 and 2.4, the rational Stark assertion of XV.A at zero and the same deletion of finite factors. Hence the coordinates of the solution lie in the character fields and are equivariant under their conjugations, proving rational descent.

For each $p$ the scalar extension of this rational vector equals $a_p$ by uniqueness. It belongs to every $\mathbb Z_p\otimes U_{S,T}$, so it belongs to $U_{S,T}$. Applying the rank-one equivalence in Section 1 completes the conditional deduction.
