# Transfer laws for the Diophantine lattice: how Hilbert's tenth problem moves between rings

**Status: informal, not independently audited.** Ring theory and model theory used here are
classical (Łoś-type preservation of positive-primitive sentences, Weil restriction, filtered
colimits of finitely presented algebras). As far as we could find, the classification theorem
(Law I), the exact tensor law (Law II), which corrects an earlier package, and the transfer table
are not stated in this form in the literature.

Conventions. *Ring* means commutative ring with `1`. `H10(R)` is Hilbert's tenth problem over
`R` with **integer coefficients**: the set of finite systems `f` over `ℤ` with a solution in `R`.
We use the language of `DiophantineLatticeOfFinitelyPresentedRings` (`a15279c`): `𝔇` is the
bounded distributive lattice of finitely presented `ℤ`-algebras up to hom-equivalence
(`A ≼ A′` iff `Hom(A, A′) ≠ ∅`; join `⊗`, meet `×`), and `I_R = {A : A ≼ R}` is the ideal of
`𝔇` that *is* `H10(R)` on presentations. For a family `(R_j)_{j∈J}` and `A ∈ 𝔇` put

`S_A = {j ∈ J : A ∈ I_{R_j}}` (the *support* of `A`).

## The laws in one table

| Construction | Rule on `H10`-ideals | Determined by input ideals? | Degree behaviour | Law |
|---|---|---|---|---|
| product `∏ R_j` | `⋂ I_{R_j}` | yes (filter `{J}`) | finite connected: join or smaller set; infinite: `Π⁰₂`, sharp | I, III |
| reduced product `∏ R_j / F` | `{A : S_A ∈ F}` | yes (filter `F`) | Fréchet: `Σ⁰₃`, sharp; ultra: arbitrary | I, III |
| directed colimit | `⋃ I_{R_j}` = reduced product by the tail filter | yes | `Σ⁰₁` in the family; can drop to decidable | I |
| Boolean product, Pierce sheaf | `⋂` over stalks | yes | finitely many stalk types: join of minimal | I |
| tensor `R ⊗ S` | **`I_R ∨ I_S` exactly** | yes (binary join) | `Σ⁰₁(I_R ⊕ I_S)`; with a finite free factor: `≤_m` | II |
| `R ⊗ P`, `P` finite free (e.g. `K[x]/(g)`, `g ∈ ℤ[x]` monic) | `I_R ∨ ↓P` | yes | `≤_m I_R` (Weil restriction) | II |
| pp-embedding `R → S` (retract, ultrapower, `k ⊆ k(t)`, `k ⊆ k((t))` for large `k`, trace law) | `I_S = I_R` | yes (identity) | preserved as a set | IV |
| fibre product `R ×_T S` | `⊆ I_R ∩ I_S` | **no** (depends on the maps) | — | V |
| fraction field, localisation, completion, finite extension by a non-integral polynomial | `⊇ I_R` | **no** | up, down or equal | V |
| Manin raw systems for fixed `B` | `I_R ∩ 𝔖_B` | yes | naturality fails for content `> 1` | VI |

The organising statement is Law I: **the constructions that move `H10` by a rule on ideals are
exactly the filter limits, and every filter limit is realised by a reduced product.** Tensor
products are the one binary exception, and they are exactly the lattice join (Law II). Every
other standard construction either preserves the set through a pp-embedding (Law IV) or is not a
function of the ideals at all (Law V).

## Law I. Filter limits

**Theorem I.1 (Łoś for positive-primitive sentences).** For every family `(R_j)` and filter `F`
on `J`, `I_{∏ R_j / F} = {A : S_A ∈ F}`.

*Proof.* `A = ℤ[x]/(f_1,…,f_s)`. If `S_A ∈ F`, choose a solution `x_j` in `R_j` for `j ∈ S_A`
and `x_j = 0` otherwise; `f(x) = 0` holds on `S_A ∈ F`, so in the reduced product. Conversely a
solution in `∏R_j/F` lifts to `∏ R_j` with each `f_i(x)_j = 0` on a set in `F`; the finite
intersection lies in `F` and inside `S_A`. ∎

This is the pp-case of the classical preservation of Horn sentences under reduced products
(Chang–Keisler, *Model Theory*, §6.2), together with the converse that holds for pp-sentences.

**Corollary I.2.** Each of the following is the filter limit for the stated filter:
1. products (`F = {J}`): `I_{∏R_j} = ⋂ I_{R_j}` (recovers `a15279c` Thm 1.2(1));
2. directed colimits over `(J, ≤)`: `S_A` is an up-set and `A ∈ ⋃ I_{R_j}` iff `S_A` contains
   a cone `↑j`, i.e. `S_A` lies in the tail filter. So **every directed colimit has the same `H10`
   as the reduced product of its stages by the tail filter** (recovers `a15279c` Thm 1.2(2));
3. Boolean products, in particular the Pierce representation: `I_R = ⋂_x I_{R_x}` (`a15279c`
   Thm 2.2; Burris–Werner, Trans. AMS 248, 1979);
4. Boolean powers `A[𝔅]` and ultrapowers `A^J/U`: `I = I_A` (constant family).

**Theorem I.3 (classification).** Call an operation `Ψ` from `J`-indexed families of ideals of
`𝔇` to ideals of `𝔇` *pointwise determined* if there is `π ⊆ 𝒫(J)` with
`A ∈ Ψ(I_•) ⟺ S_A(I_•) ∈ π` for every family `I_•` and every `A`. Then `Ψ` is pointwise
determined iff `π` is a filter on `J` (proper or not), and then `Ψ(I_{R_•}) = I_{∏R_j/π}` for
every family of rings realising the inputs.

*Proof.* "If" is Theorem I.1 (the improper filter gives the zero ring). For "only if" we use the
four rings `ℤ, ℤ[1/2], ℤ[1/3], ℤ[1/6]`, whose ideals are the principal ideals they generate;
`a = ℤ[1/2]` and `b = ℤ[1/3]` are incomparable, and `a ≼ c = ℤ[1/6]`, `c ⋠ a`.
- `J ∈ π`: `ℤ` lies in every ideal and in `Ψ(I_•)`, and `S_ℤ = J`.
- Upward closed: given `S ⊆ T`, take `I_j = ↓c` for `j ∈ S`, `↓a` for `j ∈ T∖S`, `↓ℤ`
  otherwise. Then `S_c = S` and `S_a = T`. If `S ∈ π` then `c ∈ Ψ`, hence `a ∈ Ψ` (ideal),
  hence `T ∈ π`.
- Closed under `∩`: given `S, T`, take `I_j = ↓c, ↓a, ↓b, ↓ℤ` according as `j ∈ S∩T, S∖T,
  T∖S`, neither. Then `S_a = S`, `S_b = T`, and `a ⊗ b ≡ c` has `S_c = S ∩ T`. If `S, T ∈ π`
  then `a, b ∈ Ψ`, so `a ∨ b = c ∈ Ψ`, so `S ∩ T ∈ π`.
Every ideal is realised by a ring (`a15279c` Thm 1.3), so the formula for rings follows from
Theorem I.1. ∎

So "how decidability moves through a limit construction" has exactly one shape: a filter
quantifier applied to the supports. Products are `∀`, directed colimits `∃`-eventually,
Fréchet reduced products `∃∀`, ultraproducts a choice of ultrafilter.

## Law II. Tensor products are exactly the join

**Theorem II.1.** For all rings `R, S`: `I_{R⊗S} = I_R ∨ I_S` (the ideal join in `𝔇`).

*Proof.* Write `R = colim P_i`, `S = colim Q_k` as filtered colimits of finitely presented
algebras (every ring is one). Then `I_R = ⋃ ↓P_i` (a map from a finitely presented `A` to a
filtered colimit factors through a stage), likewise for `S`, and `R ⊗ S = colim P_i ⊗ Q_k`
because `⊗` commutes with colimits in each variable. Hence
`I_{R⊗S} = ⋃ ↓(P_i ⊗ Q_k) = ⋃ ↓(P_i ∨ Q_k) = I_R ∨ I_S`. ∎

**Correction to `a15279c`.** Theorem 1.2(4) there states `I_{R⊗S} ⊇ I_R ∨ I_S` "strictly in
general: `ℚ ⊗ 𝔽_2 = 0`". The inclusion is an equality. In the example `ℤ[1/2] ∈ I_ℚ` and
`𝔽_2 ∈ I_{𝔽_2}` have `ℤ[1/2] ⊗ 𝔽_2 = 0`, so the ideal join is already the improper ideal. The
fibre-product strictness in Theorem 1.2(5) is correct.

**Corollary II.2 (Weil-restriction law).** Let `P` be a finitely presented `ℤ`-algebra that is
free of finite rank as a `ℤ`-module (e.g. `ℤ[x]/(g)`, `g` monic). There is a computable map
`A ↦ Res_P A` with `A ∈ I_{R⊗P} ⟺ Res_P A ∈ I_R` for every ring `R`. In particular, for a field
`K` and a monic `g ∈ ℤ[x]` irreducible over `K`, the field `L = K[x]/(g)` satisfies
`H10(L) = I_K ∨ ↓ℤ[x]/(g) ≤_m H10(K)`, uniformly in `K`. When `g` splits over `K` into
irreducible factors with fields `L_1, …, L_r`, `I_{K[x]/(g)} = ⋂ I_{L_i}`, which by the degree
formula of `a15279c` is the join of the minimal `I_{L_i}`.

*Proof.* Choose a `ℤ`-basis `e_1,…,e_d` of `P`; substitute `x_i = Σ_k y_{ik} e_k` into each
equation of `A` and expand in the basis using the integer structure constants. The coefficients
give a system `Res_P A` over `ℤ` in the `y_{ik}`, and its `R`-points are the `R ⊗ P`-points of
`A`, naturally in `R`. ∎

This recovers, in parameter-free form, the going-down direction of `HilbertTenthResidueCores`
(`6b99cfd`), and explains the failure of going up there: a join with a fixed element can be
undone only if that element is already in the ideal.

**Corollary II.3 (degree of a join).** `I_R ∨ I_S` is `Σ⁰₁` in `I_R ⊕ I_S`
(`A ∈ I_R ∨ I_S` iff some `P ∈ I_R`, `Q ∈ I_S` have `A ≼ P ⊗ Q`). It can be improper for two
proper inputs (`ℚ ⊗ 𝔽_p = 0`) and arbitrarily high (`ℤ ⊗ K_X = K_X`, `K_X = ℚ(√p : p ∈ X)`,
degree `≥ X`).

## Law III. Logical complexity of filter limits, with sharpness

For a uniformly computable family (uniform presentations, so the `I_{R_j}` are uniformly
`Σ⁰₁`), Theorem I.1 places `H10` of the limit at "filter quantifier ∘ `Σ⁰₁`".

**Theorem III.1.**
1. *Countable products* of uniformly computable rings have `Π⁰₂` `H10`, and this is sharp:
   there is a uniformly computable family of subrings of `ℚ` whose product has `Π⁰₂`-complete
   `H10`, already on the single equations `p_e x = 1`.
2. *Countable products of uniformly computable finite rings* have `Π⁰₁` `H10`, sharp:
   `Π⁰₁`-complete for a family of prime fields.
3. *Reduced products by the Fréchet filter* of uniformly computable rings have `Σ⁰₃` `H10`,
   sharp.
4. *Directed colimits* of uniformly computable rings have `Σ⁰₁` `H10`.
5. *Ultraproducts*: every set of the form `{A : S_A ∈ U}` occurs, so there is no bound.

*Proof.* Upper bounds: `∀j ∃x`; `∀j` over decidable finite checks; `∃n ∀j>n ∃x`; `∃j ∃x`.

(1) Let `p_e` be the `e`-th prime and `W_e` the `e`-th c.e. set. For `j = (e, n)` let
`R_j = ℤ[1/q : q prime, q ≠ p_e, or q = p_e and W_e has an element > n]`. Every subring of `ℚ`
obtained by inverting a c.e. set of primes has a computable copy (codes `(a, b, s)` with `b` a
product of primes enumerated by stage `s`; equality is equality in `ℚ`), uniformly. In the
product, `p_e x = 1` is solvable iff `p_e` is a unit in every `R_{(e,n)}` (the `R_{(e′,n)}` with
`e′ ≠ e` invert `p_e`), iff `W_e` is infinite. `INF` is `Π⁰₂`-complete.

(2) Let `p_e` be the `e`-th prime `≥ 5`. For `j = (e, s)` let `R_j = 𝔽_{p_e}` if `φ_e(e)` halts
at exactly stage `s`, and `𝔽_3` otherwise. `p_e x = 1` is solvable in the product iff `φ_e(e)`
never halts.

(3) For `j ∈ ℕ` let `R_j = ℤ[1/p_e : j ∈ W_e]` (computable copy as in (1)). Then
`S_{(p_e x = 1)} = W_e`, so the equation is solvable in `∏R_j/Fréchet` iff `W_e` is cofinite.
`COF` is `Σ⁰₃`-complete.

(5) By Theorem I.3 and realisation of ideals. ∎

Instances of the degree side, all previously separate:
- Finite products of connected rings: join if incomparable, smaller set if comparable
  (`a15279c` Thm 4.1); `ℤ × K_X` shows the profile is not a join map.
- Finitely many Pierce stalk types: join of the minimal ones; infinitely many: any degree from
  uniformly decidable stalks (`PierceStalkTransferForManinBilinearSystems`, `8d8ed83` (A)–(B)).
  In the present language (A) is a Boolean product whose support sets are coded by the stalk
  index, i.e. Theorem III.1 with the oracle placed in the index set.
- `ℤ̄ = ⋃ 𝒪_K`: a directed colimit of `0′`-complete ideals with decidable union (Rumely;
  `a15279c` Prop 6.1). `ℚ^{ab}`: the same shape, open.
- Ultraproducts of finite fields: `H10` of a pseudo-finite field is Turing equivalent to its
  algebraic part (`GaloisSourcesOfUndecidability`, `a996de0`); here this is the case
  `U ↦ {A : S_A ∈ U}` with `S_A` an Ax–Chebotarev set.
- Profinite completions: `ℤ̂ = ∏ ℤ_p` is the decidable case of (1) (Ax; `ManinThresholdCompanions`
  profinite problem), while (2) shows that "products of finite rings" alone gives only `Π⁰₁`,
  not decidability.

## Law IV. Positive-primitive embeddings preserve the set

Call `ι : R → S` a *pp-embedding* if every finitely presented `A` with an `S`-point has an
`R`-point. Then `I_R = I_S`. Every set-preserving transfer in the Manin and field-law runs is a
pp-embedding:

| Instance | Why pp | Source |
|---|---|---|
| `R → R[T]`, `R → R[[T]]`, `R → A[𝔅]` | retracts (`T ↦ 0`, evaluation at a point) | new remark |
| `R → R^J/U` | Theorem I.1 | — |
| `k ⊆ k(t)`, `k` infinite | specialise `t` outside the finitely many poles | elementary; used in the field-law packages (`62fe6c4`) |
| `k ⊆ K` with `k` large and existentially closed in `K` | definition | trace law, `HilbertTenthFieldInvariantsMap` (`b1ce8fd`) |
| `k ⊆ k((t))`, `k` large | Pop: large iff existentially closed in `k((t))` | `b1ce8fd`, `TameFieldsHilbertTenthTransfer` (`8391868`) |
| henselian towers / function fields over a large bottom | bottom existentially closed | `8391868` |

The boundary of Law IV is sharp in our own data: `ℚ ⊆ ℚ((t))` is not a pp-embedding
(`ℚ` is not large; a punctured curve of genus `≥ 2` with one rational point separates them), and
indeed `H10(ℚ((t))) ≠ H10(ℚ)` as sets while `≡_T` (`b1ce8fd` Prop G, `6b99cfd`). Note that
`ℚ[[t]]` retracts onto `ℚ`, so `I_{ℚ[[t]]} = I_ℚ`, while its fraction field `ℚ((t))` has a
different ideal: passing to the fraction field is a Law V construction.

The same law holds verbatim for other algebraic structures. The push-down lemma of
`CliffordSemilatticeBackEnds` (`654d426`) says that for a strong semilattice of groups `S` over
a finite semilattice `Y`, a system whose right-hand sides lie in the component `G_α` is solvable
in `S` iff it is solvable in `G_α`: the inclusion `G_α → S` is a pp-embedding for systems with
constants in `G_α`, and the structure maps provide the retraction. This is why the semilattice
is invisible in that package's finite-`Y` dichotomies.

## Law V. The constructions that are not functions of the ideals

**Proposition V.1.**
1. *Fibre products depend on the structure maps, not only on the rings.* Let
   `R = S = ℤ[∛2]`, `T = 𝔽_31`. In `𝔽_31`, `4³ = 64 = 2` and `5³ = 125 = 1`, so the cube roots
   of `2` are `4, 20, 7`. Let `φ(∛2) = 4` and `ψ_1(∛2) = 4`, `ψ_2(∛2) = 20`. The fibre product
   for `(φ, ψ_1)` contains the diagonal and solves `x³ = 2`. For `(φ, ψ_2)` a solution would be a
   pair `(x_1, x_2)` with `x_i³ = 2` in `ℤ[∛2] ⊂ ℝ`, forcing `x_1 = x_2 = ∛2`, mapped to `4 ≠ 20`.
2. *The fraction field is not a function of the ideal.* `𝔽_p[T]` and `𝔽_p` have the same ideal
   (retract), but `(x^p − x) y = 1` is solvable in `𝔽_p(T)` and not in `𝔽_p`.
3. *Completion and localisation* are not even defined on ideals; on degrees they move in every
   direction: `ℤ → ℤ_p` (undecidable → decidable), `ℤ → ℚ` (`0′` → `0′` under
   Bhargava–Burungale), `ℚ → ℚ̄` (down), `ℚ → K_X` (up to any degree above `X`),
   `ℚ[[t]] → ℚ((t))` (same set → different set, same degree).

So every degree change recorded in the runs (field laws, towers, `ℚ^{ab}`, `ℚ^{tr}`, `ℤ̄`)
comes from Law V constructions or from the filter in Law I; none comes from tensor products or
pp-embeddings.

## Law VI. Base change of the Manin compiler

For fixed integral `B`, `Raw_B(R) = I_R ∩ 𝔖_B` with `𝔖_B` a `⊗`-closed subset of `𝔇`
(`a15279c` §5). Laws I–II give at once:
`Raw_B(∏R_j/F) = {Σ ∈ 𝔖_B : S_Σ ∈ F}` and `Raw_B(R ⊗ S) = (I_R ∨ I_S) ∩ 𝔖_B`.

**Proposition VI.1 (naturality fails for non-primitive `B`).** Question 2 of `a15279c` asks
whether `𝔖_B` is coinitial in `𝔇` (every system hom-equivalent to a raw `B`-system) for every
nonzero integral `B`. It is not. Let `B = 2·(multiplication)`. Over every ring of
characteristic `2` all left sides of raw `B`-systems vanish, so a raw system is solvable there
iff all its integer targets are even, independently of the ring. The system `x² + x + 1 = 0` has
a point over `𝔽_4` and none over `𝔽_2`, so no raw `B`-system is hom-equivalent to it. The same
argument works for every `B = c·B′` with `|c| ≥ 2`, at any prime `p | c`. The question survives
for primitive `B` (some coordinate matrix with entry gcd `1`); by Smith normal form these are
exactly the `B` with integer vectors `a, b` and a coordinate `q` with `B_q(a, b) = 1`.

## New cases predicted

1. (Proved, Thm III.1) `Π⁰₂`-, `Π⁰₁`-, `Σ⁰₃`-complete `H10` for products, products of finite
   fields, and Fréchet reduced products of computable subrings of `ℚ`.
2. (Proved, Prop VI.1) negative answer to `a15279c` Question 2 for non-primitive `B`.
3. (Proved, Cor II.2) `H10(K(∛2)) ≤_m H10(K)` uniformly for every field `K` in which `x³ − 2`
   is irreducible; e.g. `H10(ℚ(√2, ∛2)) ≤_m H10(ℚ(√2))`.
4. (Conjecture) `H10(ℚ^{ab})` is decidable iff the support map `n ↦ I_{ℚ(ζ_n)}` has a
   co-c.e. union. This is a reformulation; the content is in Law V, since `ℚ^{ab}` is reached
   only by a directed colimit of number fields, each of which has undecidable `H10`
   under Koymans–Pagano.

## Open questions

1. Is `𝔖_B` coinitial in `𝔇` for every primitive nonzero integral `B`?
2. Characterise pp-embeddings among field extensions intrinsically (largeness of the bottom
   is sufficient by Pop; is it necessary for `k ⊆ k((t))` to preserve `H10` as a set? Our
   `ℚ` example says yes there.)
3. Is there an operation on *pairs* of ideals, other than `∨` and `∩`, realised by a ring
   construction? Theorem I.3 rules out pointwise-determined ones beyond filters.

## Credits

Łoś, Frayne–Morel–Scott and Chang–Keisler for reduced products; Pierce (Mem. AMS 70, 1967),
Comer (1975), Burris–Werner (1979) for Boolean products; Weil for restriction of scalars; Pop
(Ann. of Math. 144, 1996) for large fields; Rumely (1986) for `ℤ̄`; Koymans–Pagano
(arXiv:2412.01768); Bhargava–Burungale as used in the field-law packages; Manin
(arXiv:2007.10632, Conjecture 7.2). Prior packages: `DiophantineLatticeOfFinitelyPresentedRings`
(`a15279c`, corrected here), `PierceStalkTransferForManinBilinearSystems` (`8d8ed83`),
`CliffordSemilatticeBackEnds` (`654d426`), `HilbertTenthResidueCores` (`6b99cfd`),
`HilbertTenthFieldInvariantsMap` (`b1ce8fd`), `TameFieldsHilbertTenthTransfer` (`8391868`),
`HilbertTenthOverFieldsLaws` (`62fe6c4`), `GaloisSourcesOfUndecidability` (`a996de0`).
