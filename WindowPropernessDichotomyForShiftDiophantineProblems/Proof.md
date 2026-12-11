# The window-properness dichotomy for shift Diophantine problems — proofs

Status: informal, not independently audited.

## 0. Setting

**Shift systems.** A system over $(\mathbb Z^{\mathbb N},+,\cdot,\sigma)$, with $\sigma$ the left shift and integer constants, is a finite set of equations between terms built from unknown sequences, integers, $+,\cdot,\sigma$. Every Σ¹₁-hardness proof for Witt vectors with Frobenius (ghost coordinates, $F$ = shift) and for $\mathcal O(\mathbb C^2)$ with exponentials (values on the lines $z_2=n$) in our companion packages runs through systems of this shape.

**Window form.** A *window system* is a finite list $E=(E_1,\dots,E_s)$ of polynomials in $\mathbb Z[x_1,\dots,x_n,y_1,\dots,y_n]$. A *solution* is a sequence $(x_k)_{k\in\mathbb N}$ in $\mathbb Z^n$ with $E(x_k,x_{k+1})=0$ for every $k$. We write $W_S=\{(x,y):E(x,y)=0\}$, $W_S(\mathbb R)$ for its real points, $\pi:W_S(\mathbb R)\to\mathbb R^n$ for the first projection, and $|\cdot|$ for the sup norm.

**Lemma 0.1 (normal forms).** (a) From every shift system one computes a window system with the same solvability, and conversely. (b) A window system is equivalent to the single equation $\sum_jE_j^2=0$, with the same real variety $W_S(\mathbb R)$. (c) Over $(D_p,+,\cdot,F)$ (ghost ring of $W_{p^\infty}(\mathbb Z)$), every system is equivalent to one in which $F$ occurs only in equations $X=F(Y)$ between unknowns, i.e. linear in $F$ and of $F$-depth one.

*Proof.* (a) Let $d$ be the maximal nesting of $\sigma$. Put $\xi_k=(X^{(j)}_{k+t})_{j\le r,\,0\le t<d}$. An equation becomes a polynomial condition on $(\xi_k,\xi_{k+1})$, and adding the overlap conditions $\xi_{k+1}[j,t]=\xi_k[j,t+1]$ for $t<d-1$ gives a bijection between solutions. Conversely, the coordinates of $x$ become unknowns $X^{(i)}$, and $y_i$ becomes $\sigma X^{(i)}$. (b) A sum of squares of integers (or of reals) vanishes iff each term does. (c) Replace each subterm $F(t)$ by a fresh unknown $X$ together with $X=F(Y)$ and $Y=t$. $\square$

So shape restrictions on the operator alone (linear in Frobenius, bounded Frobenius or shift depth, a single equation) do not lower the complexity of any problem class. The level is controlled by the *ring part*, namely the real geometry of the window correspondence $\pi$.

**Definitions.**
* $S$ is *bounded* if $W_S(\mathbb R)$ is bounded.
* $S$ is a *graph system* if $E$ consists of $y-f(x)$ for a polynomial map $f\in\mathbb Z[x]^n$, together with constraints $g(x,y)=0$.
* $S$ is *proper* if $\pi$ is proper: for each $r$ the set $\{(x,y)\in W_S(\mathbb R):|x|\le r\}$ is bounded.
* The *non-proper locus* is $B_S=\{x\in\mathbb R^n\colon\pi^{-1}(x)\text{ is unbounded}\}$.
* $S$ is *proper off one bit* if $E$ contains $m_y(m_y-1)$ for a designated coordinate $m$ and $\pi$ restricted to $W_S(\mathbb R)\cap\{m_y=1\}$ is proper.
* $S$ has *finite integer fibres* if $\{y\in\mathbb Z^n:E(x,y)=0\}$ is finite for every $x\in\mathbb Z^n$.

Bounded and graph systems are proper; proper systems are proper off one bit (add a dummy bit $m$ with $m_y=1$ forced; the hardness proofs below never need this).

**Lemma 0.2 (Tarski).** Boundedness, properness and "proper off one bit" are decidable. For a proper $S$ there is a computable $\beta$ with $|y|\le\beta(r)$ whenever $(x,y)\in W_S(\mathbb R)$ and $|x|\le r$. For an integer point $x\notin B_S$ one computes a bound on $|y|$ over $\pi^{-1}(x)$, and membership $x\in B_S$ is decidable for integer $x$.

*Proof.* Each property is a first-order sentence over the real field ($\forall r\,\exists R\,\forall x,y\,[E(x,y)=0\wedge|x|\le r\to|y|\le R]$, etc.), and Tarski's procedure decides it. For $\beta(r)$ search $R=0,1,2,\dots$ and test the sentence $\forall x,y\,(E=0\wedge|x|\le r\to|y|\le R)$. This terminates by properness. The pointwise statements are the same with $x$ fixed. $\square$

---

## 1. Bounded windows: decidable

**Theorem 1.** Solvability of bounded window systems is decidable.

*Proof.* If $W_S(\mathbb R)\subseteq[-R,R]^{2n}$ ($R$ computable by Tarski), the integer points of $W_S$ form a finite computable set, i.e. a finite digraph $G$ on $V\subseteq[-R,R]^n\cap\mathbb Z^n$ with edges $x\to y$ iff $E(x,y)=0$. A solution is an infinite walk in $G$, and an infinite walk exists iff $G$ contains a directed cycle. $\square$

This is the finite-alphabet case (subshifts of finite type). Compare $\mathbb F_q^{\mathbb N}$, which is decidable (companion package CoupledProductPrincipleForAnalyticCompleteness).

---

## 2. Graph systems: exactly Hilbert's tenth problem over ℤ

**Theorem 2.** Solvability of graph systems is $\equiv_1$ H10$(\mathbb Z)$, hence $\Sigma^0_1$-complete.

*Proof.* A solution is an orbit $x_{k+1}=f(x_k)$ with $h(f^k(x_0))=0$ for all $k$, where $h(x)=g(x,f(x))$. Let $I_k=(h,h\circ f,\dots,h\circ f^k)\subseteq\mathbb Q[x]$. Let $K$ be the least index with $h\circ f^{K+1}\in I_K$ (componentwise; decidable by Gröbner bases). It exists because $\mathbb Q[x]$ is Noetherian. Then $I_{K+1}=I_K$. Inductively, if $h\circ f^{K+j}\in I_K$, write $h\circ f^{K+j}=\sum_{t\le K}a_t\cdot(h\circ f^t)$; composing with $f$ gives $h\circ f^{K+j+1}=\sum_t(a_t\circ f)(h\circ f^{t+1})\in I_{K+1}=I_K$. So $x_0$ has an orbit satisfying all constraints iff $h\circ f^j(x_0)=0$ for $j\le K$. The orbit stays integral because $f$ has integer coefficients. This is a finite system over $\mathbb Z$, computed from $S$. Conversely H10$(\mathbb Z)$ embeds with $f=\mathrm{id}$ and $g$ the given polynomial. Both problems are cylinders, so $m$-equivalence gives $\equiv_1$. $\square$

*Remark.* This is the Noetherian mechanism behind decidability over algebraically closed coefficients (Ovchinnikov–Pogudin–Scanlon). Over $\mathbb Z$ it stops exactly at H10$(\mathbb Z)$. The next section shows that as soon as the next state is *implicit* (a finite correspondence instead of a polynomial map), the level jumps.

---

## 3. Proper windows: Σ⁰₂-complete

**Theorem 3.** (a) Solvability of proper window systems is $\Sigma^0_2$. (b) It is $\Sigma^0_2$-complete, already for proper systems whose integer correspondence is a partial function on states up to finitely many four-square witnesses.

*Proof of (a).* With $\beta$ from Lemma 0.2: $S$ is solvable iff $\exists x_0\in\mathbb Z^n\ \forall K\ \exists(x_1,\dots,x_K)$ with $|x_{k+1}|\le\beta(|x_k|)$ and $E(x_k,x_{k+1})=0$. The inner quantifier is bounded, hence decidable. Given $x_0$, the tree of valid prefixes is finitely branching, so by König's lemma it has an infinite path iff it has nodes at every level. $\square$

### 3.1 A self-stabilising counter machine

Counter machines have registers $r_1,\dots,r_L\in\mathbb N$, states $1,\dots,s$, instructions $\mathrm{INC}(i,b)$ and $\mathrm{JZDEC}(i,b,c)$ (if $r_i=0$ go to $b$, else decrement and go to $c$), and halting states without instructions. An *immortal configuration* is one whose run never halts.

**Lemma 3.1.** Let $R(e,k,n)$ be primitive recursive and $A=\{e\colon\exists k\,\forall n\,R(e,k,n)\}$. From $e$ one computes a counter machine $M_e$ such that $M_e$ has an immortal configuration iff $e\in A$. Moreover $M_e$ can be built so that in every infinite run each register is driven to $0$ by a decrement loop at least once in each pass through a designated state $L_0$, and $L_0$ is passed infinitely often.

*Proof.* Put $R'(e,k,n)=\forall m\le n\,R(e,k,m)$, primitive recursive and downward closed in $n$. Fix a LOOP program for $\chi_{R'}$ (Meyer–Ritchie: the primitive recursive functions are exactly the LOOP-computable ones). Compile it in the standard way into a counter-machine subroutine Sub with input registers $E',K',N'$, output $O$, and scratch registers. Each LOOP statement "LOOP $x$ DO $P$ END" gets its own counter $c$: copy $x$ into $c$, then "while $c\ne0$: $c{-}{-}$; $P$".

*Claim: from every configuration whose state lies in Sub, the run leaves Sub after finitely many steps.* Induction on the program. Assignments compile to loops that decrement a register to $0$ (and copy through a temporary), and these terminate from any register values. A sequential composition terminates because each part does. A loop: its counter $c$ is modified only by its own decrement, each pass through the body terminates by induction, and each pass decreases $c$ by one, so it exits after at most $c$ passes. The copy prelude terminates.

$M_e$: in state $L_0$, drive every register other than $K,N$ to $0$ (one decrement loop each). Then set $E'=e$ by $e$ hard-coded increments, and copy $K\to K'$ and $N\to N'$, each by moving the register into a temporary and back (the move is a decrement loop that drives $K$, resp. $N$, to $0$ and then restores it). Run Sub, then test $O$: if $O=0$ halt, otherwise increment $N$ and return to $L_0$. $M_e$ never modifies $K$ except by the copy-and-restore.

If $e\in A$ with witness $k$, the configuration (state $L_0$, $K=k$, all else $0$) is immortal: pass $j$ computes $R'(e,k,j)=1$.

Conversely, take an infinite run. Every segment of it is finite between visits to $L_0$, by the claim and since the other loops are decrement loops, so $L_0$ is visited infinitely often. From the second visit on, the pass starts at $L_0$ with fixed $K=k$ and $N=n_0+j$ at the $j$-th visit. Sub starts with zeroed scratch, so it computes $R'(e,k,n_0+j)$ correctly, and the run would halt if this were $0$. So $R'(e,k,n)$ holds for all $n\ge n_0$, and by downward closure $\forall n\,R(e,k,n)$. Every register is driven to $0$ in every pass, by construction. $\square$

(The undecidability, indeed $\Pi^0_2$-completeness, of the *uniform halting* problem, "every configuration halts", goes back to G. T. Herman for Turing machines. Lemma 3.1 is the counter-machine version, with the extra robustness needed below.)

### 3.2 Encoding as a proper window system

The configuration vector is $x=(q,r_1,\dots,r_L,v_{i,t})$ ($i\le L$, $t\le4$). The window equations $E(x,y)$ are:

* $\prod_{a=1}^{s}(q-a)=0$ and the same for $q_y$;
* $r_i=\sum_tv_{i,t}^2$ and $r_{i,y}=\sum_tv_{i,t,y}^2$ (nonnegativity, for both $x$ and $y$);
* $\mathrm{Step}(x,y)$: the disjunction over instructions. For $\mathrm{INC}(i,b)$ at state $a$: $q=a$, $q_y=b$, $r_{i,y}=r_i+1$, $r_{j,y}=r_j$ ($j\neq i$). For $\mathrm{JZDEC}(i,b,c)$ at state $a$, two disjuncts: ($q=a$, $r_i=0$, $q_y=b$, $r_y=r$) and ($q=a$, $q_y=c$, $r_{i,y}=r_i-1$, $r_{j,y}=r_j$). The disjunction of conjunctions is written as the conjunction, over choice functions, of products of one equation from each disjunct. This is equivalent in any integral domain and over $\mathbb R$.

Over $\mathbb Z$: if $r_i\ge1$, only the decrement disjunct can hold; if $r_i=0$, the decrement disjunct would give $r_{i,y}=-1$, contradicting nonnegativity of $y$. At a halting state no disjunct holds. So integer solutions are exactly infinite runs (with four-square witnesses), and $S_e$ is solvable iff $M_e$ has an immortal configuration iff $e\in A$.

*Properness.* Over $\mathbb R$, given $|x|\le r$: $q_y\in\{1,\dots,s\}$, $r_y$ differs from $r$ by at most $1$ in one coordinate, and $|v_y|\le\sqrt{r+1}$. So the fibre is bounded and $S_e$ is proper. Choosing $R$ so that $A$ is $\Sigma^0_2$-complete (Kleene normal form) proves Theorem 3(b). $\square$

**Lemma 3.2 (real robustness).** Every real solution of $S_e$ yields an immortal integer configuration of $M_e$.

*Proof.* In a real solution the states are integers in $\{1,\dots,s\}$, registers are reals $\ge0$, and each step changes one register by $\pm1$ or performs a zero test. A decrement loop applied to a register with value in $(0,1)$ gets stuck: $r\ne0$, and $r-1<0$ is excluded by nonnegativity. So in an infinite real run every decrement loop ends at exactly $0$, which shows the register was a nonnegative integer. By Lemma 3.1 every register is driven to $0$ in every pass through $L_0$. (Over $\mathbb R$ the finiteness of passes holds for the same reason as in the claim, since a loop on a real counter $c\ge0$ is stuck or exits after at most $\lceil c\rceil+1$ passes.) So the configuration at the second visit to $L_0$ is integral, and it is immortal. $\square$

---

## 4. The choice-recurrence theorem

**Theorem 4.** (a) For every window system $S$, "S has a solution $(x_k)$ with $x_k\in B_S$ for only finitely many $k$" is $\Sigma^0_2$, uniformly in $S$. (b) There is a computable family $S'_e$ of window systems, each proper off one bit, such that $\{e:S'_e\text{ solvable}\}$ is $\Sigma^1_1$-complete and every solution of every $S'_e$ meets $B_{S'_e}$ infinitely often.

So the whole $\Sigma^1_1$ content of shift Diophantine problems lies in solutions that return infinitely often to the non-proper locus, where real algebraic geometry gives no bound on the next state. With finitely many unbounded choices the level is at most $\Sigma^0_2$.

*Proof.* (a) Such a solution exists iff there are $K$ and a valid prefix $(x_0,\dots,x_K)$ such that the tree of continuations $(x_{K+1},x_{K+2},\dots)$ with every $x_k\notin B_S$ ($k\ge K$) is infinite. For integer $x\notin B_S$, Lemma 0.2 computes a bound for the fibre and decides $x\in B_S$. So that tree is finitely branching with computable bounds, and "infinite" is $\Pi^0_1$ by König's lemma. With $\exists K,\exists$ prefix in front, the condition is $\Sigma^0_2$.

(b) Let $S_e$ be the countdown family of §5 (proper off one bit, $\Sigma^1_1$-complete). Let $\mathcal H$ be a computable tree with a path but no hyperarithmetical path (Kleene, Harrison), and let $T'_e$ have paths $\alpha\oplus\beta$, $\alpha\in[T_e]$, $\beta\in[\mathcal H]$. Put $S'_e=S_{e'}$ with $T_{e'}=T'_e$. Solvability is still $\Sigma^1_1$-complete, and every solution computes a path of $T'_e$ (§5), so no solution is hyperarithmetical. If some solution met $B_{S'_e}$ only finitely often, the proof of (a) would give a nonempty finitely branching computably bounded tree of solutions above a finite prefix. Its leftmost path is computable from $0'$, so there would be an arithmetical solution, a contradiction. $\square$

---

## 5. One non-proper bit: Σ¹₁-complete

**Theorem 5.** Solvability of window systems that are proper off one bit is $\Sigma^1_1$-complete.

*Upper bound.* Any shift system: $\exists$ a sequence $\forall k$ (a decidable check), i.e. $\Sigma^1_1$.

*The countdown system $S_e$.* This is adapted from the four-squares countdown of Pogudin–Scanlon–Wibmer and the phase version in the companion package FrobeniusAloneOverWittVectors, rearranged so that every coordinate of $y$ is bounded by the window equations whenever $m_y=1$. By DPRM fix $P(e,a,b,\bar c)$ with $\mathrm{Succ}_{T_e}(a,b)\iff\exists\bar c\in\mathbb N^q\,P(e,a,b,\bar c)=0$, where $\mathrm{Succ}_T(a,b)$ says $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown j\rangle\in T$. The coding is chosen so that $\langle\sigma^\frown j\rangle>\langle\sigma\rangle\ge0$; in particular $\mathrm{Succ}(a,a)$ never holds and $b\ge1$. Coordinates: a bit $m$; values $A,B,C_1,\dots,C_q$; registers $R_0,\dots,R_{q+1}$; bits $E_0,\dots,E_{q+1}$; a progress value $s$; four-square witnesses for $A,B,C_j,R_i,s$. The window equations, where "$Z\ge0$" abbreviates $Z=\sum_{t\le4}w_{Z,t}^2$ with the witnesses as coordinates:

*$y$-local (and the same for $x$, to cover index $0$):*
$m_y(m_y-1)=0$; $E_{i,y}(E_{i,y}-1)=0$; $(1-E_{i,y})R_{i,y}=0$; $R_{i,y}\ge0$, $A_y,B_y,C_{j,y}\ge0$, $s_y\ge0$; $(1-m_y)(R_y-(A_y,B_y,\bar C_y))=0$; $(1-m_y)P(e,A_y,B_y,\bar C_y)=0$; $(1-m_y)s_y=0$.

*coupling:*
$m_y(R_{i,y}-R_{i,x}+E_{i,x})=0$; $m_y(A_y-A_x)=m_y(B_y-B_x)=m_y(C_{j,y}-C_{j,x})=0$; $(1-m_y)R_{i,x}=0$; $(1-m_y)(A_y-B_x)=0$; $m_y(s_y-\sum_iR_{i,x}+1)=0$.

An index $k$ with $m_k=0$ is a *boundary*.

*Proper off the bit.* On $W\cap\{m_y=1\}$: $R_y=R_x-E_x$, $(A,B,\bar C)_y=(A,B,\bar C)_x$, $s_y=\sum R_{i,x}-1$, $E_y,m_y$ are bits, and every four-square witness of $y$ is bounded by the square root of a quantity already bounded. So the fibre over $|x|\le r$ is bounded. When $m_y=0$ the fibre is unbounded in $(B_y,\bar C_y)$. This is the single non-proper bit.

*Soundness.* Take an integer (or even real) solution.
(i) There are infinitely many boundaries. Otherwise $m_k=1$ for $k>k_0$. Then for $k\ge k_0$, $s_{k+1}=\sum_iR_{i,k}-1\ge0$, so some $R_{i,k}>0$, so $E_{i,k}=1$, and $R_{k+1}=R_k-E_k$ gives $\sum_iR_{i,k+1}\le\sum_iR_{i,k}-1$. Registers are $\ge0$, so this is impossible for more than $\sum_iR_{i,k_0}+1$ steps.
(ii) Let $k<k'$ be consecutive boundaries. On $(k,k']$ the values $A,B,\bar C$ are held at their values at $k$, and $A_{k'}=B_{k'-1}=B_k$. At each boundary $P(e,A_k,B_k,\bar C_k)=0$ with natural-number arguments (integers $\ge0$; for real solutions the countdown argument of the companion package shows the boundary values are natural numbers, since registers reach $0$ by unit steps). Hence $\mathrm{Succ}_{T_e}(A_k,B_k)$. Listing the boundaries $k_0<k_1<\dots$, $d_j=A_{k_j}$ satisfies $\mathrm{Succ}(d_j,d_{j+1})$ for all $j$, and the union of the coded nodes is a path of $T_e$, computable from the solution.

*Completeness.* Given a path $\alpha$, let $d_j=\langle\alpha\restriction j\rangle$, choose witnesses $\bar c(j)$, and let $M_j=\max(d_j,d_{j+1},\bar c(j))\ge1$. Put $k_0=0$ and $k_{j+1}=k_j+M_j+1$. On $[k_j,k_{j+1})$: $m=0$ at $k_j$ and $1$ elsewhere; $(A,B,\bar C)=(d_j,d_{j+1},\bar c(j))$; $R_{i,k_j+l}=\max(R_{i,k_j}-l,0)$; $E_i=1$ iff $R_i>0$; $s_{k_j}=0$ and $s_{k_j+l}=\sum_iR_{i,k_j+l-1}-1\ge M_j-(l-1)-1\ge0$ for $1\le l\le M_j$. At $k_j+M_j$ all registers are $0$, as required before the boundary $k_{j+1}$. Four-square witnesses exist by Lagrange's theorem. Every equation is checked directly. $\square$

---

## 6. Finite integer fibres

**Theorem 6.** (a) Solvability restricted to window systems with finite integer fibres (a promise class) is in $\Sigma^0_3$ and is $\Sigma^0_2$-hard. (b) If every c.e. set has a finite-fold Diophantine representation (a polynomial $P(a,\bar w)$ with $a\in A\iff\exists\bar w\in\mathbb N^q\,P(a,\bar w)=0$ and finitely many $\bar w$ for each $a$; an open problem raised by Matiyasevich), the class is $\Sigma^0_3$-complete.

*Proof.* (a) $S$ is solvable iff $\exists x_0\,\forall K\,\exists(x_1,\dots,x_K)$ valid: by finiteness of fibres the tree above $x_0$ is finitely branching, and König's lemma applies; the inner $\exists$ is $\Sigma^0_1$. Proper systems have finite integer fibres, so Theorem 3(b) gives $\Sigma^0_2$-hardness.
(b) Let $R$ be computable with $\{e\colon\exists k\forall m\exists t\,R(e,k,m,t)\}$ $\Sigma^0_3$-complete, and let $A=\{(e,k,n):\forall m\le n\,\exists t\,R(e,k,m,t)\}$, which is c.e. Take a finite-fold representation $P(e,k,n,\bar w)$. The window system has $x=(k,n,\bar w)$ plus four-square witnesses for $k,n,\bar w\ge0$ (finitely many representations), with equations $k_y=k$, $n_y=n+1$, $P(e,k,n,\bar w)=0$, $P(e,k_y,n_y,\bar w_y)=0$ and nonnegativity for $x$ and $y$. Integer fibres are finite by finite-foldness. Solutions exist iff $\exists k,n_0\ \forall n\ge n_0\ (e,k,n)\in A$, iff $\exists k\,\forall m\,\exists t\,R(e,k,m,t)$ by downward closure. $\square$

So the gap between $\Sigma^0_2$ (real properness, an algebraic-geometric condition decidable by Tarski) and $\Sigma^0_3$ (integer finiteness) is exactly where finite-fold representations live. This is the same territory as effective Siegel-type bounds on integer points in fibres.

---

## 7. Transfers

**7.1 Witt vectors with Frobenius.** In ghost coordinates a system over $(D_p;+,\cdot,F)$ is a window system on ghost sequences together with the Dwork condition $w_{k+1}\equiv w_k\pmod{p^{k+1}}$, which is checked on consecutive coordinates. Hence:

* (upper bounds) Theorems 1, 3(a), 4(a) and 6(a) hold verbatim for $D_p$-systems with respect to the ghost window correspondence (the Dwork condition is decidable on prefixes and does not affect König's lemma).
* (Σ¹₁ side) $\Sigma^1_1$-completeness of $D_p$ with $F$ is the companion theorem, proved through the countdown, i.e. a window that is proper off one bit, transported by the ratio transfer.
* (Σ⁰₂ side) **Proposition 7.1.** Let $S^D_e$ be the ratio transfer (FrobeniusAloneOverWittVectors, §3) of the flat form of the machine system $S_e$ of §3.2. Then $\{e:S^D_e\text{ solvable in }D_p\}=A$ is $\Sigma^0_2$-complete.
  *Proof.* A solution in $D_p$ gives a rational, hence real, solution of $S_e$ (ratio transfer, soundness), hence an immortal integer configuration (Lemma 3.2), hence $e\in A$. If $e\in A$, $S_e$ has an integer solution, which transfers to $D_p$ (ratio transfer, completeness). $\square$
  The ratio transfer is not ghost-proper as a syntactic system (over $\mathbb R$ the scaling element may vanish). Whether the ghost-proper class itself is $\Sigma^0_2$-hard is left open.

**7.2 Entire functions.** For $\mathcal O(\mathbb C^2)$ with $z_j,e^{2\pi iz_j}$, the analogue of properness is a growth bound: the values on the line $z_2=n$ are bounded in terms of $n$, and Montel compactness replaces König. The companion package GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo proves the exact analogue of Theorem 3: $\Sigma^0_2$-complete for every finite-order growth ring.

**7.3 Coefficients (shift rings $A^{\mathbb N}$, from the companion packages).** $\mathbb F_q$: decidable (finite alphabet, Theorem 1). $\mathbb C$: decidable (Ovchinnikov–Pogudin–Scanlon; the Noetherian mechanism of Theorem 2 without the integrality obstruction). $\mathbb Z_p$: $\Pi^0_1$-complete (compactness: every window is "bounded" $p$-adically). $\mathbb R$, $\mathbb Q$: $\Sigma^1_1$-complete (an Archimedean countdown).

---

## 8. Summary: the dichotomy

For window systems over $(\mathbb Z^{\mathbb N},\sigma)$ (and, for the upper bounds, ghost systems over Witt vectors with Frobenius):

| Class (decidable by Tarski unless stated) | Level | Reason |
|---|---|---|
| bounded window | decidable | finite digraph, cycles |
| graph of a polynomial map + constraints | $\equiv_1$ H10$(\mathbb Z)$, $\Sigma^0_1$-complete | Noetherian stabilisation |
| proper window | $\Sigma^0_2$-complete | König with Tarski bounds; self-stabilising machine |
| any window, solutions meeting $B_S$ finitely often | $\Sigma^0_2$ | König after the last unbounded choice |
| finite integer fibres (promise) | $\Sigma^0_2$-hard, $\le\Sigma^0_3$; $\Sigma^0_3$-complete under finite-fold representations | König without computable bounds |
| proper off one bit | $\Sigma^1_1$-complete | countdown; unbounded choice recurs at every boundary |

**Dichotomy statement.** For every window system, the solutions that make only finitely many unbounded choices (visits to the semialgebraic non-proper locus $B_S$) form a $\Sigma^0_2$ problem. Analytic completeness comes only from solutions that make unbounded choices infinitely often, and a single non-proper bit is already enough to make the class $\Sigma^1_1$-complete. Real algebraic geometry, through the decidable property of properness, determines the level of a class: decidable, $\Sigma^0_1$, $\Sigma^0_2$ or $\Sigma^1_1$. Inside each class it does not determine the answer.

## References

* G. Pogudin, T. Scanlon, M. Wibmer, Solving difference equations in sequences: universality and undecidability, Forum Math. Sigma 8 (2020), arXiv:1909.03239 (four-squares countdown).
* A. Ovchinnikov, G. Pogudin, T. Scanlon, Effective difference elimination and Nullstellensatz, J. Eur. Math. Soc. (2020), arXiv:1712.01412 (decidability over algebraically closed fields; cited through the companion package).
* A. R. Meyer, D. M. Ritchie, The complexity of loop programs, Proc. ACM National Meeting (1967).
* G. T. Herman, uniform halting problem for Turing machines (1969–1971).
* M. Minsky, Computation: Finite and Infinite Machines (1967).
* Y. Matiyasevich, Hilbert's Tenth Problem, MIT Press 1993 (single-fold and finite-fold representations as open problems).
* S. C. Kleene; J. Harrison, Recursive pseudo-well-orderings, Trans. AMS 131 (1968).
* A. Tarski; D. König; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich.
* Companion packages in this repository: FrobeniusAloneOverWittVectors, DiophantineProblemsOverWittVectors, CoupledProductPrincipleForAnalyticCompleteness, ShiftCoupledSequenceRingsExactLevels, GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, WittClassConstantCannotReplaceFrobenius, AlgebraicCriteriaCannotSeeAnalyticCompleteness.
