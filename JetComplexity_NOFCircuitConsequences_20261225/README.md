# NOF hardness for polynomially many players: PTFs, ACC⁰, a pseudorandom generator, simultaneous hardness

**Status:** informal written derivations, for review, not independently audited. They are conditional on AI-generated manuscripts in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes): Paper 3 (NOF, Hexagon 2612.07901) and Paper 1 (formulas, Hexagon 2612.07881).

| Result | Statement |
| --- | --- |
| Theorem 1 | The P3 language $L\in\mathsf{E}^{\mathsf{NP}}$ has correlation $2^{-\Omega(N^{1-(1+\gamma)\delta})}$ with every integer polynomial of degree $<N^\delta$ and weight $2^{O(N^{1-(1+\gamma)\delta})}$ composed with any $g$. This covers PTFs and sparse polynomials mod $m$. |
| Theorem 2 | $L$ has correlation $2^{-N/\mathrm{polylog}N}$ with quasipolynomial-size $\mathsf{ACC}^0[M]$ of every depth, at all large $N$, and correlation $2^{-N^{1-O(\varepsilon)}}$ with size-$2^{N^\varepsilon}$ $\mathsf{ACC}^0$. |
| Theorem 3 / Cor 3.1 | A Nisan–Wigderson generator from $L$: seed $\mathrm{polylog}\,n$, quasipolynomial time with an NP oracle, $1/n$-fooling poly-size $\mathsf{ACC}^0$ (more generally $\mathsf{SYM}\circ\mathsf{FUN}_{\mathrm{polylog}}$). As a consequence, CAPP for $\mathsf{ACC}^0$ is in quasipolynomial time with an NP oracle. |
| Theorem 4 | The oracle-free P3 language $L'\in\mathsf{NTIME}[2^{2^{O(\sqrt{\log N})}}]$ has correlation $2^{-(\log N)^{\Omega(\log\log N)}}$, infinitely often, with quasipolynomial $\mathsf{ACC}^0$, via Håstad–Goldmann. |
| Theorem 5 | XOR on disjoint blocks gives one $\mathsf{E}^{\mathsf{NP}}$ language with the P1 formula, branching-program and wide-gate bounds and the P3 $\mathsf{SYM}\circ\mathsf{FUN}$, $\mathsf{ACC}^0$, PTF and oblivious-BP bounds simultaneously, at all large lengths. |

**Open:** PRGs with seed $N^{o(1)}$ for $\mathsf{SYM}\circ\mathsf{FUN}_{N^{\Omega(1)}}$; all-length oracle-free hardness; $\mathsf{ACC}^0\circ\mathsf{THR}$.

**Credits:** input theorems by JetBrains Research, Algorithms and Complexity Theory Lab (AI-generated, AI-checked). Classical tools: Beigel–Tarui, Håstad–Goldmann, Nisan–Wigderson.

Files: [Proof.md](Proof.md)

Authored by AI; not verified by humans.
