# Threshold gates in the ETH-refuting counting engine

**Status: written proof, not independently audited.**

**Question.** The paper *The Exponential Time Hypothesis is False* (OpenAI, October 2026) contains a counting routine. Can it give new satisfiability or counting algorithms for threshold circuit classes? In particular, can it reach polynomial-size THR∘THR, and so, through Chen–Williams, NEXP ⊄ THR∘THR?

**Answer.**
- Threshold gates enter the routine natively. One gate is one polynomial factor and needs no auxiliary variables. This refutes the expectation of a $\Theta(n\log n)$ encoding cost.
- What a gate costs is its degree, which is its fan-in for majority. The routine has a hard budget of $\Theta(n\sqrt{\log n})$ on total product degree.
- With that budget the routine counts depth-two threshold circuits with linearly many wires in subexponential time. It provably cannot reach any polynomial-size threshold class with $n^{1+\varepsilon}$ wires through the gate-by-gate encoding.
- No new lower bound follows.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | A threshold gate with polynomial weight sum is one engine factor. Its multilinear extension evaluates in poly time over any $\mathbb Q$-algebra via $\prod_i(1-y_i+y_iU^{a_i})$; it adds no variables and its degree is at most the fan-in | PROVED |
| 1.2 | Seed "a THR gate needs $\Theta(n\log n)$ auxiliary variables" | KILLED (false; for majority even Tseitin needs only $O(w)$) |
| 2.1 | wSYM∘THR circuits (top: any function of a poly-weight sum; bottom: poly-weight thresholds of fan-in $\le n^{0.9}$) with $W\le cn$ bottom wires: the full distribution of the top sum in $2^{O_c(n(\log\log n)^2/\sqrt{\log n})}$ | CONDITIONAL on the paper's Prop. 3.4, Lemmas 4.7–4.8 and App. B bit bounds; also follows from the paper's Thm D.1 (so a consequence of the asset, not a new algorithm) |
| 3.1 | Limit of the paper's Section 3–4 routine: with any Lemma 4.7 design, $q\ge c\,d/\sqrt{\log M}-1$, so the routine exceeds $2^{1.25n}/(n+1)$ steps once the product degree is $d\ge Cn\sqrt{\log M}$ | PROVED |
| 4.2 | $\deg_{\mathbb F_2}[\,\lvert x\rvert\ge\theta\,]>(w-\theta+1)/2$ | PROVED (Lucas periodicity) |
| 4.3–4.4 | One-factor-per-gate encodings of MAJ∘MAJ / THR∘MAJ / AND∘MAJ have $d\ge W$ (or $\ge W/K$ for general thresholds); the mod-$2^\ell$ $h$-power truncation cannot lower this. Hence $W\ge Cn\sqrt{\log n}$ is out of reach | PROVED |
| 5 | SYM/THR∘$k$-CNF (poly size), $k$-CNF∘THR, AC⁰∘THR, ACC⁰∘THR, THR∘THR, MAJ∘MAJ: no improvement over known algorithms in size | KNOWN dominates / KILLED |
| 6 | NEXP ⊄ THR∘THR via Chen–Williams: the gap is the wire factor $n^{c-1}/\sqrt{\log n}$ for every $c$ | OPEN (not advanced) |

## Known versus new
- **Known.** The engine itself is the paper's (Prop. 3.4, Lemmas 4.5–4.8, Thm D.1). So are all comparison algorithms: Sakai–Seto–Tamaki–Teruyama (SYM∘AND, weighted SYM), Alman–Chan–Williams 2016, Williams 2014 (ACC⁰∘THR), Impagliazzo–Paturi–Schneider 2013, Chen–Santhanam–Srinivasan 2016, Kane–Williams 2016, and Limaye–Srinivasan–Srinivasan 2025 (ACC⁰∘3-PTF). The MAJ Fourier fact is textbook (O'Donnell).
- **Not found in the literature.** The native-factor lemma 1.1 as an interface to the routine; the method limit Theorem 3.1; and the degree obstruction 4.3–4.4 for the routine's threshold encodings. Theorem 2.1 is a direct consequence of the paper.

## Weakest step
- Theorem 2.1: the bit-complexity bound for the threshold factors is asserted by analogy with the paper's Appendix B and not written out.
- Theorem 3.1: it covers only designs built by the paper's Lemma 4.7, with the paper's choice $q=\lfloor dR/Q\rfloor$. It does not cover other designs or Appendix D.

## Open questions
1. A method limit for Appendix D (tensor contraction) matching Theorem 3.1.
2. Lower bounds against all small-scope product representations of MAJ∘MAJ with degree $o(n\sqrt{\log n})$, not only gate-by-gate ones.
3. Wire-count E$^{\rm NP}$ lower bounds for unbounded-depth threshold circuits from Theorem 2.1, with the local-reduction bookkeeping done for wires.

## Credits
OpenAI (the ETH paper and its routine); R. Williams; L. Chen and R. Williams; C. Murray and R. Williams; L. Chen, X. Lyu and R. Williams; T. Sakai, K. Seto, S. Tamaki and J. Teruyama; J. Alman, T. M. Chan and R. Williams; R. Impagliazzo, R. Paturi and S. Schneider; R. Chen, R. Santhanam and S. Srinivasan; D. Kane and R. Williams; N. Limaye, A. Srinivasan and S. Srinivasan; Chen, Tal and Wang (ECCC TR26-039); R. Beigel and J. Tarui; R. O'Donnell.
