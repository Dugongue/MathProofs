# Tensor Isomorphism vs. Graph Isomorphism ($\mathrm{TI} \equiv_p \mathrm{GI}$)

This directory contains a four-part mathematical investigation of the polynomial-time equivalence problem $\mathrm{TI} \equiv_p \mathrm{GI}$, combining positive reductions and quasipolynomial algorithms, unconditional structured-reduction barriers, complexity-theoretic and cryptographic separations, and an exact algebraic-combinatorial characterization of $\mathrm{GI}$ inside $\mathrm{TI}$.

## Structure

| File | Scope | Summary |
| :--- | :--- | :--- |
| [PositiveReductionsAndQP.md](PositiveReductionsAndQP.md) | Positive attack | Polynomial-time reductions to $\mathrm{GI}$ and $\mathsf{QP}$ algorithms for bounded-rank, Jennrich-identifiable, polylog-width, regular/singular pencil, centralizer-bounded matrix-code, and real/unimodular-rational monomial tensor classes, plus the minimal open frontiers F1–F3. |
| [UnconditionalReductionBarriers.md](UnconditionalReductionBarriers.md) | Unconditional barriers | Impossibility theorems ruling out automorphism-faithful, weakly homomorphic, functorial, witness-preserving ($\mathbb{Q}$), continuous/polynomial/rational ($\mathbb{C}/\mathbb{R}$), $\mathrm{FPC}$/$k$-WL, and parsimonious counting reductions $\mathrm{TI} \to \mathrm{GI}$. |
| [ComplexityAndCryptoSeparations.md](ComplexityAndCryptoSeparations.md) | Conditional separations | Exact closure laws under $\le_m^p$, $\le_T^p$, $\le_T^{\mathrm{BPP}}$ over $\mathbb{Z}, \mathbb{Q}, \mathbb{C}, \mathbb{F}_q$; $\mathsf{QP}\cap\mathsf{SPP}$ and post-quantum cryptographic (MEDS, ALTEQ, LESS, CFE, IP2S) fallout; exact $\mathrm{GI}$-completeness boundary in the $\mathrm{TI}$ subgroup hierarchy. |
| [StructuralBridgeGIInsideTI.md](StructuralBridgeGIInsideTI.md) | Algebraic bridge | Exact orbit characterization of $\mathrm{GI}_n \hookrightarrow 3\text{-}\mathrm{TI}_{n\times n\times(n+1)}$; sharp Loewy-length trichotomy for associative algebras ($c=1 \implies \mathsf{P}$, $c=2 \implies \mathrm{GI}$-complete over arbitrary $\mathbb{F}_q$, $c\ge 3 \implies \mathrm{TI}$-complete); Wedderburn-block $\mathrm{GI}$-reduction for general 3-tensors; ATWL local-adjoint obstruction. |

## Master Summary

### 1. Unconditional Impossibility for Structured Reductions
No polynomial-size reduction $f: \text{3-TI}_{n\times n\times n} \to \mathrm{GI}_N$ ($N = \mathrm{poly}(n,\log q)$) exists in any of the following models:
- **Automorphism-faithful, weakly homomorphic, or functorial over $\mathbb{F}_q$:** Impossible (even uncomputably) on 5 explicit concise full-rank families — dual-numbers ($N > q^{n-2}$), matrix multiplication $\langle k,k,k\rangle$ ($N \ge (q^{\sqrt{n}}-1)/(q-1)$), spin-factor Jordan tensors / $\mathrm{CFE}$ ($N = \Omega(q^{n-3})$), symplectic alternating 3-forms / $\mathrm{ATF}$ ($N = \Omega(q^{n-2})$), and a $\mathrm{TI}$-complete direct-sum family ($N \ge (q^{(n-1)/2}-1)/(q-1)$ pointwise).
- **Witness-preserving over $\mathbb{Q}$:** Ruled out by explicit $\{0,1,2\}$ arrowhead pairs requiring $2^{n-3}$-bit witnesses vs. $O(N\log N)$ for $\mathrm{GI}$.
- **Continuous, polynomial, or rational over $\mathbb{C}/\mathbb{R}$:** Every continuous or polynomial reduction into weighted $\mathrm{GI}_N$ (for any $N$) is constant; every rational reduction trivializes $S_N$ entrywise and collapses to strict $\mathrm{GL}_n^3$-invariants (blind to the nullcone).
- **$\mathrm{FPC}$ / $\mathrm{FO}+\mathrm{C}$ interpretations:** Cannot reduce even 1-slice $\text{3-TI}(\mathbb{F}_p)$ into any fixed-$m$-WL graph class.
- **Parsimonious counting:** Even $\#\text{3-TI}_{2\times 2\times 2}(\mathbb{F}_p) \to \#\mathrm{GI}_N$ requires $N \ge p = 2^{\Omega(\log p)}$.

### 2. Exact $\mathrm{GI}$-Complete & $\mathsf{P}/\mathsf{QP}$ Phase Boundary Inside $\mathrm{TI}$
- **Loewy-length trichotomy for associative $\mathbb{F}_q$-algebras:** $c(A)=1$ ($J=0$) $\in \mathsf{P}$; **$c(A)=2$ ($J^2=0$, arbitrary $\mathbb{F}_q$) is $\mathrm{GI}$-complete** via an explicit Galois-shift graph on $\le n$ vertices; $c(A)\ge 3$ ($J^3=0$) is $\mathrm{TI}$-complete.
- **Full regular and singular $2\times m\times n$ matrix pencils:** Deterministic $\mathsf{P}$ over $\mathbb{Q}, \mathbb{C}$ and Las Vegas $\mathsf{P}$ over every $\mathbb{F}_q$ (including characteristic 2).
- **Subgroup hierarchy:** $\mathrm{TI}_S(F)$, $\mathrm{TI}_{\pm S}(F)$ ($\mathrm{char}\neq 2$), $\mathrm{TI}_{\mathrm{Mon}}(\mathbb{F}_q)$ ($q=\mathrm{poly}(n)$), and $\mathrm{Mon}(\mathbb{R})$ on rational $d$-tensors are all **$\mathrm{GI}$-complete**; upgrading a single mode from $\mathrm{Mon}_n(\mathbb{F}_q)$ to $\mathrm{GL}_n(\mathbb{F}_q)$ crosses out of known $\mathrm{GI}$-completeness.
- **Bounded-Wedderburn-block 3-tensors:** Reduce to $\mathrm{GI}$ in $\mathrm{poly}(n, q^{c^2})$ via right-Cayley $\mathrm{GL}_d(\mathbb{F}_q)$-block gadgets.
- **Polylogarithmic-width 3-tensors & class-2 $p$-groups:** In $\mathsf{QP}$ ($\mathsf{P}$ for $m^* \le c\sqrt{\log_q n}$); Jennrich-identifiable 3-tensors are $\equiv_p \mathrm{MCE}$ ($\mathsf{P}$ for constant corank, $\mathsf{QP}$ for $O(\log r)$).

### 3. Minimal Open Frontiers
Unrestricted bit-level $\mathrm{TI} \le_p \mathrm{GI}$ remains open (a negative proof would imply $\mathsf{P} \neq \mathsf{NP}$; a positive proof would place $\mathrm{TI}(\mathbb{F}_q), \mathrm{TI}(\mathbb{Q}), \mathrm{TI}(\mathbb{C})$ and class-2 exponent-$p$ $\mathrm{GpI}$ in $\mathsf{QP}\cap\mathsf{SPP}$). The sharpest minimal open classes where $\mathrm{GI}$/Babai/ATWL stall are:
1. **F1:** Everywhere-singular $3\times n\times n$ pencils over $\mathbb{C}, \mathbb{Q}$, or large $\mathbb{F}_q$;
2. **F2:** Jennrich-identifiable binary $n\times n\times n$ tensors of rank $r = 2n$ ($\mathrm{MCE}$-complete);
3. **F3:** $n^\varepsilon \times n \times n$ 3-tensors (and class-2 $p$-groups of center rank $n^\varepsilon$) over $\mathbb{F}_2$, and local/scalar-adjoint 3-tensors with zero non-trivial orthogonal idempotents.
