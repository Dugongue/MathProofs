# Projective flag rings of Witt vectors

**Status: informal, not independently audited.**

What has to be added to a natural ring before Hilbert's tenth problem climbs above $\Sigma^1_1$, and before it can be independent of ZFC? Take the big Witt vectors of the ring of all integer-valued functions on Baire space, $W(\mathbb Z^{\mathbb N^{\mathbb N}})\cong\prod_xW(\mathbb Z)$, with $F_2$, $V_2$ and one *tautological element* $\xi$ whose fibre at $x$ encodes $x$. Its $\mathrm{H10}$ is $\Pi^1_2$-complete and still Shoenfield-absolute. Add the constants $W(\mathbb Z)$ as a second sort and $\mathrm{H10}$ becomes $\Sigma^1_3$-complete. Flags of such subrings realize $\Pi^1_{2m}$ and $\Sigma^1_{2m+1}$ for all $m$. One fixed system has forcing-independent solvability, and another has solvability of exactly the consistency strength of an inaccessible cardinal. No ring of this kind (projective solvability) can carry CH or the Suslin hypothesis.

## Results

| # | Statement | Status |
|---|---|---|
| Lem 1.1, Cor 1.2 | Fibre principle (AC): solvable in $W(\mathbb Z^I)$ iff solvable in every fibre; parameter-free systems see only $W(\mathbb Z)$ | PROVED |
| Lem 2.1 | Fibre system $\Lambda_R$ reading real parameters from $\delta$-sequences (sound on the chain of $1$, complete for encoded parameters) | PROVED |
| Thm 3.1 | $\mathrm{H10}(W(\mathbb Z^{\mathbb N^{\mathbb N}});F_2,V_2,\xi)$ is $\Pi^1_2$-complete | PROVED |
| Thm 3.2 | The pair $(W(\mathbb Z^{\mathbb N^{\mathbb N}}),W(\mathbb Z))$: $\Sigma^1_3$-complete | PROVED |
| Thm 3.3 | Flags of depth $m$: $\Sigma^1_{2m+1}$-complete; without the constant sort $\Pi^1_{2m}$-complete | PROVED |
| Cor 4.1 | Product ring: every instance $\Pi^1_2$, forcing-absolute, though the ring is not real-presented | PROVED (Shoenfield) |
| Cor 4.2 | A fixed pair system solvable iff a non-constructible real exists: ZFC-independent by forcing | PROVED (standard facts on $L$) |
| Cor 4.3 | A fixed depth-2 flag system solvable iff $\omega_1$ is inaccessible to reals; Con(ZFC + solvable) $\iff$ Con(ZFC + inaccessible) | PROVED; the Lévy-collapse direction classical, not re-opened |
| Thm 5.1 | Projective barrier: no projective sentence is ZFC-provably equivalent to CH, $\neg$CH, SH or $\neg$SH; so no real-presented ring and no flag ring has an instance equivalent to them | PROVED from classical forcing facts (Cohen, Jensen, Solovay–Tennenbaum), not re-opened |
| Rem 5.3 | Under a proper class of Woodin cardinals all flag instances are forcing-absolute | CITED (Woodin), not re-opened |
| — | A natural ring with $\Sigma^1_2$-complete $\mathrm{H10}$ | OPEN (sharpened, §6) |

## Relation to the thesis

Tests part (c) of claim 3. Genuine ZFC-independence of ring solvability exists, but **not** at $\Pi^1_1$ or $\Sigma^1_2$ as the claim says. The first level where it can occur is $\Sigma^1_3$, and the price is structural: uncountably many fibres (the product), a tautological parameter, and a second sort of constants. Without the parameter (Cor 1.2) nothing is gained. Without the second sort the product stays at $\Pi^1_2$ and is absolute. CH and SH need non-projective ideals such as Sierpiński's. This answers in part the open question of the Ceiling package (a natural ring strictly above $\Sigma^1_1$): $\Pi^1_2$ and $\Sigma^1_3$ are attained, and $\Sigma^1_2$ remains open.

## Known versus new

* KNOWN: Shoenfield absoluteness; $\Sigma^1_2$-ness of constructibility; Lévy collapse and Solovay's model; Jensen's $\diamondsuit\Rightarrow\neg$SH; Solovay–Tennenbaum; countably closed forcing adds no reals; Woodin's generic absoluteness. Witt vectors commute with products. The Sierpiński ring and the ceiling ladder (Ceiling package).
* NEW as far as we found (searches December 2026 found no projective classification of Diophantine problems over function rings beyond $\Sigma^1_1$): the fibre principle for $W(\mathbb Z^I)$, Theorems 3.1–3.3, the fixed independent instances, and Theorem 5.1 as a statement about rings. Theorem 5.1 is a short consequence of classical facts and may be folklore in set theory.

## Weakest step

The sort predicates: "an unknown ranging over the constant families" is a typed variable, not a ring operation. The rings themselves are natural; the two-sorted language is a modest extension, comparable to H10 for pairs of fields. Lemma 2.1 completeness is used only with encoded parameters, and this must be respected in each lower-bound proof (it is).

## Open questions

1. $\Sigma^1_2$-, $\Pi^1_3$-, $\Sigma^1_4$-complete natural rings: they need a fibre ring whose $\mathrm{H10}$ with real parameters is arithmetical in the parameters and still reads them (candidate: growth-bounded entire functions).
2. Replace the second sort by a natural operator on $W(\mathbb Z^X)$.
3. Borel sections $B(X,W(\mathbb Z))$: exact level of the Borel-uniformization problem this produces.
4. A natural ring, not built from arbitrary subsets of $\mathbb R^2$, whose $\mathrm{H10}$ carries SH.

## Credits

J. Shoenfield; K. Gödel; P. Cohen; A. Lévy; R. Solovay; R. Jensen; S. Tennenbaum; W. Sierpiński; W. H. Woodin; B. Dwork; S. C. Kleene; Davis, Putnam, Robinson, Matiyasevich.

Files: [Proof.md](Proof.md).
