# DPRM over global function fields, bilinear feasibility, and unconditional torsion loci: proofs

**Status: written proof, not independently audited.**

## Conventions

$q\equiv 3\pmod 4$ is a prime power; $\mathbb F_q(t)$ the rational function field; $K$ a finite **separable** extension of $\mathbb F_q(t)$ with constant field $\mathbb F_q$. "Diophantine over $K$" means parameter-free existential definability by a system with coefficients in $\mathbb F_q[t]$ (equivalently in $K$). "Listable" = recursively enumerable in a fixed computable presentation of $K$. H10$(K)$ is the solvability problem over $K$; it is $\Sigma^0_1$ for any computably presented $K$ (search tuples).

## Cited inputs

* **[PV]** H. Pasten, X. Vidaux, *Diophantine sets over global function fields*, arXiv:2611.31218v1. Read at source. For $q\equiv3\pmod4$ and $K/\mathbb F_q(t)$ finite separable: (i) $\mathbb F_q[t]$ is **Diophantine** in $\mathbb F_q(t)$; (ii) $\mathbb F_q(t)$ is **Diophantine** in $K$; (iii) deducing from work of **Demeyer** that $K$ has the **DPRM property**: the Diophantine subsets of $K$ are exactly the listable subsets.
* **[Ph]** T. Pheidas and successors (Videla, Eisenträger, Shlapentokh): H10$(\mathbb F_q(t))$ is undecidable. Used as context; superseded in strength by [PV]+Demeyer, which give $\Sigma^0_1$-completeness.
* **[M]** The bilinear **master theorem**, arXiv:2612.00484, Theorem A (ring-agnostic compilation of any polynomial system into a finite bilinear system in the ring's structure tensor, with auxiliary count linear in straight-line length) and Theorem C (number-field form of the correspondence QBLIN $\equiv$ H10).
* **[UTB-pkg]** The companion repository package *UniformFunctionFieldTorsionDiophantineLocus* (this project), which made the torsion locus of abelian varieties over $\mathbb F_q(T)$ uniformly Diophantine **conditional** on an unaudited uniform torsion bound (UTB).
* **[LN]** Lang–Néron: for a non-isotrivial abelian variety $A/K$, $A(K)$ is finitely generated; in particular $A(K)_{\mathrm{tors}}$ is finite and computable.

## 0. Aim

Transport the master-theorem picture to positive characteristic and settle, unconditionally over the [PV] fields, a locus the morning run could only reach conditionally.

## 1. Theorem 1: the function-field master correspondence is $\Sigma^0_1$-complete (DPRM-sharp)

**Theorem 1.** Let $q\equiv3\pmod4$ and $K/\mathbb F_q(t)$ finite separable, with $B_K$ the structure tensor of $K$ as an $\mathbb F_q(t)$-algebra on a basis (together with the structure tensor of $\mathbb F_q(t)/\mathbb F_q$ marking $\mathbb F_q[t]$). Then the bilinear feasibility problem $\mathrm{QBLIN}(B_K)$ — solvability of finite systems $\sum_k a_k B_K(x_{\alpha(k)},y_{\beta(k)})=c$ over $K$ — is **$\Sigma^0_1$-complete** (many-one equivalent to the halting problem). Moreover every listable $L\subseteq\mathbb F_q[t]^n$ is the first-$n$-coordinate projection of the solution set of a single QBLIN instance.

*Proof.* ($\in\Sigma^0_1$.) $K$ is computably presented and QBLIN solvability is an existential search over $K$-tuples, so it is $\Sigma^0_1$.

($\Sigma^0_1$-hard, and the projection claim.) Let $L\subseteq\mathbb F_q[t]^n$ be listable. By [PV](iii) (DPRM over $K$) and [PV](i) ($\mathbb F_q[t]$ Diophantine in $\mathbb F_q(t)$, hence — with [PV](ii) — in $K$), $L$ is Diophantine over $K$: there is an integer/$\mathbb F_q[t]$-coefficient system $\mathbf F(\bar x,\bar y)=0$ with
$$ \bar a\in L \iff \exists\,\bar y\in K\ \mathbf F(\bar a,\bar y)=0 \ \wedge\ \textstyle\bigwedge_i \big(a_i\in\mathbb F_q[t]\big), $$
the membership $a_i\in\mathbb F_q[t]$ itself cut out Diophantinely over $K$. Now apply [M, Thm A]: the system $\mathbf F$ over $K$ (polynomials in the ring $K$ with structure tensor $B_K$) compiles into a finite bilinear system in $B_K$, with auxiliary unknowns linear in the straight-line length of $\mathbf F$, preserving the solution set under projection. Taking $L$ to be a $\Sigma^0_1$-complete set (e.g. a listable but non-recursive set of polynomials, which exists by DPRM) yields a many-one reduction from the halting problem to $\mathrm{QBLIN}(B_K)$. The projection statement is the compilation applied to arbitrary listable $L$. $\square$

**Remark 1.1 (why this is sharper than [M, Thm C]).** Over number fields the master correspondence reaches undecidability of H10$(O_K)$ *via* the external input [KP] (that $\mathbb Z$ is Diophantine in $O_K$). Over these function fields, DPRM gives the **identity** Diophantine $=$ listable intrinsically, so the correspondence is not merely "undecidable" but an exact $\Sigma^0_1$-completeness with a Davis-type normal form, with no analogue of [KP] needed — the marked subring $\mathbb F_q[t]$ is Diophantine by [PV] directly.

## 2. Theorem 2: unconditional torsion loci over the DPRM function fields

The morning package [UTB-pkg] made torsion loci uniformly Diophantine over $\mathbb F_q(T)$ **conditional** on the uniform torsion bound (UTB). Over the [PV] fields we remove the conditionality for each fixed abelian variety.

**Theorem 2.** Let $q\equiv3\pmod4$, $K/\mathbb F_q(t)$ finite separable, $A/K$ a non-isotrivial abelian variety. Then, **unconditionally**:

1. The torsion locus $\{P\in A(K): P\in A(K)_{\mathrm{tors}}\}$ is Diophantine over $K$.
2. The infinitude predicate "$A(K)$ is infinite" (equivalently $\mathrm{rank}\,A(K)>0$) is a Diophantine ($\Sigma^0_1$) condition in the coefficients of $A$'s defining data.

*Proof.* (1) By [LN], $A(K)_{\mathrm{tors}}$ is finite and computable: $\{Q_1,\dots,Q_r\}$. A finite, explicitly computable subset of $K$-points is decidable, hence listable, hence — by DPRM [PV](iii) — Diophantine over $K$. Concretely $P\in A(K)_{\mathrm{tors}}\iff\bigvee_{i} P=Q_i$, a finite disjunction of equalities, already visibly Diophantine; DPRM is what guarantees no larger search is needed even when $r$ is only known via the computation. (2) $A(K)$ is the $K$-point set of $A$'s defining equations, Diophantine over $K$. "Infinite" $\iff$ "$\exists P\in A(K):\ \bigwedge_i P\neq Q_i$", i.e. there is a non-torsion point; disequality $P\neq Q_i$ is Diophantine over the field $K$ (invert a nonzero coordinate difference). This is an existential ($\Sigma^0_1$) condition. $\square$

**Remark 2.1 (complementarity with the morning result).** [UTB-pkg] is *uniform across a family* $\{A_s\}$ but *conditional* on (UTB); Theorem 2 is *unconditional* but *per fixed $A$* and does not supply a single multiplier working across the family. Together: for the [PV] fields, torsion-detection needs no unproven bound (Theorem 2), while uniformity across a varying family still rests on (UTB) or on an explicit uniform exponent. Neither makes H10$(K)$ decidable — it is $\Sigma^0_1$-complete (Theorem 1).

## 3. Theorem 3: the constant field is the lever (contrast with characteristic zero)

**Theorem 3 (placement).** For one-variable function objects the decidability of the existential theory is governed by the arithmetic of the constant field:
* **Finite constants $\mathbb F_q$ ($q\equiv3\bmod4$):** H10$(K)$ is $\Sigma^0_1$-**complete** and Diophantine $=$ listable (Theorem 1 / [PV]).
* **Algebraically closed constants $\mathbb C$:** the existential theory of the field $\mathbb C(t)$ is a **famous open problem**; but the one-variable *analytic/continuous* function rings $C(\mathbb C,\mathbb C),\,C^\infty(\mathbb C),\,C^\omega(\mathbb C)$ have **decidable** H10 (companion project *manin-hilbert-open*: fibration/normalisation methods, free fundamental group).

Thus the same geometric "one variable over a field of functions" sits at opposite ends — maximal undecidability over $\mathbb F_q$, decidability for the analytic rings over $\mathbb C$ — the finite vs. algebraically-closed constant field being the dividing line. (The field $\mathbb C(t)$ itself remains the open middle.)

*Proof.* Assembled from Theorem 1, [PV], and the cited companion results; no new argument. $\square$

## Open questions

1. The explicit $\Sigma^0_1$-complete QBLIN instance over $\mathbb F_q(t)$ of least bilinear complexity (fewest multiplication gates).
2. Does DPRM over $K$ give an unconditional, *uniform-across-family* torsion locus (removing (UTB) entirely), via a DPRM-definable uniform bound $B(q,g)$?
3. $q\equiv1\pmod4$ and inseparable/imperfect-constant cases: does the correspondence of Theorem 1 persist outside the [PV] hypotheses?
4. Decidability of the existential theory of $\mathbb C(t)$ (the open middle of Theorem 3).

## Credits

* H. Pasten, X. Vidaux, "Diophantine sets over global function fields", arXiv:2611.31218 (DPRM over $K$, and $\mathbb F_q[t]$ Diophantine in $\mathbb F_q(t)$ Diophantine in $K$); and the work of Demeyer invoked there for DPRM.
* T. Pheidas and successors (undecidability of H10 over function fields).
* S. Lang, A. Néron (finite generation of $A(K)$ over function fields).
* The bilinear master theorem, arXiv:2612.00484, and the companion package *UniformFunctionFieldTorsionDiophantineLocus* (this repository).
