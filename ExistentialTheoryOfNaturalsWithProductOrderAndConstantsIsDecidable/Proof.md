# The existential theory of $(\mathbb{N},\cdot,\le)$ with all constants is decidable

## 1. Statement

Let $\mathcal{L}$ be the language with function symbols $\cdot$ and $\max$, a constant symbol for every $c\in\mathbb{N}$, and the relations $=$ and $\le$. Interpret it in $\mathbb{N}=\{0,1,2,\dots\}$ in the usual way.

**Theorem 1.** There is an algorithm that decides, for every existential $\mathcal{L}$-sentence $\exists\bar x\,\phi(\bar x)$ (with $\phi$ quantifier-free, built from atoms with $\neg,\wedge,\vee$), whether it holds in $\mathbb{N}$.

**Corollary 2.** The positive-existential theory of the semiring $(\mathbb{N},\max,\cdot)$, with addition $\max$, multiplication $\cdot$ and all constants named, is decidable. Equivalently, it is decidable whether a finite system of equations between $(\max,\cdot)$-polynomials with coefficients in $\mathbb{N}$ has a solution in $\mathbb{N}$.

This answers, for $(\mathbb{N},\max,\cdot)$, a question asked in *The decidability frontier of Diophantine problems* (Hexagon 2612.00860), Question J:q:semi(2), where all constants are named. For the language with only the constants $0,1$, decidability of the existential theory of $(\mathbb{N},\cdot,\le)$ follows from work of Krynicki and Zdanowski [KZ]. Their method replaces numbers by powers of $2$ while preserving the order of products, which does not respect arbitrary named constants (for example $x^2=2y^2$). The proof below is different: it combines unique factorisation with linear programming over the $\mathbb{Q}$-span of the logarithms of the primes.

**Proposition 3.** Solvability of systems over $(\mathbb{N},\max,\cdot)$ is NP-hard, already for systems of monomial equations with the constants $1$ and $2$. The least solution of a system can be doubly exponential in the size of the system.

## 2. Reduction to monomial systems

A *monomial system* in $m$ unknowns is a finite set of constraints
$$N^{\gamma}\ \bowtie\ r,\qquad \gamma\in\mathbb{Z}^m,\ r\in\mathbb{Q}_{>0},\ \bowtie\ \in\{=,\le,<\},$$
to be solved in $N=(N_1,\dots,N_m)\in\mathbb{Z}_{\ge1}^m$, where $N^\gamma=\prod_jN_j^{\gamma_j}$.

**Lemma 2.1.** From an existential $\mathcal{L}$-sentence one can compute finitely many monomial systems such that the sentence holds in $\mathbb{N}$ iff one of them is solvable.

*Proof.* Since $a\max(b,c)=\max(ab,ac)$ on $\mathbb{N}$, every term equals $\max$ of finitely many monomials $c\,x^\alpha$ ($c\in\mathbb{N}$, $\alpha\in\mathbb{N}^n$); the empty maximum is the constant $0$. Write $s<t$ for $\neg(t\le s)$. Push negations to atoms using $\neg(s\le t)\iff t<s$, $\neg(s<t)\iff t\le s$ and $\neg(s=t)\iff s<t\vee t<s$, so that only atoms $s=t$, $s\le t$, $s<t$ occur positively, and bring $\phi$ to disjunctive normal form. For maxima of monomials,
$$\textstyle\max_iA_i=\max_jB_j\iff\bigvee_{i_0,j_0}\big(A_{i_0}=B_{j_0}\wedge\bigwedge_iA_i\le A_{i_0}\wedge\bigwedge_jB_j\le B_{j_0}\big),$$
$$\textstyle\max_iA_i\le\max_jB_j\iff\bigvee_{j_0}\bigwedge_iA_i\le B_{j_0},\qquad \max_iA_i<\max_jB_j\iff\bigvee_{j_0}\bigwedge_iA_i<B_{j_0},$$
with an empty side read as the monomial $0$. After distributing, we have finitely many conjunctions of atoms $A\bowtie B$ between monomials.

For each conjunction, guess the set $Z$ of unknowns equal to $0$ ($2^n$ choices). A monomial with coefficient $0$ or containing an unknown from $Z$ is $0$; every other monomial is $\ge1$ when the remaining unknowns are $\ge1$. Each atom then becomes true, false, or an atom $c\,x^\alpha\bowtie c'x^\beta$ between positive monomials, which is equivalent to $x^{\alpha-\beta}\bowtie c'/c$. ∎

## 3. Tools

**3.1 Exact signs.** Let $V\subset\mathbb{R}$ be the $\mathbb{Q}$-span of $\{\log p:p\text{ prime}\}$; it contains $\log r$ for every $r\in\mathbb{Q}_{>0}$. Every $\beta\in V$ is given as $\beta=\frac1D\log w$ with $D\in\mathbb{Z}_{\ge1}$ and $w\in\mathbb{Q}_{>0}$, and $\beta>0$, $\beta=0$, $\beta<0$ according as $w>1$, $w=1$, $w<1$. So sums, rational multiples and comparisons in $V$ are computable exactly.

**3.2 Linear systems over $V$.** Consider a finite system of linear constraints $\langle a_k,u\rangle\bowtie_k\rho_k$ in $u\in\mathbb{R}^m$, with $a_k\in\mathbb{Q}^m$, $\rho_k\in V$, $\bowtie_k\in\{\le,<\}$ (equalities are pairs of inequalities). Fourier–Motzkin elimination (see e.g. [Sch, §12.2]) decides feasibility, and computes the projection to any coordinate as a finite set of bounds. It only forms nonnegative rational combinations of constraints, a combination being strict when one of its members is. So all derived right-hand sides lie in $V$, and by 3.1 every comparison is exact. Hence the following are computable for the solution set $P$: whether $P=\emptyset$; whether a given constraint holds with equality on all of $P$, by testing whether adding the reverse strict inequality makes $P$ empty; and $\sup_Pu_j\in V\cup\{+\infty\}$ together with whether it is attained.

**3.3 Monoids of solutions.** Let $\Gamma\in\mathbb{Z}^{s\times m}$, let $\mathcal{H}=\{e\in\mathbb{N}^m:\Gamma e=0\}$, and for $w\in\mathbb{Z}^s$ let $\mathcal{F}_w=\{e\in\mathbb{N}^m:\Gamma e=w\}$.

**Lemma 3.1.** One can compute a finite set $\{b_1,\dots,b_{m'}\}\subseteq\mathcal{H}$ generating $\mathcal{H}$ as a monoid, and a finite set $G_w\subseteq\mathcal{F}_w$ with $\mathcal{F}_w=G_w+\mathcal{H}$.

*Proof.* The cone $C=\{e\in\mathbb{R}^m_{\ge0}:\Gamma e=0\}$ is pointed and rational; compute integer vectors $v_1,\dots,v_k$ spanning its extreme rays. Every integer point of $C$ is $\sum_i\mu_iv_i$ with $\mu_i\ge0$, hence equals $\sum_i\lfloor\mu_i\rfloor v_i$ plus an integer point of the bounded set $\sum_i[0,1]v_i$. So the $v_i$ together with the finitely many integer points of $C\cap\sum_i[0,1]v_i$ generate $\mathcal{H}$. Similarly, by the Minkowski–Weyl theorem, the polyhedron $\{e\ge0:\Gamma e=w\}$ equals $Q+C$ with $Q$ a computable polytope. Write an integer point $e$ of it as $x+\sum\mu_iv_i$ with $x\in Q$; then $e-\sum\lfloor\mu_i\rfloor v_i$ is an integer point of the bounded set $Q+\sum_i[0,1]v_i$ lying in $\mathcal{F}_w$. Let $G_w$ be the finite set of these points. Then $\mathcal{F}_w\subseteq G_w+\mathcal{H}$, and the reverse inclusion is clear. ∎

**Lemma 3.2 (monomial equations).** Let $\Gamma\in\mathbb{Z}^{s\times m}$ and $r\in\mathbb{Q}_{>0}^s$. One can compute a matrix $B\in\mathbb{N}^{m'\times m}$ with $B\Gamma^{\mathsf T}=0$ and a finite set $\mathcal{C}\subseteq\mathbb{Z}^m_{\ge1}$ such that the solutions $x\in\mathbb{Z}_{\ge1}^m$ of $x^{\Gamma_k}=r_k$ ($1\le k\le s$) are exactly the vectors
$$x=c\cdot M^B,\quad\text{i.e. } x_h=c_h\prod_{j=1}^{m'}M_j^{B_{jh}},\qquad c\in\mathcal{C},\ M\in\mathbb{Z}_{\ge1}^{m'}.$$

*Proof.* By unique factorisation, $x$ is a solution iff for every prime $p$ the vector $e_p=(v_p(x_h))_h\in\mathbb{N}^m$ satisfies $\Gamma e_p=w_p:=(v_p(r_k))_k$. Let $\Sigma$ be the finite set of primes with $w_p\ne0$. Let the rows of $B$ be the generators $b_j$ of $\mathcal{H}$ from Lemma 3.1, and let $\mathcal{C}$ consist of the vectors $c$ with $c_h=\prod_{p\in\Sigma}p^{g_{p,h}}$ for all choices $g_p\in G_{w_p}$, $p\in\Sigma$. Given a solution, write $e_p=[p\in\Sigma]\,g_p+\sum_jk_{p,j}b_j$ with $g_p\in G_{w_p}$ and $k_{p,j}\in\mathbb{N}$. Put $M_j=\prod_pp^{k_{p,j}}$; then $x=c\cdot M^B$. Conversely, for $x=c\cdot M^B$ we get $v_p(x)=[p\in\Sigma]g_p+\sum_jv_p(M_j)b_j$, and so $\Gamma v_p(x)=w_p$ for every $p$. Since $\Gamma b_j=0$, we have $B\Gamma^{\mathsf T}=0$. ∎

Substituting $x=c\cdot M^B$ into a further constraint $x^\gamma\bowtie r$ gives $M^{B\gamma}\bowtie r/c^\gamma$, again a monomial constraint, now with exponent vector $B\gamma$.

**Lemma 3.3 (density at infinity).** Let $P\subseteq\mathbb{R}^m$ be the solution set of finitely many constraints $\langle a_k,u\rangle\bowtie_k\rho_k$ ($\bowtie_k\in\{\le,<\}$) together with $u\ge0$. Suppose (i) some point of $P$ satisfies all these constraints strictly, including $u>0$, and (ii) every coordinate $u_j$ is unbounded above on $P$. Then $P$ contains $(\log N_1,\dots,\log N_m)$ for some $N\in\mathbb{Z}_{\ge1}^m$.

*Proof.* Let $Q=\overline P=\{u\ge0:\langle a_k,u\rangle\le\rho_k\}$; by (i), $P$ has nonempty interior and this is indeed its closure. By the Minkowski–Weyl theorem $Q=\mathrm{conv}(Q_0)+C$ with $Q_0$ finite and $C=\{y\ge0:\langle a_k,y\rangle\le0\ \forall k\}$. If every $y\in C$ had $y_j=0$, then $u_j$ would be bounded on $Q$; so by (ii) there are $y^{(j)}\in C$ with $y^{(j)}_j>0$, and $y=\sum_jy^{(j)}\in C$ has all coordinates positive. Let $P^\circ$ be the set of points satisfying all constraints strictly; it is open and, by (i), contains a ball $B(u_0,\varepsilon)$. For $\lambda\ge0$ and $u\in B(u_0,\varepsilon)$ the point $u+\lambda y$ again satisfies all constraints strictly, so $B(u_0+\lambda y,\varepsilon)\subseteq P^\circ$. Choose $\lambda$ with every coordinate of $u_0+\lambda y$ at least $\log(1+2\sqrt m/\varepsilon)$. For a real $s\ge\log(1+2\sqrt m/\varepsilon)$ the integer $N=\lfloor e^s\rfloor\ge2\sqrt m/\varepsilon$ satisfies $0\le s-\log N\le\log(1+1/N)\le\varepsilon/(2\sqrt m)$. Rounding each coordinate this way gives a point $\log N$ within distance $\varepsilon/2$ of $u_0+\lambda y$, hence in $P$. ∎

## 4. The algorithm

Let $\mathrm{Solve}(\mathcal{M})$ act on a monomial system $\mathcal{M}$ in $m$ unknowns as follows.

0. For each constraint with $\gamma=0$, check $1\bowtie r$: if false, answer NO; if true, delete it. If $m=0$, answer YES.
1. *If some constraint is an equation:* apply Lemma 3.2 to all equations. For each $c\in\mathcal{C}$, substitute $x=c\cdot M^B$ into the remaining constraints, and call $\mathrm{Solve}$ on the resulting system in $M$. Answer YES iff some call does.
2. *If all constraints are inequalities $N^{a_k}\bowtie_kr_k$ ($\bowtie_k\in\{\le,<\}$):* let $P=\{u\in\mathbb{R}^m:u\ge0,\ \langle a_k,u\rangle\bowtie_k\log r_k\}$. The integer solutions are exactly the $N$ with $\log N\in P$. Using 3.2:
   - (a) if $P=\emptyset$, answer NO;
   - (b) if $u_j=0$ on all of $P$ for some $j$, every solution has $N_j=1$: substitute and call $\mathrm{Solve}$;
   - (c) if some constraint with $\bowtie_k$ equal to $\le$ holds with equality on all of $P$, every solution satisfies $N^{a_k}=r_k$: turn it into an equation and go to step 1;
   - (d) otherwise, if some $u_j$ is bounded on $P$, with $\sup_Pu_j=\beta=\frac1D\log w\in V$, every solution has $N_j\in\{1,\dots,\lfloor e^\beta\rfloor\}$, and $N_j\le e^\beta$ iff $N_j^D\le w$. For each such value substitute it and call $\mathrm{Solve}$; answer YES iff some call does;
   - (e) otherwise answer YES.

*Correctness.* Steps 0, 1, 2(b), 2(c) and 2(d) replace the problem by an equivalent one (Lemma 3.2 for step 1). In 2(e) no $u_j$ vanishes identically, no non-strict constraint is an implicit equality, and strict constraints are strict everywhere on $P$. So for each constraint, including each $u_j\ge0$, there is a point of $P$ where it is strict, and the average of these finitely many points satisfies all constraints strictly ($P$ is convex). Also every $u_j$ is unbounded. By Lemma 3.3 a solution exists. In 2(a) there is no solution.

*Termination.* Let $\rho$ be the rank of the matrix whose rows are the exponent vectors of the constraints remaining after step 0. Substituting a value for an unknown deletes a column: $\rho$ does not increase and $m$ drops by $1$. In step 1, let $A$ be the matrix of all exponent vectors, containing at least one nonzero equation row $\gamma_{\mathrm{eq}}$. The new rows are $\gamma^{\mathsf T}B^{\mathsf T}$ for the remaining rows $\gamma$, and $\gamma_{\mathrm{eq}}^{\mathsf T}B^{\mathsf T}=0$. The map $y\mapsto yB^{\mathsf T}$ on the row space of $A$ thus has a nonzero kernel, so the new rank is at most $\rho-1$ (while $m$ may grow). Hence along every branch of the recursion the pair $(\rho,m)$ decreases strictly in the lexicographic order on $\mathbb{N}^2$, which is a well-order; every branch is finite. Every node has finitely many children, so by König's lemma the recursion tree is finite.

With Lemma 2.1 this proves Theorem 1. Corollary 2 is the special case of positive sentences in $\cdot$ and $\max$. ∎

## 5. Lower bounds

*Proof of Proposition 3.* Exact cover (Karp) reduces to monomial equations: given a family of sets $T_1,\dots,T_k$ over a universe $U$, impose $\prod_{i:\,s\in T_i}x_i=2$ for every $s\in U$. In $\mathbb{N}$ a product equals $2$ iff exactly one factor is $2$ and all others are $1$. So the solutions correspond to the subfamilies $\{T_i:x_i=2\}$ covering every element exactly once.

For the size of solutions, the system
$$\max(2,x_1)=x_1,\qquad\max(x_i\cdot x_i,\,x_{i+1})=x_{i+1}\quad(1\le i<k)$$
says $x_1\ge2$ and $x_{i+1}\ge x_i^2$, so every solution has $x_k\ge2^{2^{k-1}}$, a number with $2^{k-1}+1$ binary digits, although the system has size $O(k)$. ∎

So membership in NP cannot be shown by guessing a solution written in binary; whether the problem lies in NP is open.

## References

- [KZ] M. Krynicki and K. Zdanowski, Theories of arithmetics in finite models, *J. Symbolic Logic* 70 (2005), 1–28.
- [Sch] A. Schrijver, *Theory of Linear and Integer Programming*, Wiley, 1986.
- R. M. Karp, Reducibility among combinatorial problems (1972), in R. E. Miller and J. W. Thatcher (eds.), Plenum, New York, 85–103.
- *The decidability frontier of Diophantine problems*, Hexagon 2612.00860.
