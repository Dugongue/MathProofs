# Uniform bundles with identical cohomology and all deformations visible

Let $`h\ge3`$, $`Z=k^h`$ and $`p=2h-4`$. Work on the fixed projective space $`\mathbb P(Z)`$ of lines, without quotienting by projective automorphisms. Use [Theorem 1](Reflection.md). For background on Kronecker representations and the reflection approach to uniform Steiner bundles see [Bissinger](https://arxiv.org/abs/2509.02014) and on constant Jordan type and bundles see [Carroll, Chindris and Lin](https://arxiv.org/abs/1402.2568). The following assertions concern a particular explicit family and its full deformation problem.

**Theorem 6.** There is an exact fully faithful functor from finite-dimensional modules over the free associative algebra on $`p`$ generators to vector bundles on $`\mathbb P^{h-1}`$. All modules of the same dimension $`s`$ give bundles $`F`$ with identical cohomology dimensions in every twist and identical restrictions to every proper projective linear subspace. Nevertheless, the full groupoid of deformations over local Artin $`k`$-algebras with residue field $`k`$ is that of the $`p`$ matrices modulo simultaneous conjugation. In particular for $`h=3`$ these are bundles of rank $`8s`$ and first Chern class $`5s`$ times the line class on the plane.

### Construction and restrictions

Use the module matrices as $`X_i,Y_i`$ in Theorem 1. Form
```math
 0\longrightarrow E\longrightarrow W\otimes\mathcal O
 \xrightarrow{D(z)} V\otimes\mathcal O(1)\longrightarrow0,\qquad F=E^* .
```
The map is fiberwise onto. Write $`w=\dim W,v=\dim V`$. The rank of $`F`$ is $`w-v`$ and its first Chern class is $`v`$ times the hyperplane class. For a proper subspace $`L\subset Z`$ of dimension $`l\ge1`$, surjectivity of the restricted stack and the Euler sequence give
```math
 E|_{\mathbb P(L)}\cong
 \mathcal O^{w-lv}\oplus V\otimes\Omega^1_{\mathbb P(L)}(1).
```
Thus even the entire system of individual isomorphism types on proper subspaces is constant. No compatibility of the chosen isomorphisms on nested subspaces is asserted.

### Cohomology

From the line bundle sequence and the usual cohomology of projective space,
```math
 H^1(E(-1))=V,\qquad H^1(E)=U^* .
```
Multiplication by coefficient coordinate $`z_i`$ between these spaces is precisely $`N_i^*`$. These maps already recover the module by taking the dual row presentation, its relation space and normalizing the first two inclusions.

All other twists of $`H^1(E)`$ vanish. Below $`-1`$ this is immediate. At twist one, a functional annihilating the multiples of $`W`$ in $`V\otimes\operatorname{Sym}^2 Z^*`$ is a symmetric array with entries in $`P`$ whose columns have the form $`(N_i u_j)_i`$. This uses the dual of the symmetric quotient, valid also in characteristic two. The equalities $`N_i u_j=N_j u_i`$ on pairs $`(1,j)`$ for $`j\ge3`$ and $`(2,3)`$ force every $`u_j`$ to vanish. Higher twists follow by multiplying sections. The remaining cohomology dimensions follow from the same exact sequence, since only degree zero and top cohomology of line bundles occur and the top map is onto. Duality gives the assertion for $`F`$.

### Morphisms and deformations

The dual sequence
```math
 0\longrightarrow V^*\otimes\mathcal O(-1)
 \longrightarrow W^*\otimes\mathcal O\longrightarrow F\longrightarrow0
```
is the canonical evaluation presentation since $`H^0(F)=W^*`$. Any morphism of the bundles induces the unique commuting maps on the evaluation spaces and kernels, with kernel maps constant after twisting. Conversely these maps descend to a bundle morphism. Together with the quotient and kernel descriptions in Theorem 1, the two dualities now give covariant full faithfulness. Short exact sequences are preserved by each kernel and cokernel step by the exact diagram lemma, and dualizing the locally split vector bundle sequences is exact.

Let $`\mathcal F`$ be any deformation over a local Artin algebra $`B`$. The displayed presentation on the special fiber gives $`H^1(F)=0`$, also on the plane since $`\mathcal O(-1)`$ has zero top cohomology. Consequently $`H^0(\mathcal F)`$ is free of rank $`w`$ and commutes with reduction. Explicitly induct through small extensions with kernel killed by the maximal ideal. The cohomology sequence gives surjective lifting of sections and adds exactly $`w`$ times the kernel length. Lifts of a basis therefore give a free basis by Nakayama and length. Evaluation remains onto by Nakayama. Its kernel is locally free and after twisting by one reduces to a trivial bundle. The same lifting argument using $`H^1(\mathcal O)=0`$ lifts a frame, which is still a frame by reduction. Thus every deformation has the same kind of evaluation presentation.

The two inverse changes of presentation use only split full-rank maps over $`B`$, since the required minors remain units. The first two recovered arrows still combine to an isomorphism. Normalizing them leaves precisely arbitrary lifts of the $`p`$ matrices. Conversely their explicit construction over $`B`$ produces the deformed bundle. All maps lift and descend by the evaluation argument and the kernel and quotient properties over $`B`$. With identified special fibers the allowed changes reduce to the prescribed identity, and without identifications one uses all isomorphisms. The constructions commute with base change up to their canonical frame identifications. This proves the groupoid assertion.

### Consequences

For module matrices $`A_i`$ on $`S`$ and $`B_i`$ on $`T`$, extensions of the associated bundles are classified by
```math
 \operatorname{Hom}(S,T)^p\ \big/\ 
 \{(B_i C-C A_i)_i:C\in\operatorname{Hom}(S,T)\}.
```
Indeed for a bundle extension the sections sequence is exact by the same vanishing. The evaluation kernels form an extension of sums of $`\mathcal O(-1)`$, which splits since $`H^1(\mathcal O)=0`$. The two inverse presentations now remain exact on the extension, with the first pair of arrows invertible by block triangularity. Thus every extension comes from one of modules, and changing a vector space splitting gives the displayed quotient. Higher Ext groups vanish since $`F`$ has the displayed two-term resolution and the target bundle and its twist by one have no positive cohomology.

In particular
```math
 \dim\operatorname{Ext}^1(F,F)=(2h-5)s^2+\dim\operatorname{End}(F).
```
Every finite-dimensional unital $`k`$-algebra occurs as an endomorphism algebra in this construction with suitable $`s`$. Take the right regular module, regarding right multiplications by a basis as a list of operators. Their common commutant consists of all left multiplications. Encode this many-loop representation by the pair construction at the end of Theorem 1 and use zero extra matrices. Full faithfulness preserves the algebra with its multiplication. Indecomposability is also preserved and reflected by idempotents.
