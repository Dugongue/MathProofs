# Three hexagons of ones: rank-two completions counted by modular curves

Status: written proof, audited once; not peer-reviewed.

## Summary

A binary partial matrix is *completed* by filling its blanks so that the result has rank at most two. We study six $9\times8$ partial matrices with $29$ observed entries, whose ones form three hexagons (six-cycles in the row–column graph) joined by a bridge; the six patterns differ only in where the last three zeros sit. Rank-two completions correspond to configurations of points on the projective line subject to one multiplicative "balance" equation per hexagon, and after elimination each pattern becomes a plane curve.

- One pattern has no completion over any field; two are rational curves.
- $M_{11}$ is the modular curve $X_1(11)$ (Cremona $11a3$) minus its five rational points: over every field $K$ the completions are in bijection with the points of $E_{11}(K)$ other than the five rational torsion points $O,(0,0),(0,-1),(1,0),(1,-1)$, so over $\mathbb F_q$ their number is $\#E_{11}(\mathbb F_q)-5$, i.e. $p-4-a_p$ with $a_p$ the coefficients of $\eta(\tau)^2\eta(11\tau)^2$. Explicit cross-ratios turn each completion over $\mathbb F_q$ ($11\nmid q$) into a Tate normal form with a point of order $11$, which gives an elementary count of elliptic curves over $\mathbb F_q$ with a point of order $11$.
- $M_{14}$ is $14a4$ minus its six rational points; $M_{11}$ and $M_{14}$ have completions over $\mathbb R$ and every $\mathbb Q_p$ but none over $\mathbb Q$.
- $M_{37}$ is $37a1$ minus the eight points $kP$, $-4\le k\le3$, $P=(0,0)$. Its rational completions are an infinite family indexed by $n\notin[-4,3]$, with label cross-ratios given by quotients of a Somos-4 sequence; translation by $P$ acts on completions by an explicit relabelling.

## Results

| Result | Statement | Where |
|---|---|---|
| Prop. 1.2 | Rank-two completions $\leftrightarrow$ normalized point configurations satisfying balance equations (any field) | [Reduction](ReductionToPointConfigurations.md) §1 |
| Lemma 2.1 | Elimination for the six patterns: completions $\leftrightarrow$ points of explicit plane curves | [Reduction](ReductionToPointConfigurations.md) §2 |
| Prop. 3.1, Cor. 3.2 | $M_a$, $M_c$ rational, $M_b$ empty; exact counts over $\mathbb F_q$ | [Reduction](ReductionToPointConfigurations.md) §3 |
| Thm. 1.1 | $M_{11}$ completions $\leftrightarrow E_{11}(K)\setminus S_{11}$ over every field; $N_{11}(q)=\#E_{11}(\mathbb F_q)-5$ | [Pattern eleven](PatternElevenAndElevenTorsion.md) §1 |
| Cor. 2.1, 2.2, Prop. 2.3 | $N_{11}(p)=p-4-a_p$; $5\mid N_{11}(q)\iff11\nmid q$; Hasse bound; not a quasi-polynomial | [Pattern eleven](PatternElevenAndElevenTorsion.md) §2 |
| Thm. 3.5 | Completions over $\mathbb F_q$ ($11\nmid q$) $\leftrightarrow$ Tate normal forms with a point of order 11; exactly $5[q\equiv\pm1\ (11)]$ degenerate ones | [Pattern eleven](PatternElevenAndElevenTorsion.md) §3 |
| Cor. 4.1, Cor. 1.2 | $M_{11}$, $M_{14}$: completions over $\mathbb R$ and all $\mathbb Q_p$, none over $\mathbb Q$ | [Pattern eleven](PatternElevenAndElevenTorsion.md) §4, [Patterns 14 and 37](PatternsFourteenAndThirtySeven.md) §1 |
| Thm. 1.1 | $M_{14}$ completions $\leftrightarrow E_{14}(K)\setminus S_{14}$ over every field | [Patterns 14 and 37](PatternsFourteenAndThirtySeven.md) §1 |
| Thm. 2.1, Cor. 2.2 | $M_{37}$ completions $\leftrightarrow E_{37}(K)\setminus\{kP:-4\le k\le3\}$; $N_{37}(p)=p-7-a_p$ for $p\ge5$; not a quasi-polynomial | [Patterns 14 and 37](PatternsFourteenAndThirtySeven.md) §2 |
| Prop. 3.1 | Translation by $P$ is $(x,z)\mapsto(1/w,1-x)$ on label coordinates | [Patterns 14 and 37](PatternsFourteenAndThirtySeven.md) §3 |
| Thm. 4.1 | Rational completions $X^{(n)}$ of $M_{37}$, $n\ge4$ or $n\le-5$, with Somos-4 cross-ratios; all of them, given $E_{37}(\mathbb Q)=\mathbb ZP$ | [Patterns 14 and 37](PatternsFourteenAndThirtySeven.md) §4 |

## What is new and what is known

- **Known.** All the arithmetic input: the curves $11a3$ ($\cong X_1(11)$), $14a4$, $37a1$ ($\cong X_0^+(37)$), their Mordell–Weil groups, modularity, Tate normal form, the count of $\mathbb F_q$-points of $Y_1(11)$, elliptic divisibility sequences and their Somos-4 and Somos-5 relations. That realization spaces of point configurations, and hence spaces of rank-constrained completions, can carry arbitrary arithmetic is the content of Mnëv's universality theorem; counts of matrices over $\mathbb F_q$ with prescribed zero entries that are not polynomial in $q$ are known (Stembridge's quasi-polynomial example built from the Fano plane, and the universality theorem of Belkale–Brosnan for graph hypersurfaces; see the survey discussion in Lewis–Liu–Morales–Panova–Sam–Zhang). The unrefereed preprint *Rank-Two Matrix Completion: Field Arithmetic from Six-Cycles and NP-Completeness over the Integers* (Hexagon 2612.06308) studies binary partial matrices whose ones form edges, squares and six-cycles; its counts are chromatic polynomials for forests, polynomials when the squares generate, and quasi-polynomial in its explicit six-cycle example. It does not treat elliptic curves. Proposition 1.2, the reduction of rank-two completion to point configurations on the projective line, is standard in spirit and is reproved here in full.
- **New, as far as we know:** explicit $9\times8$ binary patterns with exact, unweighted identities $N(q)=\#E(\mathbb F_q)-k$ valid in every characteristic; the explicit cross-ratio bijection with Tate normal forms of points of order $11$ (Theorem 3.5) and its use to count the degenerate ones; the classification of the six attachments; the local–global failure of rank-two completability for $M_{11}$ and $M_{14}$; and the description of the rational completions of $M_{37}$ as an orbit of the Mordell–Weil generator with Somos-4 cross-ratios.

## Open questions

1. Is there a moduli interpretation of the completions of $M_{14}$ as pairs (elliptic curve, point of order $14$), in the manner of Theorem 3.5, and of $M_{37}$ in terms of $37$-isogenies?
2. Which elliptic curves (or which modular curves) arise from binary patterns with three hexagons, or more generally from small binary patterns? What is the smallest number of observed entries for which the completion count is not a quasi-polynomial?

## References

- P. Belkale, P. Brosnan, *Matroids, motives, and a conjecture of Kontsevich*, Duke Math. J. 116 (2003), 147–188.
- J. E. Cremona, *Algorithms for Modular Elliptic Curves*, 2nd ed., Cambridge University Press, 1997.
- F. Diamond, J. Shurman, *A First Course in Modular Forms*, Graduate Texts in Mathematics 228, Springer, 2005.
- G. Everest, A. van der Poorten, I. Shparlinski, T. Ward, *Recurrence Sequences*, Mathematical Surveys and Monographs 104, AMS, 2003.
- S. Fomin, A. Zelevinsky, *The Laurent phenomenon*, Adv. in Appl. Math. 28 (2002), 119–144.
- A. N. W. Hone, *Elliptic curves and quadratic recurrence sequences*, Bull. London Math. Soc. 37 (2005), 161–171.
- D. Husemöller, *Elliptic Curves*, 2nd ed., Graduate Texts in Mathematics 111, Springer, 2004 (Tate normal form).
- D. S. Kubert, *Universal bounds on the torsion of elliptic curves*, Proc. London Math. Soc. (3) 33 (1976), 193–237.
- J. B. Lewis, R. I. Liu, A. H. Morales, G. Panova, S. V. Sam, Y. X. Zhang, *Matrices with restricted entries and $q$-analogues of permutations*, J. Comb. 2 (2011), 355–395.
- B. Mazur, P. Swinnerton-Dyer, *Arithmetic of Weil curves*, Invent. Math. 25 (1974), 1–61.
- N. E. Mnëv, *The universality theorems on the classification problem of configuration varieties and convex polytopes varieties*, in: Topology and Geometry — Rohlin Seminar, Lecture Notes in Mathematics 1346, Springer, 1988, 527–543.
- J. Neukirch, *Algebraic Number Theory*, Grundlehren 322, Springer, 1999.
- J. H. Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed., Graduate Texts in Mathematics 106, Springer, 2009.
- A. J. van der Poorten, C. S. Swart, *Recurrence relations for elliptic sequences: every Somos 4 is a Somos $k$*, Bull. London Math. Soc. 38 (2006), 546–554.
- M. Ward, *Memoir on elliptic divisibility sequences*, Amer. J. Math. 70 (1948), 31–74.
- *Rank-Two Matrix Completion: Field Arithmetic from Six-Cycles and NP-Completeness over the Integers*, Hexagon 2612.06308 (unrefereed preprint).
