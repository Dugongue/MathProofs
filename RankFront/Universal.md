# One finite graph carries the full fractional Haemers function

This appendix reproduces the universal graph argument used in the accompanying papers.

For a field $k$ let $h_k(G)$ denote the fractional Haemers bound of a nonempty finite simple graph. It is the infimum of $\operatorname{rank} M/m$ over block matrices with diagonal blocks $I_m$ and zeros on distinct nonadjacent pairs. All statements below use $\operatorname{char} k\ne2$.

**Theorem.** There is a single finite simple graph $U$, an integer $N$, an integer $c\ge3$ and a strictly increasing computable sequence of nonnegative integers $t_i$ such that, simultaneously over all the indicated fields,
$$
 h_k(U)= N+\sum_{i\ge1}(1-1/c)c^{-t_i}
                 \left(1-\frac{1}{h_k(G_i)}\right).
$$
Here $G_i$ is any predetermined effective enumeration of the nonempty finite simple graphs. More generally any computable infinite sequence of such graphs works, with the host depending on the procedure.

In particular, over the rationals, the real number $h_{\mathbb Q}(U)$ has the Turing degree of the entire sequence of fractional Haemers bounds. Precisely, a rational approximation oracle of arbitrary accuracy for this one number suffices to approximate $h_{\mathbb Q}(G)$ to arbitrary accuracy uniformly in $G$, and the converse holds. The same result holds for each fixed finite field.

Thus the existence of a finite graph with a noncomputable rational fractional Haemers bound is **equivalent** to failure of uniform computability of the rational fractional Haemers function. Undecidability of equality at a threshold alone would not establish either condition.

## 1. The representation problem

We use the [upper endpoint compiler](Appendix.md). In dimension $D$ a sign is a matrix squaring to identity. The operation $*$ on polynomials fixes signs and coefficients and reverses products. It need not be transpose. The compiler takes finitely many equations in signs over $\mathbb Z[1/2]$, including all reversals, with a distinguished event $E=(I+s)/2$.
 If the maximum residual rank $\eta$ bounds
$$
 \operatorname{rank}E\le x_k D+C\eta
$$
with one finite constant for all the fields, and in each field there are assignments with $\eta/D\to0$ and $\operatorname{rank}E/D\to x_k$, it yields a single graph of value $N_0-x_k$ with fixed integer $N_0$. Our goal is
$$
 x_k=1-\sum_{i\ge1}\lambda_i(1-1/h_k(G_i)),
 \qquad \lambda_i=(1-1/c)c^{-t_i}.
$$

The clock and discount argument below adapt the counter test and rank recurrence of D. Ganz, *One finite graph distinguishes every field characteristic* (unrefereed manuscript, sections on the zero test through the readout). We include the details. The new issue is to optimize unrelated noncommutative witnesses at infinitely many reports while retaining one finite penalty.

## 2. Tests for a single graph

Write $d(M)=\operatorname{rank} M$. In dimension $d_0$ let $J$ and $g_a$ ($a$ a vertex of a graph $G$ on $n$ vertices) be arbitrary invertible matrices. Set $J_a=g_a J g_a^{-1}$. Use the following test matrices:
$$
 \begin{array}{ll}
 I-J^2,&\text{square test},\\
 (I+J_a)(I+J_b),&\text{one test per ordered distinct nonadjacent pair},\\
 I-J,&\text{reward}.
 \end{array}
$$
Let $\delta$ be the maximum rank of the tests preceding the reward. Then
$$
 d_0-d(I-J)\le d_0/h_k(G)+3n\delta. \tag{1}
$$
Indeed on the invariant kernel of $I-J^2$ keep $J$, extending by identity on a complement. This changes $J$ by rank at most $\delta$. The repaired involution gives an idempotent $P$ by taking half its sum with identity. Its rank is at least $d_0-d(I-J)-\delta$.
 The conjugates $P_a$ have $d(P_aP_b)\le3\delta$ on the specified pairs. In each image intersect with the kernels of all conflicting neighbors, losing at most $3(n-1)\delta$ dimensions. Shrink further to a common rank and postcompose each $P_a$ by a projection within its image onto the retained space. These idempotents annihilate each other on the required pairs.

Such idempotents of equal positive rank $r$ give $r/d_0\le1/h_k(G)$, also trivial at rank zero. Indeed write each as $U_a V_a$ with $V_a U_a=I_r$, obtaining the fitting matrix $(V_a U_b)_{ab}$. This proves (1). Conversely a rank factorization of a fitting matrix gives exactly such a packing. Therefore the bound at $\delta=0$ can be approached arbitrarily closely by taking $J=2P-I$ and conjugating $P$ to the chosen idempotents. We may insist that each $g_a$ be a product of two signs. To see this take $P$ coordinate, double the packing by adding its transpose on a disjoint copy, and use $g_a\oplus g_a^{-\top}$. This is similar to $g_a\oplus g_a^{-1}$ because every matrix is similar to its transpose by rational canonical form. Multiplying the latter block diagonal by the block swap gives an involution. The doubling preserves the normalized objective.

## 3. Storing signs at arbitrary addresses

Use four fixed signs: two with product $S$, and two more $D_*,X$. For each address $j\ge0$ use the word
$$
 w_j=(S^j D_* S^{-j}X)^2 .
$$
All these words are invertible. For every finite initial list of prescribed signs $s_j$ in one common dimension, all $w_j$ in the list can simultaneously equal the prescribed signs up to common amplification.

Indeed use a cyclic tensor product with one site per address in the list. A site is a direct sum of two copies of the common space. Take $S$ to shift the contents of site $j$ to site $j-1$ cyclically. This is a permutation matrix and hence a product of two involutions by reflecting each cycle.
 Take $X$ to exchange the two summands at site zero and set
$$
 D_*=\bigotimes_j \operatorname{diag}(s_j,I).
$$
Squaring cancels every factor except at site zero, where the result is $\operatorname{diag}(s_j,s_j)$. This proves the simultaneous assertion with the same site and same basis identification.

Allocate fresh addresses for every graph, one for $J$ and two per $g_a$ in Section 2. The letter $J$ now denotes an address word and $g_a$ a product of two address words. On arbitrary input signs the resulting $J$ need not be a sign, which is why the square test is essential. In the attaining models any finite list of graphs can be optimized simultaneously to arbitrary precision. Choose their packings independently, take common multiples of dimensions by direct sums and then use the cyclic tensor construction.

## 4. The schedule and the discount

A finite program enumerates the graphs, and for each graph computes and reports all the tests of Section 2 in the stated order. Each report occupies just one step. Between the last penalty test and the reward of a graph with $n$ vertices insert at least $3n$ idle steps. Write $t_i$ for the step of the $i$th reward, starting the clock at zero. Every test uses at most two word registers, with possible report polynomials
$$
 0,\quad I-Y^2,\quad (I+Y)(I+Z),\quad I-Y .
$$
Use zero at all nonreport steps. The program can write each register by resetting to identity and multiplying one letter at a time on the right by one of the four signs of Section 3. Inverse words use the reverse order.

Only finite control and finitely many counters are needed, with increments, conditional zero tests decrementing on the positive branch, and state changes. Indeed a tape can be stored using its current symbol and two stacks. Each stack is an integer with nonzero digits in a fixed base and top digit least significant. Transfers to scratch counters in fixed groups implement multiplication and division with remainder by the base. These operations implement push and pop, with zero indicating the empty stack. Register instructions can use fresh individual states. No branch depends on a matrix.

Let $M_t$ be the report polynomial evaluated on the actual words at time $t$, for arbitrary fixed signs of Section 3 in dimension $d_0$. For every integer $c\ge3$ we have
$$
 (1-1/c)\sum_{t\ge0} c^{-t}d(M_t)\ \ge\
 d_0\sum_{i\ge1}\lambda_i(1-1/h_k(G_i)). \tag{2}
$$
In each group of tests the largest penalty rank $\delta$ occurs with coefficient at least $3n\lambda_i$. Therefore it pays for the whole error in (1). The series converge by the dimension bound. On each finite prefix, the prescribed-sign models realize zero penalty ranks and reward coranks arbitrarily close to their optimal fractions. For an unfinished group choose its packing too.

## 5. A counter test in signs

Here and below distance is rank of the difference. Use signs $A,B$ and products $L,R,V$ of two signs each. Put $A_n=L^n A L^{-n}$. Impose
$$
 AB=-BA,\quad [A_1,B]=0,\quad [R,L^2]=[R,B]=0,\quad
 RA_1R^{-1}=A_3,\quad VLV^{-1}=L^2,\quad [V,A]=[V,B]=0 .
$$
Brackets here denote additive commutators. Include all reversals. If their residual ranks are at most $\eta$ then
$$
 Z(C,C')=\tfrac12(I-(CAC')B(CAC')B)
$$
evaluated at $(L^n,L^{-n})$ differs from $\mathbf1_{n=0} I$ in rank by $O((n+1)^2\eta)$. At zero this uses anticommutation. For $n>0$ put $a_n=d([A_n,B])$. We have $a_1\le\eta$, $a_{n+2}\le a_n+2(n+1)\eta$ for odd $n$, and $a_{2n}\le a_n+2(2n+2)\eta$. For the first step conjugate $A_n=L^{n-1}A_1L^{1-n}$ by $R$ and commute through powers of $L^2$.
 For doubling conjugate by $V$ and replace each occurrence of $V L^{\pm1} V^{-1}$ by $L^{\pm2}$. These costs use telescoping and invariance of rank distance under inversion. Reach the odd part by increments of two and then double. The resulting bound suffices since $d(A_nBA_nB-I)=a_n$.

Here are finite models of vanishing relative defect. On dyadic rationals use the permutations
$$
 L(x)=x+1,\qquad V(x)=2x,\qquad
 R(x)=\begin{cases}x+2&x\text{ an odd integer},\\x&\text{otherwise}.\end{cases}
$$
The generated group has finite sets of asymptotically vanishing relative left boundary for each generator. To verify this, any finite collection of conjugates of $L,R$ by powers of $V$ acts by translations on each class of $2^{-a}\mathbb Z$ modulo $2^b\mathbb Z$ and by a single translation on the complement of the lattice, for large $a,b$. Indeed each exceptional set is $2^i+2^{i+1}\mathbb Z$. The kernel of the action on the finitely many classes embeds in a finite product of copies of $2^{-a}\mathbb Z$ by recording the translations. Large boxes in a basis of this free abelian kernel, left translated by coset representatives and united, have small relative boundary under the finite collection, since left multiplication permutes cosets and translates each box by a fixed kernel element. For $-m\le j\le m$ include all $V^{-j}LV^j,V^{-j}RV^j$ and their inverses, obtaining a finite set $F'$ of relative errors at most $1/m$. Take $F=\bigcup_{j=-m}^m V^jF'$. The levels are disjoint by bounded displacement of products of the conjugate translations versus unbounded displacement of nonzero powers of $V$. The $V$ boundary is confined to end levels, proving the assertion.

On $F$ complete each partial left generator action to a permutation. Every fixed word follows the true partial actions outside a vanishing fraction of starting points by the union bound.
 Attach a bit for every site in $\{g^{-1}(0):g\in F\}$ to each basis index $g$ by using all possible bit strings, unchanged by those permutations. At $g$, let $A$ flip and $B$ read the phase $(-1)^{\mathrm{bit}}$ at $g^{-1}(0)$. Conjugation by a word $W$ moves that site to $g^{-1}(W(0))$ on good indices. Now $L(0)\ne0$, $RL(0)=L^3(0)$ and $R,V$ fix zero. The required relations follow up to vanishing relative rank, including reversals since permutations factor into symmetric involutions and the two bit signs are symmetric.

## 6. The finite presentation

Use a tuple $\mathbf X$ containing the fixed operators of Section 5 with inverses, the four individual signs of Section 3, a pair for each counter and each word register (a product of two fresh signs and its inverse), and a sign event per state. The polynomial initial tuple $\mathbf X^0$ retains the fixed operators and four signs, puts all register and counter pairs at identity, and puts only the starting state at identity with all other states zero.

The polynomial update $f$ keeps the fixed data. Each outgoing branch has weight the source event, multiplied on the right, for conditional branches, by $Z(C,C')$ or $I-Z(C,C')$ for the tested counter pair. Each new state is the sum of incoming weights. The updated counter pair on a branch changing the value by $e$ is $(L^e C,C' L^{-e})$. Word pairs are updated by adjoining a letter on the right and on the inverse's left, retaining the pair, or resetting both to identity. Sum the branch results with weights on the left. The report $M(\mathbf X)$ is the sum of the corresponding state events times their report polynomials, using the forward registers. Denote by $\mathbf X^{[t]}$ the intended configuration with counter powers, actual words with inverses and scalar zero or identity state entries.

Introduce complementary root and tail events $P,T=I-P$ and impose for each tuple entry $Y$
$$
 [P,Y]=0,\qquad PY=P Y^0.
$$

For $c$ chosen below include events $Q_1,\dots,Q_c$ with pairwise zero products and sum identity. Use words $U_j=u_j v_j T$ for fresh signs and impose
$$
 U_j=Q_j U_j T,\qquad U_j^* U_j=T,\qquad U_j U_j^*=Q_j,\qquad
 \Phi(Y):=\sum_j U_j Y U_j^*=f_Y(\mathbf X)
$$
for each tuple entry in the last equation. Finally impose
$$
 M(\mathbf X)E=0
$$
with a fresh sign event $E$. Include all reversals. The clock relations of Section 5 are imposed throughout. Neither $P,T$ nor the copying data nor $E$ is a tuple coordinate.

## 7. The uniform upper estimate

Every equation now has residual rank at most $\eta$. There is a fixed $B_0>1$ independent of $c,k$ such that $p_t=M\circ f^t$ has at most $O(B_0^t)$ expression nodes and
$$
 d(p_t(\mathbf X^0)-M_t)\le O(B_0^t\eta)
$$
on the whole space. Here $M_t$ uses the four fixed signs before compression. For the node bound each substitution expands by at most a fixed factor. At the intended configuration the counter values are at most $t$, so Section 5 gives one-step error $O((t+1)^2\eta)$. A polynomial expression is Lipschitz in maximum rank distance with constant bounded by its number of leaves, by telescoping products. Iteration thus gives the asserted estimate on enlarging $B_0$. Choose $c>B_0$, $c\ge3$.

The copying equations give
$$
 d(T)=D/c+O(\eta),\qquad d(\Phi(A'))=c\,d(TA'T)+O(\eta)
$$
for every matrix $A'$. Indeed the row of the $U_j$ and the column of the $U_j^*$ multiply to identity up to $O(\eta)$, and in the other order to $\operatorname{diag}(T,\ldots,T)$ up to $O(\eta)$ by inserting the $Q_j$.
 Both maps are exactly supported on the tail on the block side. Factoring through the block diagonal of $TA'T$ gives the upper bound, and multiplying back by the column and row gives the lower bound. Take $A'=I$ for the dimension assertion.

For an expression $q$ of length $\ell$, the ranks of
$$
 \Phi(q(\mathbf X))-q(f(\mathbf X)),\qquad
 Pq(\mathbf X)P-Pq(\mathbf X^0)P
$$
are $O(\ell\eta)$, and the rank of $q(\mathbf X)$ splits over its two diagonal blocks to the same accuracy. To see this replace entries by their $P,T$ block diagonals, costing at most $2\eta$ each, with initial coordinates handled identically. This proves the split and root assertions by telescoping. For the transition, on block diagonal matrices $\Phi$ respects products up to $O(\eta)$ per multiplication by the block product estimate, and preserves identity to the same accuracy. It is additive and changes rank errors by a factor at most $c$. Induct on expression nodes using the coordinate equations at leaves. All implied constants here may depend on $c$.

The four address signs compress to signs on the root up to errors $O(\eta)$. In fact the compressed squares differ from identity there by $O(\eta)$, so keep each compression on the kernel of its square defect and extend by identity on a complement. Write $M_t^{P}$ for the actual word reports evaluated on these four repaired signs. Their expressions have length $O(t+1)$ by the single-letter rule. Thus the root rank of $p_t(\mathbf X)$ is $d(M_t^{P})+O(B_0^t\eta)$ by the preceding bounds, using block replacement in the word reports too.

Putting $r_t=d(p_t(\mathbf X))$, the tail rank is $r_{t+1}/c+O(B_0^t\eta)$ since $p_t\circ f=p_{t+1}$. Consequently
$$
 r_0=\sum_{t\ge0}c^{-t}d(M_t^{P})+O(\eta)
 \ \ge\ D(1-x_k)-O(\eta)
$$
by (2), $d(P)=(1-1/c)D+O(\eta)$ and $r_t\le D$.
 The readout equation yields $d(E)\le D-r_0+\eta$. This is the required uniform estimate.

## 8. Finite witnesses

Fix a horizon $m$. Use Section 3 for every group touched before time $m$, choosing packings with normalized errors in the reward fractions at most $1/m$. Take the tensor product with the counter model of Section 5, which can have arbitrarily small relative defect for this fixed horizon. The spaces for the different word reports have the same dimension and use exactly the same address signs.

We explain how to present all word register values by products of two signs even though the packing signs can be nonsymmetric. Replace the four fixed address signs $s$ simultaneously by $s\oplus s^{-\top}$ on a doubled space, repeating the counter data diagonally. Every word $W$ now has value $W\oplus W^{-\top}$, which factors as two signs by Section 2. Hence both registers can always be presented with their inverses. Each $J_a$ is an involution in the chosen models, so the second block of $J_a$ is its transpose. The ordered conflict tests vanish in both blocks since both orders were imposed. The reward fractions agree on both blocks. Formal reversal of a word is its inverse, hence each reversed square or conflict test also vanishes. The reversed reward polynomial equals the forward one on these models.

Use levels $0\le t<m$ with $c^{m-1-t}$ copies of the common space on level $t$, carrying the intended configurations $\mathbf X^{[t]}$. The counter pairs are powers of permutations, hence also products of two signs with their inverses. Set $P$ to level zero. For each $t<m-1$ split level $t$ into $c$ groups matched to level $t+1$ by identity identifications of copies. Let $U_j$ carry every copy on the tail to its match in group $j$ one level earlier. These partial bijections extend to permutations, hence give words $u_jv_jT$ with reversed partial inverses. Take $Q_j$ their range events. They miss only the last level in the sum equation.

On levels below the last the copying equation is exactly the intended one-step comparison up to the counter error. The same holds for reversals, since reversed counter tests use the symmetric bit signs and reversed permutation products, while reversed word registers use inverse words and all intended state weights are scalars. The root equations and their reversals hold by block diagonality. Set $E$ to identity except at reward levels, where it is $(I+J)/2$. Both readout equations hold. Thus after taking the counter error sufficiently small for each $m$, the relative defects tend to zero, since the last level has proportion tending to zero. The proportion of level $t$ is $(1-1/c)c^{-t}/(1-c^{-m})$. It follows from the reward bounds and the geometric tail that the normalized rank of $E$ tends to $x_k$. Applying the compiler and taking $N=N_0-1$ proves the theorem.

## 9. Oracle recovery

For each fixed finite field or the rational field, one can enumerate fitting matrices of all block sizes, giving uniform increasing lower approximations to $z_i=1/h_k(G_i)$. From $h_k(U)$ one obtains
$$
 S=\sum_i\lambda_i z_i=N+\sum_i\lambda_i-h_k(U)
$$
to arbitrary accuracy, since the coefficient tail is bounded geometrically in the index. For a given $i$ enlarge finite partial lower sums using the approximations and obtain successively more accurate upper bounds on $S$ until the gap is below $\lambda_i\epsilon$. The corresponding lower approximation to $z_i$ then has error at most $\epsilon$. The known bound $z_i\ge1/|V(G_i)|$ makes inversion effective. The opposite reduction uses the series, or evaluates the entire graph function on $U$.

No individual summand can lose noncomputability through cancellation in this construction. In particular even a computable sequence of graphs with individually computable bounds but no uniform approximation algorithm would suffice for a single noncomputable example. This proof does not produce such a sequence.

