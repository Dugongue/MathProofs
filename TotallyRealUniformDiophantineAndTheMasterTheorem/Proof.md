# A uniform degree-four Diophantine model of $\mathbb Z$ over totally real fields, and the master theorem across subring lattices: proofs

**Status: written proof, not independently audited.**

## Conventions

$K$ is a totally real number field of degree $d$ with ring of integers $O_K$. For a finite set $S$ of finite places, $O_{K,S}$ is the ring of $S$-integers. A *subring* of $K$ always contains $1$ (hence $\mathbb Z$). "$\mathbb Z$ is Diophantine in $R$" means parameter-free existential definability of $\mathbb Z\subseteq R$ by an integer-coefficient system. H10$(R)$ is the solvability problem in $R$.

## Cited inputs

* **[BB]** M. Bhargava, A. Burungale, *Hilbert's tenth problem over totally real number fields*, arXiv:2612.08971v1. Read at source. $\mathbb Z$ is a Diophantine subset of **any** totally real number field $K$; more precisely there is a polynomial $P_K$ of **total degree at most four** with integer coefficients whose $K$-solutions have exactly the integers as first coordinate, and — crucially — **for fixed $K$ the same polynomial $P_K$ works over every subring of $K$ containing $1$**. Hence H10 is undecidable over each such ring. (An abc-conditional strengthening is also stated.)
* **[De]** J. Denef, *Hilbert's tenth problem for quadratic rings* / *Diophantine sets over algebraic integer rings*, 1975–80: H10$(O_K)$ is undecidable for every totally real $K$ (classical, via a Pell equation; gives undecidability over $O_K$ but not a *field-level* or *degree-$4$ uniform* model).
* **[M]** The bilinear **master theorem**, arXiv:2612.00484, Theorem A and Theorem C. (A) every polynomial system over a ring $R$ with structure tensor $B$ compiles into a finite **bilinear** system $\sum_k a_k B(x_{\alpha(k)},y_{\beta(k)})=c$, with a number of auxiliary unknowns and multiplication terms linear in the straight-line length of the system. (C) for a number field $K$, $\mathrm{QBLIN}(B_K)\equiv_m \mathrm{H10}_{\mathbb Z}(O_K)$, and Manin-type solvability is equivalent to undecidability of H10$(O_K)$ over all number fields.
* **[PV]** H. Pasten, X. Vidaux, *On Hilbert's tenth problem for number fields*, arXiv:2611.24748; A. Kozachinskiy, H. Pasten, X. Vidaux, *Why should $\mathbb Z$ be Diophantine in $\mathbb Q$?*, arXiv:2611.17124. Conditional (abc + rank) Diophantine definitions of $\mathbb Z$ in number fields.

## 0. Question

[M] equates the geometric (Manin-type) decision problem with H10$(O_K)$, field by field. [BB] supplies, for totally real $K$, a *single degree-$\le4$ polynomial uniform across the subring lattice of $K$*. Does this make the geometric decision problem **uniform** over a family of rings? We determine exactly how far the uniformity reaches.

## 1. Theorem 1: uniform bilinear hardness across the subring lattice of a fixed totally real field

**Theorem 1.** Fix a totally real number field $K$. There is a single bilinear template $\mathcal B_K$ — a finite bilinear system in the structure tensor variable — such that for **every** ring $R$ with $\mathbb Z\subseteq R\subseteq K$ (in particular every $O_{K,S}$ and $O_K$ itself), the instantiation $\mathcal B_K$ over the multiplication of $R$ realises an undecidable solvability problem. The reduction from H10$(\mathbb Z)$ is one and the same for all such $R$.

*Proof.* By [BB] there is one integer polynomial $P_K(x,y_1,\dots,y_m)$ of total degree $\le4$ with
$$ x\in\mathbb Z \iff \exists\,y_1,\dots,y_m\in R\ \ P_K(x,y_1,\dots,y_m)=0 \qquad\text{for every }R,\ \mathbb Z\subseteq R\subseteq K. $$
Given any integer polynomial system $\mathbf F=0$ (an instance of H10$(\mathbb Z)$), form the system over $R$
$$ \mathbf F(x_1,\dots,x_n)=0,\qquad P_K(x_i,\bar y^{(i)})=0\ (1\le i\le n), $$
whose unknowns range over $R$. The $P_K$-clauses force each $x_i\in\mathbb Z$; then $\mathbf F=0$ is solvable over $R$ iff it is solvable over $\mathbb Z$. Thus $\mathbf F$ is a yes-instance of H10$(\mathbb Z)$ iff the displayed system is solvable in $R$. This is one reduction, with the same $P_K$, for every $R$ in the lattice; since H10$(\mathbb Z)$ is undecidable (DPRM), H10$(R)$ is undecidable for all such $R$.

Now compile to bilinear form. $R$ is a subring of $K$, so it carries the multiplication of $K$; choose a $\mathbb Z$-module generating set and let $B_R$ be the resulting structure tensor (for $O_{K,S}$ a finite basis of $O_K$ together with the inverted $S$-uniformisers). By [M, Thm A], the integer-coefficient system above (of total degree $\le4$ in $O(n+nm)$ unknowns) compiles into a finite bilinear system $\mathcal B_K$ in $B_R$ with $O(n+nm)$ auxiliary unknowns and multiplication terms, the compilation depending only on the *shape* of the system (degrees, monomial supports), not on $R$. Hence $\mathcal B_K$ is a single template; instantiated by $B_R$ it is solvable iff $\mathbf F$ is solvable over $\mathbb Z$. $\square$

**Corollary 1.1.** Via [M, Thm C] the Manin-type (QBLIN) decision problem over the structure tensor of $R$ is undecidable, uniformly, for every $R$ with $\mathbb Z\subseteq R\subseteq K$: a *single* geometric hard instance, parametrised by the structure tensor, covers the whole subring lattice of each totally real $K$. In particular the equivalence [M, Thm C], stated for $O_K$, extends to every $S$-integer ring $O_{K,S}$ with no new arithmetic input, by the subring-uniformity of [BB].

## 2. Theorem 2: the uniformity does not cross between totally real fields

**Theorem 2.** The polynomial $P_K$ of [BB], and therefore the bilinear template $\mathcal B_K$ of Theorem 1, depends on $K$. There is no claim — in [BB] or here — of a single polynomial, or a single bilinear template, valid over **all** totally real number fields simultaneously. Concretely, the uniformity of Theorem 1 is *intra-$K$* (down the subring lattice of one field) and not *inter-$K$* (across the family of totally real fields).

*Proof / discussion.* [BB] proves one $P_K$ per $K$; its construction is tied to $K$ (the Diophantine model of $\mathbb Z$ uses data over $K$ — in the totally real case a Pell/norm unit of $O_K$, whose fundamental solution and discriminant depend on $K$). The subring-uniformity it proves is the statement that, once $K$ is fixed, enlarging or shrinking $R$ inside $K$ does not change the model: the witnesses $\bar y$ for $x\in\mathbb Z$ can be taken in $\mathbb Z\subseteq R$, and the constraint $x\in\mathbb Z$ is cut out by the same equation. This is a statement about the lattice below $K$, with the field-level data of $K$ held fixed; it gives no map of parameters across different $K$. A single inter-$K$ polynomial would amount to a Diophantine definition of $\mathbb Z$ in the field $\mathbb Q^{\mathrm{tr}}$ of *all* totally real numbers by one finite system — a strictly stronger statement not established by [BB]. $\square$

**Remark 2.1.** This matches the first-order/existential contrast recorded in the companion note *AbelianIntegerRingsFirstOrderVersusDiophantine*: Mazur–Rubin–Shlapentokh give **one first-order formula** defining $\mathbb Z$ across the *whole* totally real abelian tower, whereas on the **existential** side [BB] gives one polynomial **per field**. Uniformity across the family is available first-order, not (yet) existentially.

## 3. Theorem 3: conditional inter-field uniformity under abc

**Theorem 3.** Assume the abc conjecture holds uniformly over a family $\mathcal F$ of number fields together with the elliptic-curve rank hypothesis of [PV] (an $E/\mathbb Q$ with $0<\mathrm{rank}\,E(\mathbb Q)=\mathrm{rank}\,E(K)$ for each $K\in\mathcal F$). Then $\mathbb Z$ is Diophantine in each $K\in\mathcal F$ by the [PV] model, and if the data ($E$, the defining system) can be taken **independent of $K\in\mathcal F$**, the bilinear template becomes uniform across $\mathcal F$: one $\mathcal B$ instantiated by $B_R$ is undecidable for every $R\subseteq K$, $K\in\mathcal F$.

*Proof.* [PV] gives, under abc$/K$ and the rank hypothesis, an integer system defining $\mathbb Z$ in $K$ built from a fixed $E/\mathbb Q$ and the division/height machinery over $K$. If $E$ and the system are the same for all $K\in\mathcal F$ (e.g. $\mathcal F$ a set of fields over which one fixed positive-rank $E/\mathbb Q$ keeps its rank — a condition [PV] isolate for quadratic $K$ via Zywina's curves), the reduction of Theorem 1 uses one polynomial across $\mathcal F$, and the [M, Thm A] compilation — shape-only — yields one bilinear template. $\square$

**Caveat.** The hypothesis "data independent of $K$" is exactly what is not known unconditionally; [BB]'s unconditional totally real model is *not* of this inter-field-uniform type (Theorem 2). So Theorem 3 is a conditional route to the inter-field uniformity that Theorem 2 shows is missing unconditionally.

## 4. Net effect on the master picture

* **Unconditional, totally real:** the master equivalence [M, Thm C] holds over $O_K$ (Denef/[BB]) and, by Corollary 1.1, extends uniformly to the entire subring lattice $\{\,R:\mathbb Z\subseteq R\subseteq K\,\}$ via one degree-$\le4$ reduction — a genuine strengthening of "field by field" to "lattice by lattice, one instance per lattice."
* **The boundary:** uniformity stops at the field. Inter-field uniformity over totally real number fields is open unconditionally and conditional on abc + rank (Theorem 3).
* **Scope protection:** none of this changes the *statement* of [M, Thm C] (number fields, existential); [BB] makes the reduction explicit and uniform-down-the-lattice, nothing more.

## Open questions

1. Is there one integer polynomial defining $\mathbb Z$ over **every** totally real number field simultaneously (inter-field uniformity), unconditionally? Equivalently, is $\mathbb Z$ Diophantine in $\mathbb Q^{\mathrm{tr}}$ by a finite system?
2. Can the degree-$\le4$ bound of [BB] be matched by a bounded **bilinear** complexity (fixed number of multiplication gates) uniformly over the subring lattice, giving a bounded geometric hard instance?
3. Does the abc-conditional [PV] data admit a single $E/\mathbb Q$ working across an infinite family of totally real $K$ (Theorem 3's hypothesis)?

## Credits

* M. Bhargava, A. Burungale, "Hilbert's tenth problem over totally real number fields", arXiv:2612.08971.
* H. Pasten, X. Vidaux, "On Hilbert's tenth problem for number fields", arXiv:2611.24748; A. Kozachinskiy, H. Pasten, X. Vidaux, "Why should $\mathbb Z$ be Diophantine in $\mathbb Q$?", arXiv:2611.17124.
* J. Denef (classical undecidability of H10 over totally real $O_K$).
* The bilinear master theorem, arXiv:2612.00484 (companion work in this repository).
