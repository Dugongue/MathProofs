# Compiling infinitary witness problems into ring equations

**Status: informal, not independently audited.**

The thesis under test: problems whose core obstruction is "does an infinite witness exist" compile into concrete polynomial systems over Witt vectors with Frobenius/Verschiebung and over entire functions with exponentials. This package builds the compiler for four genuinely $\Sigma^1_1$-complete families, gives the explicit equations and sizes, and locates exactly what can and cannot be compiled.

## Theorems

* **Compiler (Thm 1.2).** A *local-rule presentation* is a relation $\mathrm{Rule}(e;x,y)$, c.e. uniformly in $e$, such that instance $e$ holds iff there is an infinite sequence with consecutive terms related by $\mathrm{Rule}(e;\cdot,\cdot)$. Every such family compiles into the fixed universal equation $\mathfrak U_{k,e}$ over $W(\mathbb Z)$ (242 unknowns, one equation, degree $\le32$, modulo Jones's reported sizes) and $\Phi_{k,e}$ over $\mathcal O(\mathbb C^2)$. The instance enters only through integer coefficients. Direct compilation from a rule-specific Diophantine representation with $m$ witnesses and degree $D$ gives $m+2$ unknowns and degree $2D$ over $W(\mathbb Z)$.
* **Factorisation (Thm 1.3).** Every compiled equation is a fixed gadget applied to an ordinary integer Diophantine representation of a finite-step c.e. relation. The infinite-witness part is the same for every problem.
* **Four families, with explicit rules:**
  1. ill-foundedness of computable linear orders (rule: next term is smaller; hardness via Kleene–Brouwer, proof included);
  2. infinite cliques in computable graphs (rule: add one larger vertex adjacent to all earlier ones; hardness via comparability graphs of trees, proof included);
  3. isomorphism of computable structures (rule: back-and-forth extension of finite partial isomorphisms; hardness cited from Goncharov–Knight);
  4. infinite orbits of real algebraic correspondences on $\mathbb R^n$, i.e. global forward solutions of discrete algebraic dynamics (rule: dyadic box refinement checked by Tarski–Seidenberg; hardness from the real shift-sequence theorem). With a compact phase space the same problem is $\Pi^0_1$.
* **Compile boundary (Prop 6.1, Cor 6.2).** A family compiles into solvability iff it is $\Sigma^1_1$. $\Pi^1_1$-complete families (well-foundedness) compile only into unsolvability. $\Sigma^1_2$- or $\Pi^1_2$-hard families compile into neither.
* **Arithmetical statements (Prop 6.3).** $\Pi^0_1$ and $\Pi^0_2$ sentences (Goldbach, the $\Pi^0_1$ form of RH, twin primes) also compile into solvability over both rings. Their compiled witnesses are computable (for $\Pi^0_1$: $d_t=d_0+t$). The infinite witness is an artefact of the encoding.

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | Compiler for local-rule presentations, constant size | PROVED |
| 1.3 | Factorisation: fixed gadget ∘ integer core | PROVED |
| 2.1–2.2 | Ill-founded computable linear orders: rule, compilation, $\Sigma^1_1$-completeness | PROVED |
| 3.1–3.2 | Infinite cliques: rule, compilation, $\Sigma^1_1$-completeness | PROVED (folklore-level hardness, proof included) |
| 4.1 | Isomorphism of decidable graphs: rule and compilation | PROVED |
| 4 (hardness) | $\Sigma^1_1$-completeness of isomorphism | CITED (Goncharov–Knight 2002), not re-derived |
| 5.1–5.2 | Infinite orbits of real algebraic correspondences: $\Sigma^1_1$-complete, box-tree rule | PROVED (hardness from the real shift-sequence package) |
| 5.3 | Same problem with compact phase space: $\Pi^0_1$ | PROVED |
| 5.4 | One real quantifier over an effectively $G_\delta$ set is already $\Sigma^1_1$-complete; collapse needs closedness plus $\sigma$-compactness | PROVED (classical continued-fraction argument) |
| 6.1–6.2 | Compile boundary: exactly $\Sigma^1_1$ | PROVED |
| 6.3 | $\Pi^0_1$/$\Pi^0_2$ sentences compile with computable witnesses | PROVED |
| 6.4 | Invariant subspace problem for computable operators: $\Sigma^1_1$ form, compiles; hardness unknown | OBSERVATION / OPEN |

## Relation to the thesis

This tests **claim 1 (compiler)** and corrects it.

* *True part.* Every family whose obstruction is the existence of an infinite witness *checkable by a finite-step rule* compiles, explicitly and uniformly, with constant size. The four families above are examples.
* *Correction 1.* "Infinite witness" is not the right criterion. The criterion is membership in $\Sigma^1_1$. $\Pi^1_1$ problems, such as proving that a given computable order is well-founded, compile only as "this equation has no solution". That is the same situation as Matiyasevich's theorem gives for $\Pi^0_1$ statements over $\mathbb Z$.
* *Correction 2.* Arithmetical problems compile just as easily, with computable infinite witnesses. The compiler does not single out problems whose difficulty is infinitary.
* *Correction 3.* The examples named in the thesis, global PDE solutions and invariant subspaces, are not known to be $\Sigma^1_1$-hard. The honest $\Sigma^1_1$-complete dynamical example is the non-compact discrete algebraic one (family 4), and compactness of the phase space drops it to $\Pi^0_1$.
* *Correction 4.* By the factorisation theorem, the problem-dependent part of a compiled equation is an integer Diophantine representation of a finite-step relation. The algebraic geometry of the rings acts on a fixed gadget, the same for all problems. Whether ring invariants see anything is tested in the companion package InvariantsOfCompiledSystemsSeeOnlyArithmeticalShadows.

## Prior art

Kleene (normal form, ill-founded trees); the Kleene–Brouwer ordering (Lusin–Sierpiński, Brouwer); Goncharov–Knight (isomorphism problems, cited); Ramsey; König; Tarski–Seidenberg; Pogudin–Scanlon–Wibmer (undecidability of real difference equations); Davis–Matiyasevich–Robinson ($\Pi^0_1$ form of RH); Harel (recurring dominoes: the tiling form of the same chain mechanism). Our Σ¹₁-completeness packages for $W(\mathbb Z)$ and $\mathcal O(\mathbb C^2)$ (also D. Ganz, Hexagon 2612.00734) and ShiftCoupledSequenceRingsExactLevels. The $\Sigma^1_1$-completeness of the clique and real-orbit families is elementary given these inputs; we did not find it stated (searches December 2026).

## Open questions

1. A class of computable operators (on $\ell^1$, say) for which "has a nontrivial invariant subspace" is $\Sigma^1_1$-complete, or a proof that it is always arithmetical.
2. A continuous-time analogue of family 4: a computably presented polynomial ODE or PDE family whose global-existence problem is $\Sigma^1_1$-complete. The quantifier over initial data must range over a non-$\sigma$-compact space, or over a non-closed set (Remark 5.4).
3. A self-contained proof of $\Sigma^1_1$-hardness of isomorphism for computable graphs, with an explicit local rule on both sides.

## Credits

S. C. Kleene; L. E. J. Brouwer; S. S. Goncharov, J. F. Knight; F. P. Ramsey; D. König; A. Tarski, A. Seidenberg; G. Pogudin, T. Scanlon, M. Wibmer; M. Davis, Y. Matiyasevich, J. Robinson, H. Putnam; D. Harel.

Files: [Proof.md](Proof.md).
