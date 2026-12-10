# HodgeSandwichAndUniformWitnessReductions

**Summary.** This package proves the compactness half of a computability approach to the Hodge conjecture. In a smooth projective family over $\overline{\mathbb{Q}}$, take a flat section $w$ of $R^{2p}f_*\mathbb{Q}$. For each $B$, the set $S_B$ of fibres on which $w$ has a witness $m w = [Z^+]-[Z^-]$ with $m, \deg Z^\pm \le B$ is Zariski closed and defined over $\overline{\mathbb{Q}}$. Four consequences follow:
- Algebraicity at a single $\overline{\mathbb{Q}}$-generic fibre gives one uniform degree bound on every fibre.
- A uniform bound on any Zariski-dense set of fibres gives algebraicity everywhere.
- Generic HC in such a family is a $\Sigma^0_1$ sentence: if true, it is provable in PA.
- For abelian varieties of Weil type $(n,K,\delta)$, generic HC is equivalent to a uniform bound on witness complexity over the analytically dense isogeny class of $E^{2n}$ ($E$ with CM by $O_K$), where HC is already known.

With Markman's theorems this gives non-effective uniform witness bounds over every Weil fourfold family and every discriminant $-1$ sixfold family. The package also proves the exact ladder "witness degree computably bounded on a class $\iff$ HC on the class plus an upper semicomputation of the Hodge rank". It corrects two earlier reports in the repository's hodge/ programme: a claimed algorithm for Hodge ranks does not terminate, and the "uncomputable witness degrees on constant-rank families" example is a presentation artefact.

Status: written proof, not independently audited; the Hodge conjecture remains open.

## Results

| Statement | Status |
|---|---|
| A1. Sandwich: HC(X,p) ⟺ dim Alg = dim Hdg; Σ⁰₁ relative to dim Hdg | PROVED |
| A2. Decidable membership in a subspace does not give its dimension (explicit example) | PROVED |
| A3. The census algorithm in `hodge-literature-crossover__w_l1_motivated_cycles_delta01_census_zywina.md` §2.2(2) terminates only if dim Hdg ≥ dim F^p (never for abelian surfaces); its "dim Hdg computable for all abelian varieties" is unproved | PROVED (correction) |
| A4. dim Hdg computable: divisors on abelian varieties and K3s; any p on abelian varieties under degree-p Mumford–Tate equality (then HC(A,p) is Σ⁰₁); divisor-generated cases | PROVED / CONDITIONAL on MT equality |
| A4.5. ρ computable on general X over Q̄ | OPEN (equivalent to computable divisor-witness bounds, D3) |
| B. Bounded-witness loci S_B are Zariski closed and defined over Q̄ (Hilbert-scheme proof) | PROVED |
| B1/B2. One Q̄-generic algebraic fibre ⇒ uniform bound on all fibres; bounded on a Zariski-dense, analytically dense, positive-measure or non-meagre set ⇒ everywhere | PROVED |
| B4/B5. Hodge-locus escape; pointwise algebraicity on a countable set gives nothing without degree control | PROVED |
| B7. Generic HC in a Q̄-family with flat Hodge sections is Σ⁰₁; true ⇒ provable in PA | PROVED |
| C. Weil (n,K,δ): generic HC ⟺ uniform bound on all fibres ⟺ bound on a Zariski-dense set ⟺ bound on the E^{2n}-isogeny class ⟺ bound on CM points not in finitely many proper special subvarieties (André–Oort) ⟺ a Σ⁰₁ sentence | PROVED |
| C2. Uniform (non-effective) witness bounds for all Weil fourfolds and all disc −1 Weil sixfolds | PROVED given Markman 2502.03415 |
| D3. β computable ⟺ β computably bounded ⟺ HC ∧ dim Hdg computable ⟺ HC ∧ dim Hdg upper semicomputable | PROVED |
| D6. `agent4_logic_obstructions.md` Thm 3.1 is a Noether–Lefschetz sequence, not a family; uncomputability comes from period codes; j(E'_e) is not computable | PROVED |
| Generic HC for non-split Weil sixfolds / Weil eightfolds | OPEN (reduced to a uniform bound on the E^{2n}-isogeny class) |

## Obstacles

- CM-point gap: REDUCED to pure uniformity (Thm C), with no CM-point HC input needed. GENUINE only for methods that use pointwise special-point algebraicity alone (B5).
- CM witness escape: RELATIVIZED to endomorphism-built witnesses; minimal witnesses are uniformly bounded in the fourfold case (C2).
- "Need the Hodge rank for Σ⁰₁": removed for families (B7).
- Uncomputable witness degrees: ARTEFACT of period-coded input (D6).
- ZFC-independence of frontier cases: KILLED unless the case is false (B7).

## Open questions

1. An effective value of $B_{2,K,\delta}$ (fourfolds), even a primitive-recursive bound.
2. A uniform-in-$g$ witness for Weil classes on $A_{g x_0}$, $g\in U(n,n)(\mathbb{Q})$, for $n=4$. By Thm C this is equivalent to generic HC for Weil eightfolds.
3. An unconditional $\Sigma^0_1$ certificate for $\dim\mathrm{Hdg}^p(A) \le k$ ($p\ge2$) that does not use Mumford–Tate equality.
4. Is $\rho$ computable for all smooth projective varieties over $\overline{\mathbb{Q}}$? Equivalently, are divisor witnesses computably bounded?

## Credits

Markman (arXiv 2502.03415, 2509.23403); Schoen (Compositio 114, 1998); van Geemen; Weil (1977); Deligne (absolute Hodge, 1982); André (motivated cycles, 1996; hyperkähler Tate); Faltings; Masser–Wüstholz; Gaudron–Rémond (1105.1230); Poonen–Testa–van Luijk (1210.3720); Charles (1111.4117); Nygaard–Ogus, Maulik, Madapusi Pera; Yoshinaga (0805.0349); Basu–Pollack–Roy; Grothendieck (Hilbert schemes); Kleiman (SGA 6); Kollár; Fulton; Voisin; Cattani–Deligne–Kaplan; Tsimerman, Pila–Shankar–Tsimerman (André–Oort); Murasaki, Imai, Shioda, Aoki; Tankeev, Moonen–Zarhin; Larsen–Pink, Serre; Landherr; Platonov–Rapinchuk. Earlier results: the repository's hodge/ programme, reports `agent4_logic_obstructions.md`, `hodge_reports__r11_a4_ordinary_cm_lift_escape.md`, `hodge-literature-crossover__w_l1_motivated_cycles_delta01_census_zywina.md`.
