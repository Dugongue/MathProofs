# Algebraic criteria cannot see analytic completeness — proofs

Status: informal, not independently audited.

## 0. Setting and notation

We work with four Diophantine problems already known to be $\Sigma^1_1$-complete (companion packages in this repository):

* $\mathcal R_1=(\mathbb Z^{\mathbb N},+,\cdot,\sigma)$, $\sigma$ the left shift (CoupledProductPrincipleForAnalyticCompleteness, ShiftCoupledSequenceRingsExactLevels);
* $\mathcal R_2=(W_{p^\infty}(\mathbb Z),+,\cdot,F)$, equivalently $(W(\mathbb Z),+,\cdot,F_p)$, identified with the ghost ring $D_p=\{w\in\mathbb Z^{\mathbb N}:w_k\equiv w_{k-1}\ (p^k)\}$ with $F$ = left shift (FrobeniusAloneOverWittVectors);
* $\mathcal R_3=(W(\mathbb Z),+,\cdot,V_2)$ (DiophantineProblemsOverWittVectors);
* $\mathcal R_4=(\mathcal O(\mathbb C^2),+,\cdot;z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2})$ (AnalyticCompletenessOfDiophantineProblemsInTwoVariables).

$\mathrm{Solv}_i$ is the set of finite systems (integer coefficients, coded by natural numbers) solvable in $\mathcal R_i$, $\mathrm{Non}_i$ its complement. $\mathrm{Solv}_i$ is $\Sigma^1_1$-complete and $\mathrm{Non}_i$ is $\Pi^1_1$-complete under computable many-one reductions. In all four cases the hardness reduction has the form $e\mapsto\Phi^i_e$ with
$$\Phi^i_e\in\mathrm{Solv}_i\iff T_e\text{ has an infinite path},$$
where $(T_e)$ is a uniformly computable family of subtrees of $\mathbb N^{<\mathbb N}$; and every solution of $\Phi^i_e$ computes a path of $T_e$ (in $\mathcal R_4$: from any Cauchy name of the solution; WitnessEffectivityLadderForAnalyticHilbertTenth, Thm 1(a); in $\mathcal R_1$–$\mathcal R_3$ the path is read off finitely many coordinates at a time).

Fix an acceptable enumeration of $\Sigma^1_1$ sets of natural numbers, $W^1_i=\{n\colon\exists\alpha\in\mathbb N^{\mathbb N}\ \forall m\ R_i(n,\alpha\restriction m)\}$ ($R_i$ the $i$-th computable relation), and put $P^1_i=\mathbb N\setminus W^1_i$; the $P^1_i$ enumerate the $\Pi^1_1$ sets. Preimages under computable maps are uniform: from $i$ and an index of a computable $f$ one computes $j$ with $W^1_j=f^{-1}(W^1_i)$ (substitute $f(n)$ for $n$ in $R_i$), and likewise for $P^1$.

A **criterion for unsolvability** is a set $C\subseteq\mathrm{Non}_i$ (sound: it only certifies unsolvable systems); a **criterion for solvability** is a set $C\subseteq\mathrm{Solv}_i$.

---

## 1. Productivity: every sound criterion of bounded complexity is defeated explicitly

**Theorem 1.** For each $i\le4$ there are computable functions $\pi,\pi'$ such that:

1. if $W^1_j\subseteq\mathrm{Non}_i$, then $\pi(j)\in\mathrm{Non}_i\setminus W^1_j$;
2. if $P^1_j\subseteq\mathrm{Solv}_i$, then $\pi'(j)\in\mathrm{Solv}_i\setminus P^1_j$.

So every $\Sigma^1_1$ sound unsolvability criterion, and every $\Pi^1_1$ sound solvability criterion, misses an explicit system computed from an index of the criterion. This covers every arithmetical and every hyperarithmetical criterion, in both directions.

*Proof.* (1) Let $Q=\{e:e\notin W^1_e\}$, a $\Pi^1_1$ set. If $W^1_e\subseteq Q$ then $e\in Q\setminus W^1_e$: indeed $e\in W^1_e$ would give $e\in Q$, i.e. $e\notin W^1_e$. Since $\mathrm{Non}_i$ is $\Pi^1_1$-complete there is a computable $f$ with $e\in Q\iff f(e)\in\mathrm{Non}_i$. Given $j$, compute $k$ with $W^1_k=f^{-1}(W^1_j)$ and put $\pi(j)=f(k)$. If $W^1_j\subseteq\mathrm{Non}_i$ then $W^1_k\subseteq f^{-1}(\mathrm{Non}_i)=Q$, so $k\in Q\setminus W^1_k$, so $f(k)\in\mathrm{Non}_i$ and $f(k)\notin W^1_j$ (else $k\in W^1_k$).

(2) Same with $Q'=\{e:e\notin P^1_e\}$, a $\Sigma^1_1$ set, and a computable $g$ with $e\in Q'\iff g(e)\in\mathrm{Solv}_i$ ($\Sigma^1_1$-completeness of $\mathrm{Solv}_i$). $\square$

**Corollary 2 (formalisable methods).** Let $T$ be a c.e. theory interpreting second-order arithmetic (e.g. ZFC, or ZFC plus large cardinals) and $\Pi^1_1$-sound for the statements "$\Phi$ has no solution in $\mathcal R_i$". Then from an index of $T$ one computes a system $\Phi_T$ that has no solution in $\mathcal R_i$ while $T$ does not prove that it has none. Dually, if $T$ is $\Sigma^1_1$-sound, one computes a solvable system whose solvability $T$ does not prove.

*Proof.* $\{\Phi:T\vdash\text{“}\Phi\text{ unsolvable”}\}$ is c.e., hence $\Sigma^1_1$, and contained in $\mathrm{Non}_i$ by soundness; apply Theorem 1(1). Dually with Theorem 1(2): a c.e. set is $\Pi^1_1$. $\square$

*Reading.* Any combination of algebraic geometry, Nevanlinna theory (second main theorem, defect relations), scheme theory or arithmetic duality that is carried out inside $T$ produces only a c.e. set of certified unsolvable systems. Corollary 2 is a Gödel-type phenomenon for these rings; the novelty is only that the unprovable instances are explicit polynomial systems over Witt vectors with Frobenius or entire functions with exponentials. It is not a forcing independence: each statement "$\Phi$ unsolvable" is $\Pi^1_1$, hence Shoenfield-absolute.

---

## 2. Local blindness

For a ring $A$ let $\mathcal R_1(A)=(A^{\mathbb N},+,\cdot,\sigma)$. For the ghost ring we use, for any ring $A\supseteq\mathbb Z$, $D_p(A)=\{w\in A^{\mathbb N}:w_k-w_{k-1}\in p^kA\}$ with $F$ = shift; $D_p(\mathbb Z_\ell)$ is the ghost image of $W_{p^\infty}(\mathbb Z_\ell)$, and $D_p(\mathbb R)=\mathbb R^{\mathbb N}$.

Let $H(u)=(u^2-2)(u^2-17)(u^2-34)$.

**Lemma 2.1.** $H$ has no root in $\mathbb Z$ (or $\mathbb Q$), and has a root in $\mathbb R$, in $\mathbb Z_\ell$ for every prime $\ell$, and in $\mathbb Z/m$ for every $m\ge1$.

*Proof.* $2,17,34$ are not rational squares. For $\ell$ odd, $\ell\ne17$: the Legendre symbols satisfy $(\tfrac{34}{\ell})=(\tfrac2\ell)(\tfrac{17}\ell)$, so one of $2,17,34$ is a nonzero square mod $\ell$, and Hensel's lemma lifts the root ($\ell$ odd, root nonzero mod $\ell$). $\ell=17$: $6^2=36\equiv2$, lift by Hensel. $\ell=2$: $17\equiv1\pmod8$ is a square in $\mathbb Z_2$. Roots in $\mathbb Z/m$ follow from roots in each $\mathbb Z_\ell$ by reduction and the Chinese remainder theorem. $\square$

**Construction.** Given a system $\Phi=\{E_1=0,\dots,E_r=0\}$ over $\mathcal R_1$ (resp. $\mathcal R_2$), let $\Phi^H=\{E_j\cdot H(u_j)=0\colon\ j\le r\}$ with fresh unknowns $u_1,\dots,u_r$.

**Theorem 3 (local blindness).** For $i\in\{1,2\}$ let $\Psi_e=(\Phi^i_e)^H$. Then:

1. $\Psi_e\in\mathrm{Solv}_i\iff\Phi^i_e\in\mathrm{Solv}_i\iff T_e$ has a path; so $\{e\colon\Psi_e\in\mathrm{Solv}_i\}$ is $\Sigma^1_1$-complete;
2. for every $e$, $\Psi_e$ is solvable over $\mathcal R_1(A)$ for $A\in\{\mathbb R,\mathbb C,\mathbb Q_\ell,\mathbb Z_\ell,\mathbb Z/m\}$ (all primes $\ell$, all $m$) and, for $i=2$, over $D_p(\mathbb Z_\ell)$ and $D_p(\mathbb R)$;
3. for $i=1$, the "finite window" truncations of $\Phi^1_e$ (only the equations at indices $\le K$) are solvable over $\mathbb Z$ for every $K$ and every $e$, with the countdown system of the companion package as $\Phi^1_e$ (see 2.3).

Hence every criterion that only consults solvability over completions, residue rings, or finite windows returns "locally solvable" on a family whose global solvability is $\Sigma^1_1$-complete; and this includes the Archimedean local problem $\mathcal R_1(\mathbb R)$, which is itself $\Sigma^1_1$-complete (ShiftCoupledSequenceRingsExactLevels).

*Proof.* (1) In $\mathcal R_1$ and $D_p$ operations are coordinatewise in $\mathbb Z$; for integer $u_{j,k}$, $H(u_{j,k})\ne0$ (Lemma 2.1), and $\mathbb Z$ is a domain, so $E_j\cdot H(u_j)=0$ forces every coordinate of $E_j$ to vanish. Conversely a solution of $\Phi$ with arbitrary $u_j$ solves $\Phi^H$.

(2) Let $\lambda$ be a root of $H$ in $A$ and put $u_j=(\lambda,\lambda,\dots)$ and all other unknowns $0$. Each equation of $\Psi_e$ becomes $E_j(0)\cdot H(\lambda)=0$. The constant sequence lies in $D_p(A)$ and is fixed by $F$, so the same choice works in $D_p(\mathbb Z_\ell)$ and $D_p(\mathbb R)$.

(3) In the countdown system (written out in the companion package WindowPropernessDichotomyForShiftDiophantineProblems, §5), take $m_k=1$ for all $k\le K+1$ (no boundary), registers $R_{i,k}=K+2-k$, decrement bits $1$, and $A,B,C$ arbitrary constants: every equation at an index $\le K$ holds (load and check equations carry the factor $1-m$, the progress witness is $\sum_iR_{i,k}-1\ge0$). $\square$

**Remarks.** (a) The trick does not apply to $\mathcal R_4$: the constants $\mathbb C\subset\mathcal O(\mathbb C^2)$ contain roots of $H$. For entire functions the natural "local" data are restrictions to compact sets, and the corresponding question (H10 over the bidisc) is open (ZeroSetCriterionForAnalyticCompleteness, §3).
(b) Over $\mathcal R_3$ the same construction should work with local rings $W(\mathbb Z_\ell)$ and $W(\mathbb R)$ (constant ghost sequences satisfy Dwork's congruences, and part (1) only uses that operations are coordinatewise in ghost coordinates). We state the theorem only for $i\in\{1,2\}$, where every equation was checked.

---

## 3. Tame invariants of the coefficients

**Universal family.** By DPRM there is one polynomial $P(e,a,b,\bar c)\in\mathbb Z[e,a,b,c_1,\dots,c_q]$ with $\mathrm{Succ}_{T_e}(a,b)\iff\exists\bar c\in\mathbb N^q\ P(e,a,b,\bar c)=0$. Substituting $P(e,\cdot)$ in the reductions of the companion packages gives, for each $i$, one system $U_i(e;X)$ whose coefficients are polynomials in the integer parameter $e$, with $U_i(e)\in\mathrm{Solv}_i\iff T_e$ has a path. Choosing the enumeration $(T_e)$ so that path existence is $\Sigma^1_1$-complete, $\{e:U_i(e)\in\mathrm{Solv}_i\}$ is $\Sigma^1_1$-complete. Write $c(e)\in\mathbb Z^M$ for the coefficient vector of $U_i(e)$ (fixed monomial support).

A **tame invariant** is a map $\iota$ on coefficient vectors that is constant on each piece of a finite partition of $\mathbb R^M$ into semialgebraic sets, or of $\mathbb C^M$ (or $\overline{\mathbb Q}^M$) into constructible sets. Examples: dimension, degree, number of irreducible or geometric components, arithmetic genus and Hilbert polynomial of the fibre of a fixed family, smoothness, singularity type in a fixed list, the Newton polygon or Newton polytope of a fixed polynomial (it depends only on which coefficients vanish), the number of real roots of a fixed univariate polynomial, the truth value of any first-order formula of the ordered field $\mathbb R$ or of the field $\mathbb C$ in the coefficients (Tarski–Seidenberg, Chevalley).

**Theorem 4.** For every tame invariant $\iota$, the map $e\mapsto\iota(c(e))$ is eventually constant on $\mathbb N$. Consequently every criterion of the form "$U_i(e)$ is solvable iff $\iota(c(e))\in G$" errs on an infinite set of instances, and this error set is $\Sigma^1_1$-complete or $\Pi^1_1$-complete.

*Proof.* $c\colon\mathbb R\to\mathbb R^M$ is polynomial, so the preimage of a semialgebraic set is a semialgebraic subset of $\mathbb R$, i.e. a finite union of points and intervals; its intersection with $\mathbb N$ is finite or cofinite. The finitely many pieces partition $\mathbb N$, so exactly one contains a tail $[e_0,\infty)$. For constructible pieces of $\mathbb C^M$, preimages under $c$ are constructible in $\mathbb C$, i.e. finite or cofinite. Thus $\iota(c(e))$ is constant for $e\ge e_0$, and the criterion gives one fixed answer on $[e_0,\infty)$. If that answer is "solvable", the error set is $\mathrm{Non}\cap[e_0,\infty)$, which is $\Pi^1_1$-complete (a finite modification of a $\Pi^1_1$-complete set); otherwise it is $\mathrm{Solv}\cap[e_0,\infty)$, $\Sigma^1_1$-complete. $\square$

*Limit of the statement.* $p$-adically definable invariants (Macintyre's language) need not be eventually constant along $\mathbb N$ (e.g. the parity of $v_p(e)$); for them Theorem 1 still applies, since such an invariant composed with $c$ is computable.

---

## 4. Height and growth barriers

**Heights.** For $\mathcal R_1,\mathcal R_2,\mathcal R_3$ the height of a solution is the function $k\mapsto\max_j|X^{(j)}_k|$ (ghost coordinates). For $\mathcal R_4$ it is $r\mapsto\max_j\max_{\|z\|\le r}|X^{(j)}(z)|$.

**Theorem 5.**
1. For every function $h\colon\mathbb N\to\mathbb N$, "$\Phi$ has a solution of height $\le C\cdot h$ for some $C$" is $\Sigma^0_2(h)$, uniformly in $\Phi$; for computable $h$ it is $\Sigma^0_2$. For $\mathcal R_4$ and $h(r)=e^{r^\rho}$ this is the companion result GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo.
2. There is a computable family $\Psi'_e$ (for each $i\le4$) with $\{e\colon\Psi'_e\text{ solvable}\}$ $\Sigma^1_1$-complete such that no solution of any $\Psi'_e$ is hyperarithmetical and no solution has height bounded by a hyperarithmetical function. In particular, for $\mathcal R_4$, no solution has finite order, and for $\mathcal R_1$–$\mathcal R_3$ no solution has ghost coordinates bounded by any computable (or hyperarithmetical) function.
3. Hence the set of $e$ such that $\Psi'_e$ is solvable but has no solution of computably bounded height is $\Sigma^1_1$-complete, while every bounded-height criterion is arithmetical.

*Proof.* (1) For $\mathcal R_1$–$\mathcal R_3$: with $C$ fixed, the candidate solutions form a finitely branching tree with $h$-computable branching bound (coordinate $k$ ranges over $[-Ch(k),Ch(k)]$), and the conditions (equations at each index, Dwork congruences) are checked on finite prefixes. By König's lemma a path exists iff every level is nonempty, a $\Pi^0_1(h)$ condition; with $\exists C$ in front, $\Sigma^0_2(h)$. For $\mathcal R_4$: the set of entire functions with $|F(z)|\le Ch(\|z\|)$ is compact (Montel) and effectively compact relative to $h$ by Cauchy's estimates, and the argument of GrowthBoundsCut..., Thm 1, relativises.

(2) Let $\mathcal H$ be a computable tree on $\mathbb N$ with an infinite path but no hyperarithmetical path (Kleene; e.g. the tree of finite descending sequences in a Harrison linear order). Let $T'_e$ be the computable tree whose paths are the pairs $\alpha\oplus\beta$ with $\alpha\in[T_e]$, $\beta\in[\mathcal H]$. Then $T'_e$ has a path iff $T_e$ does, and $T'_e$ has no hyperarithmetical path. Let $e\mapsto e'$ be computable with $T_{e'}=T'_e$ and $\Psi'_e=\Phi^i_{e'}$. Solvability is $\Sigma^1_1$-complete. Every solution computes a path of $T'_e$ (§0), so it is not hyperarithmetical. Suppose a solution had height $\le C h$ with $h$ hyperarithmetical. The set of solutions of height $\le Ch$ is then a nonempty $\Pi^0_1(h)$ class in a space that is effectively compact relative to $h$ (as in (1)). Such a class has a member computable from $h'$: in $\mathcal R_1$–$\mathcal R_3$ take the leftmost path of the finitely branching tree, computable from $h'$ because "the subtree above a node is infinite" is $\Pi^0_1(h)$; in $\mathcal R_4$ bisect the product of coefficient discs, keeping at each step a closed sub-box whose intersection with the class is nonempty ($\Pi^0_1(h)$, decided by $h'$). That member is hyperarithmetical, a contradiction. Finite order means height $\le C e^{r^\rho}$ for some $\rho$, which is computable.

(3) $\mathrm{Solv}=B\cup(\mathrm{Solv}\setminus B)$ where $B=\bigcup_{h\text{ computable}}\mathrm{Solv}_h$ is $\Sigma^0_3$ (an index of a total $h$ is a $\Pi^0_2$ condition). On the family $\Psi'_e$, $B$ is empty by (2), so $\mathrm{Solv}\setminus B$ restricted to the family equals $\mathrm{Solv}$ there, which is $\Sigma^1_1$-complete. $\square$

*Reading.* Newton polygons, growth indicators, orders and types, Nevanlinna characteristic bounds: every criterion that asserts the existence of a solution with prescribed computable (even hyperarithmetical) growth is arithmetical (resp. hyperarithmetical), and the $\Sigma^1_1$ content lives entirely in solutions whose growth is not hyperarithmetically bounded. This complements the witness-effectivity ladder (companion package), which restricts the *complexity* of witnesses instead of their *size*.

---

## 5. What fails: the meagre / measure-zero formulation of a barrier

A natural formulation of "algebra decides only a small part" is: *every sound criterion decides solvability only on a meagre or null set of instances.* For integer-coefficient systems the instance space is countable, so category and measure are trivial. For parametrised families with coefficients in the ring itself, the formulation is false.

**Theorem 6.**
1. Let $\mathcal P$ be a Polish space and $S\subseteq\mathcal P$ analytic (e.g. $\mathcal P=\mathcal R^M$ with the product of the Fréchet topology on $\mathcal O(\mathbb C^2)$, or $\mathcal P=W(\mathbb Z)^M\cong(\mathbb Z^{\mathbb N})^M$, and $S$ the set of parameter values for which a fixed system $\Phi(a;X)$ is solvable). Then there is an open $U\subseteq\mathcal P$ with $S\triangle U$ meagre, and for every Borel probability measure $\mu$ a Borel $B$ with $\mu(S\triangle B)=0$.
2. (0–1 law) Let $\mathcal P=(\mathbb Z^{\mathbb N})^M$ and let $\Phi(a;X)$ be a system over $\mathcal R_1$ in which the parameters $a$ enter as sequence-valued coefficients. Then $S=\{a\colon\Phi(a;\cdot)\text{ solvable}\}$ is either meagre or comeagre, and for every shift-invariant ergodic Borel probability $\mu$ (e.g. an i.i.d. product measure) $\mu(S)\in\{0,1\}$.
3. The generic value is as hard as the problem: for every system $\Psi$ over $\mathcal R_1$, adding a dummy parameter gives a family whose generic value (comeagre or meagre; measure $1$ or $0$) is "solvable" iff $\Psi$ is solvable. So the map from parametrised systems to their generic value is $\Sigma^1_1$-hard.

*Proof.* (1) Analytic sets have the Baire property and are universally measurable (Lusin–Sierpiński; Lusin). $S$ is analytic as the projection of the closed (in the ring cases, $G_\delta$ or closed) set of pairs (parameter, solution).

(2) If $X$ solves $\Phi(a;\cdot)$ then $\sigma X$ solves $\Phi(\sigma a;\cdot)$, since the equations hold at every index. So $\sigma(S)\subseteq S$. By (1), if $S$ is not meagre it is comeagre in some basic open set $N_s$ (all sequences beginning with the finite pattern $s$, $|s|=n$). The map $\sigma^n$ restricted to $N_s$ is a homeomorphism onto $\mathcal P$, so $\sigma^n(S\cap N_s)$ is comeagre in $\mathcal P$, and it is contained in $S$. For the measure: $S\subseteq\sigma^{-1}(S)$ and $\mu(\sigma^{-1}S)=\mu(S)$, so $S$ is invariant modulo a null set, and ergodicity gives $\mu(S)\in\{0,1\}$.

(3) Immediate. $\square$

*Reading.* In parameter spaces, analytic completeness is invisible to genericity: a Borel (indeed open) criterion is correct off a meagre set, and for shift-invariant families the generic answer is a single bit. The difficulty is not that algebra decides only a small set, but that *which* bit is generic, or *which* finite instance one holds, is as hard as the original problem. The correct barrier statements are the effective ones of §§1–4.

---

## 6. Summary of the barrier pattern

| Criterion type | Complexity of the criterion | Barrier |
|---|---|---|
| any sound $\Sigma^1_1$ unsolvability test (arithmetical, HYP, proofs in a c.e. sound theory) | $\le\Sigma^1_1$ | explicit counterexample, computable from an index (Thm 1, Cor 2) |
| solvability over $\mathbb R,\mathbb Z_\ell,\mathbb Z/m$, finite windows | decidable, $\Pi^0_1$, $\Sigma^1_1$-complete, $\Pi^0_1$ | passes on a $\Sigma^1_1$-complete family (Thm 3) |
| semialgebraic / constructible invariants of the coefficients | tame | eventually constant on the universal family (Thm 4) |
| existence of a solution with HYP-bounded height / finite order / prescribed Newton–growth data | $\Sigma^0_2(h)$ | no such solution on a $\Sigma^1_1$-complete family (Thm 5) |
| genericity (meagre, null) | — | false as a barrier: Baire property, 0–1 law (Thm 6) |

## References

* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955); On the forms of the predicates in the theory of constructive ordinals (II), Amer. J. Math. 77 (1955) (computable trees without hyperarithmetical paths).
* J. Harrison, Recursive pseudo-well-orderings, Trans. AMS 131 (1968).
* N. Lusin, W. Sierpiński (Baire property and measurability of analytic sets); A. S. Kechris, Classical Descriptive Set Theory, Springer 1995 (general reference; no theorem number is relied upon).
* J. R. Shoenfield (absoluteness), for the remark after Corollary 2.
* A. Tarski, A. Seidenberg, C. Chevalley (quantifier elimination, constructibility); A. Macintyre ($p$-adic definable sets).
* M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (DPRM).
* Companion packages in this repository: AnalyticCompletenessOfDiophantineProblemsInTwoVariables, DiophantineProblemsOverWittVectors, FrobeniusAloneOverWittVectors, CoupledProductPrincipleForAnalyticCompleteness, ShiftCoupledSequenceRingsExactLevels, GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, WitnessEffectivityLadderForAnalyticHilbertTenth, ZeroSetCriterionForAnalyticCompleteness, WindowPropernessDichotomyForShiftDiophantineProblems.
