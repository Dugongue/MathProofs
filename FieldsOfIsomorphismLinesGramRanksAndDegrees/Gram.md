# Nonnegative rank and the minimum width of a nonnegative Gram factor

For a rational nonnegative matrix $A$ let $r_F(A)$ be its nonnegative rank over $F$, the least number of columns of nonnegative matrices $U,V$ over $F$ with $A=UV^\top$. For symmetric $W$ let $c_F(W)$ be the least width of $H\ge 0$ over $F$ with $W=HH^\top$, with value infinity if none exists. Use $F=\mathbb R$ or $\mathbb Q$. Complete positivity (CP) without a field qualifier means finite $c_{\mathbb R}$.

We give an additive reduction of **linear order** valid simultaneously over both fields. A [second construction](Positive.md) makes every output entry strictly positive, preserves positive definiteness, and reduces the exact threshold problem to any fixed positive squared Frobenius tolerance. All reductions have polynomial bit complexity on rational input.

## Prior work and scope

The complexity of ordinary real CP-rank already appears in [Shitov, *A universality theorem for nonnegative matrix factorizations*, extended version, Theorems 10 and 24](https://vixra.org/pdf/2101.0167v1.pdf). His reduction on an $n$ by $n$ input adds $4n(n+1)$ to nonnegative rank. The [shorter version, Theorem 2](https://arxiv.org/pdf/1606.09068) establishes the real nonnegative rank input theorem. The extended version also treats rational nonnegative rank and Diophantine solvability in Theorem 17.

Consequently the unrestricted real decision question in [Majumdar, §6.1](https://arxiv.org/pdf/2603.19976#page=25) has an earlier answer. The refinements below concern order, field, positivity, and prescribed tolerance. No historical priority claim is needed. We use the cited universality theorem as an external input.

## 1. An incidence construction

**Theorem.** Given an $m$ by $n$ nonnegative rational matrix $A$ with positive dimensions, there is a rational positive definite matrix $W$ of order $O(m+n)$ satisfying simultaneously

$$
c_F(W)=E+r_F(A),\qquad F\in\{\mathbb R,\mathbb Q\},
$$

where $E=16(m+n)+4$. In particular $W$ always admits some rational nonnegative Gram factor. For real factors alone one may instead take $E=\operatorname{ord}(W)=m+n+O(\sqrt m+\sqrt n)$.

**Anchors.** Use separate row and column sides, even when $m=n$. For a side of size $s$ choose a connected simple bipartite graph with $v_s$ vertices and $e_s$ edges. Form its unsigned vertex-edge incidence matrix $C_s$, replacing a single left-end incidence on a non-bridge edge by 2. Three facts will be used.

* The sum of the right vertex rows is the all-ones vector. The rows are independent. Indeed, along every unmarked edge a relation requires opposite coefficients at the two endpoints. Deleting the marked edge leaves a connected graph, so the marked relation forces all coefficients to vanish.
* In any nonnegative Gram factor of $C_sC_s^\top$, each column with nonempty support meets a clique of the graph. Such a column covers at most one edge since a bipartite graph has no triangle. Every edge has positive Gram entry and needs a column. Thus at least $e_s$ columns meet the anchors.
* For the simultaneous result take $K_{2,8s+1}$ and place the mark at the last right vertex. Pair the first $8s$ right vertices to form $4s$ edge-disjoint four-cycles. Alternating signs of magnitude $1/2$ around each such cycle give $4s$ rational orthonormal vectors in $\ker C_s$.

**Matrix.** Write $J_{a,b}$ for the all-ones matrix and $J_a=J_{a,a}$. Take an integer $L>(m+n)(1+\max_{ij} A_{ij})$ of polynomial bit length. Each side has $v_s$ anchor rows and $s$ main rows. Its diagonal block in that order is

$$
\begin{pmatrix}
 C_s C_s^\top & L C_s J_{e_s,s}\\
 L J_{s,e_s} C_s^\top & e_s L^2 J_s + L^2 I_s
\end{pmatrix}.
$$

Between the two sides only the main-to-main block $A$ and its transpose are nonzero. The Schur complement after the anchors is

$$
\begin{pmatrix}L^2 I_m&A\\ A^\top&L^2 I_n\end{pmatrix}.
$$

Indeed the all-ones row lies in each anchor row space. Since $\|A\|_{\mathrm{op}}\le\|A\|_F<L^2$, this proves positive definiteness.

**Lower bound.** The two anchor systems consume disjoint sets of columns since they are orthogonal and nonnegative. No main row can use a column meeting the opposite anchors. After deleting every column meeting either anchor system the remaining main blocks still multiply to $A$. This costs $E=e_m+e_n$ columns before the $r_F(A)$ shared columns.

**Upper bound.** Take a minimum factorization $A=UV^\top$ over $F$, of width $r\le\min(m,n)$. For positive width rescale each nonzero column of $U$ to maximum 1 and compensate in $V$. Every entry of $V$ is then at most $\max A$, by nonnegativity. For each side let $D$ be its respective matrix $U$ or $V$. The matrix

$$
B_s=L^2I_s-DD^\top
$$

is positive definite since $\|D\|_F<L$. Seek $s$ rows of $Z$ in $\ker C_s$ with Gram matrix $B_s$. Over the reals dimension $s$ suffices. Over the rationals use rational symmetric elimination $B_s=P\Delta P^\top$ with positive rational diagonal $\Delta$. Each diagonal entry is a sum of four rational squares by the four-square theorem applied to the product of numerator and denominator. Using disjoint groups of four orthonormal cycle vectors realizes $\Delta$, then multiplying by $P$ realizes $B_s$. This is an existence argument. The reduction outputs only $W$ and its threshold.

Give this side $e_s$ private columns with anchor block $C_s$ and main block $LJ_{s,e_s}+Z$. Each entry is nonnegative since each row of $Z$ has norm at most $L$. All row sums of $Z$ vanish, and $ZC_s^\top=0$. Place $U,V$ in the $r$ common columns on their respective main rows, put zeros in unused positions, and multiply. The result has Gram matrix $W$. This also covers $A=0$ with no common columns.

For the smaller real construction let $t_s=1+\lceil\sqrt{s+1}\rceil$. Inside $K_{t_s,t_s}$ take a spanning tree and $s+1$ further edges, marking one of those further edges. This is possible because $(t_s-1)^2\ge s+1$. Now $e_s=2t_s+s$, $v_s=2t_s$, and $\dim\ker C_s=s$. The real argument applies without change. $\square$

## 2. Field-sensitive decision consequences

Write $\exists F$ for polynomial-time many-one reducibility to existential feasibility in the ordered field $F$. We consider rational input and a binary width bound. The following claims use [Shitov's extended version, pp. 3, 8–9 and 16–21](https://vixra.org/pdf/2101.0167v1.pdf).

**Theorem.** Deciding $c_F(W)\le k$ is $\exists F$-complete for $F=\mathbb R,\mathbb Q$. Hardness holds on positive definite, entrywise strictly positive matrices known to admit a rational nonnegative Gram factor of some width. In the rational case one can additionally supply the true real minimum as the queried width. Thus even deciding whether the two finite minima agree is $\exists\mathbb Q$-hard. The assertion about equality is a hardness assertion.

**Membership.** In order $N$, put $d=N(N+1)/2$. Any factorization is a sum of rank-one symmetric matrices. A dependence among more than $d$ nonzero summands allows a weight to be reduced to zero while all weights remain nonnegative, by moving along the dependence to the first vanishing weight. Starting with weights 1 and iterating leaves at most $d$ positive weights. Over the reals absorb their square roots into the columns. Over the rationals use rational dependences, then split each positive rational weight into four rational squares. Hence it suffices to cap the width by $d$ or $4d$, respectively, even when the original width bound is binary. Factor feasibility is now a polynomial-size existential formula.

**Hardness over the reals.** Apply the real nonnegative rank theorem cited above, then the simultaneous incidence construction and the strict positivity construction of [Positive.md](Positive.md), adding their explicit shifts to the threshold.

**Rational starting problem.** Over $\mathbb Q$, polynomial equations suffice for existential ordered-field feasibility. Nonnegativity is equivalent to being a sum of four rational squares, strict positivity additionally requires a multiplicative inverse, and disequality also admits an inverse witness. Push negations to atoms. Boolean combinations can be encoded using variables fixed to 0 or 1, enforcing Boolean gates by equations and activating each required atomic witness by multiplication by its truth bit. Flatten arithmetic gates first so that all equations have degree at most two and bounded support per gate.

Following the compactification in Shitov's Theorem 17, put $t=z^2-1/2$ with $0\le z\le1$. It never vanishes over $\mathbb Q$ and can be made arbitrarily small in absolute value. Replace every original variable $x_i$ by $y_i/t$ and clear $t^2$ in each quadratic equation. Take $y_i\in[-1,1]$, affinely recoded to the unit cube. Any finite rational solution fits after choosing $t$ small enough. Conversely a rational solution recovers the original by division. There is always a real solution of the bounded system, by taking $z=1/\sqrt2$ and all $y_i=0$. Homogenization here uses degree two even for lower-degree equations. The bounded system has polynomial size and constant degree.

**Using universality precisely.** Apply Shitov's universality theorem over the base field $\mathbb Q$ with real closed extension $\mathbb R$, using two weak inequalities per equation. The result is a rational nonnegative matrix $A$ and threshold $k$ whose size-$k$ factorization space is strongly rationally equivalent to the bounded solution set. The equivalences preserve rational points in both directions. A rational nonzero nonnegative rank-one summand yields a rational pair of factors by choosing a positive pivot and dividing its column or row by that pivot. A shorter factorization can be padded by zero terms, or a nonzero term split with rational positive weights. Thus a rational solution is equivalent to $r_{\mathbb Q}(A)\le k$.

For the promised exact real minimum we record the lower bound implicit in that construction. In the notation of Shitov's Theorem 32 and §8, the variable-free block $M_4$ has nonnegative rank $\rho$. With $s$ variables and $q$ total occurrences the threshold is $\rho+4s+5q$. Apply the simple gadgets to green variables first, then the $q$ single-occurrence blue variables. Corollary 31 adds exactly $4q$ for the latter, where rank for an incomplete matrix means the minimum over completions. The green-only matrix has nonnegative rank at least $\rho+q+4s$, as also follows from the deletion bound (7.7) in that proof. To see the block count directly, retain $M_4$, the positive blue diagonal blocks in (7.1), and the four appended rows and columns of each green gadget. The identity couplings in (7.1) use variable rows or columns outside $M_4$. The appended columns vanish on the retained earlier rows since the green-variable rows were omitted. The resulting block triangular matrix has diagonal blocks of nonnegative ranks $\rho$, $q$ and $s$ copies of 4. Each four-cycle block costs four rank-one rectangles by its support. A nonnegative rank-one rectangle cannot meet two diagonal blocks across a zero off-diagonal block. This proves the bound. The input can include a free bounded variable constrained by a tautology to ensure a nonempty construction.

The real solution thus gives $r_{\mathbb R}(A)=k$. Applying both additive constructions gives the claimed real minimum and the promised rational comparison. Both minima are finite since $A$ always admits a rational factorization of width at most its smaller dimension. For a prescribed polynomial additive gap in negative instances, take a direct sum of the required number of copies of $A$ before applying the constructions. Nonnegative ranks add by the same rectangle argument. $\square$

The argument concerns **minimum width**. It does not rely on, or decide in general, existence of an arbitrary-width rational factor of an arbitrary rational CP matrix. For historical context the latter question appears in [Berman, Dür and Shaked-Monderer, §4.1](https://doi.org/10.13001/1081-3810.2943). The reductions do not assume a resolution of Hilbert's tenth problem over $\mathbb Q$.

## 3. Affine constraints and small families

For the constrained model of [Majumdar, §§6.3–6.4](https://arxiv.org/pdf/2603.19976#page=25), linear relations between Gram entries already suffice for $\exists\mathbb R$-hardness at width one. In a quadratic equation system write each real scalar as a difference of two nonnegative scalar rows. Fix another nonnegative row $h_0$ by $G_{00}=1$, where $G=hh^\top$. Every quadratic monomial expands linearly in $G_{ij}$ and every linear term uses $G_{0i}$. Thus affine equations on $G$ encode the system. Paired weak inequalities have the same power. This observation also works over $\mathbb Q$ with the corresponding starting problem.

For fixed diagonal entries alone, feasibility over the reals at any positive width amounts to nonnegativity and consistency of the prescribed diagonal. At width zero all prescribed entries must vanish. If only a bounded number $b$ of distinct entries occur anywhere in the constraints, keep at most $2b$ rows and use the real width cap above. Fixed-variable real algebraic feasibility is polynomial time for these bounded-degree constraints, by [Renegar's decision method](https://ecommons.cornell.edu/entities/publication/b88c9a71-4b84-4649-a83a-f28a2f6f2c08). The relevant bound counts all the entries used across all affine expressions. For unrestricted input, the incidence construction gives a direct reduction from nonnegative rank to fully specified Gram feasibility. The converse complexity reduction follows by existential membership and completeness of nonnegative rank.
