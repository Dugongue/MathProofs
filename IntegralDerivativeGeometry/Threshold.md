# Exact thresholds for derivative dimensions

**Theorem.** For any polynomial-space computable integer $0\le w<2^q$ of polynomially bounded output length (with a known polynomial bound $q\ge1$), one can produce in polynomial time a sparse homogeneous multilinear unit-coefficient form of even degree $D$ such that
$$
 h_{D/2}=K+2w,\qquad H=K'+2w,
$$
where $h_j$ is the order-$j$ derivative dimension and $H=\sum_j h_j$ includes order zero. The even integers $K,K'$ are polynomial-time computable without knowing $w$. The same absolutely irreducible form works over every field with every derivative matrix totally unimodular. Every other order is computable in polynomial time from the reduction data.

Thus testing whether either dimension reaches a supplied binary threshold is PSPACE-complete under polynomial-time many-one reductions, even on the promise that it equals the threshold or exactly two less. Take a one-bit output and threshold $K+2$ or $K'+2$. Membership follows from [RankBits §5](../GeometricIPSAndDerivativeBits/RankBits.md).

The motivating question is from [García-Marco et al.](https://arxiv.org/abs/1607.05494). We use [Huang's machine construction, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) and the two-edge path of RankBits. The issue for a threshold is to determine the entire background rank. We make all full configurations acyclic and give every partially specified row missing a tape cell a unit column.

## A forest on all assignments

Fix $0\le a<q$. Use a deterministic polynomial-space decider for the complement $\chi=1-w_a$ of output bit $a$, numbering from zero. Use $m$ tape cells, the same polynomial bound for all indices, including a binary clock and $a$ reserve bits, with $m>q$. A control includes the head location, internal state and substep index. Each rule reads a bit at one fixed cell, writes a bit there and changes control. There are polynomially many controls and rules. From start $s$ first inspect each reserve cell once, accepting either bit and preserving it by two alternative rules. Thereafter never touch these cells. From blank nonreserve tape, hardwired initialization writes the input and index. Accepting cleanup restores the nonreserve cells to blank and goes to $t$. No rule leaves $t$.

Choose the clock width larger than the bit length of the number of simulated configurations before adding the clock. The intended computation halts before overflow, since repetition would loop. Each simulated step uses an acyclic sequence of substeps implementing the update and incrementing the clock with carry, halting on overflow. Every return from a step boundary to the next increases the clock even on malformed configurations. Invalid states may halt. Fixed-length binary coding of symbols uses constantly many substeps per local operation. Initialization and cleanup cannot loop. Hence no assignment at any control belongs to a directed cycle.

Subdivide each rule into two through a private control, first writing the new bit and then checking and preserving it. This preserves determinism and acyclicity. Original controls including $s,t$ have phase zero, intermediate controls phase one. Write $V,E$ for the resulting controls and rules. Each component on full configurations has a unique sink since eventual sink is constant across every edge. It is a tree since every vertex except the sink has one outgoing edge. Thus for each reserve string the designated blank configurations at $s,t$ are connected exactly when $\chi=1$. Different reserve strings cannot mix.

## The form

Use two literals $l_{i,0},l_{i,1}$ per cell, and let $L$ be their set. Write $x_A$ for a product of variables in $A$ and $R_i$ for the product of literals outside cell $i$. Each monomial has a state label $Z$, a rule label $W$ and $2m$ further variables, giving $D=2m+2$. Form $f$ by adding the following terms.

1. For each rule $\rho$ at $i$ from $(v,b)$ to $(v',b')$, use
$$
 W_\rho y_\rho R_i(Z_v l_{i,b}+Z_{v'}l_{i,b'}).
$$
2. Include $W_0 Z_0 x_L$ with both labels private.
3. For every $v\in V$ and every $i$ add the saturation term
$$
 Z_v W_{v,i} p_{v,i} q_{v,i} R_i.
$$

The $y,p,q$ variables are private to their summands and all rule labels are distinct. Let $S$ consist of all nonreserve zero literals, both literals at each reserve cell and $m-a$ fresh helper variables. Define
$$
 g=f+x_S\big(W_A(Z_s+Z_*)+W_B(Z_*+Z_t)\big)
$$
with fresh labels $W_A,W_B,Z_*$. Assign phase one to the new state.

At order $j$ use the matrix whose rows index differentiated subsets and whose columns index residual subsets. Entries indicate disjoint union forming a monomial. Split by the two label counts on the row side. Denote by $C_j$ the rank with neither label on the row side, and by $B_j$ the rank with only the state there. Then
$$
 h_j=C_j+C_{D-j}+B_j+B_{D-j}
$$
by transposition. Each label pair specifies at most one term, so every column in the first block has at most one nonzero. In the second block each column has at most two nonzeros, and doubletons have opposite phases. Negate rows of one phase. Every square minor has determinant zero or a unit, by expansion at a column of size at most one or by zero column sums if all columns have size two. Thus every order is totally unimodular.

## Exact counts before the path

Let $c(n,k)=\binom nk$ with value zero outside $0\le k\le n$. Write $v=|V|$ and $e=|E|$. Let $e_0$ count the bit-preserving rules and $e_1=e-e_0$ the flipping rules after subdivision. Put $Y(r)=e_0 c(2m-1,r)+e_1(2c(2m-1,r)-c(2m-2,r))$. The number of supported unlabelled row subsets is
$$
 C_j(f)=c(2m,j)+Y(j-1)
 +vm\big(c(2m,j)-c(2m-2,j)\big).
$$
Padding supplies the pure subsets. For a fixed $y$ the two stripped supports coincide for a preserving rule. For a flipping rule their literal intersection consists of the $2m-2$ literals outside the read cell. Taking the union gives $Y(j-1)$ after summing over rules. For each saturation summand count subsets using at least one private filler.

Put $k=j-1$ and $U(n,k)=[X^k](2X+X^2)^n$ with negative indices interpreted as zero. This counts size-$k$ literal subsets meeting all $n$ cells, allowing both literals at a cell. Then
$$
\begin{aligned}
 B_j(f)={}& c(2m,k)+v\big(c(2m,k)-U(m,k)\big)+ e\, U(m-1,k-1)\\
 &+vm\big(c(2m,k)-c(2m-2,k)\big)\\
 &+Y(2m-k).
\end{aligned}
$$

Indeed the rows index a state and $k$ stripped variables. In an ordinary rule column the private variable $y$ is either on the column side or belongs to every incident row. Saturation columns have only one entry. Thus the following groups use disjoint column supports.

* The padding contribution is the first term.
* For each machine state every pure subset missing some cell has its unit column from saturation at that cell. No doubleton crosses from such a row to a full-support row, since on each doubleton both rows omit the read cell or both contain one literal there, and all other cells agree.
* For pure subsets meeting every cell, fix the set of doubled cells. A rule at a doubled cell is disabled. Every incident column at a singly occupied read cell has both endpoints because the complementary literals outside that cell are unchanged. There are no singletons here. Setting each doubled cell to zero embeds this graph in the full forest with rules on those cells deleted. Each rule contributes $U(m-1,k-1)$ edges over all such choices. Signed incidence columns of a forest are independent by leaf elimination, giving the third term.
* Rows with saturation fillers are counted separately for each private filler pair and have unit columns.
* Rows containing $y_\rho$ identify their rule and have at most one entry each because the state specifies the endpoint. Count the supported columns. Their $2m-k$ literals lie in the union of the two subset families counted by the same preserving versus flipping distinction. This gives $Y(2m-k)$.

## The path and the answer

The gain in $C_j$ is $c(2m,j)-c(m+a,j)$ since precisely subsets containing helpers are new. The gain in $B_j$ is
$$
 2c(2m,k)-c(m+a,k)+[X^k]X^{m-a}(2X+X^2)^a
 -{\bf1}_{k=m}2^a\chi.
$$

Indeed for each $k$-subset of $S$ we insert the two-edge path on the rows of that subset at $s,*,t$. With a helper these are fresh rows giving rank two. Without a helper, any subset missing a cell has both old endpoints individually in the column span by saturation, so contributes just one. The coefficient in the display counts the remaining subsets, meeting every cell. These have only nonreserve zeros and arbitrary nonempty reserve choices.

For each such full-support subset the old signed incidence components have rank vertices minus components. Distinct reserve patterns including doubled positions live in disjoint components because all reserve values and doubled positions are preserved. If any reserve cell is doubled, the start cannot pass the corresponding inspection. The two endpoints are then disconnected since the terminal configuration is a sink and eventual sinks agree across any edge. Thus rank increases by two. Otherwise $k=m$ and the old endpoints are connected exactly on acceptance. Each of the $2^a$ reserve strings contributes two minus $\chi$, as required.

All displayed background counts are polynomial-time computable using polynomial-length integers. Only $B_{m+1}$ depends on the answer, through $-2^a\chi$. Hence the middle and total dimensions each equal their computable baseline minus $2^{a+1}\chi$.

## Assembly

Sum the $q$ forms on disjoint variables and include one further disjoint monomial of degree $D$. At every interior order ranks add, and the endpoint ranks of the sum are one each. Thus using $\chi=1-w_a$ gives the two claimed identities, incorporating the known constant shift into each baseline. Both baselines are even by transpose pairing. The matrices remain totally unimodular by direct sums and the trivial endpoint matrices. In any factorization over an extension field, multilinearity partitions variables between factors and homogeneity forces homogeneous factors. Exchanging a positive-degree factor between monomials in distinct summands would create a mixed term with nonzero coefficient, impossible. This proves absolute irreducibility.

