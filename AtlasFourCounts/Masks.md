# A trace projector and layers of Kazhdan–Lusztig masks

Fix a reduced word of length $m$ for $v$ in any Coxeter system. We give a deterministic finite rule for subexpressions with product $x$ whose defect enumerator is the ordinary equal-parameter polynomial $P_{x,v}(q)$. All endpoints use one projector obtained by linear equations and an explicit polynomial. We also give a second statistic. At **each fixed value** of the statistic, the enumerator is coefficientwise decreasing as $x$ increases in Bruhat order.

This is a refinement of prior work on [Brenti's Problem 1.10](https://www.samuelfhopkins.com/OPAC/files/proceedings/brenti.pdf). Joseph M. Shunia's earlier [*Nested masks for Kazhdan–Lusztig polynomials*](https://hexagonmath.org/pdf/2612.01387v1) gives a nonrecursive rule, nesting and last-bit symmetry. We use his endpoint and defect results, replacing the generic transfer by a trace calculation on constant matrices. The distinction from *Packing subexpressions for Kazhdan–Lusztig polynomials* is that the test uses only the given word. It does not evaluate a signed formula for the coefficients. The proof still uses the Soergel character theorem. There is no claim of a local test or of priority for the original question.

## 1. Finite position tables

Write the word as $s_1\cdots s_m$. Use just its finite set of letters $S_0$, with their Coxeter matrix $(m_{ab})$. Standard parabolic inclusion preserves length, Bruhat order and the ordinary polynomials by uniqueness of the triangular bar-invariant basis. The empty word keeps its empty mask at layer zero.

A mask $\tau$ is a binary string of length $m$. Put $w_i(\tau)=s_1^{\tau_1}\cdots s_i^{\tau_i}$. Use the empty product for $w_0$. The endpoint is $w_m$. Its defect set is

$$
D(\tau)=\{i\mid \ell(w_{i-1}s_i)<\ell(w_{i-1})\}.
$$

Use indeterminates $X_a$ and coefficients $C_{ab}=2\cos(\pi/m_{ab})$, with $C_{aa}=-2$ and $C_{ab}=2$ at infinity. Calculations can be made in the cyclotomic field of order the least common multiple of 2 and all finite $2m_{ab}$. Use the action $aX_b=X_b+C_{ab}X_a$. The table for a subset $U$ of positions has entries

$$
z_U(\tau)=\prod_{i\in U}\tau_i w_{i-1}(\tau)X_{s_i}.
$$

Let $E_d$ have the size-$d$ subsets as basis, denoted by $z_U$ as well. Put $E=\bigoplus_d E_d$ and $N=2^m$. On the rows of endpoint $x$, take coefficient vectors of homogeneous polynomials of degree $d$. The space $V_{x,d}$ is the span of all tables $X^\mu z_U$ with $|\mu|+|U|=d$, modulo the span of those with $|\mu|>0$. Here $\mu$ runs through nonnegative multiplicity vectors on $S_0$. There is a specified surjection $E_d\to V_{x,d}$. Always take the quotient **inside the span**.

## 2. A single deterministic projector

On the free polynomial module with basis $z_U$ use the multiplication rules

$$
z_i^2=z_i\left(X_{s_i}+\sum_{j<i}C_{s_j s_i} z_j\right),
\qquad z_i=z_{\{i\}}.
$$

Multiplication by $z_i$ is a finite position table. For a repeated index take the sum over strictly decreasing paths of repeated indices, each jump $h\to j$ weighted by $C_{s_j s_h}$. Stop by taking $X_{s_h}$ at the current index or jumping to an absent position and adjoining it. Retain the original subset throughout. An initially absent index is simply adjoined.

Form all polynomial matrices $F$ commuting with multiplication by $\sum_{i:s_i=a}z_i$ for each $a\in S_0$. Require entry $(U,V)$ to be homogeneous of degree $|V|-|U|$, with negative degrees zero. These are finite linear equations in monomial coefficients. Let $A$ be the algebra of their constant matrices $F(0)$ on $E$. It contains the identity and acts on every $V_{x,d}$ as justified below.

Let $\eta$ be the scalar action on $E_0$ and let $I=\ker\eta$. Define the ideal

$$
J=\{b\in A\mid \operatorname{Tr}_E(ba)=0\text{ for all }a\in A\}.
$$

Set $h=\dim A$. Solve the following linear equations in the entries of $c\in A$.

$$
\eta(c)=1,\qquad \operatorname{Tr}_E(ci)=0\quad(i\in I).
$$

It suffices to use a basis of $I$. To make the rule unique, list matrix entries in row-major order with subsets ordered by their binary integers $\sum_{i\in U}2^{i-1}$. In the reduced row echelon system for $c$ set free entries to zero. Use the following fixed matrix.

$$
p=\sum_{j=h}^{2h-1}\binom{2h-1}{j}c^j(1-c)^{2h-1-j}.
$$

## 3. Selecting and grading the masks

For $0\le l<h$ form the space

$$
W_{x,d,l}=pV_{x,d}\big/pJ^{l+1}V_{x,d}.
$$

Here $J^k$ means the span of products of exactly $k$ basis elements of $J$. This specifies every table directly. In each size $d$ put $U$ before $V$ when the greatest position of their symmetric difference belongs to $U$.

A mask $\tau$ with endpoint $x$ passes at level $l$ when $p z_{D(\tau)}$ in $W_{x,d,l}$ lies outside the span of the columns $p z_U$ for **all** earlier size-$d$ subsets, where $d=|D(\tau)|$. Equivalently, one can solve a finite linear system for a functional taking value one there and zero on the earlier columns and the denominator. Keep the mask if it passes at level $h-1$. The statistic $b_x(\tau)$ is the smallest level at which it passes.

This is an explicit finite combinatorial set with a global linear test. All input tables come from subsets, strings, multisets and decreasing paths. The definition makes no call to a smaller interval or to previously selected masks.

**Theorem.** Let $M_x$ be the kept masks and put

$$
K_x(q,t)=\sum_{\tau\in M_x}q^{|D(\tau)|}t^{b_x(\tau)}.
$$

Then $K_x(q,1)=P_{x,v}(q)$. For $x\le y\le v$, $K_x-K_y$ has nonnegative coefficients in both variables. At each cumulative level the passing defect sets for $y$ are contained in those for $x$. A mask at $y$ thus has a unique mate at $x$ with the same defect positions and weakly earlier first passing level. These injections compose. In addition, the numbers at each separate degree and level are independent of the choice of solution $c$ for this word.

### Endpoint input

We recall precisely the ingredients from Shunia, Sections 4–7, using [Elias and Williamson, Sections 3.1–3.5](https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n3-p06-p.pdf).

* In the unshifted Bott–Samelson bimodule of the word, position columns are a free left polynomial basis. The multiplication rules above hold on the mask rows. Right multiplication by a linear form $\lambda$ acts by multiplication by $\lambda-\sum_i\langle\lambda,\alpha^\vee_{s_i}\rangle z_i$. Hence the commutation equations describe degree-zero bimodule maps, using independence of the simple coroots. In the minimal reflection faithful realization additional polynomial variables may be needed. They extend the position tables by flat polynomial extension. Setting them to zero preserves the commutation equations and leaves the induced actions at the origin unchanged. Thus after scalar extension to $\mathbb C$, $A$ is exactly the image of the degree-zero endomorphisms on the left reduction $E$. The restriction to endpoint images and subsequent reduction induce the stated actions, since $V_{x,d}$ is a quotient of $E_d$. See Lemma 4.1 and Proposition 4.2 of Shunia.
* By Proposition 5.1, Lemma 5.2 and Corollary 5.3 there, a position column independent of all earlier columns in $V_{x,d}$ labels a unique mask at $x$ by its defect set. For $x\le y$ the identity on position labels induces an $A$-linear surjection $V_{x,d}\to V_{y,d}$ by equation (7.2). These facts precede any choice of a generic transfer.
* The projector onto the top indecomposable summand gives an element $e\in A$ over $\mathbb C$ with $e^2=e$, $\eta(e)=1$ and $eAe=\mathbb C e$. Its image on $V_{x,d}$ has dimension $[q^d]P_{x,v}(q)$ by Proposition 6.1 there. Indeed the top summand has scalar degree-zero endomorphisms. It receives the unit because the all-one mask is the only row at $v$ and the top summand has full image there. The character comparison uses polynomial degree $d$ before the shift, corresponding to Hecke degree $m-\ell(x)-2d$.

### Proof of the trace rule

We work over $\mathbb C$. All linear systems, independence tests and ranks commute with extension from the stated number field. Cyclicity of trace makes $J$ a two-sided ideal. For $b\in J$ all positive powers have trace zero. Newton's identities give nilpotence of $b$, hence $J\subseteq I$. In fact $J^h=0$. If its powers stabilize at a nonzero module $L=JL$, choose a minimal finite set of left $A$-generators of $L$. Writing the last generator as a combination with coefficients in $J$ eliminates it, since $1-b$ is invertible for every $b\in J$. This is impossible. Since $J$ is proper, the dimension bound follows.

For every $a\in A$ we have $eae=\eta(a)e$. Thus $\operatorname{Tr}_E(ei)=\operatorname{Tr}_E(eie)=0$ for $i\in I$, so $e$ solves the linear system. For any other solution $c$, the difference $c-e$ pairs to zero with $I$ and with $e$, the latter by $e(c-e)e=0$. As $A=I+\mathbb C e$, this means $c-e\in J$. In particular $c^2-c\in J$. The polynomial defining $p$ is zero modulo $z^h$ and one modulo $(1-z)^h$ in its variable $z$. Since $(c^2-c)^h=0$, we get $p^2=p$ and $p-e\in J$.

Write $V=V_{x,d}$. The increasing sequence of quotients in Section 3 has natural surjections from each later level to each earlier one. The dimension gained at level $l$, starting with zero, is

$$
\dim pJ^lV/pJ^{l+1}V
=\dim e(J^lV/J^{l+1}V).
$$

Indeed an idempotent acting on a submodule and its quotient takes images exactly, and $p$ and $e$ agree on each layer. This proves independence of the solution. Summing gives $\dim eV$. A column increasing the span after projection and quotient already increased the span in $V$, so every such increase counts exactly one genuine mask. Passing persists at later levels. This proves the enumerator identities. Endpoint surjections carry every $J^l V$ onto its counterpart, and commute with the projector. They therefore give surjections on separate layers as well as cumulative quotients. A dependence at $x$ persists at $y$, proving the claims on injections and coefficients.

### Computation

The rule takes polynomially many field operations in $2^m$ for the whole word. There are at most $\binom{2m+1}{m}$ monomials of degree at most $m+1$ in the root variables. All matrices and coefficient systems above have polynomial size in $2^m$. Multiplication paths have strictly decreasing jump indices, and the mask actions use products of $m$ simple reflection matrices. Endpoint equality can also be tested by the faithful reflection representation. Span products of matrix spaces can be evaluated by multiplying bases and retaining a basis of the resulting span. This evaluates $J^k$ without enumerating all products. The bound counts exact field operations. Bit costs for cyclotomic fields can be large. No invariance of the second grading under braid moves is asserted.

For a finite integer implementation expand the equations in a power basis of the cyclotomic field and clear denominators. A consistent system of linear equations with integer coefficients and integer right hand side with $k$ unknowns, bounded in absolute value by $H\ge1$ in both its coefficients and right hand side, has a solution with a common positive denominator and numerators bounded in absolute value by $k!H^k$. Set free variables to zero and use the determinant expansion in Cramer's rule. Thus even the final separating functional can be specified by a finite list of bounded integer labels.

### Checks

For the reduced word $121$ in the symmetric group on three letters, solving the position equations gives $\dim A=2$, $J=0$ and a projector of rank six on the eight position columns. At the identity the two rows are $000$ and $101$. The positive-degree part after reduction is spanned in degree one, since the first position column gives $(0,X_1)$ and the third gives its negative. The projector kills the difference functional in that degree and preserves the unit. Thus only the defect-free mask passes.

The companion check also tests the lift on upper triangular three-by-three matrices acting on their natural module plus an extra copy of the first diagonal character. The 27 choices of the three strictly upper entries from $\{0,1,2\}$ above the first diagonal projector all give layer dimensions $1,0,1$. This is an algebra check independent of the Coxeter example.

[Overview and companion proofs](README.md)
