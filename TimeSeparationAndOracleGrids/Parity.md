# Prescribing the top parity of a polynomial-space truth table

Can a language satisfying selective prediction bounds also encode an entire complete problem? We show that one can prescribe an arbitrary sign on each group of $k$ inputs as the product of the $k$ answers, while forcing small correlation for **every proper nonempty subproduct**. The budgets below are fixed powers. The conclusion is unconditional, even if polynomial time were to equal polynomial space.

## 1. A constrained signing theorem

Let $s(n)\ge n$ be computable in $O(s)$ space, $k\ge 2$ fixed and $a=(r-1)/(2r)$ for a fixed integer $r\ge 2$. Let $u(x)$ be any sign computed in $O(s)$ space on $n$-bit inputs. At length $n$ fix a matrix of at most $2^{O(s)}$ integer rows indexed by $n$-bit columns, with $O(s)$-bit entries uniformly computable in $O(s)$ space. Equivalently, the matrix is given by a single fixed procedure on row and column indices, padding unused rows with zeros.

There are $k$ sign functions $b_j(x)$ computable in $O(s)$ space such that

$$
 \prod_{j=1}^k b_j(x)=u(x)
$$

and for every nonempty proper subset $J$ of the $k$ positions and every matrix row $v$,

$$
 \left|\sum_x v_x \prod_{j\in J}b_j(x)\right|
 \le C s^a \|v\|_1^{1-2a}\|v\|_2^{2a}. \tag{1}
$$

The unrestricted choice of $u$ precludes adding the full subset. For instance $u=1$ correlates perfectly with the all-ones row.

**Proof.** Use the [weighted signing theorem](Space.md) successively to choose $b_1,\ldots,b_{k-1}$. At step $i$ supply every original row multiplied pointwise by any product of earlier signs and optionally by $u$. This changes neither norm. The new rows are computable within the same asymptotic space since there are only constantly many nested computations. Their count still has the required form. Set $b_k=u\prod_{i<k} b_i$. If $k\notin J$ apply the bound from the largest chosen index. Otherwise the product is $u$ times the product indexed by the nonempty complement of $J$ within the first $k-1$ positions. Use the optional multiplier at its largest index. This proves (1).

In particular the result applies to a prescribed parity of **arbitrary** values, with no randomness assumption about $u$. The signs can be identified with bits by $b=(-1)^{\text{bit}}$.

## 2. Adaptive observation

Use $s=n^d$ for an integer $d\ge1$. Consider any fixed deterministic multitape procedure with at most $n^d$ advice bits at length $n$ and running time

$$
 o(n^{2d}/\log^2 n).
$$

On input $x$ it may inspect at most $k-2$ distinct signs at $x$, adaptively. It then abstains or chooses a still unseen position and predicts its sign. Require the time and query bounds on all possible replies. For one choice of the signs, at all sufficiently large lengths for each fixed procedure and all advice, the absolute advantage over one half on the $m>0$ inputs where it predicts is at most

$$
 C_{r,k}(s/m)^a. \tag{2}
$$

The threshold length may depend on the procedure. It may choose the inputs on which it answers. The prescribed parity $u$ is still entirely unrestricted within the space bound.

**Proof.** Partition possible predicting transcripts by their sequence of distinct inspected positions, answers and final chosen position. Repeated inspections can use the recorded answers. There are constantly many such patterns. For each pattern let $B$ be the inputs on which the controller follows it when fed the stipulated answers. The predicted sign may vary with the input. The indicator of $B$ and the signed prediction on $B$ extended by zero are fast rows. Indeed each is obtained by a fixed simulation with the same advice and with constant extra work per simulated step. Include both rows in the universal matrix of [Section 3 of the space bound](Space.md) **before** applying Section 1. Thus all procedures are covered eventually. No row needs to evaluate the signs being constructed.

Suppose $t$ positions are inspected with answers $\sigma_i$. On $B$ the actual transcript indicator is

$$
 \prod_{i\ \mathrm{inspected}}\frac{1+\sigma_i b_i(x)}2 .
$$

For $p=|B|$, expanding this expression and applying (1) gives actual count $m_B$ with

$$
 |m_B-2^{-t}p|\le C s^a p^{1-a}.
$$

Multiplying by the predicted sign and the chosen unseen sign gives the same upper bound for the absolute signed excess of correct over incorrect predictions there. Every resulting monomial contains the new sign and has degree at most $k-1$. For $p$ larger than a sufficiently large constant times $s$, the count bound gives $p\le 2^{t+1}m_B$. Otherwise $p=O(s)$. Sum over the constantly many patterns. When $m\ge s$ the total excess is $O(s^a m^{1-a})$, giving (2). For $m<s$ the claim is trivial after increasing the constant. This argument accounts for the difference between a potential branch and its actual frequency.

## 3. A complete language with a sharp observation threshold

Take $k$ a power of two. Encode a position by a fixed binary prefix of length $\log_2 k$ and append $x$. All strings beyond the prefix length are thereby used. Interpret the bits of the signs as a decision language. With a fixed adjustment of the constant multiplying $s$ in the matrix construction we may cover advice of length $(n+\log_2 k)^d$ as well. The selective bound holds also on the whole encoded input space. Apply (2) once per prefix with no inspections and sum the excess bounds, using concavity.

We may take $u$ to be the sign of a linear-space complete problem for PSPACE **under polynomial-time reductions**. For clarity, use a fixed universal interpreter for one-work-tape binary machines with read-only input. Given a machine, input and unary space cap, test acceptance within the cap. Reject invalid descriptions and on the first attempted overflow. A configuration consists of the bounded tape, head positions and state. Its binary length is $O(n)$, so a counter of $O(n)$ bits detects when enough steps have elapsed to force repetition. Any polynomial-space decider reduces to this problem by fixing the machine and supplying its polynomial bound in unary. This is the standard bounded-space acceptance construction, also described in [an early draft of Arora and Barak, Section 3.3](https://theory.cs.princeton.edu/complexity/bookWebNov06.pdf).

Thus the encoded language is in deterministic $O(n^d)$ space and is PSPACE-complete under polynomial-time nonadaptive reductions using $k$ queries combined by parity. The case $k=2$ already suffices. With $k-1$ inspections and the correct value of $u$, the missing sign is determined. The value of $u$ need not be fast to obtain. One may also prepend a fixed two-bit marker to all valid universal inputs and set $u=1$ elsewhere. Completeness persists. With $k-1$ inspections a fast predictor assuming $u=1$ now succeeds on at least three quarters of all base inputs, or perfectly on the unmarked three quarters, while (2) still holds with one fewer inspection. For the separate choice $u=1$ everywhere, the same lower bound (2) holds but $k-1$ inspections alone suffice on every input. This gives an unconditional sharp query threshold for the prediction experiment. It does not supply a lower bound against arbitrary reductions making queries at other inputs.

The point of the complete example is the combination. A fixed linear-space universal problem can be encoded at any chosen exponent $d$ in a way that defeats selective predictors of the specified time and advice. The language varies with $d$. An algorithm with a larger polynomial exponent is not excluded. In particular this is not a separation of P and PSPACE. Nor does the advice upper bound for the original unconstrained signing automatically transfer to the complete language, since its last sign involves $u$.

