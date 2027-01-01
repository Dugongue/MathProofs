# Rational characters, reduced periods and critical values of abelian varieties

**Status.** These are conditional deductions for [ProofAtlas](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) problems 45 and 32. The main theorem proves the coefficient-equivariant critical-value law for a class of abelian motives including every rational-character Artin twist of an abelian variety over a number field. The last section concerns the continuation and order clauses of the equivariant Tamagawa number conjecture. Neither full conjecture is claimed.

The external inputs are the following assertions from OpenAI's preprints. They have not been independently established here.

* [*The arithmetic tensor curve*, XIII, Mixed order formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.pdf) gives meromorphic continuation and an order formula for geometric Galois representations. The final section also uses [VI, Geometric reciprocity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VI/paper.pdf) for semisimple companions including the actual local Weil–Deligne pairs.
* We use ordinary BSD for abelian varieties over $\mathbb Q$ including finiteness of the Tate–Shafarevich group, in the normalization of [XV, The volume measured by time and Arithmetic volume](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XV/paper.pdf). As explained there, its numerical input is [*The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields*, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf).

[OpenAI's earlier Artin-twist formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026/paper.pdf) determines rational-character coefficients using rational powers of BSD factors. To deduce the period law one must control the roots of the rational factors after the periods are divided out. We do this by choosing an integral action of a maximal order and taking a reduced determinant. No hypothesis on a polarization, bad reduction or local decomposition groups is required.

## 1. The critical-value theorem

Write $H_1(B)$ for the homology motive of an abelian variety over $\mathbb Q$. Its finite function is $L(B,s+1)$ and its critical integer is zero. Its plus comparison is integration of cycles, from the fixed part of rational homology to the Lie algebra after extension of scalars to $\mathbb R$. Use [Deligne's period conventions, §§1–2](https://publications.ias.edu/node/379).

Let $B$ be any abelian variety over $\mathbb Q$, $E$ a number field and $e\in\operatorname{End}^0_{\mathbb Q}(B)\otimes E$ an idempotent. Decompose the rational endomorphism algebra into simple algebras $M_{a_i}(D_i)$, with $D_i$ a division algebra of degree $m_i$ over its center $Z_i$. At a splitting field containing all images of $E$ and the $Z_i$, the $i$th block becomes a product of matrix algebras of size $a_i m_i$, one for each embedding of $Z_i$.

**Theorem 1.** Suppose that in each block the ordinary matrix rank of $e$ is constant across the embeddings of $Z_i$, for a fixed embedding of $E$. Then for $V=eH_1(B)$ the simultaneous vector satisfies

$$
                  L(V,0)/c^+(V)\in E\subset E\otimes_{\mathbb Q}\mathbb C .
$$

The rank condition is unchanged on conjugating the embedding of $E$, since this permutes the embeddings of each center. The conclusion includes simultaneous vanishing. It also gives the corresponding law after every Tate shift, by the twist formula for Deligne's comparison.

**Corollary 2.** Take any abelian variety $A$ over a number field $k$ and any Artin representation $W$ over $E$ of the absolute Galois group of $k$ with rational-valued character. For the induced motive $M=\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes W)$ one has

$$
       \frac{L(M,1)}{(2\pi i)^{d_-}c^-(M)}
                      \in E\subset E\otimes_{\mathbb Q}\mathbb C ,
 \qquad d_-=\dim_E M_B^- .
$$

We use all finite Euler factors. A rational-valued character may have no model over $\mathbb Q$. The theorem permits arbitrary Schur index for the constituents of a complete character orbit.

## 2. Power laws for finite modules and lattices

Let $D$ be a central division algebra of degree $m$ over a number field $Z$, and let $\mathcal O$ be a maximal order containing $\mathcal O_Z$. Every finite unital left or right $\mathcal O$-module has order an $m$th power of a positive integer.

Indeed, localize at each central finite prime $v$. By the local structure theorem for maximal orders (Reiner, *Maximal Orders*, Chapters 3–5), the completion has the form $M_b(\mathcal O_\Delta)$, where $\Delta$ has degree $d$ over $Z_v$ and $bd=m$. The residue division field of $\mathcal O_\Delta$ has degree $d$ over the residue field of $Z_v$. Equivalently, in the cyclic presentation of the local division algebra one reduces the unramified degree-$d$ subfield modulo its maximal ideal and the division uniformizer to zero. Thus a simple module, a column or row over this residue field, has $(Nv)^{db}=(Nv)^m$ elements. Composition series give the assertion. In particular the argument includes primes at which $D$ is ramified.

For two full $\mathcal O$-stable lattices in the same rational $D$-space their covolume ratio is in $\mathbb Q_{>0}^{\times m}$. Apply the finite-module assertion to their quotients by the intersection. In particular, in a rational $D$-basis, replacing the coordinate lattice $\mathcal O^h$ by any such lattice changes the volume by a rational $m$th power.

If $T$ is a $D\otimes\mathbb R$-linear isomorphism between two real scalar extensions of free left $D$-spaces with chosen $D$-bases, set

$$
   \delta(T)=N_{Z\otimes\mathbb R/\mathbb R}
       \operatorname{Nrd}_{M_h(D^{\rm op})\otimes\mathbb R\,/\,Z\otimes\mathbb R}(T).
$$

We use the determinant norm for the finite real algebra $Z\otimes\mathbb R$. After complexification a rank-one matrix idempotent in each factor of $D\otimes\mathbb C$ selects a single row. All $m$ rows carry identical maps in that factor. Hence

$$
       \det_{\mathbb R}(T)=\delta(T)^m.
$$

The determinant on the direct sum of one row for each center embedding equals $\delta(T)$ itself. A change of rational $D$-bases changes $\delta(T)$ by a nonzero rational factor. These statements follow from the split definition of reduced norm and apply also to the empty matrix.

## 3. Making the order act integrally

We first work with an abelian variety $C/\mathbb Q$ carrying a unital embedding $D\hookrightarrow\operatorname{End}^0_{\mathbb Q}(C)$. We may replace $C$ by an isogenous variety on which $\mathcal O$ acts by actual endomorphisms. In the uniformization of $C(\mathbb C)$ with lattice $\Lambda$, enlarge $\Lambda$ to $\Lambda'=\mathcal O\Lambda$. For a positive integer $n$ clearing denominators of $\mathcal O$, one has $\Lambda'\subset n^{-1}\Lambda$. The subgroup $\Lambda'/\Lambda$ is the sum of the images of $C[n]$ under $n\alpha$ for a $\mathbb Z$-basis $\alpha$ of $\mathcal O$. It is defined over $\mathbb Q$. On the quotient the transported rational actions preserve the lattice and so are integral endomorphisms. Indeed they define holomorphic homomorphisms of complex abelian varieties, hence algebraic ones. A nonzero integer multiple is defined over $\mathbb Q$, so descent follows from torsion freeness of the homomorphism group. Rational realizations, their comparisons and local Euler factors are carried along the isogeny.

From now on use that quotient and continue to denote it by $C$. Write $U=H_1(C(\mathbb C),\mathbb Q)^+$ and $T_C=\operatorname{Lie} C$. Both are left $D$-spaces of the same rank since integration gives a $D$-linear real isomorphism $P:U_\mathbb R\to (T_C)_\mathbb R$. Choose rational $D$-bases. Let $\Omega_C$ be the full real volume for a generator of the Néron top differentials over $\mathbb Z$. We claim

$$
                   \Omega_C\in |\delta(P)|^m\,\mathbb Q_{>0}^{\times m}.
$$

The exponential lattice of the identity component of $C(\mathbb R)$ is $P(\Lambda^+)$ with $\Lambda^+=H_1(C(\mathbb C),\mathbb Z)^+$. The invariant volume form gives covolume one to the Lie lattice of the Néron model. Both integral lattices are $\mathcal O$-stable, the latter by the Néron mapping property. Comparing each with the coordinate lattice in its respective $D$-basis proves the claim on the identity component by Section 2. The real component group is a finite $\mathcal O$-module, so its order gives another $m$th power. This accounts for the full volume.

Likewise each group of rational points of the finite component group of the Néron model is an $\mathcal O$-module, including at primes of bad reduction. The torsion subgroups of $C(\mathbb Q)$ and $C^\vee(\mathbb Q)$ are modules over $\mathcal O$ and its opposite, respectively. The finite Tate–Shafarevich group $\mathrm{III}(C/\mathbb Q)$ has the endomorphism action by functoriality of global and local cohomology. All these group orders are $m$th powers.

## 4. A reduced leading term

Use the Poincaré height to give the real map

$$
 H:C(\mathbb Q)\otimes\mathbb R
      \longrightarrow (C^\vee(\mathbb Q)\otimes\mathbb R)^* .
$$

It is $D$-linear by functoriality, where the right action on the dual variety's points is transposed on the target. It is an isomorphism by nondegeneracy modulo torsion. Choose rational $D$-bases on both sides. The source lattice modulo torsion and the integral dual of the corresponding lattice for $C^\vee$ are $\mathcal O$-stable. The ordinary regulator is the absolute determinant between these integral bases, so Section 2 gives

$$
                  \operatorname{Reg}_C\in |\delta(H)|^m\,\mathbb Q_{>0}^{\times m}.
$$

In particular ordinary BSD, with Néron measure and the height pairing between the variety and its dual, gives

$$
      L^*(H_1(C),0)=q^m|\delta(P)\delta(H)|^m
                  \qquad(q\in\mathbb Q_{>0}).
$$

Here the star denotes the leading Taylor coefficient. The other factors are exactly the finite groups of Section 3, with both torsion orders in the denominator. This proof does not need a square-order assertion for arbitrary Tate–Shafarevich groups.

Take a finite Galois splitting field $L$ containing all images of $Z$ and let $f\in D\otimes L$ select one matrix row in each center factor. Put $V_0=fH_1(C)$. Then

$$
             H_1(C)\otimes L\simeq V_0^{\oplus m}
$$

by matrix units. This is an isomorphism on the realized objects, so it respects inertia and monodromy at bad places as well. Each local polynomial for $V_0$ is the unique $m$th root with constant term one of the corresponding full polynomial. It therefore has rational coefficients independent of the embedding and of the auxiliary prime away from the place. For this last assertion, the full abelian-variety local polynomials are the ordinary rational ones, and the formal $m$th root is unique in characteristic zero. The global finite functions of the cut are thus identical at every embedding and real on the real axis wherever regular.

For continuation one may use XIII on the Tate dual of the cut at a coefficient prime, initially omitting the places over that prime, then inserting their ordinary local factors. The cut is a direct summand of a geometric representation after a finite coefficient extension. Consequently $L(V_0,s)^m=L(H_1(C),s)$ holds by meromorphic continuation. It gives regularity at zero, order $\operatorname{rank}C(\mathbb Q)/m$ and

$$
               \frac{L^*(V_0,0)}{\delta(P)\delta(H)}\in\mathbb Q^\times .       \tag{1}
$$

Indeed the numerator is real and its absolute value is $q|\delta(P)\delta(H)|$. This realness is important when taking an $m$th root.

In bases for the one-row spaces obtained from the same matrix units in the chosen $D$-bases, the comparison determinant of $V_0$ equals $\delta(P)$ at every embedding of $L$. For each embedding the center factors are merely permuted, and the selected rows give the determinant of the reduced matrix on each factor. Changes of coefficient bases multiply this vector by a diagonal element of $L^\times$. In positive rank the critical values all vanish. In rank zero $\delta(H)=1$, so (1) proves the critical-value law. Formula (1) also records what is retained at a zero.

## 5. Passing to idempotents and twists

By Poincaré reducibility $B$ is isogenous over $\mathbb Q$ to a product of powers $C_i^{a_i}$ of pairwise nonisogenous simple varieties. Their rational endomorphism algebras are the $D_i$ in Theorem 1. Extend $E$ to a common finite Galois splitting field. In each matrix block an idempotent of constant rank $b_i$ is conjugate to the projection onto $b_i$ standard rows at each center embedding. Permuting the rows and using matrix units identifies the resulting motive with $b_i$ copies of the one-row object of Section 4 for $C_i$. This also covers zero ranks by omitting the block. Both finite functions and comparison determinants multiply on direct sums. The theorem follows over the splitting field, hence over $E$. Indeed in the original $E$-bases the vector pulled back to the larger field is constant on embeddings with a given restriction to $E$. Any diagonal element producing it is therefore fixed by the Galois group over $E$.

For Corollary 2 use a polarization over $k$ up to isogeny to identify $H^1(A)(1)$ with $H_1(A)$. Let $G$ be a finite Galois quotient carrying $W$. Its rational-valued character is a sum with nonnegative integer multiplicities of complete Galois orbits of complex irreducible characters, since conjugation permutes irreducibles and fixes the character. It suffices to consider one orbit over a common splitting field.

For the orbit take the corresponding simple rational $G$-module $T$ with commuting division algebra $D=\operatorname{End}_{\mathbb Q[G]}(T)$. The Wedderburn decomposition gives, after splitting $D$, one constituent from each member of the orbit on selecting a single matrix row in every center factor. Indeed in each factor the simple split $G$-module occurs with multiplicity the degree of $D$, and the commutant acts by its full matrix algebra on this multiplicity space. This is the usual Schur index decomposition.

Choose a $G$-stable full lattice in $T$ by summing the translates of any full lattice. Twist the corresponding power of $A$ by its integral matrix action. Concretely the descent isomorphisms over the splitting extension are the matrices on the power, acting by the group law of $A$, with the convention giving $H_1(A)\otimes T$ on homology. The cocycle condition is the representation law. The commutant $D$ acts by rational endomorphisms over $k$. Restriction of scalars now gives an abelian variety over $\mathbb Q$ with this $D$-action and homology the induction of $H_1(A)\otimes T$. The proof in Sections 3–4 required only a unital division algebra action, so it applies here without requiring $D$ to be the entire endomorphism algebra. Selecting one row recovers the desired induced orbit twist. Multiplication and coefficient descent as above prove Corollary 2.

## 6. The order part of Burns–Flach

Here we give a separate consequence for problem 32. Use [Burns and Flach, *Tamagawa numbers for motives with (non-commutative) coefficients*](https://ftp.gwdg.de/pub/misc/EMIS/journals/DMJDMV/vol-06/21.pdf), §§2.6, 3.1–3.2 and 4.1–4.3. Let $M$ over $K$ carry a finite-dimensional semisimple rational algebra $A$. Retain the hypotheses of their Conjecture 4, in particular their Conjecture 2 for the Tate dual and the Euler compatibility of Remark 7. Assume explicitly that the $p$-adic realizations $V_p$ are geometric in the sense of Fontaine and Mazur.

**Theorem 3.** The finite equivariant function continues meromorphically, as in Conjecture 4(i). For (ii) it suffices to have distinct primes $p,l$ such that at all $v\mid p$, $V_p$ is crystalline and $V_l$ is unramified. Then

$$
 \operatorname{ord}_0 L({}_A M,s)=
 \operatorname{rr}_A\!\big(H_f^1(K,M^*(1))^*\big)
 -\operatorname{rr}_A\!\big(H_f^0(K,M^*(1))^*\big).
$$

The common good prime condition holds for smooth projective cohomology, its Tate twists and direct summands by good reduction outside finitely many places and crystalline comparison. We state it explicitly because Remark 7 compares auxiliary primes **away** from the residue characteristic.

To prove (i), fix a complex component of the center of $A$. Choose a finite extension of $\mathbb Q_p$ splitting $A$ and an embedding into $\mathbb C$ giving that component. Let $u$ be a primitive matrix idempotent there. Apply the mixed order theorem XIII to $X=(uV_p)^*(1)$, omitting all $v\mid p$. Here scalar extension of $V_p$ is understood. The resulting Euler product is precisely the corresponding component away from $p$, since reduced determinant is ordinary determinant on a primitive row. Inserting the finitely many missing rational functions of $(Nv)^{-s}$ gives (i).

For (ii) we must identify those missing factors with the ones used by XIII before applying its order formula with no omissions. Form the corresponding row of $V_l$, using the same complex center embedding. Its semisimplification has a $p$-adic companion by VI with the same local Weil–Deligne pairs, including at $v\mid p$. At almost every other place its Frobenius polynomial agrees with that of $uV_p$ by Remark 7. The coefficient embeddings here may be chosen as isomorphisms of algebraic closures of local fields with $\mathbb C$. Thus Chebotarev density and Brauer–Nesbitt identify the companion with the semisimplification of $uV_p$.

At $v\mid p$ the $l$-adic row is unramified, so its polynomial there is unchanged on global semisimplification. The $p$-adic row is crystalline, and the crystalline functor is exact on its filtration by subrepresentations, with crystalline subquotients. Its full Frobenius polynomial at $v$ is consequently also unchanged. This proves the required match of Euler factors. At other places Remark 7 already identifies the factors using the actual row including its monodromy.

Apply XIII with empty omitted set. The order is
$\dim H_f^1(K,X)-\dim H_f^0(K,X)$. Passing to a direct summand and extending the finite coefficient field commute with finite Selmer cohomology since the local conditions and restriction maps commute with both operations. The dual row is a right row of $V_p^*(1)$, and Burns–Flach Conjecture 2 identifies the dimensions with those of the same right rows on motivic cohomology after scalar extension. Taking linear duals gives exactly the left primitive-row dimensions in the displayed formula, by the definition of reduced rank in §2.6. Varying the center component proves (ii).

This last argument uses no passage to a maximal order for the given Burns–Flach lattice. It does not identify the leading coefficient with the fundamental virtual object in relative $K$-theory. Clauses (iii) and (iv) remain outside the result.

### A version without crystalline reduction

**Corollary 4.** Keep the motivic and geometric hypotheses of Section 6. The order formula still holds if, for some distinct $l,p$, the realization $V_l$ is unramified at all $v\mid p$ and in each primitive row at each such $v$ the two eigenvalues $1$ and $q_v^{-1}$ of geometric Frobenius do not both occur. Here $q_v$ is the residue cardinality. In particular, purity of each row at almost all unramified places suffices, with weights allowed to differ between rows.

Indeed the comparison of semisimplifications in the proof of Theorem 3 still applies. By exactness of the local Weil–Deligne functor (XIII, §2.2), the full Frobenius polynomial on the $p$-adic row agrees with that on the $l$-adic row. The Weil inertia action on the former is trivial because it has finite image and is trivial on every graded piece coming from global semisimplification. The monodromy operator $N$ can still be nonzero. However, the relation $\Phi N\Phi^{-1}=q_v^{-1}N$ sends the generalized $1$-eigenspace of $\Phi$ under $N$ into the generalized $q_v^{-1}$-eigenspace. Under the stated test the entire generalized $1$-eigenspace lies in $\ker N$. Thus passage to the Euler factor preserves exactly the multiplicity relevant to the order at zero. This is all that is needed in the last step of Theorem 3. In the pure case the two eigenvalues have different absolute values and cannot both occur.

Here is a sufficient condition on a single realization that also applies to mixed rows. For each primitive row $W$ of $V_l$ over an algebraic closure, take the connected component of the algebraic monodromy group of $W^{\rm ss}\oplus\mathbb Q_l(1)$, and a maximal torus in it. Let $\chi$ be the character of this torus on the Tate line. Suppose the torus weights on $W^{\rm ss}$ omit at least one of $1,\chi$ in each row. Then the order formula holds.

To see this, restrict to the absolute Galois group of a finite Galois extension of $\mathbb Q$ containing $K$. Include all the conjugates of all the indicated representations by coset representatives for this subgroup in the absolute Galois group of $\mathbb Q$. Pass to a further finite Galois extension so that the joint algebraic monodromy is connected. This is possible by taking the normal core of the preimage of the identity component, since passage to finite index preserves the connected component. The joint group projects onto the connected group in each test. In each factor the omission of a torus weight makes the corresponding determinant $\det(1-g\mid W^{\rm ss})$ or $\det(\chi(g)I-g\mid W^{\rm ss})$ nonzero on a nonempty open subset, as one sees on the torus. Here $\chi$ also denotes the character on the whole connected group. The simultaneous nonvanishing locus is nonempty by irreducibility of the joint group.

By density, a Galois element satisfies all these nonvanishings, hence so does a neighborhood in the profinite topology. Choose a finite Galois quotient over $\mathbb Q$ small enough in kernel that the element's coset stays in this neighborhood and fixes the chosen extension. Chebotarev gives a rational prime $p\ne l$ outside the finite ramification exceptions, with a choice of geometric Frobenius in that coset. It splits completely in the extension. The conjugate tests cover every place of $K$ above it, since the conjugates of one Frobenius give the others and the residue degrees are one. This proves the condition of Corollary 4.
