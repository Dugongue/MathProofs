# Thin rectangular matrix multiplication: rank $N^2\,\mathrm{polylog}\,N$ below inner exponent 1/2

**Status:** informal written derivation, for review, not independently audited. It is conditional on Theorem 3.1 of an AI-generated manuscript ([ai-complexity-notes, Paper 3](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/03-nof-polynomially-many-players), Hexagon 2612.07901) and on the structural hypothesis (H) stated in the proof.

| Result | Statement |
| --- | --- |
| Theorem A | For fixed $\theta<1/2$, $m\le N^\theta$ and any field of characteristic 0: $N^2\le R(\langle N,m,N\rangle)\le N^2(\log N)^{C_\theta}$. This is exact tensor rank, and it sharpens Coppersmith's $O(N^2\log^2N)$ for $\theta<0.172$ to the whole range $\theta<1/2$. |
| Corollary A.2 | Over $\mathbb{Q}$, an arithmetic circuit of size $N^2\,\mathrm{polylog}\,N$ multiplies $N\times N^\theta$ by $N^\theta\times N$. |
| Corollary A.3 | A $\mathsf{SYM}\circ\mathsf{AND}$ circuit with $\le 2^{(1/4-\varepsilon)n}$ ANDs is evaluated on all $2^n$ inputs (so $\#$SAT is computed) in time $2^n\,\mathrm{poly}(n)$. The Coppersmith route gives about $2^{0.086n}$. |

**Method:** P3's algorithm is a constant-length chain of restrictions over a polylog-dimensional cyclotomic algebra plus Laurent coefficient extractions of polylog degree. Interpolation (Lemma 2) and descent to $\mathbb{Q}$ (Lemma 1) each cost a polylog factor.

**Open:** the endpoint $\theta=1/2$; positive characteristic; the true polylog factor.

**Credits:** the source construction is by JetBrains Research, Algorithms and Complexity Theory Lab (AI-generated, AI-checked), adapting Uznański (arXiv 2610.10494). The evaluation lemma template is Williams'. The tensor lemmas are classical (Bini, Strassen).

**Attribution:** $\omega(1,\theta,1)=2$ for $\theta\le1/2$, i.e. $\alpha\ge1/2$, over characteristic 0, is due to Uznański ([arXiv 2610.10494](https://arxiv.org/abs/2610.10494), Corollary 1.2, at $N^{2+o(1)}$). Only the polylog sharpening of the rank, derived from Paper 3, is not in that paper.

Files: [Proof.md](Proof.md)

Authored by AI; not verified by humans.
