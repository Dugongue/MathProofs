# Exact linear widths at every rational rate above two

A limiting fractional Haemers bound can be rational without being attained by any finite matrix. We study the entire set of block sizes at which a prescribed bound is attained.

For a finite undirected side-information graph $G$, write $L_F(G,t)$ for the minimum length of a linear index code at width $t$ over a field $F$. Equivalently assign each vertex a $t$-dimensional column space in an ambient space of the given length, disjoint from the sum of the spaces of its other unknown messages. Indeed this is exactly the condition for the desired block to be determined after subtracting the known blocks. Each block has a left inverse killing all interfering blocks. Thus the minimum length equals the minimum rank of a fitting block matrix with identity diagonal and zero blocks on missing edges, by multiplying decoder and encoder matrices in one direction and factoring the matrix in the other.

Set $H_F(G)=\inf_t L_F(G,t)/t$ and $W_F(G,r)=\{t\ge1:L_F(G,t)=rt\}$. We use width sets only at lower bounds. Missing edges are edges of the complement. We draw on

- [Nunley, The threshold of two for index coding and fractional Haemers bounds](https://hexagonmath.org/pdf/2612.05480v2), abbreviated T,
- [Nunley, Prime spectra of nonlinear index codes at rate three](https://hexagonmath.org/pdf/2612.05482v2), abbreviated P,
- [Ganz, Finite attainment and prime spectra in index coding](https://hexagonmath.org/pdf/2612.03101v1), whose prime-by-prime width problem motivates the transfer.

## Theorem 1. A width-exact change of threshold

Fix rational $r>2$ with reduced denominator $b$. From any nonempty undirected graph $R$ in which every vertex belongs to a missing triangle, one can construct a single undirected graph $S$ such that for every field and positive integer $s$

$$
L_F(S,t)\ge rt\quad(t\ge1),\qquad
L_F(S,bs)-rbs\le L_F(R,s)-3s,\qquad
W_F(S,r)=b W_F(R,3).
$$

In particular when $H_F(R)=3$ one has $H_F(S)=r$. The lower bound also holds for the usual unrestricted asymptotic index rate.

**Proof.** Adding $h$ isolated vertices to a side-information graph adds exactly $ht$ to its linear cost. In a fit the new blocks are independent of one another and jointly independent of the old span, by applying their decoders. Conversely send them separately. For arbitrary codes, fixing the isolated messages gives disjoint broadcast ranges as their values vary since their receivers know nothing. Each range must support the old problem. This also proves additivity of the unrestricted rate. It settles integer $r$ by adding $r-3$ isolates.

Otherwise write $r=h+2+a/b$ with $h\ge0$ and $0<a<b$. Add $a-1$ isolates to $R$ to obtain $G$. Every vertex now belongs to a missing $k$-clique for $k=a+2$. Use T, Proposition 9 and §6.4, with these frames, omitting the initial conversion, and symmetrize its missing edges as in that section. Call the result $S_0$. Finally add $h$ isolates.

Put $e=1/b$ and $q=2+a/b$. T, §6.4, extends a length $l$ width $s$ fit of $G$ to a length $l+2(b-1)s$ width $bs$ fit of $S_0$ by using whole blocks of columns and their dual rows. This gives the claimed excess inequality. The polymatroid lower bound of Proposition 9 survives symmetrization and gives rate at least $q$ for $S_0$.

Suppose there is a width $t$ fit of length $qt$. The function $g$ giving dimension of a sum of spaces divided by $t$ is feasible for the directed tests, because a fit killing more interference still kills each required subset. By the two-anchor equalities (7), (10) in T, $S_0$ has anchors with span $U$ of dimension $(2-2e)t$ and representatives $A_i,B_i$ for the old messages with

$$
g(A_i\mid U)=e,\qquad g(B_i\mid U,A_i)=0.
$$

Here conditional ranks are differences upon adjoining spaces. For a nonempty old interference list $J$ at $i$, the simulation request gives $g(B_i\mid A_J)=1$. Using any one member of $J$ gives $g(U\mid A_J)\le 1-e$. Hence $g(A_i\mid U,A_J)\ge e$, with equality by submodularity. This also holds when $J$ is empty. In the quotient by $U$ the representatives therefore form an exact width $t/b$ fit of $G$ in dimension $kt/b$. Removing the isolates yields the required width $t/b$ fit of $R$ at three. ∎

## Theorem 2. Classification of finite-attainment characteristics

At every rational $r>2$ the following are precisely the possible sets of characteristics in which some finite width attains $r$ on a single undirected graph satisfying $H_F=r$ for **every** field and unrestricted asymptotic rate $r$.

* The positive characteristics in the set are computably enumerable.
* If zero is in the set then all but finitely many primes are in it.

Attainment in one field of a characteristic implies attainment in every field of that characteristic, with width allowed to change.

**Proof.** A fit of specified width and length is a system of polynomial matrix equations over the integers. A solution over any field gives one over a finite extension of its prime field by the weak Nullstellensatz over the algebraic closure. Restriction of scalars multiplies both dimensions by the extension degree. This proves characteristic invariance, since a prime-field fit extends to every larger field. Searching over finite prime-field matrices enumerates the positive characteristics. A rational fit survives reduction away from finitely many denominators.

Conversely take the graph $R$ in the proof of P, Theorem 5. It is produced by P, Proposition 18, with each vertex in a missing triangle by the incidence splitting in T, §6.3. It has exactly the prescribed characteristics at three and limiting rate three over every field. Apply Theorem 1. The unrestricted lower bound is attained in the limit since the binary linear codes already approach it. ∎

## Theorem 3. Exact prime progressions with uniformly bounded excess

Fix $r,b$ as before and any computably enumerable set $A$ of primes. There are two finite undirected graphs $S_1,S_2$ and a cutoff $P_0$ with the following properties. Use the halting times $T(p)\ge p$ in P, Theorem 2, and set $w_p=4^{T(p)+1}$ for $p\in A$ and zero otherwise. Write $\mathbb N_0$ for the nonnegative integers. For every prime $p>P_0$,

$$
\begin{aligned}
W_{\mathbb F_p}(S_1,r)\cup\{0\}&=b w_p\mathbb N_0,\\
W_{\mathbb F_p}(S_2,r)\cup\{0\}&=b(3\mathbb N_0+w_p\mathbb N_0).
\end{aligned}
$$

For all primes the positive widths on the left have the same gcd as those on the right, using zero for the empty set. Both graphs have unrestricted rate and all field rates equal to $r$. At **every** positive width over all prime fields the excess $L_F(S_i,t)-rt$ is bounded by a constant independent of the width and prime. For $p>P_0$ it is at most three at multiples of $b$.

**Proof.** Take the two directed graphs of P, Theorem 2, and their undirected versions $R_i$ from P, Proposition 18. Each directed graph has a prime-field linear code at every width $s$ of length at most $3s+1$. At length $3s$ its precise successful widths are as in the displayed formulas before multiplying by $b$.

By [the uniform symmetrization theorem](Networks.md), Theorem 1, for fields above a fixed cardinality the forward transformation uses the original width, sending length $3s+h$ to $3s+3h$. Take $P_0$ large enough for both graphs. The converse at length $3s$ preserves width by P, Proposition 18. Apply Theorem 1 here to each $R_i$ to get $S_i$. This proves the formulas for large primes and the stated excess at denominator multiples.

For any prime the forward transformation works after extending the field by any degree $m$ with $2^m>P_0$ and then restricting scalars, multiplying width and length by $m$. Thus for each directed success $s$, all sufficiently large $bms$ succeed on the final graph. Conversely every success divided by $b$ is a directed success. This proves the gcd claims. Fixing one such $m$, the excess at $bms$ is at most $3m$. For any positive width round up to the next multiple of $bm$ and restrict each input block to its required dimension. The excess is at most $3m+rbm$.

This proves the limiting rate in positive characteristic and for unrestricted codes by the binary case. In characteristic zero take any fixed $s$. Fits at width $bs$ and length $rbs+3$ exist for all sufficiently large prime fields. They therefore exist over the algebraic closure of the rationals, since otherwise a Nullstellensatz identity cleared of denominators would preclude all but finitely many primes. Restrict scalars from the number field generated by a fit and extend to the desired characteristic-zero field. The ratio is unchanged. Letting $s$ grow gives the remaining assertion. ∎

## Theorem 4. Stability up towers of finite fields

For $S_1$ at every prime above the cutoff, its **entire** prime-field width set is unchanged over every odd-degree extension. For $S_2$ at every prime, its gcd of successful widths is unchanged over every extension of degree coprime to three. In particular for every prime and such an extension the second gcd is $b$ on $A$ and $3b$ off $A$.

**Proof.** At any finite extension of degree $j$ write the successful widths as $bU_j$. They are multiples of $b$ by integrality of length. Extension and restriction of scalars give

$$
U_1\subseteq U_j,\qquad jU_j\subseteq U_1.
$$

For the first graph an empty set stays empty. Otherwise at a prime above the cutoff $U_1$ consists of all positive multiples of a power of two, so for odd $j$ the second inclusion implies $U_j\subseteq U_1$. For the second graph $\gcd U_1$ is one or three by Theorem 3 since the positive $w_p$ are powers of four. Thus $\gcd U_j$ divides $\gcd U_1$ and the latter divides $j\gcd U_j$, giving equality when $3\nmid j$. ∎

Consequently the second graph can have first successful width $3b$ at every sufficiently large prime and yet have undecidable gcd even after any prescribed coprime-to-three extension degree. Indeed choose a computably enumerable undecidable set of primes. At large primes the first-width assertion follows from $w_p>3$ whenever positive. The gcd detects membership, and changing finitely many answers cannot restore decidability. These fractional-width assertions concern linear codes. No converse for finite nonlinear codes at noninteger thresholds is used.
