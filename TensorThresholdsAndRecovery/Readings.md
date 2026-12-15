# Error correction by coordinate readings of a pure tensor

Let $g$ have order $N>1$ in $\mathbb F_q^\times$ and put $w=\lceil\log_2 N\rceil$. For an unknown $x\in\{0,\ldots,N-1\}^k$ consider the pure tensor

$$
 T_x=\bigotimes_{i=1}^k\ \bigotimes_{j=0}^{w-1}(1,g^{2^j x_i}).
$$

It is specified by small factors. One coordinate reading is a rank-one linear measurement. Selecting the bits of exponents $a_i$ gives $g^{\sum_i a_ix_i}$, hence **every** linear form modulo $N$ in exponent coordinates is available. The map $x\mapsto T_x$ is injective by reading the individual low bits. The task is to recover $x$ despite at most $e$ substitutions and $t$ marked erasures. We allow repeated readings.

## A sharp adaptive threshold and a decoder without factoring

**Theorem.** Put $m=k+2e+t$, with $k\ge1$. Suppose one can choose $m$ residues modulo $N$ with all pairwise differences units. This holds for $0,\ldots,m-1$ whenever the smallest prime divisor of $N$ is at least $m$. Then $m$ nonadaptive coordinate readings suffice and no deterministic adaptive coordinate protocol can use fewer in the worst case. If $N^k>q^{k-1}$, the lower bound holds even for adaptive arbitrary $\mathbb F_q$-valued questions. For $k=1$ the threshold holds without the unit condition by repetition.

The following decoder uses polynomial space and deterministic bit time
$$
 \exp((2\sqrt6+o(1))\sqrt{\ln N\ln\ln N})\operatorname{poly}(m,\log q)
$$
as $N$ grows, in a polynomial-basis field presentation. The exponent comes from the [subgroup algorithm](Roots.md) using Zhang's Proposition 4.1. No factorization of $N$ is used.

**Lower bound.** If there are fewer than $k-1$ questions, even truthful transcripts cannot suffice. Otherwise pad a shorter protocol to its claimed worst-case length. For coordinate queries there are at most $N^{k-1}$ truthful transcripts through the first $k-1$ questions, fewer than the $N^k$ possible inputs. For general questions use $q^{k-1}$ instead under the stated inequality. Take two inputs agreeing on such a transcript. If the length is below $m$, at most $2e+t$ questions remain. Erase the first up to $t$ of them. On the others return the truthful answer for the first input for up to $e$ steps and for the second thereafter. Both inputs can produce the same transcript with at most $e$ substitutions each, even as the next question depends on the transcript. This is impossible.

**Construction.** Encode $x$ as the coefficients of $P(X)=\sum_{i=1}^k x_i X^{i-1}$ over $R=\mathbb Z/N\mathbb Z$. At each chosen node $u$ read $g^{P(u)}$. Remove marked erasures and take logarithms of the other answers. Replace zero or answers outside the subgroup by the residue zero. This introduces no new errors at honest positions. Write $b_u$ for the resulting readings in $R$.

Here is the polynomial error-locator argument over this possibly nonfield ring. Solve for a monic degree-$e$ polynomial $E$ and a polynomial $D$ of degree below $k+e$ satisfying
$$
 D(u)=b_u E(u)
$$
at all retained nodes. There is a solution by multiplying the factors $X-u$ for the corrupted nodes, padding to degree $e$ by powers of $X$, and setting $D=PE$. The equations are linear. For instance, integer Smith reduction of the coefficient matrix augmented with the columns of $NI$ solves these congruences in polynomial bit time. This uses the classical polynomial-time Smith algorithm of Kannan and Bachem, *Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix* ([1979](https://doi.org/10.1137/0208040)).

For **any** solution, $D-PE$ vanishes on at least $k+e$ honest nodes. Their Vandermonde determinant is a unit, so every coefficient vanishes. Divide by the monic $E$ to recover $P$ exactly. This is the polynomial interpolation decoder for Reed–Solomon evaluation adapted to unit differences. For $k=1$ take a majority of the retained answers and one logarithm.

## Exact design and lists on restricted inputs

Now restrict the inputs to a set $X$ given by intervals and any number of multiplicative equations as in [bounded systems](Sections.md), using $k$ variables with intervals inside $[0,N)$. Suppose all bases and targets have $N$th power one. For a menu of $s$ coordinate readings we can compute the entire ordered-pair distance distribution, find a smallest nonadaptive subcollection correcting $e$ errors and $t$ erasures if one exists, and count and select inputs consistent with a received transcript. The last task also applies to a realized adaptive transcript whose questions are determined by earlier answers.

For an explicit menu, all these operations take polynomial space and deterministic time bounded by

$$
 \operatorname{poly}(L)\left(L_N[2\sqrt6]+2^{O(s+k\log(2kw))}\right),
$$

where $L$ is the encoded input length including the menu and $L_N[c]$ has the convention of [Roots](Roots.md). This bound allows arbitrary composite $N$ and requires no separation condition on the nodes.

For a subset $A$ of the menu let $C_A$ count ordered pairs of inputs in $X$ agreeing on every reading there. This is one bounded system in $2k$ variables. A reading with exponents $a_i$ imposes $\prod_i g^{a_ix_i}g^{-a_ix'_i}=1$. For a selected subcollection $J$, expand the polynomial

$$
 \sum_{A\subseteq J}(z-1)^{|A|} C_A
 =\sum_{x,x'\in X}z^{\#\{j\in J:T_x(j)=T_{x'}(j)\}}.
$$

Here $T_x(j)$ denotes the value of menu item $j$. Subtract $|X|z^{|J|}$ for the diagonal. Exponent $i$ counts pairs of distinct inputs at distance $|J|-i$. Such pairs are confusable exactly at distances at most $2e+t$, by erasing differences and splitting the rest as in the lower bound. The converse follows from the triangle inequality after erasures. Thus subset enumeration optimizes the nonadaptive menu, with at most $3^s$ system counts even by recomputation.

For received data omit erased positions after checking their number. Use the same expansion for one input, imposing agreement with the specified answer on $A$. A nonsubgroup answer makes such an agreement impossible. Sum the coefficients for at most $e$ disagreements. Conditioning on the observed history fixes each query of a deterministic adaptive policy, so the count remains exact. Restricting successive variable intervals and bisecting selects any list member by lexicographic index. The polynomial coefficients can be accumulated one at a time in polynomial space, since even intermediate absolute sums are bounded by $3^s N^{2k}$. The field logarithms of the data are reused across every subsystem, which explains the additive time bound.

Finally a selected input gives an active branch assignment in the [adjacent-rank construction](Adjacent.md) by evaluating its circuit with the given field presentation. Set the inactive wires to zero. The span argument there then gives both a minimum-length rank decomposition and a full subrank restriction. This interprets the readings as recovering a particular encoded witness. It makes no assertion about measuring an arbitrary decomposition.
