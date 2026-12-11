# Proofs

**Status: written proof, not independently audited.**

## 0. Conventions and named inputs

A *unit-distance graph* (UDG) in a set $X\subseteq\mathbb R^d$ is a graph whose vertices are distinct points of $X$ and whose edges join points at Euclidean distance $1$; non-adjacent pairs may also be at distance $1$. For a subfield $F\subseteq\mathbb R$, $\chi(F^d)$ is the chromatic number of the graph on $F^d$ joining points at distance $1$. For a graph $G$, $\chi(G)$ is its chromatic number. Write $N_k(d)$ for the least number of vertices of a finite UDG in $\mathbb R^d$ with chromatic number $\ge k$ (if one exists), and $N_k=N_k(2)$.

"$\Sigma^0_1$", "$\Pi^0_1$" refer to sentences of first-order arithmetic; "uniformly" means the sentence is produced by a computable map from the parameters. $F_\alpha$ is the fast-growing hierarchy with the standard fundamental sequences below $\varepsilon_0$ (Wainer), and $H_\alpha$ the Hardy hierarchy.

Named inputs (each is used only where stated):

* **(OAI)** The Euclidean plane is not $5$-colourable, so $\chi(\mathbb R^2)\ge 6$. This is the result of OpenAI (2026) cited as [openai2026] in Glazer's `hadwiger-nelson-tree3` manuscript. Used in §3, §4, §6.
* **(G1)** Glazer's Theorem 8.5: there is a $6$-chromatic UDG $G'\subset\mathbb R_{\rm alg}^2$ with $|V(G')|$, every coordinate degree and every minimal-polynomial height $<\mathrm{TREE}(3)$. Used in Corollary 4.2 and in §6.
* **(G2)** Glazer's Theorem 8.1: the $\Sigma^0_1$ sentence $\exists u\,I(u)$ (a $6$-chromatic UDG exists, with explicit codes) is provable in $\mathsf{ACA}_0$ + bar induction along $(\mathbb N,<)$ for $\Pi^1_2$ formulas; his Theorems 1.3 and 8.5: the extraction runs through a descending sequence of ordinal notations below $\varphi_2(0)$ under primitive-recursive norm control. Used in §5.
* **(U)** Our earlier result (package OneillCrossovers, file UnitDistance.md, building on O'Neill, Kirkby and coauthors): every UDG in $\mathbb R^2$ with at most $245{,}590$ edges is $6$-colourable. Used in §6.

Classical results used: de Bruijn–Erdős (1951); Tarski's decision procedure and transfer for real closed fields; the sampling theorem of real algebraic geometry (Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Ch. 13); Woodall (1973), Benda–Perles (2000), Madore (arXiv:1509.07023) for rational and quadratic values; Larman–Rogers (1972) and Frankl–Wilson (1981) for $\mathbb R^d$; Gentzen and Wainer for the provably total functions of $\mathsf{PA}$; Rathjen–Weiermann (1993) for Kruskal's theorem in $\mathsf{ACA}_0+\Pi^1_2\text{-}\mathsf{BI}$; the ordinal $\varepsilon_{\varepsilon_0}$ of $\mathsf{ACA}$; Cichoń and Buchholz–Cichoń–Weiermann (1994) for controlled descending sequences.

## 1. Arithmetical classification

**Lemma 1.1 (realizability is decidable).** For fixed $d$, the set of finite graphs $G$ that are UDGs in $\mathbb R^d$ (up to isomorphism) is primitive recursive, uniformly in $d$.

*Proof.* $G$ with vertex set $\{1,\dots,n\}$ is realizable iff the existential sentence
$$\exists x_1,\dots,x_n\in\mathbb R^d\ \Bigl[\ \bigwedge_{ij\in E}\|x_i-x_j\|^2=1\ \wedge\ \bigwedge_{i<j}\exists z_{ij}\ z_{ij}\,\|x_i-x_j\|^2=1\ \Bigr]$$
holds in $(\mathbb R,+,\cdot,0,1)$. The sentence is computed from $(G,d)$, and the existential theory of the reals is decidable by a primitive-recursive procedure (Tarski; in fact in polynomial space). $\square$

**Lemma 1.2 (computable fields).** Let $F$ be a computable field with decidable equality, with a computable embedding into $\mathbb R$ (for instance $\mathbb Q$, a number field given by a minimal polynomial and an isolating interval, or $\mathbb R_{\rm alg}$). Then the unit-distance relation on $F^d$ is decidable and the finite subsets of $F^d$ are computably enumerable, uniformly in $d$ and the presentation.

*Proof.* $\|x-y\|^2=1$ is an equation in $F$, decided by computing the left side and testing equality. Finite subsets of $F^d$ are enumerated from an enumeration of $F$. $\square$

**Theorem 1.3 (classification).** Uniformly in $d,k\ge1$:

1. "$\chi(\mathbb R^d)\ge k$" is equivalent in $\mathsf{ZFC}$ to a $\Sigma^0_1$ sentence, and "$\chi(\mathbb R^d)\le k$" to a $\Pi^0_1$ sentence.
2. The same holds for $\chi(F^d)$, uniformly in a presentation of $F$ as in Lemma 1.2.
3. For a computable $f\colon\mathbb N\to\mathbb N$, "$\forall d\ \chi(\mathbb R^d)\le f(d)$" is $\Pi^0_1$ and "$\forall d\ \chi(\mathbb R^d)\ge f(d)$" is $\Pi^0_2$.
4. The function $d\mapsto\chi(\mathbb R^d)$ is the pointwise limit of a computable function $c(d,s)$ that is nondecreasing in $s$ (it is left-c.e.); in particular it is computable from $0'$. The same holds for $(F,d)\mapsto\chi(F^d)$ over presentations as in Lemma 1.2.
5. For each numeral $b$, the statement "$N_k(d)\le b$" is decidable, by a primitive-recursive procedure in $(k,d,b)$.

*Proof.* (1) By de Bruijn–Erdős, $\chi(\mathbb R^d)\ge k$ iff some finite subgraph has chromatic number $\ge k$, iff some finite realizable graph $G$ has $\chi(G)\ge k$ (a realization of $G$ is a subgraph of the induced graph on its points, and conversely the induced graph on finitely many points is realizable). By Lemma 1.1 and the decidability of $\chi(G)\ge k$ for finite $G$, the latter is $\exists G\,R(G)$ with $R$ primitive recursive, hence $\Sigma^0_1$. The statement "$\chi\le k$" is the negation of "$\chi\ge k+1$". (2) Same argument with Lemma 1.2 in place of Lemma 1.1; $F^d$ is countable, so de Bruijn–Erdős needs only König's lemma. (3) Immediate from (1) and uniformity. (4) Let $c(d,s)$ be the largest $\chi(G)$ over the first $s$ graphs in a fixed enumeration that pass the test of Lemma 1.1; by (1) it converges upward to $\chi(\mathbb R^d)$, which is finite by Larman–Rogers. (5) Check each of the finitely many graphs on at most $b$ vertices. $\square$

Item 1 for $d=2$ is row 13 of our census package ArithmeticalCensusOfFamousOpenProblems; items 2–5 extend it.

**Theorem 1.4 (one number field suffices).** For every $d$, $\chi(\mathbb R^d)=\chi(\mathbb R_{\rm alg}^d)=\max_K\chi(K^d)$, the maximum over real number fields $K\subset\mathbb R$, and it is attained.

*Proof.* $\mathbb R_{\rm alg}$ is an elementary substructure of $\mathbb R$ as a real closed field, so every finite UDG realizable in $\mathbb R^d$ is realizable in $\mathbb R_{\rm alg}^d$ (the realizability sentence of Lemma 1.1 has no parameters). Its finitely many coordinates generate a real number field $K$, so it is realizable in $K^d$. By de Bruijn–Erdős, $\chi(\mathbb R^d)$ is the supremum of $\chi(G)$ over finite realizable $G$, hence $\le\sup_K\chi(K^d)\le\chi(\mathbb R^d)$. The value is finite (at most $(3+o(1))^d$ by Larman–Rogers), so the supremum of these integers is attained by a single finite graph and its field. $\square$

**Known values.** $\chi(\mathbb Q^2)=\chi(\mathbb Q^3)=2$ and $\chi(\mathbb Q^4)=4$ (Woodall; Benda–Perles). $\chi(\mathbb Q(\sqrt2)^2)=2$, $\chi(\mathbb Q(\sqrt3)^2)=\chi(\mathbb Q(\sqrt7)^2)=3$ and $4\le\chi(\mathbb Q(\sqrt3,\sqrt{11})^2)\le5$ (Madore, arXiv:1509.07023). So the $\mathbb Q$-point and $\mathbb Q(\sqrt3)$-point versions are settled, and the classification above is only needed for $\mathbb R^2$, for larger fields, and for $d\ge5$.

## 2. Choice

**Proposition 2.1.** (i) "$\chi(\mathbb R^d)\ge k$" in its $\Sigma^0_1$ form is absolute between transitive models of $\mathsf{ZF}$ and implies $\chi(\mathbb R^d)\ge k$ in $\mathsf{ZF}$ without choice. (ii) $\mathsf{ZF}\vdash\chi(\mathbb R^2)\le7$. (iii) The equivalence of "$\chi(\mathbb R^2)\le6$" with its $\Pi^0_1$ form uses de Bruijn–Erdős for the uncountable graph on $\mathbb R^2$, which needs a choice principle. The $\Pi^0_1$ form is equivalent in $\mathsf{ZF}$ to $\chi(\mathbb R_{\rm alg}^2)\le6$.

*Proof.* (i) $\Sigma^0_1$ sentences are absolute; a finite non-$(k-1)$-colourable subgraph rules out every $(k-1)$-colouring with no choice. (ii) The colouring by half-open hexagons of side $a$ with $1/(\sqrt{21}-2)<a<1/2$, in the standard $7$-periodic pattern, is explicitly definable. A hexagon has diameter $2a<1$, and same-coloured hexagons have centres $\sqrt{21}\,a$ apart, so they are at distance $\ge(\sqrt{21}-2)a>1$. (iii) $\mathbb R_{\rm alg}^2$ is countable with a definable enumeration, so compactness for it is König's lemma, provable in $\mathsf{ZF}$. $\square$

So with (OAI), $6\le\chi(\mathbb R^2)\le7$ holds in $\mathsf{ZF}$. Whether the $\Pi^0_1$ form, if true, gives $\chi(\mathbb R^2)=6$ without choice is the Shelah–Soifer phenomenon and is not settled here.

## 3. Provability consequences

Let $\pi_6$ be the $\Pi^0_1$ sentence "every finite UDG in $\mathbb R^2$ is $6$-colourable" and $\sigma_6$ the $\Sigma^0_1$ sentence "some finite UDG in $\mathbb R^2$ has $\chi\ge6$".

**Theorem 3.1.** Assume (OAI). Then:

1. $\sigma_6$ is provable in Robinson's $\mathsf Q$. So are all true sentences "$N_6\le b$" for numerals $b$.
2. In $\mathsf{ZFC}$, $\chi(\mathbb R^2)=6\iff\pi_6$ and $\chi(\mathbb R^2)=7\iff\neg\pi_6$. The Hadwiger–Nelson problem is now a single $\Pi^0_1$ question.
3. If $\chi(\mathbb R^2)=7$ then $\mathsf Q\vdash\neg\pi_6$. If $\pi_6$ is independent of some $\Sigma^0_1$-sound $T\supseteq\mathsf Q$ (for example $\mathsf{ZFC}$, granted its $\Sigma^0_1$-soundness), then $\chi(\mathbb R^2)=6$.
4. $\pi_6$ is equivalent over $\mathsf{PA}$ to the non-halting of an explicit Turing machine.

*Proof.* (1) $\Sigma^0_1$-completeness of $\mathsf Q$; "$N_6\le b$" is a true $\Sigma^0_1$ sentence when it holds. (2) Theorem 1.3(1), (OAI) and $\chi\le7$. (3) If $\neg\pi_6$ holds, it is a true $\Sigma^0_1$ sentence, provable in $\mathsf Q$. If $T$ proves neither $\pi_6$ nor $\neg\pi_6$, then $\neg\pi_6$ is not true, since true $\Sigma^0_1$ sentences are $T$-provable. (4) Search for a realizable graph with $\chi\ge7$ using Lemma 1.1. $\square$

**Remark 3.2 (what "$\mathsf{ATR}_0\vdash\sigma_6$" measures).** Item 1 shows that any theory containing $\mathsf Q$ proves $\sigma_6$, so Glazer's calibration "$\mathsf{ATR}_0\vdash\sigma_6$" (his Theorem 8.7(i)) says nothing about strength on its own. Strength becomes meaningful only for *proof length* or for *uniform* ($\Pi^0_2$) families. §5 makes this quantitative: what matters is the function $W_T$ below.

## 4. Fields of definition

**Theorem 4.1.** There is an absolute constant $C$ such that, if a finite UDG in $\mathbb R^2$ with $\chi\ge k$ has $n$ vertices, then one exists with $n$ vertices inside $K^2$ for a real number field $K=\mathbb Q(\theta)$ with $[K : \mathbb Q]\le C^{\,n}$. Equivalently, $\chi(K^2)\ge k$ for such a $K$.

*Proof.* Let $G$ be the graph. Its realization space is the basic semialgebraic set $S\subseteq\mathbb R^{2n}$ given by $p_e=0$ ($e\in E$) and $q_{ij}>0$ ($i<j$), where $p_e=\|x_i-x_j\|^2-1$ and $q_{ij}=\|x_i-x_j\|^2$. All polynomials have degree $\le2$, integer coefficients of bit size $O(1)$, and there are $k'=2n$ variables. $S\neq\emptyset$ is a nonempty realization of one sign condition of the family $\{p_e\}\cup\{q_{ij}\}$. The sampling theorem (Basu–Pollack–Roy, Ch. 13, Sampling algorithm and its complexity bound) gives a point in every semialgebraically connected component of every realizable sign condition, each point given by a real univariate representation $(f,g_0,\dots,g_{k'})$ with $\deg f\le O(d)^{k'}$ for degree $d=2$, so $\deg f\le C^{n}$. The coordinates are $g_i(\theta)/g_0(\theta)$ for a real root $\theta$ of $f$, so they lie in $\mathbb Q(\theta)$, a real field of degree $\le\deg f$. $\square$

**Corollary 4.2 (with (G1)).** There is a real number field $K$ with $\chi(K^2)\ge6$ and $[K : \mathbb Q]\le C^{N_6}<C^{\mathrm{TREE}(3)}$. Read directly from (G1), Glazer's coordinates give only $[K : \mathbb Q]\le\prod_i\deg z_i<\mathrm{TREE}(3)^{2N_6}$. So the field degree is controlled by the vertex count alone, and single-exponentially.

## 5. Calibration of the $\mathrm{TREE}(3)$ extraction

For a $\Sigma^0_1$-sound theory $T$ in a language containing that of arithmetic, let
$$W_T(\ell)=\max\{\ \mu u.\theta(u)\ :\ \exists u\,\theta(u)\text{ a }\Sigma^0_1\text{ sentence, }\theta\in\Delta_0,\ T\vdash\exists u\,\theta(u)\text{ with a proof of at most }\ell\text{ symbols}\}.$$
Any method that bounds witnesses using only the theory and the proof length yields a number at least $W_T(\ell)$.

**Theorem 5.1 (Glazer's base theory is inside $\mathsf{ACA}$).** Let $T_G$ be $\mathsf{ACA}_0$ plus bar induction along $(\mathbb N,<)$ for $\Pi^1_2$ formulas. Then $T_G\subseteq\mathsf{ACA}$, so its proof-theoretic ordinal is at most $|\mathsf{ACA}|=\varepsilon_{\varepsilon_0}<\varphi_2(0)<\Gamma_0<\vartheta(\Omega^\omega)$.

*Proof.* Bar induction along a well-ordering $\prec$ for $\varphi$ is $\mathrm{WF}(\prec)\wedge\forall x(\forall y\prec x\,\varphi(y)\to\varphi(x))\to\forall x\,\varphi(x)$. For $\prec\,=\,<$ on $\mathbb N$ this is course-of-values induction for $\varphi$. It follows from ordinary induction applied to $\psi(x):=\forall y<x\,\varphi(y)$, an instance of the full induction scheme of $\mathsf{ACA}$. $\square$

So no part of Glazer's derivation uses strength near Kruskal's theorem ($\vartheta(\Omega^\omega)$, Rathjen–Weiermann). His own extraction (his Theorems 1.3 and 8.5) already runs below $\varphi_2(0)$. $\mathrm{TREE}(3)$ enters only through his Theorem 3.11, which encodes a controlled descending sequence of notations below $\varphi_2(0)$ as a bad sequence of trees and then bounds its length by $\mathrm{TREE}(3)$.

**Theorem 5.2 (length-only extraction cannot be primitive recursive or elementary).** Let $T\supseteq\mathsf{ACA}_0$ (or any $T$ proving the axioms of $\mathsf{PA}$). For every $\alpha<\varepsilon_0$ there are constants $c_\alpha,D_\alpha$ with
$$W_T(c_\alpha+D_\alpha\lceil\log_2(n+2)\rceil)\ \ge\ F_\alpha(n)\qquad(n\in\mathbb N).$$
In particular $W_{T_G}(e_{1000})\ge F_\alpha(2^{e_{999}/D_\alpha})$ for every fixed $\alpha<\varepsilon_0$ (since $c_\alpha<e_{1000}/2$), which is far beyond any primitive-recursive or tower expression in $e_{1000}$.

*Proof.* Fix $\alpha<\varepsilon_0$. There is a $\Delta_0$ formula $\Phi_\alpha(x,y)$ saying that $y$ codes a halting computation of $F_\alpha(x)$, with output at most $y$, and $\mathsf{PA}\vdash\forall x\,\exists y\,\Phi_\alpha(x,y)$ (Gentzen and Wainer: $F_\alpha$ is provably total in $\mathsf{PA}$ for $\alpha<\varepsilon_0$). $\mathsf{ACA}_0$ proves every axiom of $\mathsf{PA}$, with arithmetical induction obtained from set induction and arithmetical comprehension. Let $t_n$ be the binary Horner term for $n$ built from $1$, $+$ and $\cdot$, of length $O(\log n)$. Universal instantiation gives a proof of $\exists y\,\Phi_\alpha(t_n,y)$ of length $c_\alpha+D_\alpha\lceil\log_2(n+2)\rceil$, with $\Phi_\alpha(t_n,y)$ in $\Delta_0$. Its least witness is $\ge F_\alpha(n)$. For the second statement, take $n=2^{\lfloor(e_{1000}-c_\alpha)/D_\alpha\rfloor}-2$. $\square$

**Theorem 5.3 (full $\Pi^1_2$ bar induction forces $\mathrm{TREE}(3)$).** Let $T_{\rm BI}=\mathsf{ACA}_0+\Pi^1_2\text{-}\mathsf{BI}$ (bar induction along arbitrary well-orderings) and let $\ell_{\rm KT}$ be the length of a $T_{\rm BI}$-proof of the finite Kruskal theorem $\forall k\,\exists N\,\mathrm{FKT}(k,N)$. Then $W_{T_{\rm BI}}(\ell_{\rm KT}+c)\ge\mathrm{TREE}(3)+1$ for an absolute $c$. In particular, if $\ell_{\rm KT}+c\le e_{1000}$, then no uniform length-only extraction for $T_{\rm BI}$ at length $e_{1000}$ gives a bound below $\mathrm{TREE}(3)$.

*Proof.* Rathjen–Weiermann prove Kruskal's theorem in $T_{\rm BI}$. The finite form follows in $\mathsf{ACA}_0$ by König's lemma on the finitely branching tree of bad sequences with $|T_i|\le i$. Write $\mathrm{FKT}(3,N)$ as a $\Delta_0$ formula $\exists B\,[B=2^{(N+3)^3}\wedge\forall s<B\,(\ldots)]$, using the $\Delta_0$ graph of exponentiation. Instantiating $k:=3$ gives a $\Sigma^0_1$ sentence whose least witness satisfies $N\ge\mathrm{TREE}(3)+1$. $\square$

The hypothesis $\ell_{\rm KT}\le e_{1000}$ is a size estimate of the same type as, and far smaller than, Glazer's Theorem 8.3 ($<2^{107}$ for his 91-page argument).

Together, 5.1–5.3 give the following calibration. $\mathrm{TREE}(3)$ is the natural scale for the ambient system $T_{\rm BI}$ that Glazer names in his Theorem 8.7(ii). The system he actually uses lies inside $\mathsf{ACA}$, for which length-only extraction is pinned between the levels $F_{<\varepsilon_0}$ (Theorem 5.2) and $\varepsilon_{\varepsilon_0}$ (Theorem 5.1 with the ordinal analysis of $\mathsf{ACA}$).

**Proposition 5.4 (removing Kruskal and $n(3)$; sketch with cited inputs).** Grant (G2). Glazer's witness $u$ is bounded by the length $m$ of a descending sequence $\alpha_0>\alpha_1>\dots>\alpha_{m-1}$ of notations below $\varphi_2(0)$ whose norms satisfy $N(\alpha_i)\le f(x,i)$, with $f$ of primitive-recursive rank $\le28$ and $x\le e_{1006}$ (his Theorems 1.3 and 3.11). By the controlled-descent bound of Cichoń and Buchholz–Cichoń–Weiermann for Buchholz-style norms, $m\le H_{\varphi_2(0)}(g(x))$ for a primitive-recursive $g$ determined by $f$. Hence
$$N_6\ <\ H_{\varphi_2(0)}(g(e_{1006})),$$
with no appeal to Kruskal's theorem or to Friedman's bound $n(3)>A_{7198}(158386)$. Status: the reduction is Glazer's, and the majorization is a standard cited theorem; the constants in $g$ are not computed here. We also make no claim that this number is below $\mathrm{TREE}(3)$; that would need explicit lower bounds on $\mathrm{TREE}(3)$ at a fixed argument.

## 6. Fallout from our unit-distance results

**Theorem 6.1.** Assume (OAI) and (U).

1. $\chi(\mathbb R^2)=7$ iff there is a finite UDG with $\chi=7$. Any such graph has more than $245{,}590$ edges, and some such graph lies in $K^2$ with $[K : \mathbb Q]\le C^{N_7}$ (Theorem 4.1).
2. A $6$-chromatic UDG exists, with fewer than $\mathrm{TREE}(3)$ vertices by (G1), and $N_6< H_{\varphi_2(0)}(g(e_{1006}))$ under Proposition 5.4. If $\chi(\mathbb R^2)=7$, then $N_7\ge702$.

*Proof.* (1) Theorem 3.1(2), (U), Theorem 4.1. (2) A $7$-chromatic UDG on $N_7$ vertices has more than $245{,}590$ edges by (U), and at most $\binom{N_7}{2}$, so $\binom{N_7}{2}\ge245{,}591$. Since $\binom{701}{2}=245{,}350$, this forces $N_7\ge702$. (The Spencer–Szemerédi–Trotter bound $O(n^{4/3})$ on UDG edge counts would give a stronger lower bound, but with an unspecified constant.) $\square$

## 7. What is not proved here

* No primitive-recursive or tower bound for $N_6$. By Theorem 5.2, such a bound cannot come from proof length in any system containing $\mathsf{PA}$. It needs either a proof of $\sigma_6$ of feasible length in a system whose provably total functions are primitive recursive (e.g. $\mathsf{WKL}_0$, $\Pi^0_2$-conservative over $\mathsf{PRA}$), or a direct quantitative argument.
* No explicit constants in Proposition 5.4.
* The arithmetical status of the *measurable* chromatic number $\chi_m(\mathbb R^2)$.
