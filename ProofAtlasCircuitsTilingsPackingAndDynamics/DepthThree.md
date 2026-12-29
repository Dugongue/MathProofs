# Depth three for partial circuit minimization

## Result

For every fixed integer $L\ge1$ and rational $0<\eta<1/2$, there are one-sided randomized polynomial-time many-one reductions from SAT with the following guarantees. Take either the **gate count** or the **wire count** of AND/OR circuits with input literals of either sign.

* If satisfiable, the resulting partial table admits a depth-three circuit of size at most the output threshold $s$ agreeing on all defined entries.
* If unsatisfiable, with probability $1-o(1)$ every circuit of size at most $Ls$, even of unrestricted depth, has agreement at most $1/2+\eta$ on those entries.

In particular this gives randomized NP-hardness for every fixed depth bound at least three. It addresses the depth-three question in [Werby, Section 7, question 1](https://hexagonmath.org/pdf/2612.07651v1#page=10) in both measures, within the randomized framework of that paper. See also [ProofAtlas 490](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) and [Hirahara's Problem 8](https://wiki.simons.berkeley.edu/doku.php?id=mc23:list-of-open-problems).

The [regularized construction](Regular.md) obtains a growing gap and covers formulas at depth three. The [depth-four construction](Circuits.md) illustrates another way of handling the addresses. Here the gap is an arbitrary fixed constant. We use a different source, a different sharing of the output bit and an exchange of the roles of rows and columns. This avoids the intermediate OR computing a complicated address mismatch. As in [Tables](Tables.md), the proof builds on Werby's use of masked shares and incompressibility. No deterministic reduction or exact result for total functions is asserted.

All logarithms are binary. Constant choices are made explicitly in order of dependence below.

## 1. Projection constraints

Take a large integer $g$ to be fixed as a function of $L,\eta$. Use a perfect-completeness bipartite projection game with $\nu$ edges, counted with multiplicity. An edge $e=(u,v)$ asks that the right label equal $\pi_e$ of the left label, with $\pi_e$ a total map. A yes instance has a labeling satisfying every edge. On a no instance every labeling satisfies at most a $g^{-6}$ fraction. The sum $T$ of the two alphabet sizes is at most $g^C$ for an absolute constant $C$. Unused vertices can be removed.

For completeness this parameter regime uses only the basic perfect-completeness PCP theorem and [Dinur and Steurer, Theorem 1.1](https://arxiv.org/pdf/1305.1979#page=3). Start with a constant-arity constraint system with perfect completeness and constant soundness below one. A left vertex gives an accepting local tuple, a right vertex gives a variable value, and an incidence edge projects to the corresponding component. Repeat local labels for padding if needed. Constraints with no accepting tuple give an immediate negative answer. Combine repeated variables within each predicate and pad with fresh distinct ignored variables to give uniform fixed arity. Each incidence then has a unique projection. Unsatisfied constraints under the right labeling lose at least one incidence, giving constant soundness below one. Take $O(\log g)$ parallel repetitions. The cited bound decays exponentially in the repetition number, the alphabet grows only exponentially, and for fixed $g$ the whole instance is polynomial in the SAT input length $l$.

Give each vertex-label pair weight $w_u=\deg u$ at vertex $u$, on either side. Put $\theta=2\nu$. A set of pairs of total weight at most $g\theta$ contains a matching label pair for fewer than $\nu/g$ edges on a no instance. Otherwise, the sum of the two list lengths at the endpoints is at most $4g^2$ on at least $\nu/(2g)$ of these edges by averaging. Independent uniform choices from the lists would satisfy at least a fraction $1/(32g^5)>g^{-6}$ for large $g$. Empty lists elsewhere can be filled arbitrarily.

## 2. A partial table

Let $\lambda$ be the least power of two at least $(2l\nu T)^{10}$, put $B=\lambda\theta$, and let $R$ be the least power of two at least $B$. For each vertex $u$ put $r_u=\lceil\log(\lambda w_u)\rceil$. For every vertex-label pair and each of $R$ copies take a fresh independent uniform bit table with $2^{r_u}$ entries. All these lengths are powers of two between $\lambda w_u$ and $2\lambda w_u$. For a fixed labeling there are at most $2B$ table rows per copy over the selected pairs. Let $k$ be the largest power of two at most $(\log B)/4$.

Choose a fixed integer $K$ so large that $K/8>2C+4$. It does **not** depend on $g,L,\eta$. Each input gives the following data.

* A binary copy selector $b$ and a binary edge index $e$, together with the two binary vertex names of its endpoints. Inconsistent encodings and unused indices are undefined.
* A seed for each of $K$ probes. For each probe give a single length-$k$ vector with exactly one bit set, shared across all labels on both sides. This chooses a position within a strip of $k$ rows. Invalid vectors are undefined. Also give independent strings of $\max_u r_u-\log k$ bits, one per side and label per probe. For a label at endpoint $u$ use the first $r_u-\log k$ bits of its string to select the strip. Thus for each individual vertex-label pair at an edge the $K$ addresses are independent uniform rows under uniform valid inputs. The low positions are shared between different pairs.
* A vector $x$ of $T$ bits indexed by side and label. For each such slot let its mask be the XOR of the $K$ entries read from the corresponding vertex-label table of copy $b$. Write $y$ for $x$ XOR the mask vector.

Define the output if and only if the following bits all agree, and give their common value:
$$
                  y_{\rm left,a}\ \oplus\ y_{\rm right,\pi_e(a)}
                  \qquad(a\text{ a left label}).
$$
For fixed edge, seed and copy, a uniform defined entry is obtained by choosing a fair output $h$, independent uniform right bits $y_{\rm right,c}$, and setting $y_{\rm left,a}=h\oplus y_{\rm right,\pi_e(a)}$. This bijects the choices with the admissible $x$. In particular the number is constant across all edges, copies and seeds, independently of the random tables.

If a set of visible slots contains no matching pair, their joint unmasked distribution is independent of $h$. Each visible right bit is an independent pad. All visible left bits are grouped by their projection, and each distinct group uses a fresh pad absent among the visible right bits. Flipping the secret and all these latter pads preserves the visible values. This privacy property is the reason to use a projection game.

The input length $q$ is $O_{g,K}(\log B)=O_{g,K}(\log l)$ and at least $\log B$. Thus the entire table can be produced in randomized polynomial time for the fixed constants.

## 3. Three layers and their cost

On a yes instance fix a satisfying labeling. For each input the answer is the XOR of $m=2K+2$ bits, namely the two chosen masked slots of $x$ and the probes at their chosen labels. We use an OR over the copy $b$ and the odd patterns of these $m$ bits. Its inputs are AND gates enforcing a particular copy and pattern. Each AND receives the appropriate selector literals directly. Everything else it receives is a literal or a bottom OR gate.

For a required sign of a chosen $x$ bit on a side, impose for each vertex $u$ on that side the clause
$$
  [\text{endpoint name differs from }u]\ \vee\
  [x_{\text{side, chosen label of }u}\text{ has the required sign}].
$$
The first bracket is an OR of literals. For a required value of one probe on a side, impose one clause per vertex $u$ on that side and strip $j$ of its selected table:
$$
 [\text{endpoint name differs from }u]\ \vee\
 [\text{strip bits for the chosen label differ from }j]\ \vee\
 \bigvee_{i\in S}[\text{position bit }i\text{ is set}].
$$
Here $S$ is the subset of positions giving the required value in that strip of that copy. All three parts are ORs of literals. Exactly one vertex and strip are active. The endpoint names, redundant on valid inputs, allow one such clause to serve every incident edge regardless of the local projection map.

**Gate count.** Instead of the strip clause, use one bottom OR per vertex, individual row and probe. Its literals test endpoint mismatch, strip mismatch and the negation of the position bit for that row. Connect it to a given middle AND exactly when the row's value in that copy is wrong for that pattern. On valid inputs just the requested row has all its mismatch literals false. The $O(KB)$ gates of this type and $O(\nu)$ signed slot clauses are shared across all copies and patterns. With at most $2^m R$ middle gates and one output gate this costs $O_K(R)$ gates.

**Wire count.** Use the strip clauses. Make a bank of these bottom ORs for **every** subset of positions in each strip, shared across copies and patterns. Its gate count is $O_K((B/k)2^k+\nu)$, and the wire count is at most this bound times $O(\log B)$. The number of middle gates is at most $R2^m$, each receiving $O_K(B/k+\nu+\log B)$ wires. The final gate receives at most $R2^m$ wires. Since $2^k\le B^{1/4}$ and $\lambda$ dominates $\nu$, sizes are bounded by
$$
       s_{\rm gates}=C_K R,\qquad
       s_{\rm wires}=C_K RB/k
$$
for a fixed sufficiently large integer $C_K$, independent of $g$. The subset bank is used only for the wire bound, where its contribution is $o(RB/k)$. Only the chosen label at each vertex is used. The threshold therefore incurs no factor of the alphabet size. Both sizes can be rounded up and used without knowing the labeling.

## 4. Probability for a fixed predictor

Set $\zeta=g^{-1/8}$ and $a_0=g^{-(C+1)}$, enlarging $C$ to a positive integer if necessary before choosing $K$. For a fixed predictor of a single encoded mask from its $K$ uniform addresses, the probability over a uniform length-$M$ table that agreement is at least $1/2+a_0$ is bounded by
$$
                    2^{-c g^{-1/4}M}
                    \tag{1}
$$
with $c>0$ absolute, for all sufficiently large $g$ and then $M$. Indeed tables whose relative distance is within $\zeta$ of $1/2$ give encoded signs of absolute correlation at most $(2\zeta)^K\le a_0^2$, by independence of the probes. For a separated family of $d$ successful tables with all distances in this interval, Cauchy–Schwarz gives $4d^2 a_0^2\le d+d(d-1)a_0^2$. A maximal family thus has size $O(a_0^{-2})$. Its members and their complements cover the successful tables by Hamming balls of relative radius $1/2-\zeta$. The independent-bit tail bound gives (1).

Fix one copy and any total predictor of the table output. At each edge separately process its $T$ slots, replacing a mask by an independent fair bit if the decrease in success on the uniform defined sample would be at most $a_0$. Otherwise retain the slot. This is a hybrid test on the predictor's input, keeping the original output $h$ as the target. The total loss on that edge is at most $1/g$.

A retained slot yields a predictor of its encoded mask of advantage at least $a_0$, just as in [Tables, Section 2](Tables.md). Hold fixed the sampled $h$, unmasked shares, earlier fair replacements and all seed bits except the slot's own strip addresses and the common low positions, by averaging the improvement over a fair guess. These remaining coordinates are independent of what was fixed. At each setting take the mask value making the output predictor correct if unique, and break ties with a fixed bit chosen by averaging. Relative to a fair replacement the advantage is exactly the success improvement before fixing ties.

Crucially, every other unreplaced mask is now just a Boolean function of the $K$ common low positions. Enumerate all such functions, all frozen choices, replacement flags and edges. For a fixed output predictor the list has log-cardinality
$$
              O_{g,K}(\log B+T k^K)=o(\lambda).
$$
This list uses no random table data. Its event of success for a particular vertex-label pair depends only on that pair's own table. By (1) it has probability at most $2^{-c g^{-1/4}\lambda w_u/2}$ for large inputs. These necessary events for distinct pairs are independent, irrespective of how the retention decisions were made.

Let $V$ consist of all pairs retained anywhere in this copy. If an edge has no matching pair in $V$, the final visible slots give success exactly $1/2$, by the privacy property and independence of the fresh replaced bits. Thus on a no instance success above $1/2+2/g$ requires weight greater than $g\theta$ in $V$. Multiplication of the necessary event bounds and a union bound over at most $2^{2\nu T}$ sets show that this probability is at most
$$
                       2^{-c' g^{3/4} B}
$$
for an absolute $c'>0$.

## 5. All circuits at once

Choose $g$ sufficiently large that $2/g<\eta/2$. For a fixed predictor with overall success above $1/2+\eta$, at least an $\eta$ fraction of copies must exceed $1/2+2/g$. Fixed restrictions to the copies succeed independently. The probability is at most
$$
                2^R\,2^{-c'\eta g^{3/4} RB}.
$$
By the elementary description counts in [Circuits, Section 3](Circuits.md), log-cardinalities at sizes $Ls$ are bounded by $O_K(L^2 RB)$ for gates and $O_K(L RB)$ for wires. In these asymptotic bounds the leading constants are independent of $g$. For gates $q=o(R)$ for each fixed $g$. For wires $\log(Ls+q+2)\le 4\log B$ for large inputs with fixed $g,L,K$, and $k>(\log B)/8$.

Consequently, after fixing the absolute game exponent $C$ and then $K$, we can take $g$ large enough in terms of $L,\eta,K$ and finally take the input length sufficiently large. The union bound tends to zero. Finitely many initial cases and immediately rejected constraints can use fixed yes and no tables, as in Circuits. This proves the theorem.

The result also holds for the monotone partial versions by the paired-literal encoding of Circuits. For any fixed rational positive error below one half, the complementary-pair completion of Circuits, Section 4 works as well. Write $\delta$ for the fixed error and take $\eta<1/8$ and place the active-prefix CNF directly into each middle AND, using shared bottom ORs. This adds $O(\log B)$ shared clauses and $O_{g,K,L,\eta,\delta}(R\log B)$ wires. The defined fraction is at least $2^{-q}$ and is known from Section 2. The extra input length for completion is $O_{g,K,L,\eta,\delta}(\log B)$, leaving the leading counting constants unchanged. This yields the fixed-constant size gap for approximate total tables.
