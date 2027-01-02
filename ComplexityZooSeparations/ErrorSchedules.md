# A classification for length-dependent WAPP error

Let $e_n\in[0,1/2)$ be arbitrary. Write $\mathcal P_e$ and $\mathcal U_e$ for the public $\mathrm{WAPP}^{cc}$ and private $\mathrm{UWAPP}^{cc}$ classes of **partial** Boolean functions with this one-sided error schedule. We use the [protocol definitions and simulation bounds](FixedError.md) at each length. In particular the scale is charged only in the public model. As usual for nonuniform communication, the protocols can depend on length and the schedule.

Write $\mathrm{polylog}$ for the set of nonnegative sequences bounded by $O((1+\log_2 n)^k)$ for some constant $k$. Define three quantities with logarithms in base two,

$$
A_n=
\begin{cases}
0 & e_n=0,\\
\min(n,\log(1/e_n)) & e_n>0,
\end{cases}
\qquad
B_n=\min(n,\log(1/e_n)),\qquad
D_n=\min(n,\log(1/(1-2e_n))).
$$

In $B_n$ set $\log(1/0)=+\infty$.

**Theorem.** The complete inclusion criteria are

$$
\begin{aligned}
\mathcal U_e\subseteq\mathcal P_e
&\iff A\in\mathrm{polylog},\\
\mathcal P_e\subseteq\mathcal U_e
&\iff B+D\in\mathrm{polylog}.
\end{aligned}
$$

In particular, equality holds exactly in the second case, since $A\le B$. When only the first inclusion holds it is strict. Otherwise the classes are incomparable. The reverse inclusion criterion also holds when both classes are restricted to total functions.

**Upper bounds.** At zero error use the exact forward simulation. At positive error the private-to-public simulation costs $O(1+U_{e_n}+ \log(1/e_n))$, and the public-to-private simulation costs

$$
O(1+C_{e_n}+\log(n+1)+\log(1/e_n)+\log(1/(1-2e_n))).
$$

Here $U,C$ denote the respective cost measures. Either party can instead send a full input at cost $n+O(1)$, which justifies every truncation at $n$, including for the reverse simulation at zero.

**Small positive error.** Use the triangular promise from [Section 7](FixedError.md#7-sharp-distinctions-between-error-regimes) at lengths with $e_n>0$ and a constant function elsewhere. It has constant private cost and requires public cost at least $A_n-O(1)$.

**Near zero, including zero.** Inequality on all $n$ bits has constant public cost at every error. Put $m=\lfloor B_n/2\rfloor$. When $m\ge1$, restrict its normalized private acceptance matrix to $2^m$ common indices. This square matrix differs entrywise from $J-I$ by at most $2^{-2m}$. It is invertible by the row-sum estimate in [Section 7](FixedError.md#7-sharp-distinctions-between-error-regimes). Thus private communication is at least $m$, since each transcript contributes at most one to the rank. This forces $B\in\mathrm{polylog}$ for the reverse inclusion.

**Near one half.** Let $m=\lfloor D_n\rfloor$, $M=2^m$. Use the total Boolean function on the first $m$ bits whose sign matrix is $H_{x,y}=(-1)^{x\cdot y}$, with positive sign meaning yes. Publicly guess the first $m$ bits of Alice's input uniformly. Alice sends one bit indicating a match. On a match Bob knows the answer and otherwise he guesses a fair bit. The success probability is

$$
\frac12+\frac{1}{2M}\ \ge\ 1-e_n .
$$

This gives constant public cost at scale one. For a private protocol with communication $d$, restrict to zero-padded inputs and let $T$ be the normalized acceptance matrix. Then $T-J/2$ has sign pattern $H$ and rank at most $2^d+1$. By [Forster's spectral lower bound](https://doi.org/10.1016/S0022-0000%2802%2900019-3), every such sign realization has rank at least $M/\|H\|_2$, where the norm is the spectral norm. Orthogonality of distinct characters gives $HH^\top=MI$, so $2^d+1\ge\sqrt M$. This forces $D\in\mathrm{polylog}$ and completes the proof.

The two reverse obstructions are total. For total functions the forward inclusion holds at every schedule. Each private rank-one summand normalized by the scale is bounded by one on the entire product, so its two factors can be rescaled into $[0,1]$ and tested independently. A uniform random summand then works at the reciprocal of the number of summands, as in [Göös et al., Remark 45](https://www.cs.utexas.edu/~diz/Sub%20Websites/Research/rectangles_are_nonnegative_juntas.pdf#page=29).
