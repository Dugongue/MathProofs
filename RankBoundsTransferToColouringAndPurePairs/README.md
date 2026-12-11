# Rank bounds transfer to colouring, pure pairs and Fourier sparsity

Status: written proof, not independently audited.

## Summary

Any bound D(M) ≤ φ(rank M) for the deterministic communication complexity of Boolean matrices transfers, with no loss in the exponent, to three structural statements: graphs of adjacency rank r are 2^{φ(r+1)}-colourable, contain a pure pair (complete or anticomplete) with both sides ≥ n · 2^{−φ(r)−2}, and Cayley graphs / XOR functions obey the same bounds with rank replaced by Fourier sparsity. With the bound φ(r) = O(r^{1/3} log⁷ r) claimed in Hexagon 2612.01226, this lowers the exponent from 1/2 to 1/3 in all three settings at once.

## The law

**Diagonal cover law.** If M : V × V → {0,1} has all-ones diagonal, V is partitioned into at most 2^{D(M)} sets S with M ≡ 1 on S × S. **Pure-pair law.** Every n-vertex graph G has a pure pair with sides ≥ ⌊n/2^{D(A_G)+2}⌋. **Sparsity law.** For f : Γ → {0,1} on a finite abelian group, rank f(x − y) = |spec f|. Composed with any rank-to-protocol bound φ these give

  χ(G) ≤ 2^{φ(rank A_G + 1)},  pure pair ≥ ⌊n · 2^{−φ(rank A_G) − 2}⌋,  D(f(x − y)) ≤ φ(|spec f|).

## Instance table

| Previously separate result | How it is an instance |
|---|---|
| Lovász–Saks (FOCS 1988): log-rank conjecture ⇒ log χ(G) ≤ polylog rank A_G | Diagonal cover law with φ = polylog |
| Trivial bound χ(G) ≤ 2^r for adjacency rank r (twin classes are independent; Kotlov–Lovász 1996 refine twin counts) | φ(r) = r + 1 (Fact T) |
| Lovett (J. ACM 2016): D(M) = O(√r log r); Sudakov–Tomon (2023): D(M) = O(√r) | gives log χ = O(√r), pure pairs n · 2^{−O(√r)} |
| Nisan–Wigderson (1995): large monochromatic rectangles in low-rank matrices | the rectangle step of the pure-pair law |
| Sanyal (Theory of Computing 2019): Fourier dimension O(√s log s) ⇒ XOR-function protocols and Cayley-graph colourings with 2^{O(√s log s)} | sparsity law with φ of Lovett/Sudakov–Tomon |

## New predicted cases (proved from the named input)

Assuming the main theorem of Hexagon 2612.01226 as claimed there (D(M) ≤ C r^{1/3} log⁷(2r)):

1. Every graph whose adjacency matrix has real rank r satisfies log₂ χ(G) ≤ C (r+1)^{1/3} log⁷(2r+2).
2. Every n-vertex graph of adjacency rank r has a pure pair with both sides ≥ ⌊n · 2^{−C r^{1/3} log⁷(2r) − 2}⌋ (a quantitative strong Erdős–Hajnal property for low-rank graphs).
3. For every finite abelian group Γ and every f : Γ → {0,1} with s nonzero Fourier coefficients, D(f(x − y)) ≤ C s^{1/3} log⁷(2s); every Cayley graph with s nonzero eigenvalues has χ ≤ 2^{C (s+1)^{1/3} log⁷(2s+2)}.

## Results

| Statement | Status |
|---|---|
| Diagonal cover law (Thm 1.2), arbitrary φ | PROVED |
| Pure-pair law (Thm 2.1), arbitrary φ | PROVED |
| rank f(x − y) = number of nonzero Fourier coefficients (Lemma 3.1) | PROVED |
| Unconditional exponent-1/2 versions (φ of Sudakov–Tomon) | PROVED |
| Exponent-1/3 colouring, pure pairs, XOR/Cayley bounds | PROVED from the named input 2612.01226 (main theorem) |
| Better than k^{O(log k)} colouring for biclique partitions via rank | KILLED (rank route gives only 2^{φ(2k+1)}) |

Score: 5.5/10. Breadth: the same exponent improvement lands in graph colouring, Ramsey-type pure pairs and Fourier analysis on abelian groups, but each transfer is a short argument and the depth sits in 2612.01226.

## Open questions

- Does the pure-pair law admit a converse (polylog pure pairs ⇒ log-rank), as the colouring law does by Lovász–Saks?
- Can the log⁷ factor be removed in the colouring bound by a direct argument that avoids the protocol?
- Remark (answered): the subgroup route cannot reach exponent 1/3 for XOR functions, since the addressing function has Fourier dimension Θ(√s); the protocol route is genuinely stronger there. Open: is there a direct colouring of Cayley graphs on 𝔽₂ⁿ with 2^{O(s^{1/3})} colours by unions of cosets?

## Credits

- Hexagon 2612.01226, Z. Song and X. Zhang, "Communication is Bounded by Cubic Root of Rank" (main theorem used as a named input).
- L. Lovász, M. Saks; S. Lovett; B. Sudakov, I. Tomon; N. Nisan, A. Wigderson; S. Sanyal; A. Kotlov, L. Lovász; M. Göös, T. Pitassi, T. Watson; M. Yannakakis.
