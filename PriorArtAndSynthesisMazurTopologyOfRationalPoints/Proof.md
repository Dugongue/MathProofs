# Mazur's conjectures on the real topology of rational points: prior art and synthesis

Status: written proof, not independently audited.

Throughout, a variety over a field $k$ is a separated scheme of finite type over $k$; in Mazur's papers it is moreover reduced. For a $\mathbb Q$-variety $V$ we write $\overline{V(\mathbb Q)}$ for the closure of $V(\mathbb Q)$ in $V(\mathbb R)$ with the Euclidean topology. "Components" means connected components.

## 1. The conjectures, quoted at source

Mazur stated three conjectures in *The topology of rational points* (Experiment. Math. 1 (1992)) and repeated them, with the same numbering, in *Speculations about the topology of rational points: an update* (Astérisque 228 (1995), 165–182). We quote the 1995 text, whose numbering agrees with the 1992 paper as cited in Poonen's 2025 survey note on Mazur's work and by Cornelissen–Zahidi.

> **Conjecture 1.** Let $V$ be a smooth variety over $\mathbb Q$ such that $V(\mathbb Q)$ is Zariski-dense in $V$. Then the topological closure of $V(\mathbb Q)$ in $V(\mathbb R)$ consists of a (finite) union of connected components of $V(\mathbb R)$.

> **Conjecture 2.** The topological closure of the set of rational points of any variety over $\mathbb Q$ in its real locus is homeomorphic to the complement of a finite subcomplex in a finite simplicial complex; it has the homotopy type of a finite simplicial complex.

> **Conjecture 3.** The topological closure of the set of rational points of any variety over $\mathbb Q$ has at most a finite number of connected components.

Mazur derives Conjectures 2 and 3 from Conjecture 1 using the triangulation theorems of Hironaka and Łojasiewicz. He notes that Conjecture 3 would imply that $\mathbb Z$ is not Diophantine in $\mathbb Q$, and that smoothness is needed in Conjecture 1. The cone $x^2+y^2=3z^2$ shows this.

Cornelissen and Zahidi (arXiv math/0006140, Conjecture 2.1) restate Conjecture 3, citing Mazur's 1998 list of open problems. They prove that Conjecture 3 implies that $\mathbb Z$ has no Diophantine model in $\mathbb Q$ (their Theorem 3.6). Their Remark 2.4 adds a stronger form: the real closure of every existentially definable subset of $\mathbb Q^n$ is semialgebraic. Their Question 4.1, taken from Mazur's 1998 list (§II.2), is a non-archimedean version. For a place $v$ and a point $P\in V(K_v)$, let $W(P)$ be the Zariski closure of $\bigcup_U\bigl(V(K)\cap U\bigr)$, where $U$ runs over the $v$-adic neighbourhoods of $P$. The question asks whether $\{W(P)\}$ is finite. Their Theorem 4.2 answers it negatively over $\mathbb F_q(t)$.

**Conjecture 1 is false.** This is proved in [CTSSD97, §5] (Colliot-Thélène, Skorobogatov and Swinnerton-Dyer, Acta Arith. 79 (1997)), as recorded by Poonen and by Cornelissen–Zahidi. That counterexample leaves Conjecture 3 untouched.

**Type check.** The target of this package is the following special case of Conjecture 3:

> **(M3-sp)** For every smooth projective geometrically integral $\mathbb Q$-variety $X$ with $X(\mathbb Q)$ Zariski dense, $\overline{X(\mathbb Q)}$ has finitely many components.

This statement is weaker than Conjecture 1, so [CTSSD97] does not refute it. It is also strictly more special than Conjecture 3: refuting Conjecture 3 for some affine variety does not by itself refute (M3-sp). Compactification can add rational points at the boundary, and these may join the pieces.

## 2. What is in the literature

| Statement | Where | Form |
|---|---|---|
| $\mathbb Z$ Diophantine in $\mathbb Q$ $\Rightarrow$ Conjecture 3 false | Mazur 1992, 1995; Cornelissen–Zahidi §3; Poonen 2025 | implication, general varieties |
| $\mathbb Z$ is Diophantine in $\mathbb Q$ | proved in Bhargava–Burungale, arXiv 2611.16130, Thm A | quartic in $m+1$ variables, $m$ not evaluated |
| Conjecture 3 is false | proved in Bhargava–Burungale 2611.16130, unnumbered remark after Cor. 1.2 | the **affine hypersurface** $\Phi(X,\mathbf W)=0$; $X$ maps $V(\mathbb Q)$ onto $\mathbb Z$ |
| same | Kozachinskiy–Pasten–Vidaux, arXiv 2611.17124, §2 item (1) | "an algebraic variety", assuming $\mathbb Z$ Diophantine |
| analogue over $\mathbb Z[S^{-1}]$ | proved in Poonen, JAMS 16 (2003), arXiv math/0306277; Shlapentokh (2003) | punctured elliptic curve / affine variety; $S$ of density 1 |
| existence of rational points on smooth projective varieties undecidable | proved in Bhargava–Burungale Cor. 1.2(5), via Poonen 2009 Thm 1.1 | decidability, not topology |
| Conjecture 1 false | proved in [CTSSD97, §5] | smooth, Zariski dense |

**Poonen 2009, Theorem 1.3** (J. Eur. Math. Soc. 11 (2009), 529–543), quoted exactly:

> Let $k$ be a number field. Let $X$ be a projective $k$-variety. Let $U\subseteq X$ be an open subvariety. Then there exists a regular projective variety $Y$ and a morphism $\pi:Y\to X$ such that $\pi(Y(k))=U(k)$. Moreover, there exists an algorithm for constructing $(Y,\pi)$ given $(k,X,U)$.

In characteristic $0$, regular is the same as smooth over $k$ (Remark 1.2(a) there). The theorem does **not** assert that $Y$ is integral or geometrically integral. The key case $U=\mathbb A^1\subset X=\mathbb P^1$ (Proposition 7.2 there) gives a family of Châtelet surfaces. Every fibre over $\mathbb P^1(k)$ is smooth, projective and geometrically integral, and the fibre over $\infty$ alone has no $k$-point.

A search of arXiv titles and abstracts found nothing beyond these sources. It covered "Mazur's conjecture" with "rational", "topology of rational points", "real topology" with "rational points", and "connected components" with "rational points" and "closure". It also covered Hilbert's tenth problem with topology, and "smooth projective" with "Diophantine" and "connected components".

**Novelty verdict.**
- The general-variety refutation of Conjecture 3 is Mazur's implication combined with Bhargava–Burungale. It is stated in print, by Bhargava–Burungale and by Kozachinskiy–Pasten–Vidaux. It is not new.
- The smooth quasi-projective form with Zariski-dense points follows by stratification. Mazur's own derivation of Conjecture 3 from Conjecture 1 runs on the same mechanism. We call this folklore; we did not find it stated.
- The smooth projective form (M3-sp) was not found stated anywhere. Its proof (Theorem A below) combines Bhargava–Burungale, Poonen 2009 Thm 1.3, resolution of singularities and a pigeonhole argument, and is short. It is new in print as far as we can tell, but of low depth. The refinements carry whatever further novelty there is: one real component with continuum many components of the closure, $p$-adic and adelic forms, and explicit bounds.

## 3. The smooth projective counterexample (self-contained proof)

**Theorem A (PROVED, using Bhargava–Burungale 2611.16130).** There is a smooth projective geometrically integral $\mathbb Q$-variety $X$ with $X(\mathbb Q)$ Zariski dense, together with a connected component $C$ of $X(\mathbb R)$, such that $\overline{X(\mathbb Q)\cap C}$ has exactly continuum many connected components. In particular (M3-sp), Conjecture 3 and Conjecture 2 all fail for smooth projective varieties with Zariski-dense rational points.

The proof uses four lemmas.

**Lemma 1 (Diophantine Cantor set).** Let $K_0\subset[0,1]$ be the ternary Cantor set and let
$$S=\Bigl\{\textstyle\sum_{j=1}^n 2\epsilon_j3^{-j}\ :\ n\ge1,\ \epsilon_j\in\{0,1\}\Bigr\}\subset\mathbb Q .$$
Then $S\subset K_0$, $\overline S=K_0$, and $S=g(V(\mathbb Q))$ for some affine $\mathbb Q$-variety $V$ and morphism $g:V\to\mathbb A^1$.

*Proof.* The first two claims are standard: $K_0$ consists of the sums $\sum_{j\ge1}2\epsilon_j3^{-j}$, and the finite sums are dense in it. $S$ is decidable, hence recursively enumerable. By Bhargava–Burungale Cor. 1.2(1), every recursively enumerable subset of $\mathbb Q$ is Diophantine. So $S=\{q \mid \exists\mathbf w\in\mathbb Q^m,\ F(q,\mathbf w)=0\}$ for some polynomial $F$; take $V=\{F=0\}$ and $g$ the first coordinate. $\square$

**Lemma 2 (projective model with exact rational image).** There are a smooth projective $\mathbb Q$-variety $Y$ and a morphism $\varphi:Y\to\mathbb P^1$ with $\varphi(Y(\mathbb Q))=S$.

*Proof.* Let $\Gamma\subset\mathbb A^{1+m}\times\mathbb A^1$ be the graph of $g$, and let $\bar X$ be its closure in $\mathbb P^{1+m}\times\mathbb P^1$. $\Gamma$ is closed in the open set $\mathbb A^{1+m}\times\mathbb A^1$, so it is locally closed, hence open in $\bar X$. Apply Poonen 2009 Thm 1.3 with $X=\bar X$ and $U=\Gamma$. This gives a regular (equivalently smooth) projective $Y$ and $\pi:Y\to\bar X$ with $\pi(Y(\mathbb Q))=\Gamma(\mathbb Q)$. Let $\varphi$ be $\pi$ followed by the second projection. Then $\varphi(Y(\mathbb Q))=g(V(\mathbb Q))=S$. $\square$

**Lemma 3 (geometric integrality).** An integral $\mathbb Q$-variety $Z$ with $Z(\mathbb Q)$ Zariski dense is geometrically integral.

*Proof.* In characteristic $0$, $Z$ is geometrically reduced and its smooth locus $Z^{\rm sm}$ is dense open, so $Z^{\rm sm}$ contains a rational point $x$. The geometric irreducible components of $Z$ are permuted transitively by $\mathrm{Gal}(\bar{\mathbb Q}/\mathbb Q)$, because $Z$ is irreducible. Exactly one of them passes through the smooth point $x$, and it is Galois-stable because $x$ is rational. By transitivity it is the only component. $\square$

**Lemma 4 (covering by smooth projective varieties with dense points).** Let $Y$ be a projective $\mathbb Q$-variety. There are finitely many morphisms $h_j:X_j\to Y$, each $X_j$ smooth projective geometrically integral with $X_j(\mathbb Q)$ Zariski dense, such that $Y(\mathbb Q)=\bigcup_jh_j(X_j(\mathbb Q))$.

*Proof.* We use Noetherian induction on the reduced closed subscheme $Z=\overline{Y(\mathbb Q)}^{\rm Zar}$; the case $Z=\emptyset$ is empty. Let $Z_1,\dots,Z_r$ be the irreducible components of $Z$. Put $Z_i^\circ=Z_i^{\rm sm}\setminus\bigcup_{l\neq i}Z_l$. This set is open and nonempty in $Z_i$, and open in $Z$. $Z(\mathbb Q)=Y(\mathbb Q)$ is dense in $Z$, so it meets every nonempty open subset of $Z_i^\circ$. Hence $Z_i^\circ(\mathbb Q)$ is dense in $Z_i$, and $Z_i$ is geometrically integral by Lemma 3.

By Hironaka there is a projective birational morphism $\rho_i\colon \tilde Z_i\to Z_i$ with $\tilde Z_i$ smooth and projective that is an isomorphism over $Z_i^{\rm sm}$. The points of $Z_i^\circ(\mathbb Q)$ lift to $\tilde Z_i(\mathbb Q)$, and their lifts are dense in $\tilde Z_i$ because $\rho_i^{-1}(Z_i^\circ)$ is dense open and isomorphic to $Z_i^\circ$. So $\tilde Z_i$ is smooth projective geometrically integral with dense rational points (Lemma 3 again).

The rational points not yet covered lie in $W=\bigcup_i(Z_i\setminus Z_i^\circ)$. This is a proper closed subset of $Z$, of smaller dimension on every component. Apply the induction hypothesis to $\overline{W(\mathbb Q)}^{\rm Zar}\subsetneq Z$. $\square$

Lemma 4 is not effective as written: it uses Zariski closures of sets of rational points, for which no algorithm is claimed.

*Proof of Theorem A.* Apply Lemma 4 to $Y$ from Lemma 2, and set $f_j=\varphi\circ h_j$. Each $X_j(\mathbb R)$ is a compact real algebraic set with finitely many components $C_{j,1},\dots,C_{j,s_j}$, which are open and closed in $X_j(\mathbb R)$. Put $B_{j,k}=f_j(X_j(\mathbb Q)\cap C_{j,k})\subseteq S$. These finitely many sets cover $S$, so their closures cover $\overline S=K_0$.

$K_0$ is a compact (hence Baire) space, so some $\overline{B_{j,k}}$ has nonempty interior in $K_0$. This interior contains a clopen piece of $K_0$, which is homeomorphic to $K_0$ and has the cardinality of the continuum. Fix such $X=X_j$, $C=C_{j,k}$ and $f=f_j$.

Let $\mathcal K=\overline{X(\mathbb Q)\cap C}$; it is compact, being closed in $C$. Then $f(\mathcal K)$ is compact and contains $B=B_{j,k}$. By continuity $f(\mathcal K)\subseteq\overline B$, so $f(\mathcal K)=\overline B$. Every component of $\mathcal K$ maps to a connected subset of $\overline B\subseteq K_0$, which is a single point because $K_0$ is totally disconnected. So $\mathcal K$ has at least $|\overline B|=2^{\aleph_0}$ components, and at most that many since $\mathcal K\subset\mathbb R^N$. Finally, $\overline{X(\mathbb Q)}=\bigsqcup_k\overline{X(\mathbb Q)\cap C_k}$ with each piece clopen. So the components of $\mathcal K$ are components of $\overline{X(\mathbb Q)}$, and Conjecture 3 fails for $X$.

Conjecture 2 fails as well. A space with the homotopy type of a finite complex has finitely many path components, while the closure here has infinitely many components, and components are unions of path components. $\square$

**Remarks.** (i) Replacing $S$ by $\{1/n:n\ge1\}$ gives the weaker conclusion "infinitely many components" with an elementary pigeonhole in place of Baire: some $B_{j,k}$ is infinite, and an infinite closed subset of $\{1/n\}\cup\{0\}$ has infinitely many components. (ii) The real semialgebraic form of Cornelissen–Zahidi (Remark 2.4) fails for the same $X$, since a semialgebraic set has finitely many components. (iii) Theorem A gives no explicit $X$ and no bound on $\dim X$, because Lemma 4 is not effective.

**Proposition B (PROVED, using Bhargava–Burungale).** Cornelissen–Zahidi Question 4.1 (Mazur's non-archimedean question) has a negative answer over $\mathbb Q$, for $v=\infty$ and for every prime $v=p$, already for affine varieties.

*Proof.* For $v=p$, the set $D=\{p^{-n}:n\ge1\}$ is recursively enumerable, hence Diophantine. Choose $V$ affine with a coordinate $x$ such that $x(V(\mathbb Q))=D$. Distinct points of $D$ are at distance $|p^{-n}-p^{-n'}|_p=p^{\max(n,n')}$, and $|p^{-n}|_p=p^n$. So the open ball $\{|x-p^{-n}|_p<p^{n}\}$ around $p^{-n}$ meets $D$ only in $p^{-n}$. Take $P_n\in V(\mathbb Q)$ with $x(P_n)=p^{-n}$. Small $p$-adic neighbourhoods of $P_n$ contain only rational points with $x=p^{-n}$. Hence $W(P_n)$ is a nonempty subset of $\{x=p^{-n}\}$, and these sets are pairwise distinct. For $v=\infty$, use $D=\mathbb Z$ in the same way. $\square$

**Proposition B$'$ (PROVED, using Bhargava–Burungale).** The same negative answer holds for smooth projective geometrically integral $X$ with $X(\mathbb Q)$ Zariski dense, at $v=\infty$ and at every prime $p$.

*Proof.* Run Lemmas 2 and 4 with $S$ replaced by $D=\mathbb Z$ (for $v=\infty$) or $D=\{p^{-n}\}$ (for $v=p$). Both sets are recursively enumerable and discrete in $\mathbb Q_v$. Some $X_j$ has $f_j(X_j(\mathbb Q))$ infinite. For $P\in X_j(\mathbb Q)$, a small $v$-adic neighbourhood of $P$ meets $X_j(\mathbb Q)$ only inside the fibre $f_j^{-1}(f_j(P))$. So $W(P)$ is nonempty and contained in that fibre, and infinitely many fibres occur. $\square$

## 4. Synthesis of the companion packages

Four packages appear together: this one; `MazurConjectureFailsForSmoothProjectiveVarieties`, the main theorem in its strongest existence form; `ExplicitSmoothProjectiveCounterexampleToMazur`, explicit equations and dimension; and `WhereMazurConjectureSurvives`, the positive side. Notation: (M) means "$\overline{X(\mathbb Q)}$ has finitely many components" (Conjecture 3); (D) means "$\overline{X(\mathbb Q)}$ is a union of components of $X(\mathbb R)$" (the conclusion of Conjecture 1). Throughout, $m$ is the number of auxiliary variables in a Diophantine definition of $\mathbb Z$ in $\mathbb Q$. For the definition of Bhargava–Burungale, $m\le r+19$, where $r$ is the size of a quadratic presentation of their set $T_{C_0}$; $r$ is not evaluated in the source, and $C_0$ depends on an unevaluated height constant.

### 4.1 Theorem table

| # | Statement | Status | Where |
|---|---|---|---|
| 1 | Conjecture 3 fails for an affine hypersurface | PROVED in [BB], remark after Cor. 1.2; implication due to Mazur | literature |
| 2 | Conjecture 1 fails (smooth, dense) | PROVED in [CTSSD97, §5] | literature |
| 3 | Conjecture 3 fails for a smooth projective geometrically integral $X$ with $X(\mathbb Q)$ Zariski dense; continuum many components inside one real component | PROVED (existence) | Thm A here; main package Thms A, B |
| 4 | Same, with $X(\mathbb Q)\cap C$ Zariski dense; local form at a point (every neighbourhood); closure not semialgebraic, not o-minimal, not a countable union of connected sets | PROVED (existence) | main package Thms A, B |
| 5 | $p$-adic: for every $p$ the closure of $X(\mathbb Q)$ in $X(\mathbb Q_p)$ is not a countable union of $p$-adic analytic submanifolds; adelic diagonal Cantor set with common binary labels | PROVED (existence) | main package Thm C |
| 6 | Conjecture 2 and the semialgebraic form of Cornelissen–Zahidi fail, also for smooth projective $X$ | PROVED | Thm A here; survival package §4.1 |
| 7 | Mazur's non-archimedean question (Cornelissen–Zahidi Q. 4.1) has a negative answer over $\mathbb Q$ at every place, also for smooth projective $X$ with dense points | PROVED | Props B, B$'$ here; survival package §4.3 ($v=\infty$) |
| 8 | Explicit smooth projective geometrically integral $X_\Phi$ of dimension $m+3$ (explicit in a given $\Phi$), with $\mathbb Z\subseteq f(X_\Phi(\mathbb Q))\subseteq\mathbb Z\cup\{\infty\}$; infinitely many components ($X_\Phi(\mathbb Q)$ NOT dense); Cantor-coded variant with continuum many | PROVED | explicit package Thm 3.3, Cor. 3.4 |
| 9 | One Châtelet bundle pulled back along $g=(s_0^2+\dots+s_n^2)/s_0^2$ kills every rational boundary point of $\mathbb P^n$; the indeterminacy locus has no real points | PROVED | explicit package Lemma 2.4 |
| 10 | Dense affine counterexample $V$ $\Rightarrow$ dense smooth projective counterexample of dimension $\dim V+2$, explicit in $V$; hence a dense one of dimension $\le m+2$ exists | PROVED (the second part needs one non-effective Zariski closure) | explicit package Thm 4.1, Cor. 4.2 |
| 11 | Lower bounds: dense form needs $\dim\ge2$; the form without density needs $\dim\ge3$ | PROVED | explicit package Prop. 5.2; main package Thm A(3) |
| 12 | Poonen 2009 Thm 1.3 holds with $\dim Y\le\dim X+2$; deciding $(n+2)$-folds suffices for $n$-folds (Poonen 2009 §12, Question (i)) | PROVED; not found in print after a short search, possibly folklore | explicit package Thm 6.1 |
| 13 | A computer-free substitute for Viray's explicit Poonen family (arXiv 0908.4440): $y^2+z^2=x^4+5x^2+5x+2+\lambda^2(x^2-2)(3-x^2)$ | PROVED | explicit package Prop. 2.2 |
| 14 | (M) for curves, connected algebraic groups, abelian varieties, varieties with finitely many orbits of a connected linear group | PROVED | survival package Thms 2.1, 2.2, Cor. 2.4 |
| 15 | (D) for homogeneous spaces of connected linear groups (any stabiliser), real/weak approximation, $\mathbb Q$-rational and stably rational varieties, Brauer–Manin varieties (Mazur's 1995 observation) | PROVED; weak-approximation inputs cited, not re-read | survival package Thms 2.3, 2.5, 2.6 |
| 16 | (D) is a $\mathbb Q$-birational invariant of smooth projective varieties | PROVED | survival package Prop. 1.5 |
| 17 | (M) is a birational invariant | OPEN | survival package |
| 18 | If $f(X(\mathbb Q))$ is infinite and nowhere dense in $\mathbb P^1(\mathbb R)$ (the shape produced by rows 3–10), then $X$ is not $\mathbb Q$-unirational, rational and positive-rank elliptic curves lie in fibres, and (D) fails | PROVED | survival package Thm 3.2 |
| 19 | Counterexamples with $\kappa=-\infty$ and dense points exist in every dimension above the least one ($X_0\times\mathbb P^k$) | PROVED | survival package Thm 3.1 |
| 20 | (D) for rationally connected varieties | CONDITIONAL on Colliot-Thélène's conjecture (Brauer–Manin is the only obstruction) | survival package Cor. 3.3 |
| 21 | (M) for surfaces of general type | CONDITIONAL on Bombieri–Lang | survival package |
| 22 | Under both conjectures, a counterexample surface is K3, Enriques, bielliptic, properly elliptic, or a conic bundle over a positive-rank elliptic curve with singular fibres | CONDITIONAL | survival package Cor. 3.3 |
| 23 | The arithmetic Bombieri–Lang form that Koenigsmann takes from Hindry–Silverman F.5.2 (arXiv 1011.3424, §4: dense points $\Rightarrow$ images of $A(\mathbb Q)$ are dense) | FALSE: Koenigsmann's Corollary derives "no infinite subset of $\mathbb Z$ is Diophantine" from it, contradicting [BB]; we read the statement and corollary at source | survival package §4.4 |
| 24 | Geometric Bombieri–Lang, Lang, Vojta, Campana | OPEN; no contradiction with [BB] known | survival package §4.4 |
| 25 | Explicit hypersurface route via a fixed variety carrying $\mathbb Z$ in one R-equivalence class | KILLED: its integer coding $(nP,n^2P)$ on $E^2$ is dense in the real torus (Weyl) | main package §8 |

### 4.2 Dimension ledger

Let $d_0$ be the least dimension of a smooth projective geometrically integral counterexample to (M) with dense rational points, and $d_1$ the same without density.

- $2\le d_0\le m+2$, by existence only.
- $3\le d_1\le m+3$, with an explicit $X_\Phi$ at $m+3$, or $m+4$ without Viray's computations.
- The two upper bounds rest on a single Châtelet bundle (relative dimension 2), not on Poonen's original $+2n$.
- Any counterexample with the fibred shape of row 18 is not $\mathbb Q$-unirational. A minimal one is not a product.
- Conditionally (row 22), a counterexample surface would have $\kappa\in\{0,1\}$ or be a conic bundle over an elliptic curve.

### 4.3 Scope and honesty

- **Dependence on Bhargava–Burungale.** Every negative result in rows 3–13 and 23 uses the theorem that $\mathbb Z$ is Diophantine in $\mathbb Q$ (arXiv 2611.16130), in the form "recursively enumerable = Diophantine" (their Cor. 1.2(1)). Rows 14–22 and 24 are independent of it. Row 2 predates it.
- **Existence versus explicit.**
  - Rows 3–7 and 10 (dense part) are pure existence. They pass through Zariski closures of sets of rational points, and in the main package through a minimal-dimension and Baire selection. They give no equations and no degree bound.
  - Row 8 is explicit relative to a given Diophantine definition $\Phi$ of $\mathbb Z$. No such $\Phi$ has been written down in print with all constants evaluated, so no fully explicit numerical counterexample exists yet.
  - The explicit $X_\Phi$ does not have dense rational points. An explicit dense counterexample is equivalent to an explicit dense affine one (row 10), and is OPEN.
- **Novelty.**
  - Row 1 is in print.
  - The smooth projective form (row 3) is a short consequence of [BB] and Poonen 2009 Thm 1.3. It was not found stated, though an expert would regard the deduction as routine.
  - Rows 4–5, 7–13 and 16 were not found in print.
  - Rows 14–15 collect classical facts; row 15 includes Mazur's own 1995 observation.
  - An earlier package in this collection (`RationalSubringsAndMazur`) stated the real and $p$-adic Cantor form assuming a different, claimed definition of $\mathbb Z$ in $\mathbb Q$. The present packages rest on [BB] instead.
- **Not audited.** All proofs are written but not independently checked. Row 15 cites weak-approximation theorems (Colliot-Thélène–Sansuc–Swinnerton-Dyer 1987, Salberger–Skorobogatov, Borovoi, Platonov–Rapinchuk) that were not re-read at source for this work.

### 4.4 Open questions

1. Is $d_0=2$? Is there a K3 or elliptic surface counterexample? Is $d_1=3$?
2. Give an explicit $X$ with dense rational points. Equivalently, give an explicit geometrically integral affine $V$ with $V(\mathbb Q)$ Zariski dense and a regular function taking infinitely many values on $V(\mathbb Q)$, all inside $\mathbb Z$ or inside another closed, countable, totally disconnected set.
3. Is (M) a birational invariant of smooth projective varieties?
4. Does (M), or (D), hold unconditionally for unirational varieties such as cubic surfaces?
5. Is the closure of $A(\mathbb Q)$ in $A(\mathbb R)$ always a finite union of cosets of $B(\mathbb R)^0$ for an abelian subvariety $B$?
6. Can the boundary of $\mathbb P^n$ be killed with relative dimension 1 instead of 2?

## References

- [BB] M. Bhargava, A. Burungale, *A Diophantine definition of $\mathbb Z$ in $\mathbb Q$*, arXiv 2611.16130.
- [CTSSD97] J.-L. Colliot-Thélène, A. N. Skorobogatov, P. Swinnerton-Dyer, *Double fibres and double covers: paucity of rational points*, Acta Arith. 79 (1997), 113–135.
- G. Cornelissen, K. Zahidi, *Topology of Diophantine sets: remarks on Mazur's conjectures*, Contemp. Math. 270 (2000); arXiv math/0006140.
- H. Hironaka, *Resolution of singularities of an algebraic variety over a field of characteristic zero*, Ann. of Math. 79 (1964).
- J. Koenigsmann, *Defining $\mathbb Z$ in $\mathbb Q$*, Ann. of Math. 183 (2016); arXiv 1011.3424.
- A. Kozachinskiy, H. Pasten, X. Vidaux, *Why should $\mathbb Z$ be Diophantine in $\mathbb Q$?*, arXiv 2611.17124.
- B. Mazur, *The topology of rational points*, Experiment. Math. 1 (1992), 35–45.
- B. Mazur, *Speculations about the topology of rational points: an update*, Astérisque 228 (1995), 165–182.
- B. Mazur, *Open problems regarding rational points on curves and varieties*, LMS Lecture Note Ser. 254 (1998), 239–265.
- B. Poonen, *Hilbert's tenth problem and Mazur's conjecture for large subrings of $\mathbb Q$*, J. Amer. Math. Soc. 16 (2003); arXiv math/0306277.
- B. Poonen, *Existence of rational points on smooth projective varieties*, J. Eur. Math. Soc. 11 (2009), 529–543; arXiv 0712.1782.
- B. Poonen, *Mazur's work relating logic and arithmetic geometry*, note (2025).
- Z.-W. Sun, *$\mathbb Z$ is diophantine over $\mathbb Q$ with 26 unknowns*, arXiv 2611.14605 (consulted; no Mazur statement).
- B. Viray, arXiv 0908.4440 (explicit Poonen family).
