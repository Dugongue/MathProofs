# Oracle-free subexponential nondeterministic time versus threshold circuits, branching programs and Circuit-#SAT

**Status:** informal, for review. Every statement here is conditional on the claimed results of the AI-generated manuscripts in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026). Their authors state that those manuscripts have been checked only by AI agents and not by humans. The transfer arguments below are elementary and self-contained, but they inherit every gap in the imported theorems.

**Sources crossed.**

- **Paper 4**, *Subexponential Nondeterministic Time Is Average-Case Hard for NC¹* ([folder](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/04-nsubexp-not-in-nc1), Hexagon 2612.07902): Theorem 4.4 (ratio-scale separations), Theorem 5.3 (single-valued version), the finite evaluator restriction lemma and Theorem 7.7 (full Circuit-Value dichotomy).
- **Paper 2**, *Deterministic #SAT for Boolean Formulas of Superpolynomial Size* ([folder](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/02-exact-formula-counting), Hexagon 2612.07895): Theorem 1.1.
- **Paper 1**, *Superpolynomial Lower Bounds in E^NP for Boolean Formulas* ([folder](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/01-formula-branching-program-lower-bounds), Hexagon 2612.07881): Theorem 1.1 (depth form) and the corollary on polynomial-weight threshold circuits.
- Classical: Muroga's bound on threshold weights, carry-save (Wallace-tree) addition, carry-lookahead comparison.

## Results

Notation: $\Lambda_2(N)=\log\log N$, $\Lambda_3(N)=\log\log\log N$, $F=\Lambda_2/\Lambda_3$, $\ell(N)=\max\{1,\log^* N\}$, and

$$\Phi(N)=\sqrt{F(N)/\ell(N)}=(\log\log N)^{1/2-o(1)}\to\infty .$$

$D(G)$ is binary depth over all two-input gates, and $\rho(f,G)=\lvert\mathbb E_x(-1)^{f(x)+G(x)}\rvert$ is uniform correlation.

| # | Statement | Inputs |
| --- | --- | --- |
| **Theorem 1** | There are an oracle-free, advice-free language $U\in\mathsf{NTIME}[2^{N^{1/\ell(N)}}]$, an absolute constant $\kappa>0$ and an infinite set $I$ of lengths such that, for all large $N\in I$, every circuit of linear threshold gates (arbitrary real weights), symmetric gates and AND/OR/NOT/MOD gates with $S$ gates and depth $d$ satisfying $d\cdot\log(2N+S+4)\le\kappa\,\Phi(N)\log N$ has correlation at most $N^{-c'\Phi(N)}$ with $U_N$, where $c'>0$ is the absolute constant of Paper 4, Theorem 4.4(3). | P4 Thm 4.4(3), Lemma A |
| Cor. 1.1 | $\mathsf{NTIME}[2^{N^{o(1)}}]\not\subseteq\mathsf{TC}^0_{\text{non-uniform}}$, in particular $\mathsf{NSUBEXP}\not\subseteq\mathsf{TC}^0$, and $\mathsf{NEXP}\not\subseteq\mathsf{TC}^0$. On $I$ the correlation with every fixed-depth polynomial-size threshold circuit is $N^{-\omega(1)}$. | Thm 1 |
| Cor. 1.2 | Growing depth: polynomial-size ($N^k$) threshold circuits of depth $d(N)\le\frac{\kappa}{k+2}\Phi(N)=(\log\log N)^{1/2-o(1)}$ fail on $I$. Superpolynomial size: depth-$d$ threshold circuits of size $N^{\kappa\Phi(N)/d-2}$ fail on $I$. | Thm 1 |
| Cor. 1.3 | The same bounds hold for a language in $(\mathsf{NTIME}[2^{N^{1/\ell(N)}}]\cap\mathsf{coNTIME}[2^{N^{1/\ell(N)}}])/1$. | P4 Thm 5.3, Lemma A |
| Remark 1.4 | Arbitrary-weight version for $\mathsf E^{\mathsf{NP}}$ at all lengths: threshold circuits with $d\log(2N+S+4)\le\frac{1}{12c_0}F(N)\log N$ have correlation $2^{-N^{1-o(1)}}$ with a fixed language in $\mathsf{E}^{\mathsf{NP}}$. Paper 1 states this only for weights of polynomial magnitude. | P1 Thm 1.1, Lemma A |
| **Theorem 2** | Deterministic layered (not necessarily oblivious) branching programs of width $w$ and length $\lambda$ with $2\lceil\log w\rceil(\lceil\log\lambda\rceil+1)\le c'\Phi(N)\log N$ have correlation at most $N^{-c'\Phi(N)}$ with $U_N$ on $I$. In particular this holds for width $2^{\lfloor c'\Phi(N)/(2k+3)\rfloor}$ at length $N^k$, which includes every constant width (Barrington's class). | P4 Thm 4.4(3), Lemma B |
| **Theorem 3** | Either (1) the Circuit-Value language $V$ of Paper 4 needs more than $m^{\eta F(m)}$ formula leaves for some $\eta>0$ and infinitely many $m$, or (2) for every fixed $k$, the number of satisfying assignments of $n$-input circuits with $n^k$ gates is computed by a deterministic algorithm in time $2^{n-n^{1-o(1)}}$ using advice of length $n^{o(\log\log n)}$. | P4 evaluator lemma, P2 Thm 1.1 |

**Relation to what the sources state.** Paper 2 (Discussion section) derives, through Williams's ACC method, that $\mathsf{NTIME}[2^n]$ has no polynomial-size constant-depth threshold circuits, in the worst case. Corollary 1.1 instead puts the hard language in $\mathsf{NTIME}[2^{N^{1/\log^* N}}]$, which is far below $\mathsf{NE}$. It also makes the bound average-case on an infinite set of lengths, allows arbitrary real weights, and allows depth $(\log\log N)^{1/2-o(1)}$. This mirrors the way Paper 4 already improves on Paper 2's formula consequence. Paper 1's threshold corollary covers $\mathsf{E}^{\mathsf{NP}}$ at all lengths, with depth $\Theta(F)$, any number of gates and polynomial weights. Theorem 1 removes the NP oracle, at the price of infinitely-many lengths and depth $\Theta(\Phi)$. Paper 4 itself does not state any threshold-circuit consequence.

## Proofs

### Lemma A (threshold and symmetric gates have logarithmic depth)

*There is an absolute constant $c_0\ge1$ such that every linear threshold function $[\sum_{i\le n}w_iy_i\ge\theta]$ with real $w_i,\theta$, every symmetric function of $n$ bits and every $\mathrm{MOD}_m$ function of $n$ bits has binary depth at most $c_0\log(n+2)$.*

*Proof.* By Muroga's theorem, a threshold function on $n$ inputs is realised by integer weights and threshold of absolute value at most $(n+1)^{(n+1)/2}$, so every weight has $b=O(n\log n)$ bits. Replacing $w_iy_i$ by $\lvert w_i\rvert(1-y_i)+w_i$ when $w_i<0$ makes all weights nonnegative, at the cost of negating inputs, which can be absorbed into the next gate, and shifting $\theta$. Each summand $\lvert w_i\rvert y_i$ (or $\lvert w_i\rvert\neg y_i$) is a vector of $b$ bits, each a constant or a literal, at depth 0. A full adder maps three rows to two with depth 3: the sum bit is the parity of three bits (depth 2) and the carry is $(a\wedge b)\vee((a\oplus b)\wedge c)$ (depth 3). So $\lceil\log_{3/2}n\rceil+1$ carry-save layers reduce the $n$ rows, together with the row $2^{B}-\theta$ for $B=b+\lceil\log n\rceil+2$, to two rows $X,Y$. The output is the carry-out bit of the $B$-bit addition $X+Y$. Its generate/propagate prefix tree has depth $2\lceil\log B\rceil+2$. The total depth is $3\lceil\log_{3/2}(n+1)\rceil+2\lceil\log B\rceil+O(1)=O(\log(n+2))$.

For a symmetric or modular function, the same carry-save tree on the $n$ unit rows computes the $\lceil\log(n+1)\rceil$ bits of the Hamming weight in depth $O(\log(n+2))$. Any function of $q$ bits has depth at most $2q$ through a multiplexer tree over constants, and here $q=\lceil\log(n+1)\rceil$. $\square$

**Composition.** In a circuit with $N$ inputs and $S$ gates, every gate reads at most $2N+S+2$ distinct wires: literals, constants and earlier gates. A threshold gate reading a wire several times merges the weights, and symmetric gates are taken over distinct wires. Replacing every gate by the depth-$c_0\log(2N+S+4)$ binary circuit of Lemma A adds the depths along every path. So a depth-$d$ circuit has binary depth at most $d\,c_0\log(2N+S+4)$.

### Proof of Theorem 1 and its corollaries

Paper 4, Theorem 4.4(3), with $g=\ell$, gives an absolute $c'>0$, an oracle-free, advice-free $U\in\mathsf{NTIME}[2^{N^{1/\ell(N)}}]$ and infinitely many lengths $I$. On these lengths, every $G$ with $D(G)\le c'\sqrt{F/\ell}\,\log N$ has $\rho(U_N,G)\le N^{-c'\sqrt{F/\ell}}$. This covers circuits of arbitrary size, not only formulas. Put $\kappa=c'/c_0$. By the composition bound, a circuit satisfying the hypothesis of Theorem 1 has binary depth at most $c'\Phi(N)\log N$, which proves Theorem 1.

- **Cor. 1.1.** For fixed $k,d$ and $S\le N^k$ we have $\log(2N+S+4)\le(k+1)\log N$ for large $N$. Since $\Phi\to\infty$, the hypothesis holds on all large $N\in I$, and the correlation is at most $N^{-c'\Phi(N)}=N^{-\omega(1)}$. Also $N^{1/\ell(N)}=N^{o(1)}$, so $U$ lies in $\mathsf{NTIME}[2^{N^{\varepsilon}}]$ for every $\varepsilon>0$, and hence in $\mathsf{NSUBEXP}$ and in $\mathsf{NEXP}$.
- **Cor. 1.2.** Substitute $S=N^k$, so that $\log(2N+S+4)\le(k+2)\log N$, and solve for $d$. For the size bound, substitute $d$ fixed and $S+2N+4\le N^{\kappa\Phi/d}$.
- **Cor. 1.3.** Paper 4, Theorem 5.3, gives the same depth and correlation bound at time $2^{N^{1/g(N)}}$, $g=\ell$, for a language $A$ in $(\mathsf{NTIME}\cap\mathsf{coNTIME})/1$ whose slice $A_N$ equals $U_N$ on the hard lengths. Apply the composition bound.
- **Remark 1.4.** Paper 1, Theorem 1.1, covers binary circuits of depth at most $\frac1{12}F(N)\log N$, with correlation $2^{-N^{1-o(1)}}$, at all large lengths, for a fixed $\mathcal L\in\mathsf{E}^{\mathsf{NP}}$. Apply the composition bound. $\square$

### Lemma B and proof of Theorem 2

*A deterministic layered branching program of width $w\ge2$ and length $\lambda$ has binary depth at most $2\lceil\log w\rceil(\lceil\log\lambda\rceil+1)$.*

*Proof.* Encode the transition of layer $t$ as a map $f_t:[w]\to[w]$ written with $w\lceil\log w\rceil$ bits. Node $i$ of layer $t$ queries some variable $x_v$ and moves to $a$ or $b$, so each bit of $f_t(i)$ is a constant, $x_v$ or $\neg x_v$, all at depth 0. Non-obliviousness is allowed because different nodes may query different variables. Bit $j$ of $(g\circ f)(i)=g(f(i))$ is a multiplexer: $\lceil\log w\rceil$ select bits $f(i)$ choose among the $w$ data bits $\{\text{bit}_j\,g(u)\}_u$. A 2-to-1 multiplexer has depth 2, so this costs depth $2\lceil\log w\rceil$. A balanced composition tree of depth $\lceil\log\lambda\rceil$ yields $f_\lambda\circ\dots\circ f_1$ evaluated at the start node. Acceptance is a function of its $\lceil\log w\rceil$ bits and costs a further $2\lceil\log w\rceil$. $\square$

Theorem 2 follows from Paper 4, Theorem 4.4(3), with $g=\ell$, exactly as Theorem 1 does. For length $N^k$ we have $\lceil\log\lambda\rceil+1\le k\log N+2$, which gives the stated width $2^{\lfloor c'\Phi/(2k+3)\rfloor}$ for large $N$. $\square$

### Proof of Theorem 3

Suppose (1) fails. Then for every $\eta>0$ and all large $m$ we have $L(V_m)\le m^{\eta F(m)}$. Fix $k$ and put $\eta=1/(48(k+1))$. For an $n$-input circuit $Q$ with at most $s=n^k$ gates, Paper 4's evaluator lemma makes $Q$ a restriction of $V_r$ for every $r\ge M(n,s)=O(n^k\log n)$. The restriction fixes the header, the description of $Q$ and the padding, and leaves the $n$ input bits free. Take $r=M(n,n^k)\le n^{k+1}$, which depends only on $n$ and $k$, and let the advice be a formula $\Psi_r$ for $V_r$ with at most $r^{\eta F(r)}$ leaves.

We have $\Lambda_2(n^{k+1})=\Lambda_2(n)+\log(k+1)$ and $\Lambda_3(n^{k+1})\ge\Lambda_3(n)$, so $F(n^{k+1})\le F(n)+\log(k+1)/\Lambda_3(n)\le2F(n)$ for large $n$. The map $x\mapsto x^{\eta F(x)}$ is eventually increasing. Hence $\Psi_r$ has at most $n^{2(k+1)\eta F(n)}=n^{F(n)/24}$ leaves. Its description therefore has length $n^{O(F(n))}=n^{o(\log\log n)}$.

On input $Q$ the algorithm writes the restriction bits in polynomial time and substitutes them into $\Psi_r$ as constants. The result is an $n$-variable formula in Paper 2's model, whose leaves are literals or constants and whose gates are arbitrary binary gates, with at most $n^{\gamma F(n)}$ leaves for $\gamma=1/24<1/12$. Paper 2's machine counts its satisfying assignments in time $2^{n-n^{1-o(1)}}$, and this count equals $\#Q$. Substitution takes time polynomial in $n^{F(n)/24}$, which is negligible. $\square$

Paper 4, Theorem 7.7, says that failure of (1) also forces $\mathsf{NTIME}[2^{N^{o(1)}}]\not\subseteq\mathsf{P/poly}$ on average. Theorem 3 adds an algorithmic consequence to the same branch. Nontrivial Circuit-#SAT with this much saving is not known unconditionally, even nonuniformly, because the trivial circuit for the counting function has size about $2^n$.

## Open questions

1. Can the depth in Theorem 1 reach $\Theta(F)$, matching Paper 1's $\mathsf{E}^{\mathsf{NP}}$ threshold corollary, without the oracle? This would need Paper 4's witness-depth bound to transfer with the full exponent rather than its square root (see the scale-transfer theorem in Paper 4, Section 4, which describes how a stronger depth bound for accepting witnesses improves the result).
2. Can Corollary 1.1 hold at all large lengths rather than on an infinite set? The infinite set comes from Paper 4's two-length construction.
3. Can Theorem 3 be made uniform? This would need formulas for $V_m$ that are constructible in time $2^{m^{o(1)}}$. It would then combine with Williams's method, but Paper 4, Theorem 7.7(2), already gives a stronger lower bound on that branch.
4. Theorem 2 reaches only width $2^{(\log\log N)^{1/2-o(1)}}$. Paper 1 reaches width $N^{1-\varepsilon}$ in $\mathsf{E}^{\mathsf{NP}}$. Can Paper 4's sampling method be run directly against branching programs?

## Credits

The imported theorems are due to the AI-generated manuscripts of the JetBrains Research Algorithms and Complexity Theory Lab, [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), which ask to be cited as lab manuscripts (`acn2026formulas`, `acn2026counting`, `acn2026ntime`). The classical inputs are Muroga (threshold weights), Wallace (carry-save addition), Spira (formula balancing) and Barrington (bounded-width branching programs). The transfer lemmas and Theorems 1–3, in the form stated here, are written for this package.

Authored by AI; not verified by humans.
