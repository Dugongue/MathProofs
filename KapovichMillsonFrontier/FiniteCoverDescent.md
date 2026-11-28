# Finite-cover descent for natural character schemes

A finite regular cover gives a scheme-theoretic distinction between the ordinary character germ, its deck-fixed germ, and the moduli on the quotient manifold. The distinction supplies an equivariant universality theorem on closed orientable hyperbolic three-manifolds.

## 1. The central obstruction and the local fixed scheme

**Theorem 1.** Let \(H\triangleleft \Gamma\) be a normal subgroup of finite index in a finitely presented group, let \(F=\Gamma/H\), and let \(G\) be a connected complex semisimple algebraic group with center \(Z\). Write \(X_H\) and \(X_\Gamma\) for the natural affine \(G\)-character schemes, formed from the full representation schemes. A character of \(H\) is called good here if its orbit is closed and its stabilizer is \(Z\). The deck action of \(F\) on \(X_H\) has the following description on good fixed characters.

1. Each such character has a class in \(H^2(F,Z(\mathbb C))\) with the trivial action on coefficients. It extends to a representation of \(\Gamma\) exactly when this class vanishes. At an extendible character the extensions up to conjugation form a torsor under \(\operatorname{Hom}(F,Z(\mathbb C))\).
2. At each extension the restriction morphism induces an isomorphism of its analytic character germ with the analytic germ of the scheme-theoretic fixed locus \((X_H)^F\). The same statement holds for complete local rings. In particular the fixed locus carries all the multiplicities and nilpotents of the extension germ.

Here the fixed locus is defined by the differences of functions under each deck transformation, with their entire ideal.

**Proof.** Let \(t_f\in\Gamma\) be representatives of the elements of \(F\), with \(t_1=1\). Set \(h_{f,g}=t_ft_gt_{fg}^{-1}\in H\) and \(\alpha_f(h)=t_fht_f^{-1}\). Inner automorphisms from \(H\) act by conjugation on its representation scheme and trivially on invariants, so the action on the character scheme is independent of the representatives.

Fix a representative \(r:H\to G\) of the good character. It follows from closedness of the orbit that the character determines this orbit. Since it is fixed, choose \(u_f\in G(\mathbb C)\) with \(u_1=1\) and
\[
 u_f r(h)u_f^{-1}=r(\alpha_f(h)).
\]
Modulo \(Z\) the intertwiner is unique. The equality \(\alpha_f\alpha_g=\operatorname{Ad}(h_{f,g})\alpha_{fg}\) implies
\[
 u_fu_g=z_{f,g}\,r(h_{f,g})u_{fg}
\]
for a unique \(z_{f,g}\in Z(\mathbb C)\). To compare the two associations of \(u_fu_gu_k\), use
\[
 h_{f,g}h_{fg,k}=\alpha_f(h_{g,k})h_{f,gk}.
\]
The \(H\)-terms then agree and the remaining equality is \(z_{f,g}z_{fg,k}=z_{g,k}z_{f,gk}\). This is the cocycle identity with trivial coefficient action, since intertwiners commute with the center. Multiplying the \(u_f\) by central elements changes the cocycle by their coboundary. Changing the representatives \(t_f\) replaces the corresponding \(u_f\) by their products with the same images of elements of \(H\), leaving the class unchanged. Conjugating \(r\) conjugates the intertwiners and fixes the central cocycle.

An extension gives \(z_{f,g}=1\). If the class vanishes, make all \(z_{f,g}=1\) by changing the choices. The prescription \(h t_f\mapsto r(h)u_f\) is a homomorphism by the two displayed identities. With the restriction represented by the fixed \(r\), any two extensions differ by a central character of \(F\) and conjugation fixing \(r\) cannot identify distinct choices. This proves the first assertion.

For the scheme assertion fix one extension \(\rho\) at the specified base point. It too is good. The stabilizer is central because the restriction has central stabilizer. If its orbit were not closed, the affine Hilbert–Mumford criterion would give, after conjugation, a nonconstant one-parameter subgroup for which a limit exists. Restriction gives such a limit in the closed orbit of \(r\), but this orbit is isomorphic to \(G/Z\). A nonconstant one-parameter subgroup cannot have a limit in that group. The effective group \(G/Z\) acts freely at the good points in question. A scheme-theoretic slice at a good closed orbit identifies the formal or analytic quotient germ with a local transverse model. Equivalently the representation-to-character map is locally a \(G/Z\)-torsor there in the étale topology. This holds on the full schemes. For a small deformation represented by \(r_A\) over a local Artinian complex algebra \(A\), the requirement that its character be fixed on \(A\)-points is equivalent to the existence of a unique \(G/Z\)-valued intertwiner for each \(f\). This follows from the torsor property. Representatives can be chosen over \(A\) because a smooth torsor with a residue-field point lifts over a local Artinian algebra. Conjugating the representative conjugates the intertwiners. [Drézet, Luna's slice theorem](https://webusers.imj-prg.fr/~jean-marc.drezet/papiers/Luna.pdf) · [Heusener–Porti, scheme slices for \(\mathrm{SL}_2\)](https://arxiv.org/abs/2210.13888)

The central isogeny \(G\to G/Z\) is étale. The intertwiner therefore lifts uniquely with prescribed residue \(\rho(t_f)\). The two terms of its multiplication relation differ by an element of \(Z(A)\), which equals \(Z(\mathbb C)\) on this local Artinian algebra. It reduces to the identity, so the relation holds exactly over \(A\). Thus the lifted intertwiners define an extension deforming \(\rho\). It is unique at this residue character, up to the conjugations already used to choose representatives. Restriction and reconstruction are inverse natural transformations on all Artinian test algebras, proving the completed assertion.

In the analytic local slice the intertwiners are holomorphic wherever the fixed equations hold, since they are the transition elements in the local torsor of good representations. Use the analytic inverse branch of the same central isogeny at each specified residue. The cocycle terms take values in the finite reduced center and are identically the chosen residue values after restricting the germ, including on nonreduced test spaces. This gives the analytic inverse by the same formulas. \(\square\)

For a double cover and \(G=\mathrm{SL}_2\), the obstruction is the sign in
\[
 u^2=\pm r(t^2),\qquad t\in\Gamma\setminus H.
\]
This sign is independent of the choice between \(u\) and \(-u\). On the positive branch there are two local extensions, each with the full fixed germ, interchanged by the character of the quotient with values \(\{I,-I\}\).

## 2. Intrinsic equivariant universality with zero cusps

**Theorem 2.** For every pointed affine finite-type scheme \((Y,y)\) over \(\mathbb Q\) with \(y\in Y(\mathbb Q)\), there are a closed orientable hyperbolic three-manifold \(P\), a free orientation-reversing isometric involution \(\iota\) of \(P\), and a character \(x\) represented by a homomorphism with dense image in \(\mathrm{SU}_2\), such that the natural fixed germ
\[
 (X_{\pi_1(P)}^{\iota},x)_{\mathrm{an}}
\]
for \(G=\mathrm{SL}_2\) is isomorphic to \((Y_{\mathbb C},y)_{\mathrm{an}}\) times a smooth germ. The isomorphism includes the full analytic scheme structure. If the stabilized germ of \(Y\) cannot be critical, then the ordinary ambient character germ at \(x\) cannot itself be its realization, though its fixed germ is.

**Proof.** Apply the closed hyperbolic Kapovich–Millson construction to \(Y,y\). It gives a closed hyperbolic manifold \(N\) and a dense-unitary \(G\)-character with the required stabilized natural character germ. If \(N\) is orientable, first replace it by a nonorientable closed manifold with the same character germ up to a smooth factor. Take the connected sum with the twisted \(S^2\)-bundle over \(S^1\), whose fundamental group is \(\mathbb Z\), and send its generator to \(I\). The natural representation scheme is the product with a smooth \(G\) factor. An analytic quotient slice for the original good character gives the corresponding product near the extended good character. Now apply the perfect-kernel hyperbolic replacement preserving nonorientability and the dense-unitary germ. Thus one may take \(N\) closed hyperbolic and nonorientable in every case. [Answer to Question 8.2 and perfect-kernel replacement](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonQuestion82/KapovichMillsonQuestion82.md)

Take \(P\) to be the orientation double cover of \(N\) with its lifted metric. Its nontrivial deck transformation is a free orientation-reversing isometry. The restriction of the dense representation still has dense image, since its image has finite index in the original image. If its closure were proper, the connected compact group \(\mathrm{SU}_2\) would be covered by finitely many cosets of a proper closed subgroup. Such a subgroup would be open by the Baire category theorem, contradicting connectedness. This is a good character and the lift on \(N\) gives the positive sign sector. Theorem 1 identifies the entire prescribed germ on \(N\) with the scheme-theoretic fixed germ. The ambient orientable good character germ is critical by the closed case of the relative critical-locus theorem. This proves the last assertion. [Critical cuts for reductive character schemes](ReductiveCuspObstructions.md) \(\square\)

**A single two-cusped parent for infinitely many realizations.** Keep the nonorientable \(N\) and its specified representation. In its one-knot hyperbolic replacement, keep the excellent nullhomotopic knot exterior before filling. The knot has an orientable tubular neighborhood, since its orientation character is trivial. Its torus lifts to two boundary tori in the orientation double cover \(E^+\) of the exterior, interchanged by the deck map. The slope \(\mu\lambda^n\) lifts to the same marked slope on each. All sufficiently long fillings downstairs are hyperbolic and retain the pointed character scheme of \(N\) on the factoring clopen locus, by the same lifted-concordance argument for every \(n\). Their orientation double covers are simultaneously the two filled cusps of \(E^+\). The preceding descent applied to each closed filled manifold supplies the prescribed fixed germ with the same smooth factor. The closed orientable hyperbolic manifolds include infinitely many isometry classes, since their volumes approach the volume of \(E^+\) from below. Thus one two-cusped manifold with a specified cusp-exchanging involution realizes this entire family by paired Dehn fillings.

## 3. The derived distinction

For a free regular finite cover \(P\to N\) with deck group \(F\), the quotient homotopy type is \(P_{hF}\). At every test algebra the mapping-space identity for the homotopy colimit \(P_{hF}\) gives
\[
 \mathbf{Loc}_G(N)\simeq \mathbf{Loc}_G(P)^{hF}.
\]
The homotopy fixed points carry the coherent descent data. Theorem 1 describes the ordinary fixed germ after choosing one lift on the good locus. If \(P\) is closed and oriented, its derived Betti moduli have their transgressed \((-1)\)-shifted symplectic structure. For a deck transformation \(\iota\), evaluation and integration show that pullback of this structure multiplies it by the orientation sign, since \(\iota_*[P]=\pm[P]\). In Theorem 2 the involution is therefore anti-symplectic for the shifted form. This description uses the actual natural deck involution and the full classical fixed ideal. [Pantev–Toën–Vaquié–Vezzosi, Theorem 2.5](https://arxiv.org/pdf/1111.3209)

**Scope.** The proofs are informal. The arbitrary scheme occurs as a fixed germ. The classification of intrinsic oriented character germs before taking fixed loci remains open.
