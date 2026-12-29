# From the elliptic modularity clauses to the classical representation

We give the two comparison arguments needed to use the rank-two elliptic modularity statement for [ProofAtlas 21](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They concern the topology of the cuspidal realization and the normalization at ramified finite places. In rank two the latter can be checked just with character twists.

**Theorem.** Assume the statements [Elliptic.result](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EllipticCurves/Modularity/Main.lean) and [Results.words](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Main.lean) of the GLn release, in their ordinary mathematical interpretation. For any number field $K$ and elliptic curve $E/K$ with $\operatorname{End}_K(E)=\mathbb Z$, there is a classical unitary cuspidal representation $\Pi$ of $\mathrm{GL}_2(\mathbb A_K)$ such that

* at every finite $v$ its parameter in the classical local Langlands correspondence is $(r_v|\cdot|_v^{1/2},N_v)$ in the convention of [Thorne, pp. 646–649, Conjecture 2.6](https://ems.press/content/book-chapter-files/28276),
* at every real place it is weight-two discrete series, and at each complex place it is normalized induction of the angular characters of exponents $1,-1$.

Consequently Thorne's injection holds under these source assertions. In particular the identification with the classical representation in the automorphy input of [Common Hecke tests for quadratic twists and the cohomology of elliptic curves](../CommonHeckeTests/Twists.md) follows from these clauses. The argument does not independently prove the upstream assertions.

Line numbers below refer to the [public statement collection](https://math.mit.edu/~drew/gln/challenge/Challenge.lean). We use the first conjunct of the theorem at line 37621, namely the statement called Words at lines 22785–22786, including LocalFields, Parameters and Components. The finite correspondence used here is the one called rec' at line 1597. Its stated properties apply to the actual chosen map.

## 1. The singleton and its twist

Realize $K$ as a subfield of an algebraic closure of $\mathbb Q$. Choose a Weierstrass model. In [the elliptic statement](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EllipticCurves/Modularity/Statement.lean) the isobaric multiset $A$ is chosen before any auxiliary prime or coefficient identification.

The [Tate basis condition](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/ClassicalTheorems/EllipticCurves.lean) makes the additive map $b_n$ have kernel $\ell^n\mathbb Z_\ell^2$ and satisfy $\ell b_{n+1}=b_n$. Since $b_0=0$, the image lies in $E[\ell^n]$ and by counting has its full size. Passing to the inverse limit gives precisely a Tate module basis. The equivariance condition in [IsTateRep and the inverse transpose in cohomology](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/EllipticCurves/Defs.lean) therefore give $H=H^1_{\rm et}(E_{\bar K},\overline{\mathbb Q}_\ell)$.

Faltings' semisimplicity and endomorphism theorem imply that $H$ is irreducible, since its commuting algebra after scalar extension consists of scalars. The field cuspidal of IsGaloisSide gives $A=\{\sigma\}$, counting multiplicity, with rank two by IsLFunction.rank and the definition of rank at lines 6018–6028. It also permits $H$ itself in the semisimplification clause. Thus IsRealization, lines 23889–23904, supplies both IsExact and IsSerreFactors for $H$. By IsExact.tempered, lines 19504–19507, the space obtained from $\sigma$ by multiplying functions by $|\det|_{\mathbb A}^{1/2}$ is a unitary cusp space in the source sense. The equality of spaces here avoids relying on a fallback choice in the definition of the twist.

For each embedding $\tau:K\to\mathbb C$, extend $\tau$ to the algebraic closure and compose with the inverse coefficient identification to obtain the embedding required by IsSerreFactors.weights. This field and IsLFunction.hodge give precisely the two entries $0,1$. With only one summand, IsExact.weights, lines 19510–19512, identifies the individual parameters of $\sigma$ restricted to $\mathbb C^\times$ as
$$
(1,-1/2),\quad(-1,-1/2),\qquad
(m,u)\longmapsto(z/|z|)^m|z|^{2u}.
\tag{1}
$$
At a real place these must come from a single dimension-two block since every real one-dimensional character has angular exponent zero on restriction. See lines 825–829 and 1768–1771.

At a finite place take $\ell$ distinct from the residue characteristic. Then IsGaloisSide.away gives the equality
$$
 \operatorname{rec}'(\sigma_v)=\operatorname{par}(V_v)
 \tag{2}
$$
where $\sigma_v$ denotes the source local component and $V_v$ is the complex Frobenius-semisimplified Weil–Deligne representation of $H$. Indeed finiteParameter at line 9917 and Cusp.par at line 1603 give the left side. In IsWeilDeligne at lines 9545–9547 only the away clause is possible. Its IsAttachedWeilDeligne at lines 1257–1260 is the decomposition $H(F^a i)=r(F^a i)\exp(t(i)N)$ with $F$ geometric Frobenius and $i$ in inertia. The usual tame parameter satisfies the indicated nonzero continuous homomorphism condition, and the assertion holds for every such attached representation. Frobenius semisimplification preserves par by ParFacts.fss, and the nilpotent operator is retained. We may use two different auxiliary primes to cover every $v$ with the very same $\sigma$.

## 2. Completion and the archimedean comparison

Write $G^1=\ker|\det|_{\mathbb A}$, $\Gamma=\mathrm{GL}_2(K)$. The source's adelic norm uses the squared complex absolute values. The definitions at lines 138–155 and 638–692 realize the twisted space on $G^1$ as a nonzero space $S$ of continuous square-integrable cusp functions on $\Gamma\backslash G^1$. The upper triangular unipotent is the rank-two radical in the definition. Its rational quotient is compact and has a relatively compact fundamental domain, so the vanishing integral is exactly the usual constant-term condition. Restriction is faithful since positive common scalars complement $G^1$ and have a prescribed character. The space $S$ is closed among continuous cusp functions in the $L^2$ metric and has no proper nonzero relatively closed invariant subspace of this kind.

Let $\mathcal H$ be the Hilbert closure. To check irreducibility, take a nonzero closed invariant Hilbert subspace $W\subset\mathcal H$. For a compactly supported smooth convolution kernel $k$ on $G^1$, right convolution takes convergence in $L^2$ to uniform convergence on each compact set. In fact the periodized kernels have uniformly bounded $L^2$ norms there. On a compact set of lifts the supports before periodizing lie in a common compact set, and only finitely many rational translates of that compact set meet it. Cauchy–Schwarz gives the assertion. Thus such convolutions of elements of $\mathcal H$ have continuous representatives with vanishing constant term, by approximating with elements of $S$ and using compactness of the unipotent quotient. Right convolution of $W$ remains in $W$. A smooth approximate identity shows that $W$ meets the continuous cusp space densely. This intersection lies in $S$ by relative closedness and is a nonzero relatively closed invariant subspace of $S$. It is all of $S$, so $W=\mathcal H$.

Consequently $\mathcal H$, extended by its unitary positive-scalar character, is an irreducible classical cuspidal representation $\Pi$. Use the usual factorization of cuspidal representations into local components, as in Flath, *Decomposition of representations into tensor products*, Proc. Sympos. Pure Math. 33, part 1. Here is why the actual source component maps identify those factors.

* The Components statement of Words at lines 22764–22773 supplies LocalComponentsAdmissible and LocInf, lines 2465–2489. In particular $\sigma_v$ is irreducible smooth and admits a nonzero local intertwiner into $\sigma$, and the archimedean standard modules for the specified parameters have nonzero maps into $\sigma$. Multiplying by $|\det|^{1/2}$ twists each of these intertwiners by the corresponding local character.
* At finite $v$, in the Hilbert tensor product $\mathcal H_v\widehat\otimes\mathcal H^v$ evaluate against a vector of $\mathcal H^v$ chosen so that the intertwiner remains nonzero. This gives a map from $\sigma_v|\det|_v^{1/2}$ into the smooth part of $\mathcal H_v$, since each input has an open stabilizer. Irreducibility on both sides makes it an isomorphism.
* At infinity the maps of lines 772–778 initially specify pointwise derivatives. To obtain a Lie algebra map in the Hilbert representation let $u$ be an image vector and $u_X$ the image of the derivative, including the local twist. The source identity at every group element implies pointwise
$$
 R(\exp(tX))u-u=\int_0^t R(\exp(sX))u_X\,ds.
$$
The functions are continuous and the same identity holds in $L^2$, for instance by testing against compactly supported continuous functions and using Fubini. The right side is a Hilbert integral of a continuous orbit map, giving the strong derivative. Iteration is valid because the standard modules are stable under the Lie algebra. The maps are compact-equivariant. Evaluating against the other tensor factor as above therefore gives nonzero maps into the local Harish-Chandra modules.

Over $\mathbb C$ the source at lines 784–797 and 821–823 gives the compact-finite vectors of normalized induction. After twisting, (1) gives the two unitary angular characters and this induction is irreducible. Over $\mathbb R$ the inducing pair of lines 803–814 after twisting is $|\cdot|^{1/2},|\cdot|^{-1/2}$ up to a common sign character. The condition on rotations in those lines excludes modes $0,\pm1$ at every right translate. Only even modes occur, so this is exactly the kernel of the quotient to the sign-of-determinant character or the trivial character. Indeed the rotation average at the identity is the functional for that quotient: the normalized induction with these exponents transforms on the left by the Borel modulus times the common determinant character. Integration over the compact model after removing this character is invariant by the quotient integration formula. The kernel is the weight-two discrete series for the full real group, irreducible with both signs of weight on restriction to the positive component. Twisting it by sign of determinant preserves its isomorphism class. Thus the nonzero local maps identify exactly the two archimedean representations claimed.

## 3. The Weil side of the character twists

Fix a finite place and write $F=K_v$, $q$ for the residue cardinality and $\psi$ for the standard nontrivial additive character in the source. We check the normalization before applying the rank-two converse argument.

The decomposition group at a chosen prolongation is the usual local absolute Galois group. The group generated by lifts of arithmetic Frobenius is the Weil group, since their quotients fill inertia. The degree function of lines 1123–1133 is $+1$ on arithmetic Frobenius. Thus the norm on a geometric lift $\Phi$ is $q^{-1}$. The local Artin map specified in IsPhiL, lines 1329–1332, has the arithmetic convention. The ordinary arithmetic reciprocity map satisfies its Frobenius, norm and surjectivity conditions by local class field theory, so LocRec identifies it by uniqueness. The inverse in the defining equality for weilReciprocityMap (lines 1335–1337 and 19589–19593) therefore sends geometric Frobenius to a uniformizer modulo units. This is the normalization for the character twists below.

Let $\chi$ be a smooth character of $F^\times$ and write $V=V_v$. On the Weil side interpret $\chi$ via this geometric reciprocity convention. The properties ParFacts, ParEps and ClebschGordanParameter in lines 2418–2435 and Words.Parameters at lines 22746–22763 identify the operations on parameters with the usual ones. In detail, the degree-one rule of IsRec gives the parameter of the character $\chi$ by its Weil character. Indeed IsRec.dim and ParFacts.surj realize that parameter by a one-dimensional Weil representation. ParFacts.chP and IsRec.cc identify its determinant with the pullback of the character by the stated reciprocity map. On a line the determinant is the representation itself and the nilpotent operator is zero. The tensor rule gives the parameter of $V\otimes\chi$, with nilpotent operator $N_v$ on its two-dimensional space. The dual rule gives its contragredient. ParFacts.L reads the inverse $L$-factor as
$$
 \det(1-q^{-s}\Phi\mid (\ker N_v)^{I_F})
$$
for this twist, where $I_F$ is inertia and $\Phi$ acts through the twisted representation.

For the epsilon factor, LocalConstantsAreDeligne and Words.LocalFields supply IsEps and its uniqueness clause Eps.uniq, lines 1359–1374 and 2411–2417. Classical Deligne constants satisfy exactly these conditions. They are multiplicative on sums, scale by the measure factor to the dimension, are inductive in degree zero and use Tate's local constants on characters. The induction in the statement compares two equal-dimensional representations, so the induction constants cancel. The formula tate of lines 1349–1353 uses the shell of valuation $-a(\chi)-n(\psi)$ and $\chi^{-1}(y)\psi(y)$ for a ramified character. For an unramified character it gives $(\chi(\varpi)q)^{n(\psi)}\operatorname{vol}(\mathcal O_F)$ before the $s$-twist. Here $n(\psi)$ is the largest integer $n$ such that $\psi$ is trivial on $\varpi^{-n}\mathcal O_F$. These are Tate's conventions at zero. The self-dual volume is $q^{-n(\psi)/2}$. One may view the classical constants as functions on the indicated characters since they depend only on semisimplification. The conditions do not constrain values outside the Weil characters used there.

Thus uniqueness identifies the chosen constants with the classical ones. In WeilDeligneRep₂.eps, lines 1387–1389, the character is multiplied by $|\cdot|^s$ and the remaining determinant ratio is
$$
 \det(-q^{-s}\Phi\mid (V\otimes\chi)^{I_F}/(\ker N_v)^{I_F}),
$$
again using the twisted action on the kernel. This is precisely the monodromy factor of the Weil–Deligne epsilon constant. We have matched both local factors, including their full dependence on $s$.

## 4. Recovering the finite representation

Let $\pi=\sigma_v$ in the untwisted normalization, and let $\pi^\natural$ be the classical local Langlands inverse of $V$. Both representations are generic. For $\pi$ this follows from genericity of the cuspidal representation of Section 2. For $\pi^\natural$ one can also see this directly. In potentially good reduction the Frobenius eigenvalues have equal absolute value by passing to good reduction and taking powers. In potentially multiplicative reduction monodromy is nonzero. Neither case permits the parameter of a one-dimensional representation of $\mathrm{GL}_2(F)$, which would have zero monodromy and exponents differing by one. The central characters agree by IsRec.cc, lines 1574–1575, applied to the Weil representation of $V$ using (2) and ParFacts.chP, and by determinant compatibility of classical local Langlands.

Write $a(y)=\operatorname{diag}(y,1)$ and let $w$ be the anti-diagonal matrix with both nonzero entries one. For a Whittaker function $W$ put $\widetilde W(g)=W(w\,{}^tg^{-1})$. The integral of lines 927–949 for $(n,m,j)=(2,1,0)$ and the one-dimensional Whittaker function $\chi$ is
$$
 Z(W,\chi,s)=\int_{F^\times}W(a(y))\chi(y)|y|^{s-1/2}\,d^\times y.
$$
Indeed the unipotent quotient for rank one is trivial, the shell sum has unit multiplicative volume on each shell, and the matrix integration in dimension zero has mass one. Likewise the dual integral uses $\widetilde W,\chi^{-1}$ and the partial Weyl element is the identity.

The classical Rankin–Selberg data for $\pi\times\chi$ satisfy HasPairLAndEpsilonFactors of lines 957–981. For the generating-ideal clause the usual Laurent polynomial combinations are already obtained by complex linear combinations of integrals. Translating by $a(\varpi^m)$ multiplies an integral by a nonzero constant times $q^{ms}$, so every Laurent multiple is available. The dual functions exhaust the dual Whittaker model. For the functional equation the sign is $\chi(-1)$ with this choice of $w$, as in [Jacquet and Liu, Theorem 2.3 and (2.2)](https://arxiv.org/abs/1601.03656). The Laurent expressions in Quot are unique by agreement on a right half-plane.

We can therefore insert these classical data into IsRec.pair, lines 1567–1571. By (2) and Section 3 they give exactly the $L$-factors of $V\otimes\chi$ and its dual and the epsilon factor of $V\otimes\chi$. Classical local Langlands preserves these factors of pairs, as recalled in [Cogdell, Shahidi and Tsai](https://arxiv.org/abs/1412.1448). Thus the two representations have identical functional equations for every $\chi$.

Here is the rank-two uniqueness argument. Use the Kirillov model of Jacquet and Langlands, *Automorphic Forms on GL(2)*, Chapter I, for both representations with the same $\psi$. The two spaces of functions $y\mapsto W(a(y))$ contain $C_c^\infty(F^\times)$ and have the same Borel action on their intersection, by equality of central characters. For a common function the original integrals coincide. By the common functional equation the dual integrals then coincide by meromorphic continuation. Hence the functions $y\mapsto\widetilde W(a(y))$ agree. Indeed for each character of $\mathcal O_F^\times$ extend it trivially on a uniformizer and use uniqueness of the absolutely convergent Laurent series on a right half-plane for the dual integral. This gives equality of every character integral on each valuation shell. Fourier uniqueness and local constancy give pointwise equality.

With common central character $\omega$,
$$
 \widetilde W(a(y))=\omega(y^{-1})W(a(y)w).
$$
Thus the intersection is preserved by $w$ with equal actions, and hence by the entire group. Irreducibility gives $\pi\simeq\pi^\natural$. Section 2 now gives the claimed parameter for $\Pi_v$ by twisting. This proof applies to ramified supercuspidal places as well as the principal and special cases.

## 5. Passage to the target

The archimedean components have nonzero relative Lie algebra cohomology with trivial coefficients. More explicitly, at a real place the two traceless tangent weights are $2,-2$ and each occurs in degree one. At a complex place the traceless tangent is the adjoint of $\mathrm{SU}(2)$, occurring once by compact Frobenius reciprocity from the inducing weight two. In each case the cochain Laplacian vanishes by the unitary Casimir formula since the infinitesimal character is the trivial coefficient character. The remaining split central directions allow degree zero. Thus there is nonzero cohomology in degree equal to the number of archimedean places for Thorne's subgroup with one common positive scalar.

Cuspidal cohomology injects into ordinary cohomology at neat finite levels, compatibly with pullback and translation, by the classical cuspidal cohomology theorem of Borel. Taking the direct limit and using the finite homotopy type at each level gives an injection of the smooth finite part of $\Pi$ into $\mathcal A\otimes_{\mathbb Q}\mathbb C$. By Section 4 that finite part is precisely $\pi(E)$ of Conjecture 2.6. This completes the conditional implication.

