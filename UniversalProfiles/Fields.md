# A single graph with programmable arithmetic across characteristics

Write $H_k(G)$ for the fractional Haemers bound over $k$, and $J(G)=\xi_f(\overline G)$ for complex projective rank of the complement. All graphs below are finite simple graphs.

**Theorem 1.** Given a uniformly computably enumerable family $(W_p)$ indexed by odd primes, one can effectively construct **one graph** $G$ and integers $N,T$ such that:

* $J(G)=H_k(G)=N$ in characteristic zero, and $H_k(G)\ge N$ in characteristic two.
* In each odd characteristic $p$ the value depends only on $p$. It equals $N$ exactly for empty $W_p$, is rational exactly for finite $W_p$, and is Liouville otherwise.
* The values for **all** primes with infinite $W_p$ form an algebraically independent family over $\mathbb Q$.
* The graph is connected of diameter two, with independence number $T^j$ in every strong power $j\ge1$ and Shannon capacity and Lovász number both $T$.

Thus one fixed graph can have a $\Sigma^0_2$-complete rationality set of odd primes and a $\Pi^0_2$-complete transcendence set. Another single graph has an algebraically independent family of Liouville values indexed by **every odd prime**. The values in these constructions are uniformly computable reals given the odd prime. The issue is the arithmetic of those reals.

We use the counter simulation of [A universal discounted counter machine](../IntrinsicUniversality/Ranks.md), §§1–4, and the compiler of [Algebraically independent projective ranks and fractional Haemers bounds](../TranscendentalGraphRanks/Proof.md), §§2, 6–7. The key change is to read **rank loss of a polynomial**, without trying to iterate an inverse or a characteristic-dependent branch inside the transition.

## 1. A scalar register and a bounded inverse at readout

In a deterministic counter program add a scalar register $s$ initially zero. Instructions selected by the control state keep it unchanged, reset to zero, or replace it by $(s+b)/2$ for $b=0,1$. Control does not inspect $s$. At each reporting time $t$ require its ordinary real value to lie in $[1/2,1]$. It always lies in $[0,1]$. All values are dyadic and can be reduced in any odd characteristic.

The register is a polynomial in involutions. Use the expression $(XY+YX)/2$. To realize $sI$ with symmetric involutions in dimension four put
$$
 X=\begin{pmatrix}I&0\\0&-I\end{pmatrix},\qquad
 Y=\begin{pmatrix}sI&H\\H&-sI\end{pmatrix},
 \qquad H^\top=H,\quad H^2=(1-s^2)I .
$$
Over the reals take the scalar square root. Over the prime field of odd order $p$ write $1-s^2=u^2+v^2$, possible since the squares and the translate of their negatives have $(p+1)/2$ members each. Take $H$ with rows $(u,v),(v,-u)$. These matrices also work over every extension. The real models suffice for the characteristic-zero approximations over the reals. For **arbitrary** characteristic-zero fields we need a rational model. In fact $1-s^2$ is nonnegative rational, a sum of four rational squares by the four-square theorem applied after multiplying by a square denominator. For scalars $a_1,\ldots,a_4$ use the recursion
$$
 H_1=(a_1),\qquad
 H_{i+1}=\begin{pmatrix}a_{i+1}I&H_i\\ H_i&-a_{i+1}I\end{pmatrix}.
$$
Then $H_4^2=(\sum a_i^2)I$. Thus dimension sixteen works everywhere by repetitions. The same construction applies to any scalar in $[-1,1]$ over the reals or rationals and any scalar over the prime field in odd characteristic.

Let $o$ be the sum of reporting control events and put $M=I-o+os$. On the intended trajectory $M$ is scalar, either one or the reported value. Use a fresh event $E$ and an auxiliary scalar expression $B$ of the above form with independent generators. Impose
$$
 EM=M,\qquad 2MB=E
$$
and their formal reversals. For residuals of rank at most $\eta$ these give
$$
 |\operatorname{rank}M-\operatorname{rank}E|\le\eta.
$$
On intended configurations with $M=mI$ take $E=I$ and $B=(2m)^{-1}I$ when $m\ne0$, and both zero otherwise. This works even over the reals since the nonzero real values of $m$ are at least $1/2$. Read out the complementary event $I-E$. The inverse witness never enters the update.

## 2. Uniform control of rank loss

In the cited counter simulation include $s$ as **one tuple coordinate**, with the update polynomial specified by summing the state events times their scalar instructions. The two involutions defining $s$ need not be updated separately. Require root and tail commutation with the coordinate and the root initialization as in that construction. Include all formal reversals. Write $f$ for the enlarged polynomial update on the tuple $X$ (here $X$ denotes the entire tuple), and let $m_t$ be the intended scalar at time $t$ in the chosen field. Put $\epsilon_t=1$ if $m_t=0$, and zero otherwise.

Here are the rank estimates to justify the change of readout. Take $B_0\ge2$ larger than the expression sizes and rank Lipschitz constants of the update, enlarged as necessary. On the intended time-$t$ tuple the scalar update is exact, and the old single-step errors are $O((t+1)^3\eta)$ by the signed-permutation zero test. Telescoping gives rank error $O(B_0^t\eta)$ between $M(f^t(X^0))$ and $m_t I$ for the initialized tuple. This uses no division by a field element other than powers of two. The expression tree of $M\circ f^t$ has size $O(B_0^t)$.

Choose an integer $c>B_0$ in the root and tail construction. In dimension $D$ let $r_t=\operatorname{rank}M(f^t(X))$. By the polynomial compression estimates of §3 of the counter simulation, applicable to arbitrary polynomial expressions, the root block contributes
$$
 (1-\epsilon_t)(1-1/c)D+O(B_0^t\eta).
$$
The tail block contributes $r_{t+1}/c+O(B_0^t\eta)$ since its $c$ copies have total rank $r_{t+1}$ up to this error. The sum differs from $r_t$ by the same order of error. Iterating, using $r_t\le D$, and applying §1 yields
$$
 \left|\operatorname{rank}(I-E)-D\lambda_k\right|\le K\eta,
 \qquad \lambda_k=(1-1/c)\sum_{t\ge0}\epsilon_t c^{-t}.
$$
All constants are effective and field independent. As usual the event expressions use exact involutions. For approximate involutions the rank repair of [Real algebraic closure](../RankGeometry/Streams.md), §1, suffices.

For asymptotic attainment use the same truncated time levels and signed permutations as in §4 of the counter simulation, tensored by the common sixteen-dimensional factor. In each time block put the scalar expressions and witnesses of §1. The old partial maps preserve the extra factor. The update transports scalar matrices, so no compatibility of the individual involutions between levels is needed. All new generators are symmetric and the readout is a coordinate projection. This gives residuals of rank $o(D)$ and the stated limiting readout fraction over every field with two invertible and for symmetric real models.

The cited graph compiler now gives one graph with value $N-\lambda_k$ over each such field and with the real-model formula for $J$. Indeed the partition deficit $\delta$ bounds the equation errors up to a fixed factor by the two-sided ideal identities. In characteristic two the parity square gives $D=O(\delta)$. Penalize the deficit by a common sufficiently large integer and add the complementary event rank to the objective. The normalized weighted packing supremum in each good model is the common integer baseline plus $\lambda_k$ by the bound and the asymptotic models after amplification and trimming. In characteristic two it is at most the baseline. Independent copies and the layer formula give the asserted sign and the characteristic-two lower bound. This argument optimizes separately in each field.

## 3. Programming the primes

Enumerate the distinct pairs $(p,n)$ with $n\in W_p$ one at a time. Before reporting a pair reset $s$ and feed in the binary digits of $p$ from least to most significant, one scalar instruction per digit, keeping the register unchanged during other work. At the single reporting step the value is $p/2^\ell$ where $\ell$ is the bit length. Thus the rank loss occurs in exactly characteristic $p$. There is no loss in characteristic zero.

Use the pauses of §5 of the counter simulation after every report, including all digit handling in the simulated instruction budget. In brief a unary budget, incremented once per simulated step, is multiplied after report $j$ by $j+2$ using repeated addition at cost proportional to the new budget. The sum of previous completed budgets is bounded by a constant times the current one. Thus the global report times $t_j$ have $t_{j+1}/t_j\to\infty$ if infinite. The computation uses ordinary counter instructions with finite control and a report or digit instruction can be given a separate state. The discounted sums are uniformly computable by their geometric tail bounds.

Each prime gets a separate subsequence. A finite subsequence yields a rational, zero just for the empty subsequence. For an infinite subsequence the truncation through a selected time $t$ has denominator dividing $c^{t+1}$ and strictly positive tail at most $c^{-t'}$ for the next selected time $t'$. The denominator bound for distinct rationals and Liouville's theorem give a Liouville value, also after subtraction from $N$.

For any finite list of infinite subsequences let $z_j$ be the simultaneous truncation through global report $j$ and $z$ its limit. If a nonzero integer polynomial $P$ of minimal degree $d$ vanishes at $z$, then
$$
 |P(z_j)|\le C_P c^{-t_{j+1}},\qquad
 c^{d(t_j+1)}P(z_j)\in\mathbb Z.
$$
The first bound uses bounded derivatives on the cube. All sufficiently late truncations are therefore exact zeros. For each coordinate infinitely many consecutive truncations differ only there, by a nonzero amount. Difference quotients imply that every partial derivative vanishes at $z$, impossible by minimality and characteristic zero of the real polynomial problem. This is the synchronized independence argument of §6 of the counter simulation, now applied across fields on one graph.

To impose the graph guarantees take $U$ at least the graph order, form the disjoint union with $10U$ pentagons, then join with an edgeless graph of order $24U$. By [the common padding argument](../ExtremalCrossings/Capacity.md) this adds $25U$ to the model values and gives $T=24U$. Absorb the integer into $N$. Finally assign the odd primes in increasing order to a universal enumeration of c.e. sets. Finiteness has the stated completeness by §5 of the counter simulation. This proves Theorem 1.

## 4. One graph distinguishes all characteristics

**Corollary.** There is a single graph $G$ such that for arbitrary fields $k,k'$
$$
 H_k(G)=H_{k'}(G)\quad\Longleftrightarrow\quad
 \operatorname{char} k=\operatorname{char} k'.
$$
One may require simultaneously either the independence conclusion at every odd prime or the complete rationality test of Theorem 1. The map on characteristics is a homeomorphism onto its image when the primes have the discrete topology with characteristic zero added as their point at infinity.

For context, [Bukh and Cox, Theorem 19](https://arxiv.org/pdf/1802.00476) separate a specified positive characteristic from the others with a graph depending on that characteristic. Here the same graph gives all pairwise distinctions. We assert no uniform multiplicative gap.

First, equal characteristic always gives equality. A block fitting matrix with block size $d$ and rank at most $r$ is described by polynomial equations over the prime field (identity diagonal blocks, prescribed zero blocks and vanishing minors). If solvable in any extension the generated ideal is proper, so by the weak Nullstellensatz there is a solution in a finite extension of the prime field. Equivalently take a maximal ideal in the finitely generated nonzero coordinate algebra and use Zariski's lemma on its residue field. Restricting scalars multiplies both block size and rank by the extension degree, preserving zero and identity blocks. Extending from the prime field to any field of the same characteristic preserves rank. Taking infima proves the assertion.

In §2 take the integer penalty at least twice the bound $K_2$ in $D\le K_2\delta$ in characteristic two, as well as large enough for every other estimate. Then the readout rank minus the penalty times $\delta$ is at most $-D$ there. The same layer formula and padding give $H_k(G)\ge N+1$ in characteristic two. In Theorem 1 ensure that every odd prime reports at least once by adding one reserved element and shifting the other entries. This preserves finiteness. The discounted sums now have nonempty pairwise disjoint digit supports. Since $c>2$, their first differing digit exceeds the entire possible subsequent tail. Hence all odd values are distinct and strictly below $N$. Only finitely many primes report before any fixed time, so the values converge to $N$ as the prime tends to infinity. Compactness and injectivity give the stated homeomorphism.

## 5. Arbitrary finite joint polynomial identities across fields

**Theorem 2.** Mark any finite list of odd primes. Make one additional column for the generic model, meaning $J$, characteristic zero and every unmarked odd characteristic. Given any finite nonempty real array with these columns, there is one graph per row and a single increasing rational affine change of scale under which the array of graph values satisfies **exactly the same rational polynomial identities** as the original array, including identities mixing different characteristics. Any specified finite list of polynomial signs can also be preserved. All graphs can have the same padding guarantees as in Theorem 1. This is existential.

For each marked prime $p$ use the constant scalar $p/2^\ell$ in §1. More explicitly, take $M=(p/2^\ell)I$ and impose the two readout equations there. The resulting complementary event is within rank $O(\eta)$ of identity in characteristic $p$ and of zero everywhere else with two invertible. The first assertion follows from $2MB=E$ and the second from $EM=M$. These selectors have exact symmetric models by §1.

The proof of [Real algebraic closure in finite graph ranks](../RankGeometry/Streams.md), §§3–5, applied to the entire flattened array, supplies a common rational rescaling $x\mapsto a-bx$ with $b>0$ and fractions in the open unit interval realizable by finite involution systems with field-independent linear rank control. Undoing the rescaling on the fractions preserves precisely the stated identities and signs. We use the systems before graph conversion.

Within each row run the finitely many systems simultaneously on the same space. Write $F_0$ for the generic readout and $F_p$ for the marked ones, and $S_p$ for their characteristic selectors. Force a new event to equal
$$
 F_0+\sum_p S_p(F_p-F_0)
$$
and impose reversal as well. In any good field this is within rank $O(\eta)$ of the desired readout by the selector estimates. In symmetric approximations the selectors are scalar and the new event can be the selected coordinate event. Synchronize dimensions by direct repetitions at common multiples. The graph transfer of §2 gives the desired integer minus fraction in each column. Equalize the integers by adjoining isolated vertices before the common padding, as in §5 of the algebraic closure proof. With final common integer $N$ use the map $r\mapsto(a-N+r)/b$. This proves Theorem 2.

These proofs are informal and depend on the indicated earlier simulation, algebraic closure and graph transfer results. Neither theorem prescribes the actual value in characteristic two.
