# Two auxiliary graphs that reveal a gain separately and hide it together

Take the ordinary graphs from [LongDelay](LongDelay.md), with $R=\lfloor N/2\rfloor$, common independent set $I$, lengths through $L$, the comparison graph and the graphs with strictly positive excess over $R$. We may take the constant in the choice of $x$ smaller, without changing the order of the exponent. As in [Returns](Returns.md), $G,H$ are the complementary symplectic graphs on 63 letters.

An auxiliary graph $W$ is used by taking a strong product with it and examining the maximum code size or all the maximizing codes. For related auxiliary tests see the [initial powers note](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/).

## Theorem 1. A complete test for polynomial auxiliaries

Let $W$ be a nonempty disjoint union of any list of strong products $G^aH^b$, including multiplicities and allowing the one-vertex graph. There is no bound on its order or the exponents.

1. If every summand has $a=b$, then in every mixed product $Z$ of $j\le L$ family members we have
$$
\alpha(Z\boxtimes W)=R^j\alpha(W).
$$
Every maximum code consists of an arbitrary maximum code of $W$ over each of the $R^j$ pure words. In fact for an absolute $\gamma>0$ the entire list of codes of size greater than $R^j\alpha(W)-\gamma N$ is the same for all these choices of $Z$.
2. If any summand has $a\ne b$, then for **every** positive-gap graph $J$ in the construction,
$$
\alpha(J\boxtimes W)>R\alpha(W).
$$
The comparison graph has equality. Hence a single use already distinguishes a gain from no gain within this family.

In particular $G$ and $H$ each reveal the difference, but $GH$ hides it through every tested length. The same is true of arbitrary positive powers of $G$ and $H$ taken separately versus equal powers taken together. All assertions are unconditional.

## 1. Which auxiliaries preserve the proof?

We first prove a sufficient condition for the first conclusion. Suppose that $W$ has both upper bounds of [Grid](Grid.md) at its actual independence number $s$. We allow products, disjoint expansions and random clique bounds in those certificates. Thus the two estimates in Section 2 of [Returns](Returns.md) can include any number of copies of $W$, each at price $s$.

This covers all auxiliaries in case 1. Indeed the diagonal on $GH$ has 63 choices and the two product bounds each give 63. They multiply on powers and add on disjoint unions. The sufficient condition also covers every graph with a clique partition of size $\alpha(W)$.

Before padding, consider a product of $n$ joins with independent sides of size $R_0$ as in the construction, together with $W$. Fix a word $y$ over the independent sides and retain words agreeing wherever those sides are used. Replace their independent letters by blanks, keeping the $W$ position fully specified. These still form an injective partial code.

In (1) of [Returns](Returns.md) include the additional position at price $s$ in every word. Keep it out of the sign choices in Section 3 there. The density change and the multiplier $B(D)$ are unchanged. Multiplication by $s$ gives, with $S$ the set of outside positions,

$$
\sum_w (1+\epsilon |S(w)|/n)\prod_{i\in S(w)} T_i^{-1}\le s .
$$

Here $S$ may be empty in several words with different auxiliary letters. The sum includes them all. The inequality remains true using only the directions that actually occur, with their number in place of $n$, since unused directions may be discarded. The length and relative excess conditions from [Returns](Returns.md) hold on every sublist.

## 2. The additive loss with an auxiliary

For each pure $y$ let $m_y$ be $s$ minus the number of original codewords over $y$. Let $U$ consist of the pure words $y$ compatible with some outside word, where compatible means agreement at all its independent positions. For $y\in U$ let $d(y)$ count the directions of full coordinate lines through $y$ contained in $U$. An outside word retained at $y$ places its entire subcube in $U$, so $d(y)\ge1$ and its outside positions are among these directions.

Let $t_y$ sum $R_0^{-|S|}$ over the retained outside words. By the preceding estimate and the price comparison in [Stability](Stability.md), for some absolute $\kappa>0$,

$$
t_y\le (1-\kappa/d(y))m_y.
$$

Indeed first subtract the pure terms from the right side, and use $r=|S|\ge1$ for the remaining terms. In particular $t_y>0$ implies $m_y\ge1$ by integrality. Summing $t_y$ counts every outside word exactly once. The total deficit is therefore at least $\kappa\sum_{y\in U}1/d(y)$.

If $U$ is nonempty, it contains at least $R_0$ words. The entropy estimate in Section 3 of [Stability](Stability.md) gives mean $d(y)$ on $U$ at most $\log_{R_0}|U|$. Hence the deficit is at least $\kappa |U|/\log_{R_0}|U|\ge\kappa R_0$ for large $R_0$. When $U$ is empty the upper bound follows from $m_y\ge0$. This proves the exact maximum and the loss bound within each join product.

Split off the extra isolated letters and independent comparison positions into disjoint parts as in [LongDelay](LongDelay.md). Deficits add. A universal letter in a positive-gap factor may be replaced by an original outside letter, preserving size and distinctions. If outside letters occur only as universal symbols in comparison factors, replace one such occurrence by all $R$ pure choices instead, making other universal replacements in that word fixed. This adds $R-1$ words while preserving all distinctions. Thus any occurrence outside $I^j$ costs at least a fixed positive multiple of $N$, uniformly in $W$. On the pure side the only restriction is a code of $W$ over each pure word separately. This proves case 1.

## 3. Why a single unpaired factor detects the difference

Use $Y=63G+64H$ and $F_h$ from [LongDelay](LongDelay.md). Each $F_h$ was padded to capacity $M+h/K$ by isolated letters after forming a graph of order

$$
O(x^3(\log x)^3/\log\log x).
$$

Take the constant in $x$ small enough that this order is below $M/1000$ uniformly for large $N$. This is possible since $M$ is a fixed positive fraction of $N$ up to rounding. Then $\alpha(F_h)\ge999M/1000$.

The mixed formula

$$
\alpha(G^a H^b)=63^{\min(a,b)}7^{|a-b|}
$$

follows from pairing diagonally and using the two upper bounds in [Returns](Returns.md). Hence

$$
\alpha(YG)=63\cdot49+64\cdot63=7119,\qquad
\alpha(YH)=63\cdot63+64\cdot49=7105.
$$

Multiplying either number by $999/1000$ gives a value above $7\cdot1008=7056$. Thus for either $V=G$ or $H$ we have

$$
\alpha((Y\boxtimes F_h)\boxtimes V)>R_0\alpha(V).
$$

Multiplication by a remaining mixed product after removing a surplus factor $V$ preserves this strict comparison, since the mixed independence number factors exactly across that split. Restore the $R-R_0$ isolated letters, which contribute $(R-R_0)\alpha(G^aH^b)$ to the code size. Universal padding preserves all sizes.

This proves strict improvement on the unbalanced summand. On all other summands one can at least use the pure side, and disjoint summands add. The comparison graph reduces to $E_R$ by replacing universal letters. This completes the proof.

**Further consequence.** For every positive-gap member $J$ and every $j\ge1$, an unbalanced auxiliary gives $\alpha(J^j W)>R^j\alpha(W)$ by using the distinguishing code in just one position and pure letters elsewhere. Thus the first improving length for these auxiliary tests is exactly one or exceeds $L$, with the alternatives decided by the exponents of the summands.
