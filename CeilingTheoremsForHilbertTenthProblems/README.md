# Ceiling theorems for Hilbert's tenth problem over arbitrary rings

**Status: written proof, not independently audited.**

How complex can the set of solvable polynomial systems over a ring be? This package gives a ceiling governed by how the ring is presented. It shows the ceiling is attained at each level we could reach, and that it breaks exactly where the presentation stops being by reals.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Positivity ceiling: a $\Sigma^1_n$-presented ring has $\Sigma^1_n$ H10; $\Sigma^1_2$-presented ⇒ absolute (Shoenfield); c.e. ⇒ $\Sigma^0_1$; effectively $\sigma$-compact ⇒ $\Sigma^0_2$; effectively compact ⇒ $\Pi^0_1$ | PROVED |
| Cor 2 | $\Sigma^1_1$ for all Polish rings, $\ell^\infty$, $\ell^\infty/c_0=C(\beta\mathbb N\setminus\mathbb N)$, reduced powers by analytic filters, germ rings: non-separability alone does not raise the level | PROVED |
| Prop 4 | Sierpiński ring $\mathbb F_2^{\mathbb R^2}/(V+H)$ (parameter-free definable): the equation $1=0$ is solvable iff CH, so its H10 is ZFC-independent | PROVED (from Sierpiński 1919) |
| Prop 5 | Ultrapower $\mathbb Z^{\mathbb N}/U$ with $\omega=[\mathrm{id}]$: H10 $\equiv_1\{e:W_e\in U\}$; $2^{\aleph_0}$ distinct values as $U$ varies; always $\Pi^0_2$-hard; some $U$ gives $\le_T\emptyset''$ | PROVED |
| §2.3 | Borel families of entire functions: H10 in $\Sigma^1_2$; a natural $\Sigma^1_2$-complete ring | OPEN |
| Prop 6, Cor 7 | H10 is always closed under conjunction, over domains also under disjunction; hence no domain has d.c.e.-complete H10 and no ring has co-d.c.e.-complete H10. Not every $\Sigma^1_1$ (or arithmetical) $m$-degree is an H10 degree | PROVED |

## Known versus new

* KNOWN: Shoenfield absoluteness; Sierpiński's equivalent of CH; Łoś's theorem; DPRM; properness of the Ershov difference hierarchy.
* NOT FOUND IN THE LITERATURE (search December 2026): the presentation ladder stated for Hilbert's tenth problem, the identification of ultrapower H10 with ultrafilter traces, the Sierpiński ring as an independent H10 instance, and the closure obstruction for H10 degrees. These are short consequences of classical facts and may be folklore.

## Weakest step

Reliance on Sierpiński's theorem as cited; the ultrafilter count via the countable atomless Boolean algebra.

## Open questions

1. A natural (real-presented, definable) ring whose H10 is $\Sigma^1_2$-complete, or Borel-family rings as candidates.
2. A natural ring with $\Pi^0_1$-complete H10 (compact rings such as $\mathbb F_p[[t]]$ are $\Pi^0_1$; decidability unknown).
3. Exact characterization of the $m$-degrees of H10 sets (beyond closure under $\wedge$, and $\vee$ for domains).

## Credits

W. Sierpiński; J. Shoenfield; J. Łoś; Yu. Ershov; Davis, Putnam, Robinson, Matiyasevich; S. C. Kleene.

Files: [Proof.md](Proof.md).
