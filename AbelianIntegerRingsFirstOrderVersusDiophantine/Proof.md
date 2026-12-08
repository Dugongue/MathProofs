# First-order vs. Diophantine undecidability over abelian integer rings, and the scope of the bilinear master theorem: proofs

**Status: written proof, not independently audited.**

## Conventions

For a field $K$, $O_K$ denotes its ring of integers (integral closure of $\mathbb Z$ in $K$).
$\mathbb Q^{\mathrm{ab}}$ is the maximal abelian extension of $\mathbb Q$ (the compositum of all cyclotomic fields, by Kronecker–Weber), and $\mathbb Z^{\mathrm{ab}} := O_{\mathbb Q^{\mathrm{ab}}}$ is its ring of integers. $\mathbb Q^{\mathrm{tr}}$ is the field of all totally real algebraic numbers; a *totally real abelian field* is a subfield of $\mathbb Q^{\mathrm{tr}}$ that is abelian over $\mathbb Q$ (equivalently, a subfield of the maximal real cyclotomic field $\bigcup_n \mathbb Q(\zeta_n)^+$); a *totally real abelian integer ring* is its ring of integers.

For a commutative ring $R$:
* The **existential** (Diophantine) theory of $R$ is the set of quantifier-free-matrix $\exists$-sentences with parameters in a fixed presentation that hold in $R$; **H10$(R)$** denotes the associated decision problem (solvability in $R$ of polynomial systems with coefficients in the prime ring). "$\mathbb Z$ is Diophantine in $R$" means $\mathbb Z$ is the first coordinate projection of the $R$-points of an integer-coefficient system, i.e. existentially definable without parameters.
* The **first-order** theory $\mathrm{Th}(R)$ is the full elementary theory in the language of rings. "$\mathbb Z$ is first-order definable in $R$" means defined by some (arbitrary-quantifier) formula.

Existential definability $\Rightarrow$ first-order definability, never conversely in general. A ring in which $\mathbb Z$ is first-order definable has undecidable $\mathrm{Th}(R)$ (interpret $\mathrm{Th}(\mathbb Z)$, undecidable by Gödel/Church), but this says **nothing** about H10$(R)$.

## Cited inputs

We use the following as cited theorems; the crossover statements (Theorems A, B and Proposition C) are proved here.

* **[MRS]** B. Mazur, K. Rubin, A. Shlapentokh, *The first-order theory of the ring of integers of any abelian extension of $\mathbb Q$ is undecidable*, arXiv:2611.19103v1. Main results, read at source: every totally real abelian integer ring has a Julia–Robinson number (a JR-number), hence an undecidable first-order theory; consequently $\mathrm{Th}(O_K)$ is undecidable for every abelian extension $K/\mathbb Q$ (finite or infinite), and a **single parameter-free first-order formula defines $\mathbb Z$ in every such ring**. The arithmetic input is Bajpai–Das–Kedlaya–Mello on the houses of cyclotomic integers.
* **[Sp]** C. Springer, *Definability and undecidability via the torsion subgroup of units*, arXiv:2609.27210v1. $\mathbb Z$ is first-order definable in $\mathbb Z^{\mathrm{ab}}$ (via the torsion subgroup of the unit group), so $\mathrm{Th}(\mathbb Z^{\mathrm{ab}})$ is undecidable; further first-order definability/undecidability results for rings of integers of subfields of $\mathbb Q^{\mathrm{tr}}$.
* **[Ru]** R. Rumely, *Arithmetic over the ring of all algebraic integers*, J. Reine Angew. Math. **368** (1986), 127–133. The existential theory of the ring $\widetilde{\mathbb Z} = O_{\overline{\mathbb Q}}$ of all algebraic integers is **decidable** (H10 has an affirmative answer there), via a local–global principle.
* **[KP]** P. Koymans, C. Pagano (and independently Alpöge–Bhargava–Ho–Shnidman): for every number field $K$, $\mathbb Z$ is Diophantine in $O_K$. Hence H10$(O_K)$ is undecidable for every number field $K$. Used as cited.
* **[M]** The companion **bilinear master theorem**, arXiv:2612.00484, Theorem C. For a number field $K$ let $B_K$ be the multiplication tensor of $O_K$ on a $\mathbb Z$-basis and let $\mathrm{QBLIN}(B_K)$ be the solvability problem for finite bilinear systems $\sum_k a_k\,B_K(x_{\alpha(k)},y_{\beta(k)})=c$. Then $\mathcal Z(B_K)=O_K$ and $\mathrm{QBLIN}(B_K)$ is many-one **equivalent** to H10$_{\mathbb Z}(O_K)$. In particular the geometric (Manin-type) decision problem is equivalent, by reductions avoiding [KP], to the undecidability of H10$(O_K)$ for every number field $K$. This correspondence is an **existential** one and is stated for **finite-degree** $K$.

## 0. The point of this note

Our internal field-laws survey flagged $\mathbb Q^{\mathrm{ab}}$ as **OPEN** for Hilbert's tenth problem. [MRS] and [Sp] appeared to close "$\mathbb Q^{\mathrm{ab}}$". We show precisely what they close and what they do not:

> [MRS]+[Sp] settle the **first-order** theory of $\mathbb Z^{\mathrm{ab}}$ and of every abelian integer ring (undecidable, uniformly). They leave the **existential** problem H10$(\mathbb Z^{\mathrm{ab}})$ — the one our survey flagged — **open**, and we exhibit a hard lower bracket for why it is genuinely open.

Both the companion master theorem [M] and our H10 survey concern the existential problem. So the flag survives, now sharpened.

## 1. The first-order picture across the abelian tower

**Fact 1.1 (from [MRS], [Sp]).** For every abelian extension $K/\mathbb Q$ — including the infinite ones $\mathbb Q^{\mathrm{ab}}$ and all totally real abelian fields — $\mathrm{Th}(O_K)$ is undecidable, and there is a single parameter-free first-order formula $\varphi(x)$ in the language of rings such that for every totally real abelian integer ring $R$,
$$ R \models \varphi(a) \iff a \in \mathbb Z. $$

This is the ambient data we cross with [M].

## 2. Theorem A: the master correspondence is existential and degree-finite; the abelian results do not extend it

**Theorem A.** The bilinear master correspondence [M], $\mathrm{QBLIN}(B_K)\equiv_m \mathrm{H10}_{\mathbb Z}(O_K)$, is an equivalence of **existential** decision problems and its proof uses that $K$ is a **finite** extension of $\mathbb Q$ in two essential places. Consequently:

1. The results [MRS], [Sp] do **not** extend the master correspondence to $\mathbb Z^{\mathrm{ab}}$ or to any infinite abelian $K$, because they produce no Diophantine ($\exists$-definable) copy of $\mathbb Z$.
2. The statement of [M] ("for every number field $K$") is untouched by [MRS], [Sp]: it quantifies over finite-degree $K$ only, and those results neither strengthen nor contradict it.

*Proof.* (Existential character.) $\mathrm{QBLIN}(B_K)$ is a solvability (feasibility) problem: membership asks for the **existence** of a tuple $(x,y)$ satisfying a finite bilinear system. The reduction of [M, Thm C] to H10$_{\mathbb Z}(O_K)$ matches solvable bilinear systems with solvable polynomial systems; both sides are $\Sigma_1$ predicates. No universal quantifier occurs on either side. Hence the correspondence lives entirely inside the existential fragment.

(Finiteness is used twice.)
* *Finite integral basis.* $B_K$ is the structure constant tensor of $O_K$ in a chosen $\mathbb Z$-basis $\omega_1,\dots,\omega_d$. For $K/\mathbb Q$ infinite, $O_K$ is not a finitely generated $\mathbb Z$-module (e.g. $\mathbb Z^{\mathrm{ab}}\supseteq\mathbb Z[\zeta_n]$ for all $n$), so there is no finite basis and $B_K$ is not a finite tensor; $\mathrm{QBLIN}(B_K)$ is not even defined as a finitary problem in the sense of [M]. The compilation of a polynomial into a bilinear system (producing $O(\deg)$ auxiliary multiplications) is finitary only because each product $\omega_i\omega_j$ re-expands in the finite basis.
* *Diophantine model of $\mathbb Z$.* The reduction $\mathrm{H10}_{\mathbb Z}(O_K)\le_m\mathrm{QBLIN}(B_K)$ marks the subring $\mathbb Z\subseteq O_K$ as a *Diophantine* set (via [KP]); [KP] is a theorem about **number fields** and provides an existential definition of $\mathbb Z$ in $O_K$ only for finite $K$. There is no known existential definition of $\mathbb Z$ in $O_K$ for infinite abelian $K$.

(Non-extension.) An extension of the correspondence to $\mathbb Z^{\mathrm{ab}}$ along the lines of [M] would require, at the least, a Diophantine copy of $\mathbb Z$ in $\mathbb Z^{\mathrm{ab}}$. [MRS], [Sp] produce only **first-order** definitions: [MRS]'s definition runs through a JR-number, a $\forall\exists$ object, and [Sp]'s runs through the torsion subgroup of units with its group law used globally. Neither is an $\exists$-formula, and neither paper claims Diophantineness. $\square$

## 3. Theorem B: a uniform first-order master correspondence across the abelian tower

The master picture does transfer at the **first-order** level, and uniformly.

**Theorem B.** Let $\mathcal L_B$ be the language $\{+,-,0,1,B,(\,c\,)\}$ where $B$ is interpreted as the multiplication of $O_K$ (so $(O_K;+,B)$ is just the ring $O_K$). Then:

1. For every abelian extension $K/\mathbb Q$, finite or infinite, the first-order $\mathcal L_B$-theory of $(O_K;+,B)$ is undecidable.
2. The reduction $\mathrm{Th}(\mathbb Z)\le_m\mathrm{Th}(O_K;+,B)$ is given, **uniformly over all totally real abelian integer rings $R$**, by the single interpretation $x\mapsto$ "$\varphi(x)$" of Fact 1.1: $(\mathbb Z;+,\times)$ is interpreted in $(R;+,B)$ by one formula, simultaneously for the whole family.

*Proof.* (1) The $\mathcal L_B$-reduct $(O_K;+,B)$ is literally the ring $O_K$: $B$ is its multiplication. So $\mathrm{Th}(O_K;+,B)=\mathrm{Th}(O_K)$, undecidable for every abelian $K$ by Fact 1.1. (2) By Fact 1.1 the formula $\varphi$ defines the subset $\mathbb Z\subseteq R$ and, since addition and $B$ restrict to the usual $+,\times$ on $\mathbb Z$, the structure $(\{a:\varphi(a)\};+,B)\cong(\mathbb Z;+,\times)$. This is one $\mathcal L_B$-interpretation valid for every $R$ in the family; it transports $\mathrm{Th}(\mathbb Z)$ into $\mathrm{Th}(R)$ many-one, uniformly. $\square$

**Remark 3.1 (the contrast that matters).** Theorem B gives a *uniform* hardness reduction across the whole (infinite) totally real abelian tower from **one** formula. This is exactly the uniformity that is **missing** on the existential side even for finite-degree totally real fields: the companion note *TotallyRealUniformDiophantineAndTheMasterTheorem* shows that the degree-$\le4$ Diophantine model of $\mathbb Z$ of Bhargava–Burungale (arXiv:2612.08971) is uniform only across the subring lattice of a *fixed* totally real $K$, the defining polynomial depending on $K$. First-order: one formula for the whole tower. Existential: one polynomial per field, no cross-field uniformity known. The master theorem's geometric content is therefore uniform across the abelian tower precisely at the level ([MRS],[Sp]) can reach, and no further.

## 4. Proposition C: the existential problem is genuinely open — a lower bracket and the obstructions

**Proposition C.** For infinite abelian $K/\mathbb Q$ (in particular $K=\mathbb Q^{\mathrm{ab}}$) the problem H10$(O_K)$ is neither known decidable nor known undecidable, and the first-order results above cannot decide it, for the following reasons.

**(C1) Hard lower bracket (Rumely).** The ring $\widetilde{\mathbb Z}=O_{\overline{\mathbb Q}}$ of *all* algebraic integers — an infinite integral extension of $\mathbb Z$ containing $\mathbb Z^{\mathrm{ab}}$ — has **decidable** existential theory [Ru]. Hence "$O_K$ for $K/\mathbb Q$ infinite $\Rightarrow$ H10$(O_K)$ undecidable" is false in general, and no soft/general principle can upgrade first-order undecidability of $\mathbb Z^{\mathrm{ab}}$ to existential undecidability. The ring $\mathbb Z^{\mathrm{ab}}$ lies strictly between the undecidable number rings $O_K$ ([KP]) and the existentially decidable $\widetilde{\mathbb Z}$ ([Ru]); its existential status is exactly the quantity in dispute.

*Proof of (C1).* $\mathbb Z\subset\mathbb Z^{\mathrm{ab}}\subset\widetilde{\mathbb Z}$ with the inclusions proper. [Ru] gives decidability of H10$(\widetilde{\mathbb Z})$; [KP]+Davis–Putnam–Robinson–Matiyasevich gives undecidability (indeed $\Sigma_1$-completeness) of H10$(O_K)$ for finite $K$. The two facts are compatible because Diophantineness of $\mathbb Z$ is *not* inherited by integral extensions: a solution over a larger ring need not come from the subring. So possession of the chain gives no implication about the middle term. $\square$

**(C2) Why the number-field models do not transfer.** Every known Diophantine definition of $\mathbb Z$ in a number ring $O_K$ uses a *fixed finite* $K$ in an essential, non-uniform way:
* the elliptic-curve / quadratic-twist models [KP] require a (twist of an) elliptic curve over $K$ of controlled Mordell–Weil rank; over $\mathbb Q^{\mathrm{ab}}$ ranks are typically infinite and uncontrolled (points acquire $\mathbb Q^{\mathrm{ab}}$-rational torsion and the rank can grow without bound along the cyclotomic tower), so there is no analogue of a positive-rank, rank-non-increasing curve;
* the classical Pell/unit models (Denef's for totally real $O_K$) cut out $\mathbb Z$ using a fundamental unit generating a rank-$1$ piece of $O_K^\times$ detected by $x^2-dy^2=1$; but $O_{\mathbb Q^{\mathrm{ab}}}^\times$ contains **all** roots of unity and has infinitely generated torsion-free part, so "bounded by a single Pell equation" fails and the discrete image of $\mathbb Z$ is not pinned down.

**(C3) The first-order definitions are not existential.** [MRS]'s definition of $\mathbb Z$ runs through a JR-number: a definable discrete subset of the totally positive elements realised by a $\forall\exists$ archimedean-house condition. [Sp]'s runs through the torsion subgroup $\mu\subset O_{\mathbb Q^{\mathrm{ab}}}^\times$ and its group structure. Neither is of the form $\exists\,\bar y\,(P=0)$; there is no mechanical way to lower a JR-number definition or a torsion-subgroup definition to the existential fragment.

**Conclusion.** H10$(\mathbb Z^{\mathrm{ab}})$ and H10$(O_K)$ for infinite abelian $K$ remain open; the master correspondence [M] applies to none of them; our field-laws "$\mathbb Q^{\mathrm{ab}}$ OPEN" flag refers to exactly this existential problem and is **not** resolved by [MRS], [Sp]. What *is* now resolved is the full first-order theory (Theorem B). $\square$

## 5. Summary of the dividing line

| ring | first-order theory | existential (H10) |
|---|---|---|
| $O_K$, $K$ finite abelian | undecidable [MRS] | undecidable [KP] |
| $\mathbb Z^{\mathrm{ab}}=O_{\mathbb Q^{\mathrm{ab}}}$ | undecidable [MRS],[Sp] | **OPEN** |
| totally real abelian integer ring | undecidable, one uniform formula [MRS] | **OPEN** (finite degree: known [KP]/Denef) |
| $\widetilde{\mathbb Z}=O_{\overline{\mathbb Q}}$ | — | decidable [Ru] |

The master theorem [M] attaches to the right-hand column, finite-degree rows only.

## Open questions

1. Is $\mathbb Z$ **Diophantine** in $\mathbb Z^{\mathrm{ab}}$? Equivalently, is H10$(\mathbb Z^{\mathrm{ab}})$ undecidable? A positive answer would extend the master correspondence [M] to an (infinitary) bilinear feasibility problem over $\mathbb Z^{\mathrm{ab}}$; a negative answer (decidability) would place $\mathbb Z^{\mathrm{ab}}$ with $\widetilde{\mathbb Z}$ on the Rumely side.
2. Where in the lattice of subfields of $\mathbb Q^{\mathrm{ab}}$ does existential decidability turn over? Is there an intermediate ring with decidable H10 but undecidable first-order theory?
3. Does some *infinitary* master correspondence hold: a feasibility problem over the (infinite) structure tensor of $\mathbb Z^{\mathrm{ab}}$ equivalent to a natural geometric decision problem, independent of whether $\mathbb Z$ is Diophantine?

## Credits

* B. Mazur, K. Rubin, A. Shlapentokh, "The first-order theory of the ring of integers of any abelian extension of $\mathbb Q$ is undecidable", arXiv:2611.19103.
* C. Springer, "Definability and undecidability via the torsion subgroup of units", arXiv:2609.27210.
* M. Bhargava, A. Burungale, "Hilbert's tenth problem over totally real number fields", arXiv:2612.08971 (used in Remark 3.1).
* R. Rumely, "Arithmetic over the ring of all algebraic integers", J. Reine Angew. Math. 368 (1986).
* P. Koymans, C. Pagano; A. Alpöge, M. Bhargava, W. Ho, A. Shnidman (the two independent proofs that $\mathbb Z$ is Diophantine in $O_K$ for every number field $K$).
* The bilinear master theorem, arXiv:2612.00484 (companion work in this repository).
