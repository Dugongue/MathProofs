# Boolean circuit graphs in a binary suffix

Write $\mathbb N$ for the nonnegative integers and $S(B,h)=\{(x,z)\in\mathbb N^2:x^2+Bz=h^2\}$.

**Theorem 1.** Let $C$ be a Boolean circuit on $m$ inputs with $r$ output bits. Order the $d=m+r$ input and output positions arbitrarily and call the resulting integer $w(a)$ on input $a$, starting at the least significant bit. In deterministic polynomial time we can construct positive $B,h$ with $\gcd(B,2h)=1$ and the factorization of $B$ such that

$$
(x,z)\longmapsto x\bmod 2^d
$$

is a bijection from $S(B,h)$ to the circuit graph $\{w(a):a\in\{0,1\}^m\}$. Both directions are polynomial time given the construction. Any prescribed input may be assigned to $(h,0)$.

We develop the signed Chinese remainder argument of D. Ganz, [Theorem 3.7 and §3.7](https://hexagonmath.org/pdf/2612.01309v1). We orient the signs by a dominant term, center the sum at a known assignment and prescribe a second residue for each summand. Dividing the signed sum by two makes bit zero available.

## A distinguished solution

Use gates of fan-in at most two. Give each gate a variable and impose its truth table by clauses forbidding each incorrect local row. Use separate output copies with equality clauses, including for repeated outputs. Each input has exactly one satisfying extension. Delete tautologies and repeated literals.

For each variable make a true and a false item. Both have digit one in that variable's column in base nine. Each also has digit one in every clause column where that choice satisfies a literal. Give each clause two further items with sole digits one and two in its column. Use distinct columns starting at position one, leaving the units place empty. Take target $T$ with variable digits one and clause digits four. There is no carry even using all items. A satisfied clause has one to three true literals and its missing amount has exactly one representation by the two extra items. An unsatisfied clause cannot be filled.

Add an item $b_0=9^L+1$ above the used columns and increase the target by $b_0$. Write the other items as $b_i$, $1\le i\le l$. Set

$$
s=2(T+b_0)-\sum_{i=0}^l b_i.
$$

Then $s\equiv1\pmod3$. Solutions of $\sum \epsilon_i b_i=s$ with signs $\epsilon_i\in\{-1,1\}$ correspond bijectively to inputs, with inclusion indicated by $+1$ and $\epsilon_0=1$. Let $\delta$ be the solution for the prescribed input $a_*$. Set $c_i=\delta_i b_i$ and $\eta_i=\delta_i\epsilon_i$. Thus $\sum c_i=s$, the reference signs are all positive, and the indices with $\eta_i=-1$ are exactly the changed choices.

## Lifting the signs

Write $M=2^d$, $w_*=w(a_*)$. For the true item $i$ of the variable at position $j$ put $t_i=-(1-2w_{*,j})2^j$, where $w_{*,j}$ is bit $j$ of $w_*$. Set $t_i=0$ for the remaining items except the distinguished one. Choose $t_0$ so that $\sum t_i\equiv2w_*\pmod{2M}$.

Take $q$ to be the least power of three exceeding $2\sum b_i$. Put $D=2Mq$, $N=l+1$. Choose the first $N$ primes $p_i\ge5$, and for each take the least power $P_i$ of $p_i$ exceeding $128ND$. Set $K=\prod P_i$, $K_i=K/P_i$, $B=qK$. For each $i$ solve

$$
K_i r_i\equiv c_i\pmod q,\qquad K_i r_i\equiv t_i\pmod{2M}.
$$

This gives one class modulo $D$. For $i>0$ choose a representative in $(0,2D]$ prime to $p_i$. For $i=0$ choose one in $[P_0/8,P_0/8+2D]$ prime to $p_0$. Two successive representatives cannot both be multiples of $p_i$. Write $\theta_i=K_i r_i$ and $H=\sum\theta_i$. We have

$$
\sum_{i>0}\theta_i<K/64,\qquad K/8\le\theta_0<K/8+K/64,\qquad H<K/4.
$$

By the residue at $2M$, $H$ is even and $h=H/2\equiv w_*\pmod M$. Since $H\equiv s\pmod q$ and $H\equiv\theta_i\pmod{P_i}$, it is a unit modulo $B$.

## No other points

A point satisfies $0\le 2x\le H$ and $(2x)^2\equiv H^2\bmod B$. Modulo each odd prime power $P_i$, the two unit roots are $\pm\theta_i$, since at most one of the two factors $2x\pm\theta_i$ is divisible by $p_i$. Thus $2x\equiv\sum\eta_i\theta_i\bmod K$ for unique signs. The two sides differ by at most $2H<K$, so equality holds over the integers. Dominance forces $\eta_0=1$. Modulo $q$ the same unit argument gives $\sum\eta_i c_i\equiv\pm s$. The choice of $q$ gives equality with one of these integers. The negative choice is impossible because the sum is $1\bmod3$ by $\eta_0=1$.

Conversely every signed solution with right side $s$ has $\eta_0=1$. Its lifted sum lies in $(0,H]$ and has the parity of $H$. Half this sum gives $x$ satisfying both square congruences, hence a unique $z=(h^2-x^2)/B$ in $\mathbb N$. Finally,

$$
x=h-\sum_{\eta_i=-1}\theta_i
\equiv w_*+\sum_{j : \,w_j(a)\ne w_{*,j}}(1-2w_{*,j})2^j
=w(a)\pmod M.
$$

The reference input gives $x=h$. The primes can be found by a sieve, and all powers, products and modular inverses have polynomial bit length. The construction computes the point from the input by circuit evaluation and the displayed formulas. The suffix recovers the input directly. This proves Theorem 1.

## Exact sampling versus counting even roots

**Corollary 2.** Counting points with even $x$ is #P-complete under parsimonious reductions. Hardness persists for instances supplied with the factorization of $B$, the total count $2^m$, and a polynomial-size circuit sampling the full set exactly uniformly from $m$ fair bits. The extra data may be treated as promises.

Use a Boolean verifier on its full witness tape, with the complement of its acceptance bit placed at position zero. There is one even point per accepting tape. Counting accepting tapes is the defining circuit version of #P. The sampler is the forward map of Theorem 1 compiled into a circuit. Membership follows by guessing the unique fixed-length binary encoding of $0\le x\le h$ and testing parity and divisibility. This also gives PP-completeness for a strict majority of even points, by using a majority verifier for hardness and comparing the two #P counts of even and odd points for membership.

At each size one can fix both coefficients by applying Theorem 1 to a universal evaluation circuit on a fixed-length description and an input, with default output zero on invalid descriptions. Put the description first in the suffix and the complemented output next. Conditioning on a description is a single residue class modulo a power of two. Passing to one of its two lifts counts exactly the accepting inputs. A universal circuit of polynomial size follows by evaluating gates in order with multiplexers selecting earlier values.

## A single family with three projections

**Theorem 3.** There is a polynomial-time constructible family $(B_n,h_n)$ with $2^{n^2}$ points, for which the binary digit enumerator

$$
F_n(Z)=\sum_{(x,z)\in S(B_n,h_n)}\prod_{j=0}^{\lfloor\log_2 h_n\rfloor}Z_j^{\mathrm{bit}_j(x)}
$$

is VNP-complete under projections over every field. Its Newton polytope has extension complexity at least $1.5^n$. Its graph over the reals and complexes inherits the permanent graph lower bounds under the respective preprint inputs below.

Take the input to be the $n^2$ bits of a directed adjacency matrix $A$. Put the following outputs in the suffix together with all input bits.

* A bit that is zero exactly on permutation matrices.
* A bit that is zero exactly on permutation matrices giving a single directed cycle.
* The bits $A_{i1}A_{j1}$ for all $1\le i,j\le n$.

These tests have polynomial-size uniform circuits by counting row and column sums and following the permutation for $n$ steps from vertex one, checking that the first return occurs at step $n$. Apply Theorem 1. Setting all variables except the input variables and the first test variable to one, and setting that test variable to zero, gives the permanent exactly. Using the second test instead gives the directed Hamiltonian cycle polynomial, [VNP-complete over every field by Valiant](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2026.90).

For membership, sum over all input and gate bits of a Boolean circuit computing every digit of $x$ from the input by Theorem 1. Multiply the factors $1+b_j(Z_j-1)$ for the output digits $b_j$ by one local indicator per gate. Each indicator is the sum over its legal rows of the product of literals matching that row, using $v$ and $1-v$. This polynomial has polynomial degree and circuit size, and exactly one gate assignment contributes for each input in every characteristic. This gives a VNP expression.

The monomials before projection are distinct since they record $x$ itself. Projecting the Newton polytope onto the last group of output positions gives exactly the correlation polytope $\operatorname{conv}\{vv^t:v\in\{0,1\}^n\}$. Every extended formulation projects further with no extra inequalities. The claimed bound now follows from [Kaibel and Weltge](https://arxiv.org/abs/1307.3543).

## Quantified tests and a positive probability

Use the equality-test complex or ordered real Blum–Shub–Smale model, respectively. Assuming the lower bounds in S. Barez, [complex Theorem A](https://hexagonmath.org/pdf/2612.01294v1) and [real Theorem B](https://hexagonmath.org/pdf/2612.01477v1), including their degree-component input, even nonuniform polynomial-cost graph tests for $F_n$ with polynomially many coordinates need $\Omega(\log n/(\log\log n)^2)$ quantifier blocks. Indeed the permanent substitution above does not add any blocks. The same applies to real thresholds. The graphs admit parallel polynomial time tests by evaluating all $2^{n^2}$ summands in parallel and adding by a balanced tree. The construction is uniform and needs only polynomial time to index an individual summand or wire. The family index $n$ can be specified in unary.

The real consequence also has a form with no zero weights. Place the first test at bit zero. On the full set of points give the point indexed by $A$ the weight $\prod_{ij} W_{ij}^{A_{ij}}$ with $W_{ij}>0$. This uses only ordinary digits of $x$. Normalizing is easy because every matrix occurs once. The probability of even $x$ is

$$
\Pr(x\text{ even})=\frac{\operatorname{per}(W)}{\prod_{ij}(1+W_{ij})}.
$$

For any nonempty open patch of positive weights a graph or threshold test for this probability gives the corresponding permanent test there by dividing the proposed value by the known denominator. This costs polynomially many arithmetic operations and no additional blocks. Thus the open-patch bound in real Theorem B applies even when every input weight is confined to $(1,1+\varepsilon)$ for any fixed $\varepsilon>0$. This concerns exact decisions. No lower bound on approximate sampling follows.
