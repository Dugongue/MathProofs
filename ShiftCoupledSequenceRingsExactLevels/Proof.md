# Exact levels for sequence rings coupled by a shift

Status: written proof, not independently audited.

## 0. Setting

For a ring $A$, $A^{\mathbb N}$ carries coordinatewise $+,\cdot$, the diagonal integer constants, and the left shift $\sigma$, $(\sigma x)_k=x_{k+1}$. $\mathrm{H10}(A^{\mathbb N},\sigma)$ is the set of finite systems of equations in $(+,\cdot,\sigma)$ with integer coefficients that have a solution in $A^{\mathbb N}$. Equivalently: given polynomials $\varphi(\bar x_0,\dots,\bar x_r)$ over $\mathbb Z$, is there a sequence $\bar a_0,\bar a_1,\dots\in A^m$ with $\varphi(\bar a_k,\dots,\bar a_{k+r})=0$ for all $k$?

The companion package CoupledProductPrincipleForAnalyticCompleteness (same repository) proved the following:

* $\mathbb Z^{\mathbb N}$ is $\Sigma^1_1$-complete.
* If $A$ is $\aleph_1$-saturated or compact and its existential theory is decidable, the problem is in $\Pi^0_1$; this covers $\mathbb C^{\mathbb N}$, $\mathbb Z_p^{\mathbb N}$ and $W(\mathbb Z_p)$ with $F,V$.
* $\mathbb F_q^{\mathbb N}$ is decidable.
* Over $\mathbb R$ the cap fails.

It left the exact levels open. This package settles them.

## 1. Results

| Coefficients | Level of $\mathrm{H10}(A^{\mathbb N},\sigma)$ | Status |
|---|---|---|
| $\mathbb F_q$ | decidable | companion package (subshifts of finite type) |
| $\mathbb C$, or any algebraically closed field | decidable | KNOWN: Ovchinnikov–Pogudin–Scanlon (2020) |
| $\mathbb Z_p$ | $\Pi^0_1$-complete | Theorem 2 (new) |
| $W_{p^\infty}(\mathbb Z_p)$ with $F,V$; $W(\mathbb Z_p)$ with $F_p,V_p$ | $\Pi^0_1$-complete | Theorem 3 (new) |
| $\mathbb R$, $\mathbb Q$, any subfield of $\mathbb R$ (with a computable presentation for the upper bound) | $\Sigma^1_1$-complete | Theorem 1 (new level; undecidability KNOWN, Pogudin–Scanlon–Wibmer 2020) |
| $\mathbb Z$ | $\Sigma^1_1$-complete | companion package |

So compactness caps the level at $\Pi^0_1$ but does not give decidability. $\mathbb Z_p$ and $\mathbb C$ are both capped by Theorem C of the companion package, yet one is $\Pi^0_1$-complete and the other decidable. The difference is that $\mathbb Z_p$ has a Diophantine digit structure, which can store a Turing tape. On the other side, the Archimedean property alone takes $\mathbb R$ all the way to $\Sigma^1_1$, even though $\mathbb Z$ is not Diophantine in $\mathbb R$.

**Theorem 1.** For every subfield $k\subseteq\mathbb R$, $\mathrm{H10}(k^{\mathbb N},\sigma)$ is $\Sigma^1_1$-hard. For $k=\mathbb R$, and for every computable subfield (e.g. $\mathbb Q$, the real algebraic numbers), it is $\Sigma^1_1$-complete.

**Theorem 2.** For every prime $p$, $\mathrm{H10}(\mathbb Z_p^{\mathbb N},\sigma)$ is $\Pi^0_1$-complete.

**Theorem 3.** For every prime $p$, $\mathrm{H10}(W_{p^\infty}(\mathbb Z_p);+,\cdot,F,V)$ and $\mathrm{H10}(W(\mathbb Z_p);+,\cdot,F_p,V_p)$ are $\Pi^0_1$-complete. The same holds for any larger finite set of $F_m,V_m$.

**Theorem 4 (known).** $\mathrm{H10}(\mathbb C^{\mathbb N},\sigma)$ is decidable. More generally, for any algebraically closed field $K$ and finite systems over a computable subfield, solvability in $K^{\mathbb N}$ is decidable.

*Proof of Theorem 4.* Ovchinnikov, Pogudin and Scanlon (Effective difference elimination and Nullstellensatz, J. Eur. Math. Soc. 22 (2020), Corollary 3.2 and Theorem 7.1) give an explicit bound $B$, computable from the number of unknowns, the order and the degrees of the system, with the following property: the system has a solution in $K^{\mathbb Z}$ iff its first $B$ transforms are consistent as a finite polynomial system. A solution in $K^{\mathbb Z}$ restricts to one in $K^{\mathbb N}$. A solution in $K^{\mathbb N}$ gives consistency of the first $B$ transforms. Consistency of a finite polynomial system over an algebraically closed field is decidable (Gröbner bases / Hilbert's Nullstellensatz). $\square$

This kills the natural guess that $\mathbb C^{\mathbb N}$ is $\Pi^0_1$-complete. Note also that the full first-order theory of $\mathbb C^{\mathbb N}$ as a difference ring is undecidable (Hrushovski–Point, as cited by Ovchinnikov–Pogudin–Scanlon). The existential fragment with equations only is decidable.

## 2. Proof of Theorem 1

**Proposition 2.1.** There is a computable map $e\mapsto\mathcal S_e$ to finite systems over $(+,\cdot,\sigma,0,1)$ such that (i) a solution of $\mathcal S_e$ in $\mathbb R^{\mathbb N}$ yields an infinite path through $T_e$, and (ii) an infinite path through $T_e$ yields a solution of $\mathcal S_e$ in $\mathbb Z^{\mathbb N}$. Here $(T_e)$ is a uniformly computable family of trees on $\mathbb N$ with $\{e:T_e$ has an infinite path$\}$ $\Sigma^1_1$-complete (Kleene).

This is Proposition 4.1 of the companion package FrobeniusAloneOverWittVectors. We recall the construction and the key step.

*Construction.* DPRM gives $P_e(a,b,\bar c)$ with $\mathrm{Succ}_{T_e}(a,b)\iff\exists\bar c\in\mathbb N^q\,P_e(a,b,\bar c)=0$ on $\mathbb N$. Unknown sequences: a mode bit $m$; values $A,B,\bar C$; registers $R$, one for each value; decrement bits $E$. "$\ge0$" is written as a sum of four squares of fresh unknowns, and $Q^\sigma$ means $\sigma Q$. The equations are:

* $m,E_i\in\{0,1\}$; $R_i\ge0$;
* at a boundary ($m=0$): load $R=(A,B,\bar C)$ and require $P_e(A,B,\bar C)=0$;
* $(1-E_i)R_i=0$;
* if the next index is a countdown index ($m^\sigma=1$): $R^\sigma=R-E$, values held, and $\sum_iR_i\ge1$;
* if the next index is a boundary ($m^\sigma=0$): $R=0$ and $A^\sigma=B$.

All conditionals are written multiplicatively, e.g. $m^\sigma(R_i^\sigma-R_i+E_i)=0$.

*Soundness (the key step).* In a real solution the sum of the registers drops by at least $1$ at every countdown step and stays $\ge0$, so by the Archimedean property boundaries recur infinitely often. Between two boundaries each register drops by exactly $1$ per step while nonzero, never goes below $0$, and must be exactly $0$ just before the next boundary. So the value it was loaded with is a natural number. Hence at the boundaries $k_0<k_1<\cdots$ the values $d_j=A_{k_j}$ are natural numbers with $\mathrm{Succ}_{T_e}(d_j,d_{j+1})$ for all $j$. The union of the coded nodes is an infinite path (no root condition is needed). *Completeness:* blocks of length $1+\max(d_j,d_{j+1},\bar c(j))$, registers counting down, Lagrange's four-square theorem for the positivity witnesses. Full details are in the companion package. $\square$

*Proof of Theorem 1.* Let $k\subseteq\mathbb R$ be a subfield. A solution in $k^{\mathbb N}$ is a solution in $\mathbb R^{\mathbb N}$, so it yields a path. A path yields an integer solution, and $\mathbb Z\subseteq k$. So $e\mapsto\mathcal S_e$ reduces a $\Sigma^1_1$-complete set to $\mathrm{H10}(k^{\mathbb N},\sigma)$.

Upper bound. For $k$ computable, a solution is a sequence of natural-number codes, and "all equations hold at every index" is arithmetical, so solvability is $\Sigma^1_1$. For $k=\mathbb R$, code each real by a fast Cauchy sequence of rationals. A solution is then an element of $\mathbb N^{\mathbb N}$, the set of valid codes is arithmetical, and "the polynomial value at index $k$ equals $0$" is $\Pi^0_1$ in the codes. So solvability is $\Sigma^1_1$. $\square$

*Remark (prior art).* Pogudin, Scanlon and Wibmer (Solving difference equations in sequences: universality and undecidability, Forum Math. Sigma 8 (2020), Theorem 3.6) proved that solvability in $k^{\mathbb N}$ is undecidable for every subfield $k\subseteq\mathbb R$. They reduce $\mathrm{H10}(\mathbb Z)$ to it using a four-squares gadget that forces infinitely many zeros. Theorem 1 identifies the exact level. We did not find the $\Sigma^1_1$ statement in the literature.

*Remark (non-Archimedean real closed fields).* For an $\aleph_1$-saturated real closed field $R^*$, Theorem C of the companion package gives $\Pi^0_1$, since the existential theory of real closed fields is decidable. The countdown in $\mathcal S_e$ is exactly what breaks: a register holding an infinite element can count down forever, so a solution with no boundaries after some index exists for every $e$. The lower bound for $R^{*\mathbb N}$ is open.

## 3. Proof of Theorem 2

*Upper bound.* $\Pi^0_1$, by Theorem C of the companion package ($\mathbb Z_p$ is compact and its existential theory is decidable by Ax–Kochen and Ershov).

*Lower bound.* We encode the immortality problem for Turing machines.

**Immortality.** A deterministic Turing machine $M$ with state set $S$ and tape alphabet $\Sigma$ acts as a partial map on configurations $S\times\Sigma^{\mathbb Z}$ (head at cell $0$; tape arbitrary, possibly infinite). A configuration is immortal if the run from it never halts. Hooper (The undecidability of the Turing machine immortality problem, J. Symbolic Logic 31 (1966)) reduced the halting problem to the question whether a machine has an immortal configuration. There is a computable map $e\mapsto M_e$ such that $M_e$ has an immortal configuration iff machine $e$ does not halt on empty input; see also Kari and Ollinger (Periodicity and immortality in reversible computing, MFCS 2008), who give a reduction from the halting problem of counter machines. So
$$\mathrm{Imm}=\{M: M\text{ has an immortal configuration}\}\ \text{is }\Pi^0_1\text{-hard.}$$

**Encoding.** Fix $M$. Choose $s$ with $q:=p^s\ge|\Sigma|$, and identify $\Sigma$ with a subset of $\{0,\dots,q-1\}$. A configuration with tape $(t_i)_{i\in\mathbb Z}$ and state $\mathbf s$ is coded by:

* one-hot state bits $(b_{\mathbf s})_{\mathbf s\in S}$;
* $R=\sum_{i\ge0}t_iq^i\in\mathbb Z_p$ (the head cell and everything to its right);
* $L=\sum_{i\ge0}t_{-1-i}q^i\in\mathbb Z_p$ (everything to its left).

Every pair $(L,R)\in\mathbb Z_p^2$ whose base-$q$ digits lie in $\Sigma$ codes a unique tape, and every tape arises.

Unknown sequences, read at index $k$: $b_{\mathbf s}$, $L$, $R$, $L'$, $R'$, $a$, $c$, and the selector products $\beta_{\mathbf s,\tau}$. The equations, all with integer coefficients, are:

1. $b_{\mathbf s}^2=b_{\mathbf s}$ and $\sum_{\mathbf s}b_{\mathbf s}=1$.
2. $R=a+qR'$, $L=c+qL'$, $\prod_{\tau\in\Sigma}(a-\tau)=0$, $\prod_{\tau\in\Sigma}(c-\tau)=0$. Here $a$ is the head symbol and $c$ is the symbol to its left.
3. $\beta_{\mathbf s,\tau}^2=\beta_{\mathbf s,\tau}$, $\sum_{\tau\in\Sigma}\beta_{\mathbf s,\tau}=b_{\mathbf s}$, and $\beta_{\mathbf s,\tau}(a-\tau)=0$. Over the domain $\mathbb Z_p$ these force $\beta_{\mathbf s,\tau}=1$ iff the state is $\mathbf s$ and the head reads $\tau$, and $\beta_{\mathbf s,\tau}=0$ otherwise.
4. Halting pairs: $\beta_{\mathbf s,\tau}=0$ whenever $\delta(\mathbf s,\tau)$ is undefined.
5. Transition. For $\delta(\mathbf s,\tau)=(\mathbf s',\tau',\pm1)$ put $\mathrm{Rt}=\{(\mathbf s,\tau):\text{move right}\}$ and $\mathrm{Lt}=\{\text{move left}\}$. Then:
   * $\sigma b_{\mathbf s'}=\sum_{\delta(\mathbf s,\tau)\text{ enters }\mathbf s'}\beta_{\mathbf s,\tau}$;
   * $\sigma L=\sum_{\mathrm{Rt}}\beta_{\mathbf s,\tau}(\tau'+qL)+\sum_{\mathrm{Lt}}\beta_{\mathbf s,\tau}L'$;
   * $\sigma R=\sum_{\mathrm{Rt}}\beta_{\mathbf s,\tau}R'+\sum_{\mathrm{Lt}}\beta_{\mathbf s,\tau}\big(c+q(\tau'+qR')\big)$.

*Correctness.* If $M$ has an immortal configuration, its run $\gamma_0,\gamma_1,\dots$ coded as above, with the forced auxiliary values, satisfies all equations at every index: tape digits lie in $\Sigma$, no halting pair occurs, and step 5 is one step of $M$.

Conversely, take a solution. At each index, the state bits pick one state. The equations $R=a+qR'$ with $a\in\Sigma\subseteq\{0,\dots,q-1\}$ and $R'\in\mathbb Z_p$ say that $a$ is the lowest base-$q$ digit of $R$, and likewise for $c$ and $L$. The selectors pick the pair (state, head symbol), step 4 excludes halting, and step 5 is one step of $M$ on the decoded configuration. Only the lowest digit of $R$ and of $L$ is checked at each index, so the decoded tape may contain digits outside $\Sigma$ in cells that are never adjacent to the head. Replace those digits by a fixed symbol of $\Sigma$. Those cells are never read, so the run is unchanged and never halts. So $M$ has an immortal configuration.

So $M\mapsto$ (this system) reduces $\mathrm{Imm}$ to $\mathrm{H10}(\mathbb Z_p^{\mathbb N},\sigma)$, and the latter is $\Pi^0_1$-hard. $\square$

## 4. Proof of Theorem 3

*Upper bound.* Theorem 4 of the companion package DiophantineProblemsOverWittVectors.

*Lower bound.* We interpret $(\mathbb Z_p^{\mathbb N},+,\cdot,\sigma)$ in $D=D_{\mathbb Z_p}$, the ghost image of $W_{p^\infty}(\mathbb Z_p)$: sequences $w\in\mathbb Z_p^{\mathbb N}$ with $w_k\equiv w_{k-1}\pmod{p^k}$, $F$ the left shift, $(Vw)_0=0$, $(Vw)_k=pw_{k-1}$.

1. **$N^*$ is definable.** The system $\nu(N)$: $FN=pN$, $(V(1)-p)(N-p)=0$. As in the companion package (the argument works verbatim over $\mathbb Z_p$): $N_k=p^kN_0$, the congruence at $k=1$ gives $p\mid N_0$, and coordinate $0$ of $V(1)-p$ is $-p\ne0$, so $N_0=p$. Hence $N=N^*=(p^{k+1})_k$.
2. **The scaled copy.** $I:=\{FY-Y:Y\in D\}=\{X\in\mathbb Z_p^{\mathbb N}:p^{k+1}\mid X_k\ \forall k\}=N^*\cdot\mathbb Z_p^{\mathbb N}$.
   * $\subseteq$: $(FY-Y)_k=Y_{k+1}-Y_k$ is divisible by $p^{k+1}$.
   * $\supseteq$: given such $X$, put $Y_0=0$ and $Y_{k+1}=Y_k+X_k$. Then $Y_k-Y_{k-1}=X_{k-1}$ is divisible by $p^k$, so $Y\in D$.

   So $x\mapsto N^*x$ is a bijection $\mathbb Z_p^{\mathbb N}\to I$.
3. **Translation.** For a flat system over $\mathbb Z_p^{\mathbb N}$ (equations $x=y+z$, $x=yz$, $x=\sigma y$, $x=c$), introduce for each unknown $x$ an unknown $X$ with $X=FY_x-Y_x$, and translate the equations to
$$X=Y+Z,\qquad N^*X=YZ,\qquad pX=FY,\qquad X=cN^*,$$
with $N^*$ given by $\nu$. With $X=N^*x$: the product equation is $p^{2k+2}x_k=p^{2k+2}y_kz_k$. The shift equation is $p\cdot p^{k+1}x_k=p^{k+2}y_{k+1}$. The constant equation is $x_k=c$. $\mathbb Z_p$ is a domain, so these are equivalent to the original equations.

So $\mathrm{H10}(\mathbb Z_p^{\mathbb N},\sigma)$ reduces to $\mathrm{H10}(W_{p^\infty}(\mathbb Z_p);F,V)$, which is therefore $\Pi^0_1$-hard by Theorem 2.

For the big Witt vectors over $\mathbb Z_p$ the Dwork conditions for primes $\ell\ne p$ are empty, since $\ell$ is a unit. Restriction to the indices $p^k$, and the section $w\mapsto(w_{v_p(n)})_n$, are ring maps commuting with $F_p\leftrightarrow F$ and $V_p\leftrightarrow V$. For $V$: $(V_ps(w))_n=p\,w_{v_p(n)-1}$ if $p\mid n$ and $0$ otherwise, which equals $s(Vw)_n$, since $(Vw)_0=0$. So the two problems coincide. $\square$

## 5. Summary of the refined dichotomy

For a shift-coupled product $A^{\mathbb N}$:

* finite $A$: decidable (subshifts of finite type);
* algebraically closed $A$: decidable (effective difference Nullstellensatz);
* compact $A$ with a Diophantine digit structure ($\mathbb Z_p$): $\Pi^0_1$-complete (a Turing tape fits in one coordinate);
* Archimedean ordered $A$ ($\mathbb R$, $\mathbb Q$): $\Sigma^1_1$-complete (four-squares countdown);
* $A$ in which $\mathbb Z$ is Diophantine ($\mathbb Z$): $\Sigma^1_1$-complete.

Open: $\mathbb Q_p^{\mathbb N}$ (locally compact, neither compact nor Archimedean); $\aleph_1$-saturated real closed fields (in $\Pi^0_1$; lower bound open); the exact level of $\mathbb C^{\mathbb N^2}$ with two commuting shifts (Pogudin–Scanlon–Wibmer prove undecidability via tilings).

## References

* A. Ovchinnikov, G. Pogudin, T. Scanlon, Effective difference elimination and Nullstellensatz, J. Eur. Math. Soc. 22 (2020) 2419–2452, arXiv:1712.01412.
* G. Pogudin, T. Scanlon, M. Wibmer, Solving difference equations in sequences: universality and undecidability, Forum Math. Sigma 8 (2020) e33, arXiv:1909.03239.
* P. K. Hooper, The undecidability of the Turing machine immortality problem, J. Symbolic Logic 31 (1966) 219–234.
* J. Kari, N. Ollinger, Periodicity and immortality in reversible computing, MFCS 2008, LNCS 5162, 419–430.
* E. Jeandel, On immortal configurations in Turing machines, CiE 2012.
* J. Ax, S. Kochen (1965); Yu. Ershov (1965).
* S. C. Kleene, Hierarchies of number-theoretic predicates, Bull. AMS 61 (1955).
* M. Davis, H. Putnam, J. Robinson (1961); Y. Matiyasevich (1970).
* Companion packages: CoupledProductPrincipleForAnalyticCompleteness, DiophantineProblemsOverWittVectors, FrobeniusAloneOverWittVectors (same repository).
