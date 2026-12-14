# Gieseker-stable source bundles for the same entire Quot schemes

This strengthens the construction of [Two endomorphisms and the entire Quot scheme on any surface](Quot.md). Use the notation $S,A,B,c,P,E(V,D,T)$ there. We make the initial choice of $B$ a little more specific, still once for the surface, independently of all matrix dimensions and coefficients. A bundle in this note is stable in the Gieseker sense unless slope stability is specified.

## Statement

Fix any smooth connected polarized projective complex surface. The bundle $B$ in the preceding construction and two additional slope-stable rank-two bundles can be chosen once and for all so that the following holds.

For each $n\ge1$ there is a fixed bundle $H_n$ on $S$. For any pair of $n$ by $n$ matrices $D,T$ of regular functions over any complex base $U$, write $E=E(\mathcal O_U^n,D,T)$. There is a family of extensions on $S\times U$
$$
 0\longrightarrow E\longrightarrow G\longrightarrow H_n\longrightarrow0
$$
obtained by pullback from the universal matrix base. Every fibre of $G$ is Gieseker-stable of trivial determinant. For every $0\le d\le n$ there are simultaneous isomorphisms
$$
 \operatorname{Inv}_d(\mathcal O_U^n,D,T)
 \simeq \operatorname{Quot}^{(n-d)P}_{S\times U/U}(E)
 \simeq \operatorname{Quot}^{P_G-dP}_{S\times U/U}(G).
$$
The last map keeps the kernel unchanged inside $G$. It respects all flags, test schemes and forgetful maps. All kernels and quotients are locally free. The slope Jordan–Hölder factors of every $G$ belong to the fixed list of three rank-two bundles and the trivial line. The source is strictly slope-semistable. This enlargement is for the Quot statements. Full faithfulness for linear maps remains the assertion about $E$ in the preceding construction.

## Balancing the constant terms

Write $\mathcal O=\mathcal O_S$, $p=P/3=P_{\mathcal O}-c/3$, and
$$
 g(F)=\chi(F)-\operatorname{rk}(F)(\chi(\mathcal O)-c/3).
$$
The function $g$ is additive, and for slope-zero sheaves it compares reduced Hilbert polynomials with $p$. The preceding construction proves that $g(F)\le0$ for every slope-zero subsheaf of $E$, with equality exactly for the images of invariant subspaces. We include zero by convention.

Choose $c\equiv2\bmod3$ sufficiently large. We use two more slope-stable rank-two bundles $L_+,L_-$ with trivial determinant and
$$
 c_2(L_+)=(2c-4)/3,\qquad c_2(L_-)=(2c+5)/3.
$$
Thus $g(L_+)=4/3$ and $g(L_-)=-5/3$. We require
$$
 \operatorname{Ext}^2(L_\pm,B)=0,\qquad
 \dim\operatorname{Ext}^1(L_+,L_-)\ge3.
$$

Here are compatible choices. Denote the fixed very ample multiple used to make $B$ by $H_0$, so its defining sequence has ends $\mathcal O(-H_0)$ and $I_Z(H_0)$. Fix a larger very ample multiple $H_1$ such that $H_1-H_0-K_S$ is ample. Construct $L_\pm$ by that same point construction with $H_1$ in place of $H_0$ and the prescribed numbers $c_2(L_\pm)+H_1^2$ of points on a smooth integral curve in $|2H_1|$. All the lower bounds on these numbers can be met by increasing $c$. Require also that the number of points exceed $(H_1+K_S+H_0)\cdot 2H_1$. Then
$$
 H^0(L_\pm(K_S+H_0))=0.
$$
Indeed the negative end of the twisted sequence has negative degree. A section at the other end would vanish on the whole curve by the degree bound, leaving the negative class $K_S+H_0-H_1$. Multiplication by a nonzero section of $2H_0$ gives the same vanishing with $-H_0$ in place of $+H_0$. Applied to the defining sequence of $B$, these two vanishings give $\operatorname{Hom}(B,L_\pm(K_S))=0$ because maps from $I_Z(H_0)$ to a bundle extend from the complement of $Z$ across the points. This proves the desired $\operatorname{Ext}^2$ vanishing by Serre duality. Finally
$$
 \chi(L_+^\vee\otimes L_-)
 =4\chi(\mathcal O)-2(c_2(L_+)+c_2(L_-))
$$
by Riemann–Roch. This gives the $\operatorname{Ext}^1$ bound. The four fixed bundles are pairwise nonisomorphic slope-stable bundles of slope zero, so all cross Hom groups vanish.

## A bundle just above the chosen reduced polynomial

Take positive integers $a,b$ with $4b-5a=1$, for example $a=4l+3,b=5l+4$ for $l\ge0$. Choose three maps $\mathbf C^b\to\mathbf C^a$ such that every nonzero proper subrepresentation with dimensions $(x,y)$ satisfies
$$
 4x<5y .
$$
To see existence, for $y<a$ and $4x\ge5y$ with $x>0$, the incidence of a pair of subspaces carried one into the other by all three maps imposes $3x(a-y)$ independent linear conditions at a fixed pair. The parameter space of pairs has dimension
$$
 x(b-x)+y(a-y)
 \le \left(\frac32+\frac45\right)x(a-y)<3x(a-y).
$$
Here $b-x\le(5(a-y)+1)/4\le3(a-y)/2$. The finitely many bad incidences therefore do not fill the matrix space. For $y=a$ and $x<b$ the strict inequality follows directly from $4b-5a=1$.

Use these maps as the coefficients of three independent classes in $\operatorname{Ext}^1(L_+,L_-)$ to form
$$
 0\longrightarrow L_-^{\,a}\longrightarrow H_n
 \longrightarrow L_+^{\,b}\longrightarrow0.
$$
The index $n$ will determine how large $l$ must be. This bundle is slope-semistable of slope zero with $g(H_n)=1/3$. Every nonzero proper slope-zero subsheaf $J\subset H_n$ satisfies $g(J)<0$. Indeed intersect with the first term and project to the last. The double duals are direct coefficient subspaces of multiplicities $y,x$, respectively, by the saturation argument for repeated slope-stable factors in the preceding proof. Pushing the extension out and restricting as there gives a subrepresentation, since finite-length defects have no $\operatorname{Ext}^1$ into a bundle. Thus
$$
 g(J)=(4x-5y)/3-\delta
$$
where $\delta$ is the total length of the two defects. This is negative for a proper nonzero dimension vector. For the full dimension vector a proper subsheaf has $\delta\ge1$, so it is again negative.

The vanishings already established imply $\operatorname{Ext}^2(H_n,B)=0$ and $\operatorname{Hom}(E,H_n)=0$ on all fibres, using the two filtrations. Moreover
$$
 \dim\operatorname{Ext}^1(H_n,\mathcal O)\ \ge\
 -\chi(H_n^\vee)=
 a(c_2(L_-)-2\chi(\mathcal O))+b(c_2(L_+)-2\chi(\mathcal O)).
$$
Take $c$ initially large enough that both coefficients are positive. Choose $l$ so this bound is at least $n$.

## The enlargement and its stability

Work first on the universal affine base $\operatorname{Mat}_n^2$ of matrix pairs. Fix $n$ linearly independent classes in $\operatorname{Ext}^1(H_n,\mathcal O)$ and use them as the coordinates of an extension class by $\mathcal O^n$. Pull it to the product with the matrix base. It lifts along $E\to\mathcal O^n$ to an extension class by $E$ because the obstruction lies in $\operatorname{Ext}^2(H_n,B^n)$ on that product, which vanishes by affineness of the base and the proved vanishing on $S$. Choose one lift, giving the claimed bundle $G$. Its pullback to any matrix family still has the prescribed independent pushout coordinates.

On a geometric fibre, $G$ is slope-semistable of slope zero as an extension. Let $F\subset G$ be a proper nonzero subsheaf of slope zero. Its intersection $F'$ with $E$ and its image $J$ in $H_n$ have slope zero when nonzero. By additivity,
$$
 g(F)=g(F')+g(J).
$$
If $J=0$ this is nonpositive. If $J$ is nonzero and proper it is strictly negative. If $J=H_n$ then $g(F)=g(F')+1/3$, with $g(F')$ a nonpositive multiple of $1/3$. The only possibility for $g(F)>0$ therefore has $g(F')=0$. In that case $F'=E(W)$ for an invariant subspace $W$ of $\mathbf C^n$, suppressing the restricted endomorphisms. The induced extension of $H_n$ by $E/E(W)$ splits by $F$. Push it further to an extension by $\mathcal O\otimes(\mathbf C^n/W)$. Its class is the projection of the chosen tensor with $n$ independent coordinates. Such a projection can vanish only for $W=\mathbf C^n$, forcing $F=G$, a contradiction. Thus always $g(F)\le0$. Since $g(G)=1/3$, every such $F$ has strictly smaller reduced polynomial. Negative slopes already give strict inequality. This proves Gieseker stability.

If $P_F=dP$, then $g(F)=0$ and $\operatorname{rk} F=3d$. The case $J=H_n$ would require $g(F')=-1/3$. By the exact formula in the preceding proof
$$
 g(F')=c(x-y)/3-\delta\qquad(x\le y,\ \delta\in\mathbf Z_{\ge0}).
$$
As $c>1$, it cannot be $-1/3$. Thus $J=0$, and $F$ is precisely one of the desired kernels inside $E$. This also holds for the zero kernel. The quotient $G/F$ is an extension of $H_n$ by $E/F$ and hence locally free.

## Infinitesimal equality

The transformation taking $E/F$ to $G/F$ is well-defined on families because $G/F$ is an extension of flat families. For a family of kernels $F_R$ in $G_R$ parametrized by a local Artin algebra, the composite $F_R\to(H_n)_R$ vanishes. In fact its reduction is zero by the point calculation. If it vanishes modulo a small extension ideal $I$, then it factors through $I\otimes H_n$, and therefore comes from $I\otimes\operatorname{Hom}(F_0,H_n)=0$ by the filtration of $F_0=E(W)$ and the cross Hom vanishings. Induction proves the assertion. Now $E_R/F_R$ is flat by the exact sequence with the flat middle term $G_R/F_R$ and the flat last term $(H_n)_R$. This constructs the unique inverse over the Artin base. As in the preceding proof the proper map of relative Quot schemes over the universal matrix base is finite, bijective on geometric points and an isomorphism on completed local rings, hence an isomorphism. Pullback gives arbitrary matrix families. Since the kernels are unchanged, every containment between them is unchanged as well.

## The entire generalized Brill–Noether locus

The quotient sheaves above yield an additional moduli interpretation. Set $R=P_G-dP$ and let $r_R$ be its rank. Write $M_R$ for the projective moduli scheme of pure Gieseker-semistable sheaves on $S$ of Hilbert polynomial $R$. The numerical identity
$$
 3R(0)-(3\chi(\mathcal O)-c)r_R=1
$$
follows from $g(G)=1/3$. All these sheaves have slope zero. The identity makes the rank and Euler characteristic coprime, so equality of reduced polynomials for a proper smaller positive rank is impossible. All semistable objects are stable and admit a universal family $\mathcal Q$ on $S\times M_R$. Here we use [Simpson, Part I](https://www.numdam.org/articles/10.1007/BF02698887/) and the usual scalar descent criterion of Huybrechts and Lehn, *The Geometry of Moduli Spaces of Sheaves*, §4.6. Indeed on the stable scalar gerbe the determinant of derived restriction to a fixed point has weight $r_R$ and the determinant of cohomology has weight $R(0)$. A combination of weight one untwists the tautological sheaf for descent. Families over a given moduli map differ by base line twists.

On $U\times M_R$ take the determinantal locus
$$
 \mathcal B_d=\{(u,Q):\dim\operatorname{Hom}_S(G_u,Q)\ge1\}.
$$
Its scheme structure is the degree-zero cohomology jump condition on $R\pi_*(G^\vee\otimes\mathcal Q)$, with the indicated pullbacks and $\pi$ projecting off the surface. In a local vector bundle complex $C^0\to C^1\to C^2$ it is cut out by the minors of size $\operatorname{rk} C^0$ of the first differential. Such complexes exist by proper perfect pushforward and derived base change, since the family is flat and the fibres have cohomology only in degrees zero through two. Equivalently one can construct the locus over the universal matrix base and pull it back. Adding split acyclic summands and changing bases do not change the determinantal ideal, and twisting by a base line does not change it either.

**Claim.** The map from the Quot scheme of $G$ forgetting the quotient map identifies it isomorphically with the entire closed subscheme $\mathcal B_d$. In particular the entire locus consists of vector bundles, and includes no points with two independent maps from $G_u$.

First, every quotient under consideration is stable. On a fibre it is $Q=G/E(W)$, an extension of $H_n$ by $E(V/W)$, where $V=\mathbf C^n$. After projecting onto $\mathcal O\otimes(V/W)$ the pushout tensor still has independent coordinates: the original injection $V^\vee\to\operatorname{Ext}^1(H_n,\mathcal O)$ restricts to an injection on $(V/W)^\vee$. Hence the proof of stability of $G$ applies to $Q$ as well. This includes $W=V$, since every nonzero proper slope-zero subsheaf of $H_n$ has negative $g$.

Second, every map $G\to Q$ preserves the subextensions since $\operatorname{Hom}(E,H_n)=0$. It induces a scalar $\lambda$ on $H_n$ by stability, and an intertwiner $f:V\to V/W$ on the coefficient spaces by full faithfulness. Projecting compatibility of extension classes to the trivial factors gives
$$
 (1\otimes f)\xi=\lambda(1\otimes\operatorname{pr}_{V/W})\xi,\qquad
 \xi\in\operatorname{Ext}^1(H_n,\mathcal O)\otimes V
$$
for the chosen tensor. Independence gives $f=\lambda\operatorname{pr}_{V/W}$. Since $\operatorname{Hom}(H_n,E(V/W))=0$ by the four distinct stable factors, the map is exactly $\lambda$ times the quotient map.

Third, for an arbitrary point $Q'\in M_R$, every nonzero map $G\to Q'$ surjects. Its image $J$ has slope zero since it is a torsion-free quotient of a slope-semistable sheaf of slope zero and a subsheaf of another. By Gieseker stability of $G$ we have $g(J)>0$, also when the kernel is zero. Therefore $g(J)\ge1/3$ by integrality. A proper image would have
$$
 \frac{g(J)}{\operatorname{rk}J}\ \ge\ \frac{1}{3r_R}
 =\frac{g(Q')}{r_R},
$$
contradicting stability of $Q'$ (or the strict loss of Hilbert polynomial for a proper full-rank subsheaf). This proves the claim on geometric points.

Finally, locally at any point of $\mathcal B_d$ split an invertible minor of size $\operatorname{rk} C^0-1$, using the just-proved one-dimensional Hom assertion. After cancellation of that block the complex begins with a line mapping to a vector bundle. The components of this last column cut out precisely $\mathcal B_d$. On this subscheme the kernel is a line compatible with every further base change. Evaluation from $G$ tensored with this line onto the universal target is surjective on fibres and hence surjective. Twisting the target by the inverse line gives a quotient of $G$. Conversely any family of quotients gives a fibrewise nonzero map to the universal target up to base twist. In the local complex this trivializes the initial line up to twist and forces every component of the column to vanish even on nonreduced tests. Thus the family factors through $\mathcal B_d$ and is recovered by evaluation. This gives inverse morphisms of schemes.
