# Negative curves, derived equivalence and the recovery of blowup centers

## Statement

Let $M=\prod_{i=1}^r S_i$ be a product of complex projective K3 surfaces. Let $B$ be a smooth connected projective curve of genus at least two, with finitely many distinct marked points fixed individually by every automorphism of $B$. Use the following construction on $M\times B$.

* At each marked point $b$ blow up a nonempty smooth proper closed subvariety $Z_b\subset M$ in the fibre over $b$. Assume the centers connected.
* Optionally, at each such level make a second blowup in a smooth connected closed subvariety of the first exceptional divisor, of codimension at least two in the first blowup.
* For each $i$, reserve a distinct marked point where the first center is the inverse image under $M\to S_i$ of a smooth irreducible curve $C_i$ with $C_i^2<0$.

**Theorem.** For any two resulting varieties $X,Y$ with the same $M,B$ and marked levels, including the same assignment of reserved levels to the coordinates, the following are equivalent. The actual curves and other centers may vary.

1. Their bounded derived categories of coherent sheaves are equivalent by a complex-linear exact functor.
2. They are $K$-equivalent.
3. A product automorphism of $M\times B$ carries the first centers to their counterparts and its lift carries the second centers to their counterparts, including agreement on which second centers occur.
4. They are isomorphic.

Here the map on $M$ may initially permute isomorphic factors. The reserved levels force that permutation to be trivial. The proof of (2) implies (3) only requires that on a common smooth projective birational model the two canonical pullbacks be rationally linearly equivalent.

These are varieties of Kodaira dimension one. The problem comes from [Kawamata's comparison of derived and canonical equivalence](https://arxiv.org/abs/math/0205287). The general implication from $K$-equivalence to derived equivalence remains conjectural. The reverse implication even among birational varieties has [counterexamples due to Uehara](https://intlpress.com/site/pub/files/_fulltext/journals/mrl/2004/0011/0003/MRL-2004-0011-0003-a009.pdf). Here the main issue is the reverse implication. The forward implication in this class proceeds through isomorphism.

## 1. The fixed part records membership

Write $f_X:X\to B$ for the projection after blowup and $E_X$ for the relative canonical divisor of the blowdown to $M\times B$. Then
$$
 K_X\sim f_X^* K_B+E_X .
$$
Every exceptional prime occurs with positive coefficient. For every sufficiently divisible positive $m$ the complete pluricanonical system has fixed part $mE_X$ and moving part $f_X^*|mK_B|$. Indeed the pluricanonical sections downstairs pull back with this fixed factor, and any section upstairs extends downstairs across the codimension at least two images of the exceptional divisors. The same holds for $Y$. Thus the canonical models are $B$.

Suppose there is a derived equivalence, represented by a Fourier–Mukai kernel $P$ on $X\times Y$ by Orlov's theorem. At every point $(x,y)$ of its support,
$$
 x\in E_X\quad\Longleftrightarrow\quad y\in E_Y. \tag{1}
$$
Here and below membership in a divisor refers to its support. To recall why, the kernels of tensoring by the canonical bundles coincide after conjugation by the equivalence, by the adjoint kernel formulas for an equivalence. Their powers give an isomorphism of canonical rings. Specifically a section is a morphism of kernels $\mathcal O_\Delta\to\Delta_*\omega^{m}$. Conjugate it, then compose back with $P$. This identifies multiplication on $P$ by the section from $X$ with multiplication by the corresponding section from $Y$, under the isomorphism
$$
 P\otimes p_X^*\omega_X^m\simeq P\otimes p_Y^*\omega_Y^m.
$$
On the nonzero derived fibre at a support point one multiplication vanishes exactly when the other does. Taking all sections proves (1). Away from both fixed parts the points of $B$ agree up to the induced automorphism $\sigma$ of $B$, by taking $mK_B$ very ample.

## 2. A constant correspondence

Remove the marked points and shrink further to a nonempty open $U\subset B$. Identify the bases by $\sigma$. By [Lieblich and Olsson, Theorem 1.3](https://arxiv.org/abs/2208.14378), on this open the kernel comes by pushforward from a complex $Q$ on $M\times M\times U$. This application only concerns the locus where the two families are products and the pluricanonical maps have no base points.

For clarity, the restricted kernel $Q_u$ gives an equivalence on $M$ for $u\in U$. Indeed, for the two fibre inclusions $i,j$ the kernel formula and flat base change along the product projection give
$$
 \Phi_P i_* A\simeq j_*\Phi_{Q_u} A.
$$
The analogous statement holds for the inverse equivalence after a common shrinking. In the product neighborhood the graded Hom spaces of $i_*A,i_*A'$ in degree $d$ have dimensions $h^d+h^{d-1}$ where $h^e=\dim\operatorname{Hom}(A,A'[e])$, by the resolution of the fibre divisor. The same formula holds on the other side. Recursion from sufficiently negative degrees gives equality of the individual dimensions before and after $\Phi_{Q_u}$. The maps on Hom spaces are injective since $i_*$ is faithful on these spaces by the same split self-intersection formula. Hence $\Phi_{Q_u}$ is fully faithful. An object in its right orthogonal pushes forward to an object whose inverse image by $\Phi_P$ is both of the form $i_*A$ and right orthogonal to every $i_*A'$. It must vanish. The fibre functor has adjoints, so is an equivalence.

After another shrinking the kernels $Q_u$ are isomorphic to a fixed kernel $Q_0$. Indeed convolution with an inverse gives
$$
 \operatorname{Ext}^1(Q_0,Q_0)
 =\operatorname{Ext}^1(\mathcal O_\Delta,\mathcal O_\Delta)=0
$$
by $H^1(M,\mathcal O_M)=H^0(M,T_M)=0$ and the local-to-global Ext sequence for the diagonal. Choose a point $u_0$ with kernel $Q_0$. The relative derived Hom from the constant kernel to $Q$, pushed down to $U$, is perfect and commutes with derived base change. Its degree-one fibre vanishes at $u_0$, so degree-zero sections surject onto the degree-zero fibre locally there. This also follows by splitting off unit differentials in a local finite free complex. Extend the identity and exclude the closed image of the support of its cone by properness.

Put $R=\operatorname{Supp}(Q_0)\subset M\times M$. For each $(a,d)\in R$ the pairs $((a,u),(d,\sigma u))$ belong to the original support for $u\in U$. Taking closure in $X\times Y$ over a marked level $b$ gives a support point over $((a,b),(d,b))$ by properness. The full inverse image of the first center is exceptional, also after the second blowup. Thus (1) gives
$$
 a\in Z_b^X\quad\Longleftrightarrow\quad d\in Z_b^Y
 \qquad ((a,d)\in R). \tag{2}
$$
The passage through all levels uses the same correspondence.

## 3. Why a negative curve forces finite fibres

Fix an irreducible component of $R$ dominating the source $M$. Project it to the source and the $i$-th target surface, obtaining a closed irreducible correspondence $T\subset M\times S_i$. Over general source points its fibres avoid the target curve $C_i^Y$ by (2). Over the entire source mark they are contained in that curve.

A general fibre cannot have dimension two. If its dimension were one, take an integral curve in the source meeting the flat open of general fibres and passing through a point of the source mark. Such a curve exists by taking general ample sections through the point. Work over the local discrete valuation ring on its normalization at a branch through that point. Take the flat closure of the generic fibre in the constant surface over this ring. The schematic closure is flat by torsion freeness and lies in the given closed correspondence. Its special fibre has a nonzero one-cycle supported on $C_i^Y$, hence a positive multiple of that curve. The degree of $\mathcal O(C_i^Y)$ on the fibres is constant by flatness, for example by comparing Euler characteristics with and without this twist. It is zero generically and strictly negative on the special fibre, a contradiction.

Every coordinate projection is therefore finite over the general source point. Discarding components which do not dominate the source, we see that for general $a$, $\Phi_{Q_0}(\mathcal O_a)$ has finite support. Its endomorphism ring is the ground field, so its support consists of one point, by decomposition over distinct points. The support of the derived restriction defining this image equals the set-theoretic fibre of $R$ by derived Nakayama.

Consequently there is a unique component dominating the source and it gives a rational map $g:M\dashrightarrow M$ of generic degree one onto its graph over the source, by separability. Distinct general source points cannot have the same target point. Two nonzero complexes supported at a single common point have some nonzero graded Hom between them, by taking a nonzero map from the top cohomology module of one to the bottom of the other via the residue field and using truncation. Distinct skyscrapers are orthogonal. Thus $g$ is generically injective and is birational.

On a general point of $X$ the support of $P$ now agrees with the graph of $g\times\sigma$ in the product charts. In particular the closure of the graph is a support component. On a smooth projective resolution of this component with projections $p,q$, the isomorphism of canonical twists in §1 yields
$$
 p^*K_X\sim_{\mathbb Q}q^*K_Y.
$$
Indeed choose a cohomology sheaf of $P$ nonzero at the generic point of the component, pull it back as a sheaf and divide by torsion. Its rank is positive by Nakayama. Take determinants of the isomorphism after twisting this sheaf by the two line bundles. This proves the weaker canonical condition used below.

## 4. Recovering the second centers

Assume this weaker condition on a common resolution, with no derived hypothesis. The complete systems of sufficiently divisible pluricanonical pullbacks correspond because a birational morphism to a smooth variety pushes the structure sheaf to the structure sheaf. Thus the birational map identifies the bases by an automorphism and
$$
 p^*E_X=q^*E_Y
$$
as actual fixed divisors, by §1.

Downstairs the birational map of $M\times B$ is regular and splits into a product on $M$ and an automorphism of $B$. Indeed the global two-forms are spanned by the volume forms of the K3 factors. Birational pullback acts invertibly on this space by extension across codimension two. The nonzero forms with square zero are precisely the individual factor lines minus zero, by independence of the pairwise wedge products. On the isomorphism open their kernels recover the tangent spaces along all remaining factors, including $B$. Each projected K3 map therefore has zero differential along the complementary product, so factors rationally through its own source surface by characteristic zero and geometric integrality of the generic fibre. Applying the inverse gives birational maps between the K3 factors, which are regular by minimal surface theory. The base map was already recovered.

Identify the ambient products by this automorphism. Pushing the common support of the fixed divisors down set-theoretically recovers exactly the first centers. Hence the two first blowups identify. On that common first blowup let $D$ be its relative canonical divisor over the ambient product. Subtract its pullback from both equal fixed divisors on the resolution. The remainder on each side is the pullback of the relative canonical divisor for the second blowups, with positive coefficients at exactly those exceptional primes. The maps to the common first blowup agree by separatedness. The images of the remaining support recover the second centers. All centers are reduced, so agreement as closed sets suffices. Functoriality of blowup lifts the product automorphism. Finally an isomorphism implies both equivalences, completing the proof.

## 5. Application to a family with a universal isomorphism relation

Here is a consequence using a prior preprint as an input. The reconstruction theorem above is independent of this input.

**Corollary, relative to the K3 construction in [Isomorphism of smooth projective varieties is undecidable](https://hexagonmath.org/2612.04003v1).** There is a single smooth projective family over $\mathbb P^1_{\mathbb Q}$ on whose rational parameters complex derived equivalence and complex $K$-equivalence are both universal computably enumerable equivalence relations. Comparison to one fixed fibre is computably enumerable complete. All complex fibres are birational, mutually diffeomorphic and of Kodaira dimension one.

We specify the input needed from that construction. It supplies finitely many K3 surfaces with two disjoint marked rational curves each and a fixed system of constraints on their simultaneous symplectic automorphisms preserving the ordered curves. The constraints prescribe graphs of projective maps between marked curves, pinned points on selected curves, and a single moving point on an output curve. The equivalence on rational positions of the moving point given by these automorphisms is universal among computably enumerable equivalence relations, with one complete class. This is the group action used before encoding it by ordinary isomorphism. Only this action and its stated universality are imported.

Take three copies of each surface. For the base $B$ choose a hyperelliptic curve over $\mathbb Q$ with sufficiently many distinct rational branch values and with no nonidentity projective symmetry of its branch set. Such a set exists for every even size at least six. For each nonidentity permutation take a four-element subset not fixed setwise. Equality of the corresponding ordered cross ratios is a proper algebraic constraint, since one side depends on a variable absent on the other. Avoid the finite union over the rationals. The unique hyperelliptic pencil then implies that all automorphisms fix the ramification points individually and act on their tangent spaces by signs. Use distinct such points as levels.

At separate levels mark each of the two curves on every copy, leaving other coordinates free. They have square $-2$ by adjunction. At one further level per triple blow up its small diagonal with the other coordinates unrestricted. In the normal projective bundle the directions are $[v:w:t]$ with $v,w$ differences of surface tangents and $t$ the base tangent in a chosen rational basis. Make the second blowup in the smooth relative quadric
$$
 \omega(v,w)=t^2
$$
for a fixed rational volume form on the K3 surface. The underlying quadratic form is nondegenerate. The separate marks exclude all permutations, the diagonal forces equality of the three maps, and the quadric imposes preservation of $\omega$, since the base tangent changes only by a sign and one can test $t=1$. Conversely every simultaneous symplectic map preserves this quadric.

Realize each graph constraint at its own level as the graph inside the indicated two curves on the first source and second target copies. This uses distinct copies even for a loop. Prescribe pinned points and the moving point as individual centers at further distinct levels, leaving all other coordinates free. Thus the product-automorphism criterion in the theorem is exactly the imported action criterion. The moving center varies smoothly over the whole parameter line and is disjoint from the other modifications. Relative blowup gives the asserted smooth projective family. The diffeomorphism claim follows by proper smooth local triviality. The equivalence relation and the fixed comparison class are unchanged, proving the corollary.

This proves reconstruction within the specified class. It gives no classification of derived partners outside the class and no assertion that every equivalence functor is a pullback by an isomorphism.