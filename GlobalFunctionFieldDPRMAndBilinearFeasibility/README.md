# DPRM over global function fields, bilinear feasibility, and unconditional torsion loci

**Status: written proof, not independently audited.**

Pasten–Vidaux (arXiv:2611.31218) prove that for $q\equiv3\pmod4$ and $K$ a finite separable extension of $\mathbb F_q(t)$, $\mathbb F_q[t]$ is Diophantine in $\mathbb F_q(t)$ and in $K$, and (via Demeyer) that $K$ has the **DPRM property**: Diophantine $=$ listable over $K$. We cross this with the bilinear **master theorem** (arXiv:2612.00484) and with the morning package *UniformFunctionFieldTorsionDiophantineLocus*.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The Manin-type bilinear feasibility problem $\mathrm{QBLIN}(B_K)$ over such $K$ is **$\Sigma^0_1$-complete**, and every listable $L\subseteq\mathbb F_q[t]^n$ is a projection of a single QBLIN solution set. Sharper than the number-field master theorem: DPRM gives Diophantine $=$ listable intrinsically, no analogue of the [KP] input needed. | proved (on [PV]) |
| 2 | For each fixed non-isotrivial $A/K$: the torsion locus is Diophantine, and "$A(K)$ infinite" is a $\Sigma^0_1$ condition — **unconditionally** (no uniform torsion bound). Complements the morning result, which was uniform-across-family but conditional on an unaudited bound. | proved (on [PV]) |
| 3 | Placement: finite constants $\mathbb F_q\Rightarrow$ $\Sigma^0_1$-complete; the analytic one-variable rings over $\mathbb C$ are decidable (companion project); $\mathbb C(t)$ itself open. The constant field's arithmetic is the lever. | assembled |

Everything is CONDITIONAL on [PV] being correct (refereed-track, used as a cited input); nothing makes H10$(K)$ decidable — it is maximally undecidable.

## Open questions

1. Least-complexity $\Sigma^0_1$-complete QBLIN instance over $\mathbb F_q(t)$.
2. Can DPRM remove the uniform-torsion-bound conditionality of the morning result across a whole family?
3. $q\equiv1\pmod4$ / inseparable cases.
4. Decidability of the existential theory of $\mathbb C(t)$ (the open middle).

## Update (December 2026, after Goel, hexagon:2612.04094)

- Results 1–2 now hold for **every** global function field $K$ (all $q$, including $q\equiv1\pmod4$), since Goel's Theorem C gives the DPRM property for every global function field; open question 3 is closed.
- Row 3 is incomplete: the lever is the characteristic together with the parameter, not finite versus algebraically closed constants. With the parameter $t$, $\overline{\mathbb F}_p(C)$ is also $\Sigma^0_1$-complete (Goel, Theorem D); without parameters the existential theory of $\overline{\mathbb F}_p(C)$ is decidable. See *FunctionFieldHilbertTenthFrontierAfterGoel*.
- Open question 4 should read: H10 of $\mathbb C(t)$ **with coefficients in $\mathbb Z[t]$** (the parameter-free existential theory of $\mathbb C(t)$ is decidable).

See `Proof.md` for proofs and cited inputs.

## Credits

Pasten–Vidaux (arXiv:2611.31218) and Demeyer (DPRM); Pheidas and successors; Lang–Néron; the bilinear master theorem (arXiv:2612.00484) and the companion package *UniformFunctionFieldTorsionDiophantineLocus* (this repository).
