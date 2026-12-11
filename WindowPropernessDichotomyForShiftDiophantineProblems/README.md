# The window-properness dichotomy for shift Diophantine problems

**Status: informal, not independently audited.**

Every known $\Sigma^1_1$-complete Diophantine problem in our stock reduces to the same kind of system: polynomial equations that link $x_k$ and $x_{k+1}$ in an integer sequence, required at every index $k$. This covers integer sequences with the shift, Witt vectors with Frobenius in ghost coordinates, and entire functions on the lines $z_2=n$. This package classifies such systems by the real geometry of their *window correspondence* $W_S=\{(x,y):E(x,y)=0\}\to x$. It asks which algebraic conditions make the problem decidable or arithmetical, and where exactly $\Sigma^1_1$-hardness starts.

## Results

| # | Statement | Status |
|---|---|---|
| L 0.1 | Normal forms: window form, single equation, Frobenius linear of depth one. Restrictions on how the operator is used never lower the level | PROVED |
| Thm 1 | Bounded window: decidable | PROVED |
| Thm 2 | Graph of a polynomial map plus algebraic constraints: $\equiv_1$ H10$(\mathbb Z)$, $\Sigma^0_1$-complete (Noetherian stabilisation) | PROVED |
| Thm 3 | Proper window (decidable by Tarski): $\Sigma^0_2$-complete, via a self-stabilising counter machine | PROVED |
| Thm 4 | Choice recurrence: for every system, solutions meeting the non-proper locus $B_S$ only finitely often form a $\Sigma^0_2$ problem. On a $\Sigma^1_1$-complete family every solution meets $B_S$ infinitely often | PROVED |
| Thm 5 | Proper off a single bit: already $\Sigma^1_1$-complete | PROVED |
| Thm 6 | Finite integer fibres: $\Sigma^0_2$-hard and in $\Sigma^0_3$; $\Sigma^0_3$-complete if finite-fold Diophantine representations exist | PROVED / PROVED under a named open hypothesis |
| Prop 7.1 | Witt vectors with Frobenius: a natural family (ratio images of proper machine systems) is $\Sigma^0_2$-complete; all upper bounds transfer to ghost windows | PROVED |
| — | Is the syntactically ghost-proper Witt class $\Sigma^0_2$-hard? | OPEN |
| — | Linear constant-coefficient shift systems over $\mathbb Z$ (2-adic phenomena such as $(2\sigma-1)x=b$) | OPEN |

## The dichotomy

| Window class | Level |
|---|---|
| bounded | decidable |
| graph of polynomial map | $\Sigma^0_1$-complete |
| proper | $\Sigma^0_2$-complete |
| finite integer fibres | $\Sigma^0_2$ … $\Sigma^0_3$ |
| proper off one bit | $\Sigma^1_1$-complete |

Each step is forced by the previous mechanism failing. Noetherianity handles explicit dynamics. Real properness (Tarski bounds plus König) handles implicit finite correspondences after one initial unbounded choice. Integer finiteness without computable bounds costs one more quantifier. One recurring unbounded choice gives $\Sigma^1_1$. The same picture over entire functions is the growth-bound theorem (Montel compactness gives $\Sigma^0_2$, companion package). Over coefficient rings it is: finite fields and $\mathbb C$ decidable, $\mathbb Z_p$ $\Pi^0_1$-complete, $\mathbb R$ and $\mathbb Z$ $\Sigma^1_1$-complete.

## Relation to the thesis

This tests claim 1 ("unlocking algebraic machinery") from the constructive side. **Partly true, in a corrected form:** algebraic geometry is decisive, but for the *level* of a problem class, not for the answer. Properness of the window correspondence is a decidable algebraic invariant. It separates $\Sigma^0_2$ (arithmetical) from $\Sigma^1_1$ exactly, and Theorem 4 locates analytic completeness in infinitely recurring unbounded choices. Where algebra does decide solvability (bounded windows, $\mathbb C$ or finite-field coefficients), the problem is not $\Sigma^1_1$ to begin with. So compiling an analytic problem into these rings and then applying algebra can only succeed on instances that compile into the proper fragment, and those are arithmetical. For the barrier side see AlgebraicCriteriaCannotSeeAnalyticCompleteness.

## Prior art

Four-squares countdown: Pogudin–Scanlon–Wibmer (2020). Decidability over algebraically closed fields: Ovchinnikov–Pogudin–Scanlon. Uniform halting / mortality of machines: Herman; mortality of counter machines (Blondel et al.). LOOP programs: Meyer–Ritchie. Finite-fold representations: Matiyasevich. Subshifts of finite type for the bounded case. As far as we found, the classification by properness of the window correspondence, the choice-recurrence theorem and the $\Sigma^0_2$/$\Sigma^1_1$ boundary at one non-proper bit are new.

## Open questions

1. $\Sigma^0_3$-hardness of the finite-fibre class without the finite-fold hypothesis, or a $\Sigma^0_2$ upper bound (which would bear on finite-fold representations).
2. Decidability of linear constant-coefficient systems $L(\sigma)x=b$ over $\mathbb Z$.
3. Ghost-proper systems over $W(\mathbb Z)$ with $F_p$: is the class $\Sigma^0_2$-hard?
4. One-variable $\mathcal O(\mathbb C)$: no shift coupling is known to be Diophantine, so the dichotomy says nothing there.

## Credits

G. Pogudin, T. Scanlon, M. Wibmer; A. Ovchinnikov; G. T. Herman; V. Blondel and coauthors; A. R. Meyer, D. M. Ritchie; M. Minsky; Y. Matiyasevich; S. C. Kleene; J. Harrison; A. Tarski; D. König; M. Davis, H. Putnam, J. Robinson. Companion packages on Witt vectors, shift rings and entire functions (same repository); D. Ganz, Hexagon 2612.00734.

Files: [Proof.md](Proof.md).
