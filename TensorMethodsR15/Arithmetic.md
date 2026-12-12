# Periodicity of minimum diagonal rank divides finite fields from characteristic zero

Fix a finite left cap, a tile and a right cap, each with a fixed graph and fixed edges between consecutive pieces. Write $r_F(n)$ for the minimum rank over $F$ of the adjacency matrix with arbitrary diagonal after $n$ repetitions of the tile. Call this sequence eventually affine-periodic if

$$
\exists N,p>0,\ c\in\mathbb Z\quad \forall n\ge N : \quad r_F(n+p)=r_F(n)+c.
$$

**Theorem.**

1. Over each finite field this property always holds. The parameters are computable, and the number of minimum-rank diagonal assignments satisfies an eventual linear recurrence with integer coefficients.
2. Over the reals, deciding this property from the finite pieces is $\Sigma^0_2$-complete. Hardness holds with one fixed interior tile, bounded bandwidth, maximum degree five and girth at least eight. The hard family gives identical rank sequences over every characteristic-zero field.

## Finite fields

Expose a strip from left to right. Keep the last $b$ vertices as the boundary, taking $b$ equal to the tile size during repetition. In the symmetric matrix of a prefix, split the interior form into a nonsingular part and its radical. Eliminate the nonsingular part by congruence, adding its dimension to an offset. The remaining interior has zero internal block and couples only to the boundary. By row operations and the matching column operations remove dependent coupling rows, which become isolated zeros. The state matrix has form

$$
\begin{pmatrix}0&T\\T^\top&C\end{pmatrix}
$$

with at most $b$ rows in $T$. Its entries lie in a finite field. This compression works in characteristic two as well, allowing nonsingular two-by-two pivots. All changes preserve the future couplings, since the boundary variables are left unchanged in the change of basis modulo the interior.

Fix deterministic pivot choices. Append a tile, enumerate its possible diagonals and compress again. Keep the least offset per state. Crucially, **discard any offset exceeding the current global minimum by more than $2b$**. For any fixed future assignment of rank $f$ on the future alone, the extra rank beyond the offset lies between $f$ and $f+2b$. Indeed deleting the boundary leaves only the future and isolated zeros, and restoring $b$ rows and columns increases rank by at most $2b$. Thus no discarded prefix can even tie for a global optimum.

Subtract the minimum offset from the surviving offsets and record it as an increment. The normalized table takes finitely many values and evolves deterministically under a fixed tile. A repeat produces a period $p$ and a fixed offset increment $c$. The terminal cost of the right cap is a function of the normalized table plus the accumulated increments. This proves the claimed formula.

Track also the number of tied prefixes per state. For each normalized table the next counts are obtained by a fixed integer linear map, adding counts only along transitions attaining the retained minimum. Each diagonal assignment follows a single path. Once the tables cycle, a full period acts by a fixed integer matrix. The right-cap tie count is a linear functional depending on the phase. Cayley–Hamilton gives a common eventual recurrence, with shifts in multiples of $p$.

## Characteristic zero

For the real upper bound, fixed-length minimum rank is decidable by [real quantifier elimination](https://arxiv.org/abs/2407.18006). The displayed definition therefore has an existential block followed by a universal block over a decidable predicate.

For hardness, take any predicate $\exists j\,\forall k\,P(e,j,k)$ with $P$ computable. At stage $a$, find the smallest $j\le a$ passing all tests $k\le a$, or return $a+1$ if none passes. This estimate is nondecreasing. It stabilizes exactly when the predicate holds. A fixed deterministic counter program with input $e$ emits a one-step pulse whenever its estimate increases. Make gaps between successive pulses grow without bound if there are infinitely many, by waiting at least $a$ steps at stage $a$. A fixed universal program can take a code and input, so that only the initial data vary across reductions. Counter programs with finitely many registers can implement these computations by simulating a tape with two stacks encoded in a fixed base, using loops of increments and zero-tested decrements for division with remainder and multiplication. See also [counter-machine computability](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.FSCD.2022.16).

One program step is a fixed finite system of polynomial equations. Use one-hot Boolean state indicators. For a zero-tested instruction with active bit $a$, counter $c$, and branch bits $z,w$ for zero and decrement, impose

$$
z+w=a,\qquad zc=0,\qquad uc=w,\qquad (1-w)u=0.
$$

All bits satisfy $b^2=b$. In characteristic zero these equations select the required branch, including when the instruction is inactive. Next states are sums of incoming branch bits and counters change by the indicated unit increments or decrements. Starting at the prescribed integer configuration, the only possible sequence is the actual computation. The reciprocal witnesses exist in the prime field. No positivity tests on field elements are required.

Use the [localized Gram construction](../TensorMethodsR14/Arithmetic.md) with one bag per step and equality links for successive configurations. Initialize the input by a finite cap using successive doublings and additions. End with the single test that the pulse indicator equals zero, imposed by pairing its wire with the fixed fourth coordinate vector. All other gates are exact. As in the [one-rank gap construction](../TensorMethodsR13/Arithmetic.md), if that test fails, add a rank-one correction supported on the two nonanchor test indices, here with sign minus. It fixes the failed off-diagonal entry and changes only free diagonal entries besides it. Exact threshold is impossible on that step since the true configuration is forced. Padding each cap with a fixed number of ordinary steps lets the entire interior consist of identical tiles. This shifts pulse times by a fixed constant, harmless for eventual periodicity.

Thus for some integers $\alpha,\beta_e,h$ and the pulse sequence $b_e$ the exact rank is

$$
r_F(n)=\alpha n+\beta_e+b_e(n+h).
$$

All constants needed inside the prefix are encoded using a bounded number of wires per bag. The cap may grow with the input, but bandwidth and the interior template are uniform. For the degree reduction use one common copy-group size large enough for every local role. This preserves the displayed form. The argument applies over every characteristic-zero field.

An eventually affine-periodic sequence of this form must have $c=\alpha p$, since a bounded binary sequence cannot have nonzero additive drift. Hence the pulse sequence would be eventually periodic. Finitely many pulses suffice, while infinitely many with increasing gaps are impossible in an eventually periodic sequence. This proves the reduction.

## Checks and context

The checker compares the finite-state minimum and count against every binary diagonal on two-row ladders of lengths one through six. It detects the normalized table repeating from length three with period one and offset two. It also checks the counter branch equations at integer values zero through 100. The large universal counter program and arbitrary-input cap are mathematical constructions, not instantiated in these tests.

[Interlace polynomial algorithms](https://arxiv.org/abs/0902.1693) and [bounded-treewidth symmetric elimination](https://arxiv.org/abs/2109.02515) are related to the finite-state method. The proposed contrast concerns exact diagonal minima on repeated strips and the complexity of eventual additive periodicity. Priority is unverified. No characteristic-zero upper bound beyond the stated real case is needed.
