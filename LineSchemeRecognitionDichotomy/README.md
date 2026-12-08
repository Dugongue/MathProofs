# A polynomial recognition island for line-schemes: point-degree two

**Status: written proof, not independently audited.**

Hexagon 2612.00706 recognises straight-segment representations of hypergraphs in
polynomial time when rank $\le4$ and vertex degree $\le2$. We ask where the
analogous *line-scheme* recognition problem — realisability of a rank-$3$ matroid,
equivalently a faithful direction-injective orthogonal representation of its Levi
graph in $K^3$ (the Kochen–Specker embedding problem) — sits. In general it is
$\exists\mathbb R$-complete over $\mathbb R$ and Hilbert's-tenth-equivalent over
$\mathbb Q$. We prove it has a clean polynomial island at point-degree $\le2$, of any
rank, and that the hard axis is transposed relative to segments.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Line-schemes of point-degree $\le2$ (any rank): realisable over any infinite field **iff** no two points share the same pair of lines; recognition in $O(\lvert S\rvert)$ | PROVED |
| Thm 1(2) | When realisable, rational coordinates exist — over $\mathbb Q$ there is **no** Diophantine obstruction | PROVED |
| §3 | Rank is irrelevant for line-schemes at degree $2$; the first constraint is a concurrence $\det(y_a,y_b,y_c)=0$, so degree is the hard axis — transposed from segments (hard in rank) | PROVED |
| Cor 2 | Hilbert's-tenth hardness over $\mathbb Q$ cannot appear below point-degree $3$ | PROVED |
| §1 | General line-scheme recognition: $\exists\mathbb R$-complete over $\mathbb R$, HTP$(\mathbb Q)$-equivalent over $\mathbb Q$ | QUOTED, CONDITIONAL |

## Known versus new

* KNOWN / quoted (CONDITIONAL): the general $\exists\mathbb R$ and HTP$(\mathbb Q)$
  hardness of rank-$3$ matroid realisability (Mnëv, Shor, von Staudt, Sturmfels), via
  Hsu 2612.00181's matroid$\leftrightarrow$orthogonal-representation equivalence, as
  recorded in our companion development.
* NEW: the degree-$2$ polynomial island with its exact linear-time criterion and
  rational realisability (Theorem 1), and the observation that for line-schemes rank
  is free while point-degree carries the hardness — the transpose of the segment
  dichotomy (Cor 2, §3).

## Open questions

1. Exact point-degree threshold for $\exists\mathbb R$-hardness over $\mathbb R$: is
   degree $3$ already hard (the concurrence constraint suggests so), or does bounded
   point-degree keep the problem tractable the way bounded rank does for segments?
   The von Staudt number-line has unbounded degree, so the standard proof gives no
   bounded-degree hard family.
2. Degree $\le2$ but with *parallelism*/non-strict contacts added: does the clean
   criterion survive?
3. An analogue of the segment paper's rank-$4$ port certificates for line-schemes of
   bounded rank and unbounded degree.

## Credits

Hexagon 2612.00706 (polynomial recognition of rank-four segment representations;
AI-produced, unaudited) for the segment dichotomy this is placed against; Hexagon
2612.00181 (Hsu) for the matroid$\leftrightarrow$orthogonal-representation
equivalence used in the quoted background. Mnëv, Shor, von Staudt, Sturmfels for the
classical realisability hardness. The degree-two island and the transposition are
ours.

Files: [Proof.md](Proof.md).
