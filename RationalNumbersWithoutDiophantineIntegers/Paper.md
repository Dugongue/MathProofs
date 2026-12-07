# What survives over Q without "Z is Diophantine in Q"

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal mathematics.

## Abstract

Bhargava and Burungale have announced (arXiv 2611.16130, preprint) that $\mathbb Z$ is a Diophantine subset of $\mathbb Q$, which would settle Hilbert's tenth problem over $\mathbb Q$. Many invariants of Diophantine undecidability over $\mathbb Q$ depend on that theorem. This note sorts them into three groups: those that hold unconditionally, those that need the theorem, and those that the theorem refutes.

We prove four unconditional statements:
- H10 over $\mathbb Q$ is decidable off a hypersurface at every shape $(n,d)$ with $n+1>(d-1)2^d$;
- inclusion of Diophantine subsets of $\mathbb Q^m$ is co-H10$(\mathbb Z)$-hard, whereas inclusion of zero sets is exactly co-H10$(\mathbb Q)$;
- "infinitely many rational points on a plane curve" is $\Sigma_1$;
- H10 is undecidable for $\mathbb Z[S^{-1}]$ with $S$ finite.

We also state precisely how the announced theorem contradicts Mazur's conjecture on the real topology of rational points, and which forms of that conjecture survive.

## 1. Introduction

Write (BB) for: there is $F\in\mathbb Z[t,x_1,\dots,x_m]$ with $\mathbb Z=\{t\in\mathbb Q:\exists\bar x\in\mathbb Q^m\ F(t,\bar x)=0\}$. Unconditionally, the following is known:
- $\mathbb Q\setminus\mathbb Z$ is Diophantine (Koenigsmann, Ann. of Math. 183 (2016));
- $\mathbb Z$ is $\forall\exists$-definable (Poonen, 2009), so the $\forall\exists$-theory of $\mathbb Q$ is undecidable;
- each valuation ring $\mathbb Z_{(p)}\cap\mathbb Q$ is Diophantine (classical).

Mazur conjectured that the real topological closure of $V(\mathbb Q)$ in $V(\mathbb R)$ has finitely many connected components for every variety $V/\mathbb Q$ (Mazur's Conjecture 3; Cornelissen–Zahidi, Conjecture 2.1). Cornelissen and Zahidi (arXiv math/0006140, Thm 3.6) showed that this conjecture implies that $\mathbb Z$ has no Diophantine model in $\mathbb Q$.

**Main results.**

| # | Statement | Hypothesis |
|---|---|---|
| Q1 | H10$(\mathbb Q)$ restricted to $\{f:\deg f\le d,\ n\text{ variables},\ \mathrm{Disc}(f^h)\neq0\}$ is decidable when $n+1>(d-1)2^d$. Hence H10$(\mathbb Q)$ is generically decidable at those shapes | none (Birch 1962) |
| Q2 | Inclusion $D\subseteq D'$ of Diophantine subsets of $\mathbb Q^m$ is co-H10$(\mathbb Z)$-hard and in $\Pi_2$. Equality likewise | none (Koenigsmann) |
| Q3 | Inclusion of zero sets $V(F)(\mathbb Q)\subseteq V(G)(\mathbb Q)$ is $\equiv_m$ co-H10$(\mathbb Q)$ | none |
| Q4 | "$P(x,y)=0$ has infinitely many rational points" is $\Sigma_1$; it is decidable under finiteness of Ш | none for $\Sigma_1$ |
| Q5 | (BB) refutes Mazur's conjecture for all varieties, for smooth quasi-projective varieties, and in its semialgebraic form. It does not, by this argument, refute the smooth projective form | (BB) |
| Q6 | H10$(\mathbb Z[S^{-1}])$ is undecidable for every finite set of primes $S$ | none |

Known versus new. Q3, Q4 and Q6 assemble classical facts. Q1 is a direct consequence of Birch's theorem, but we did not find it stated as a decidability result. Q2 is a one-line consequence of Koenigsmann's theorem; we did not find it stated. Q5 is immediate from (BB) and the argument of Cornelissen–Zahidi; we did not find the smooth and semialgebraic refinements stated.

## 2. Preliminaries

- Over $\mathbb Q$, $x\neq0$ iff $\exists y\,xy=1$, and $P_1=P_2=0$ iff $P_1^2+P_2^2=0$. So Diophantine sets are closed under finite unions (products), intersections and coordinate projections.
- For a polynomial $f$ of degree $d$ in $n$ variables, $f^h(x_0,\dots,x_n)=x_0^df(x/x_0)$ is its homogenisation. $\mathrm{Disc}$ is the discriminant of forms of degree $d$ in $n+1$ variables, a nonzero polynomial in the coefficients that vanishes exactly at the singular forms.

## 3. Generic decidability at large shapes (Q1)

**Theorem Q1.** Let $d\ge2$ and $n+1>(d-1)2^d$. There is an algorithm that decides, for $f\in\mathbb Q[x_1,\dots,x_n]$ of degree $d$ with $\mathrm{Disc}(f^h)\neq0$, whether $f$ has a rational zero. By the Schwartz–Zippel bound, the excluded $f$ form a proportion $O(1/H)$ of integer-coefficient $f$ of height $\le H$.

*Proof.* We claim that $f$ has a rational zero iff (a) $f$ has a real zero and (b) $f^h$ has a nontrivial zero in $\mathbb Q_p^{n+1}$ for every prime $p$.

Necessity is clear: a rational zero $\xi$ of $f$ gives the zero $(1,\xi)$ of $f^h$.

Sufficiency. Let $\eta\in\mathbb R^n$ be a real zero of $f$. Then $(1,\eta)$ is a real zero of $f^h$, and it is nonsingular, because a nonsingular form has nonzero gradient at every nonzero point (Euler's identity and $\mathrm{Disc}\ne0$). Every nontrivial $p$-adic zero is nonsingular for the same reason.

Birch's theorem (Proc. Roy. Soc. A 265 (1962)) applies to the nonsingular form $f^h$ in $n+1>(d-1)2^d$ variables. For any box $\mathcal B\subseteq\mathbb R^{n+1}$, the number of integer zeros in $P\mathcal B$ is $\mathfrak S\,J_{\mathcal B}P^{n+1-d}+o(P^{n+1-d})$. The singular series $\mathfrak S$ is positive when $f^h$ has nonsingular zeros in every $\mathbb Q_p$. The singular integral $J_{\mathcal B}$ is positive when $\mathcal B$ contains a nonsingular real zero in its interior.

Take $\mathcal B$ a small box around $(1,\eta)$ inside $\{x_0>0\}$. Then $f^h$ has an integer zero $(z_0,\bar z)$ with $z_0>0$, and $\bar z/z_0$ is a rational zero of $f$.

Decidability of (a) and (b):
- (a) is decidable by Tarski.
- For (b), let $p$ be a prime not dividing the integer content-normalised discriminant. The reduction of $f^h$ mod $p$ is a nonsingular form in $n+1>d$ variables, so it has a nontrivial zero by Chevalley–Warning. That zero is nonsingular, so it lifts to $\mathbb Q_p$ by Hensel's lemma.
- For the finitely many remaining primes, solubility over $\mathbb Q_p$ is decidable (Ax–Kochen–Ershov, or an explicit Hensel bound). ∎

Unconditionally, nothing is known about the universality of any fixed shape over $\mathbb Q$. Under (BB), a universal polynomial over $\mathbb Z$ transfers to a fixed undecidable shape over $\mathbb Q$ (§7). So the decidable discriminant complement and an undecidable shape coexist only under (BB).

## 4. Inclusion problems (Q2, Q3)

A Diophantine subset of $\mathbb Q^m$ is presented by a polynomial $G(\bar y,\bar z)$ as $D_G=\{\bar y:\exists\bar z\ G=0\}$.

**Theorem Q2.** $\mathrm{Incl}=\{(G,G'):D_G\subseteq D_{G'}\}$ is in $\Pi_2$, and $\overline{\mathrm{H10}(\mathbb Z)}\le_m\mathrm{Incl}$. The same holds for equality.

*Proof.* Upper bound: $\forall\bar y\,(\forall\bar z\,G\neq0\ \vee\ \exists\bar z'\,G'=0)$, which is $\Pi_2$.

Hardness. By Koenigsmann, $\mathbb Q\setminus\mathbb Z=\{t:\exists\bar w\ K(t,\bar w)=0\}$ for some integer polynomial $K$. Given $Q\in\mathbb Z[y_1,\dots,y_m]$, put:
- $D=\{\bar y\in\mathbb Q^m:Q(\bar y)=0\}$;
- $D'=\{\bar y:Q(\bar y)=0\ \wedge\ \bigvee_i y_i\notin\mathbb Z\}$.

$D'$ is Diophantine: take the product over $i$ of the polynomials defining $y_i\in\mathbb Q\setminus\mathbb Z$, with separate witnesses, and use the conjunction form. Then $D\subseteq D'$ iff every rational zero of $Q$ has a non-integral coordinate, iff $Q$ has no integer zero. For equality, note $D'\subseteq D$ always, so $D=D'$ iff $D\subseteq D'$. ∎

**Theorem Q3.** $\{(F,G):V(F)(\mathbb Q)\subseteq V(G)(\mathbb Q)\}\equiv_m\overline{\mathrm{H10}(\mathbb Q)}$.

*Proof.* $V(F)(\mathbb Q)\subseteq V(G)(\mathbb Q)$ iff the system $F=0$, $Gu=1$ has no rational solution, iff $F^2+(Gu-1)^2\notin\mathrm{H10}(\mathbb Q)$. Conversely, $F\notin\mathrm{H10}(\mathbb Q)$ iff $V(F)(\mathbb Q)\subseteq V(1)(\mathbb Q)=\emptyset$. ∎

So projection is what detects $\mathbb Z$ unconditionally. Zero-set inclusion is exactly as hard as H10$(\mathbb Q)$, whose degree is unknown without (BB). Inclusion of projections is at least as hard as co-H10$(\mathbb Z)$ outright. Under (BB) both are maximal: inclusion is $\Pi_2$-complete (the note "Conditional reductions in Diophantine undecidability", D6), and Q3 becomes $\Pi_1$-complete.

## 5. Infinitely many points on plane curves (Q4)

**Theorem Q4.** $\mathrm{Inf}^{(2)}_\mathbb Q=\{P\in\mathbb Q[x,y]:P=0\text{ has infinitely many rational solutions}\}$ is $\Sigma_1$. Assuming that $Ш(E/\mathbb Q)$ is finite for all elliptic curves $E/\mathbb Q$, it is decidable.

*Proof.* If $P=0$ the answer is yes, and if $P$ is a nonzero constant it is no. Otherwise, factor $P$ over $\mathbb Q$.

An irreducible factor that is not absolutely irreducible has finitely many rational points. They lie on all of its conjugate geometric components, hence in a finite intersection.

For an absolutely irreducible factor, let $X$ be the smooth projective model of $\{P=0\}$. It is computable with its genus $g$, and $\{P=0\}(\mathbb Q)$ is infinite iff $X(\mathbb Q)$ is.
- $g\ge2$: $X(\mathbb Q)$ is finite (Faltings).
- $g=0$: $X(\mathbb Q)$ is infinite iff it is nonempty. This is decidable by Hasse–Minkowski on the anticanonical conic, and in particular semi-decidable.
- $g=1$: $X(\mathbb Q)$ is infinite iff there are $P_0,P_1\in X(\mathbb Q)$ with $n(P_1-P_0)\neq0$ in $\operatorname{Jac}X$ for $1\le n\le12$. By Mazur's theorem, rational torsion has order at most $12$. This is a $\Sigma_1$ condition.

So the whole condition is a computable disjunction of $\Sigma_1$ conditions.

Under finiteness of Ш, the complement is semi-decidable. Ranks are computable by $2^k$-descent, and the existence of a rational point on a genus-one curve is decidable (Manin: the Cassels–Tate pairing is nondegenerate on a finite Ш). The companion package ConditionalReductionsInDiophantineUndecidability, Theorem D8, gives details. ∎

Contrast. For general systems over $\mathbb Q$, unconditionally only $\mathrm{H10}(\mathbb Q)\le_m\mathrm{Inf}_\mathbb Q\in\Pi_2$ is known: add a free variable. $\Pi_2$-completeness would need (BB), finite-foldness of the definition of $\mathbb Z$, and the finite-fold hypothesis FF.

## 6. Mazur's conjecture versus (BB) (Q5)

**Theorem Q5.** Assume (BB), and let $V=\{F=0\}\subseteq\mathbb A^{1+m}$.

(a) The real closure $\overline{V(\mathbb Q)}$ has infinitely many connected components.

(b) Some smooth, locally closed (hence quasi-projective) subvariety $V_i\subseteq V$ defined over $\mathbb Q$ has the same property.

(c) $\overline{V(\mathbb Q)}$ is not semialgebraic.

*Proof.* (a) Let $\pi(t,\bar x)=t$. By continuity $\pi(\overline{V(\mathbb Q)})\subseteq\overline{\mathbb Z}=\mathbb Z$, and the image contains $\mathbb Z$. A connected set maps to a single integer, so there are infinitely many components.

(b) Stratify $V$ into finitely many smooth locally closed $V_i$ over $\mathbb Q$ by iterating "smooth locus, then singular locus". The closure of a finite union is the union of the closures, so one of the $\overline{V_i(\mathbb Q)}$ has infinitely many components.

(c) Semialgebraic sets have finitely many connected components. ∎

What (BB) leaves open:
1. The smooth projective form. For smooth projective $V$, is $\overline{V(\mathbb Q)}$ a finite union of connected sets? The argument above uses the unbounded coordinate $t$, and compactification may connect the pieces.
2. The forms for curves and for varieties with weak approximation are theorems (Cornelissen–Zahidi, Example 2.2), so they survive.

Density versions of Mazur's conjectures were refuted earlier, unconditionally, by Colliot-Thélène, Skorobogatov and Swinnerton-Dyer. For the rings $\mathbb Z[S^{-1}]$ with $S$ of density one, Poonen (J. Amer. Math. Soc. 16 (2003)) proved unconditionally both undecidability and the failure of the analogous Mazur-type statement. So (BB) completes, for $\mathbb Q$ itself, a pattern already established for large subrings.

## 7. The table

Each row lists an invariant and whether it holds unconditionally over $\mathbb Q$, needs (BB), or is refuted by (BB).

| Invariant | Unconditional over $\mathbb Q$ | Needs (BB) | Refuted by (BB) |
|---|---|---|---|
| H10$(\mathbb Q)$ in $\Sigma_1$ | yes | | |
| H10$(\mathbb Q)$ undecidable, 1-complete | | yes | |
| $\forall\exists$-theory undecidable | yes (Poonen; Koenigsmann) | | |
| $\mathbb Q\setminus\mathbb Z$ Diophantine | yes (Koenigsmann) | | |
| H10 decidable for: one unknown; degree $\le2$ (Hasse–Minkowski); two unknowns with geometric genus $0$ | yes | | |
| H10 in two unknowns, genus $\ge1$ | open. Genus one is decidable under finite Ш (Manin). Genus $\ge2$ needs an effective method for rational points; Faltings's theorem is ineffective | | |
| generic decidability at shapes $n+1>(d-1)2^d$ (Q1) | yes | | |
| a fixed undecidable shape | | yes | |
| inclusion of projections co-H10$(\mathbb Z)$-hard (Q2) | yes | | |
| inclusion of projections $\Pi_2$-complete | | yes | |
| zero-set inclusion $\equiv_m$ co-H10$(\mathbb Q)$ (Q3) | yes | | |
| Inf on plane curves in $\Sigma_1$ (Q4) | yes | | |
| Inf on systems $\Pi_2$-complete | | needs (BB), a finite-fold definition of $\mathbb Z$, and FF | |
| DPRM for $\mathbb Q$ (c.e. = Diophantine) | | yes | |
| $\mathbb Z[S^{-1}]$, $S$ finite: H10 undecidable (Q6) | yes | | |
| $\mathbb Z[S^{-1}]$, some recursive $S$ of density 1: H10 undecidable | yes (Poonen 2003) | | |
| every subring of $\mathbb Q$: H10 $\ge_m$ H10$(\mathbb Z)$ | | yes | |
| fields between $\mathbb Q$ and $\mathbb Q((t))$: $\mathbb Z$ has a Diophantine model | | yes (Anscombe–Fehm plus BB, for henselian fields with residue field $\mathbb Q$) | |
| Mazur's conjecture, all varieties / smooth quasi-projective / semialgebraic form | | | refuted (Q5) |
| Mazur's conjecture, smooth projective form | open | | not refuted by this argument |
| Mazur's conjecture for curves | yes (theorem) | | |
| "no Diophantine model of $\mathbb Z$ in $\mathbb Q$" (Cornelissen–Zahidi, from Mazur) | | | refuted |
| large-field collapse of Inf to $\Sigma_1$ | not applicable ($\mathbb Q$ is not large, by Faltings) | | |
| Galois source of undecidability (root problems) | not applicable (root problems over $\mathbb Q$ are decidable) | | |

## 8. H10 over $\mathbb Z[S^{-1}]$ with $S$ finite (Q6)

**Theorem Q6.** For every finite set of primes $S$, $\mathbb Z$ is Diophantine in $R=\mathbb Z[S^{-1}]$, so H10$(R)$ is undecidable (1-complete).

*Proof.* For each prime $p$, $\mathbb Z_{(p)}\cap\mathbb Q$ is Diophantine in $\mathbb Q$. This is classical, via norms from a quaternion algebra or a quadratic field in which $p$ is inert; see for example Poonen's lecture notes on Hilbert's tenth problem over rings of number-theoretic interest.

A rational $q$ is in $R$, and in $\mathbb Z$ iff $q\in\bigcap_{p\in S}\mathbb Z_{(p)}$. Rational unknowns are expressed in $R$ as $u/v$ with $v\neq0$, and $v\neq0$ is Diophantine in $R$: $vw=1+\sum_{i\le4}y_i^2$ (if $v=n/s$, take $w=ns$).

So $\mathbb Z=\{x\in R:\bigwedge_{p\in S}x\in\mathbb Z_{(p)}\}$ is Diophantine in $R$. Then H10$(\mathbb Z)\le_m$ H10$(R)$, and H10$(R)$ is c.e., hence 1-complete by Myhill. ∎

## 9. Open problems

1. The smooth projective form of Mazur's conjecture, under (BB).
2. Is any fixed shape $(n,d)$ undecidable over $\mathbb Q$ unconditionally?
3. Is inclusion of Diophantine subsets of $\mathbb Q$ $\Pi_2$-complete without (BB)? An unconditional $\Sigma_1$-hardness, from H10$(\mathbb Z)$ rather than its complement, would need a Diophantine definition of something like $\mathbb Z$.
4. Decide Inf for plane curves of genus one without finiteness of Ш.

## References

- M. Bhargava, A. Burungale, arXiv 2611.16130 (preprint).
- B. J. Birch, Forms in many variables, Proc. Roy. Soc. A 265 (1962).
- G. Cornelissen, K. Zahidi, Topology of Diophantine sets: remarks on Mazur's conjectures, arXiv math/0006140.
- J.-L. Colliot-Thélène, A. Skorobogatov, P. Swinnerton-Dyer, Acta Arith. 79 (1997).
- G. Faltings (1983).
- J. Koenigsmann, Defining $\mathbb Z$ in $\mathbb Q$, Ann. of Math. 183 (2016).
- B. Mazur, The topology of rational points, Experiment. Math. 1 (1992); Modular curves and the Eisenstein ideal (1977).
- Yu. I. Manin (1971).
- B. Poonen, Characterizing integers among rational numbers with a universal-existential formula, Amer. J. Math. 131 (2009); Hilbert's tenth problem and Mazur's conjecture for large subrings of $\mathbb Q$, J. Amer. Math. Soc. 16 (2003).
- S. Anscombe, A. Fehm, arXiv 1602.01233.
- J. Myhill (1955).
