# Undecidable intersection for positive two-by-two matrix products

The last section proves undecidability of intersection of two finitely generated semigroups, with one varying generator. We first prove a version with fixed alphabets and varying translation.

## Fixed alphabets with translations

**Theorem.** There are fixed finite sets $G,K$ of strictly positive integral $2\times2$ matrices and a fixed strictly positive integral matrix $A$, all with positive determinant, with the following property. Given a strictly positive integral $2\times2$ matrix $B$ of positive determinant, each of these questions is computably enumerable complete.

1. Is $G^+A\cap B K^+\ne\varnothing$?
2. Can the two sides contain proportional matrices?
3. Is the intersection in question 1 witnessed by two products of the same length, counting the factors drawn from $G$ and $K$?

Here $G^+$ consists of **all** nonempty products from $G$, and likewise for $K$. The set $K$ can be taken to generate freely even up to proportionality. All members of $K$ have the same determinant.

This concerns collisions between two prescribed families of words. The [unrestricted freeness problem](https://www.proofatlas.ai/open-problems/#problem-two-by-two-nonnegative-matrix-code-freeness-decidability) for a single finite set of nonnegative two-by-two matrices additionally allows collisions within each family and between arbitrary mixtures of generators. The theorem leaves that problem open.

## Arithmetic input

We use the digit instructions of Thanin Quartz, Ivan O. Shevchenko, Hans De Sterck and Jun Liu, [*Mortality Is Undecidable for 2 × 2 Integer Matrices*](https://arxiv.org/abs/2611.06562), especially §§4–6 and Appendices C–D. For the passage to symbolic instructions, sign copies and triangular correction, compare Xuyang Peng, [*Undecidability of identity and membership for 2 × 2 rational matrix semigroups*](https://hexagonmath.org/pdf/2612.02002v1), §§2, 5 and 6.1. We give the specialization and correction details needed here. In particular we will choose the digit base to be a small positive rational number in the real absolute value.

Let $X$ be an indeterminate and set

$$
 Y_n=\binom{X^n}{1-X^{n+1}},\quad W=\binom{1}{-X},\quad
 C_n=[W,Y_n],\qquad \det C_n=1 .
$$

Use the finite instruction graph for the reversed program in the cited papers, stopping at the program state corresponding to the original machine's initial state, before Peng's additional exit. Products act on columns from right to left. Local edges have matrices

$$
 T=M_{\delta,k}D_e M_{1,h},\qquad
 M_{\delta,k}=\begin{pmatrix}\delta&0\\Xk&1\end{pmatrix},
 \quad D_e=\begin{pmatrix}1&-e\\0&X\end{pmatrix},
$$

where $\delta=\pm1$, $k,h\in\mathbb Z[X]$ and $e\in\Delta=\{-1,0,1,2,3,4\}$.
In local coordinates each edge checks that the column ratio is $e$ modulo the base, then acts by $T/X$.

We record the precise consequences used from the digit construction.

* The graph starts on $Y_0$ at a fixed state. There is a designated program state $f$ such that reachability there of $Y_{2^\rho-1}$ along legal edges is equivalent to halting of a fixed universal counter machine on input $\rho$. At all program boundaries the columns are unary columns $Y_n$.
* For every prime base at least seven, every legal prefix, even within an unfinished instruction, has ratio modulo the prime in $\Delta$. The legal instruction paths are independent of the prime. The completed instructions on the period $m=n+1$ are increment, congruence test, division by 2 or 3 and contraction $m\mapsto \ell m/5$ for $\ell=2,3$ on the indicated domains. The reversed program starts with an increment loop to guess the final period. Its reachability property follows from encoding the two counters by the exponents of 2 and 3 in $m$, using the extra factor 5 on a positive decrement in the forward program.
* There is a fixed bound on the number of edges **other than** $D_0$ in one completed local instruction. Indeed each instruction has a fixed number of scanning or guessing stages. Repetitions inside a stage have the diagonal matrix $D_0$, including scans which remember a residue in the finite control. See the increment and test constructions in §6.1, the division tables (C.10)–(C.11), and the comparison, removal and recovery stages in Appendix D of Quartz et al.

Here are details justifying the use of these facts over $\mathbb Z[X]$. Starting at $Y_0$, require $a(0)=e$ on a local column $(a,c)^t$ with $c(0)=1$. The next column is

$$
 c'=c+Xha,\qquad u=a-ec',\qquad
 \binom{\delta u/X}{c'+ku}.
$$

It is polynomial with second coordinate one at zero. Every such formal prefix passes the digit checks at every prime base at least seven. Hence $a(0)\in\Delta$ by reduction at infinitely many primes. A failed formal check fails at every such prime since the nonzero difference has absolute value at most five. At a completed instruction the polynomial column is the specified unary column. Indeed for prime specializations the output is on the required line, and the column stays primitive since the adjugate of $T$ applied to the next column gives $\delta$ times the preceding one. The residue of the second coordinate fixes the sign. Equality at infinitely many primes gives polynomial equality.

These arguments also show that one may specialize to $X=x=p/q$ with distinct primes $p\ge7$ and $q>p$. At $p$ the formal columns are integral with the same residues, so the same checks succeed. For this base the unary lines are distinct since $x^n/(1-x^{n+1})$ decreases strictly with $n$.

## Enforcing paths by a single column

Duplicate the states with signs $\epsilon=\pm1$. An edge of sign $\delta$ takes a copy of sign $\epsilon$ to the copy of sign $\epsilon\delta$. Attach to each copy $y$ a matrix

$$
 H_y=\begin{pmatrix}\epsilon_y&b_y\\0&1\end{pmatrix}
$$

where the $b_y$ are distinct positive multiples of 12. Choose the fixed prime $p$ larger than all $b_y+12$. The sets of possible residues $b_y+\epsilon_y\Delta$ are pairwise disjoint modulo $p$ and omit zero. For an edge from $y$ to $z$ take the polynomial generator $H_z T H_y^{-1}$. Also take the padding generator $D_0$ and, for each sign copy of the start, an initializing generator

$$
 H_y C_0\begin{pmatrix}\epsilon_y&0\\0&X\end{pmatrix}.
$$

Write $\mathcal F$ for this finite set. Every generator has determinant $X$, top left entry one at $X=0$ and bottom row divisible by $X$.

Let $S=(0,1)^t$ and write $H_f$ for the positive copy at the designated state. We claim that a nonempty product from $\mathcal F(x)$ takes $S$ into the line of $H_fY_n(x)$ precisely when the unsigned graph reaches $Y_n$ at the designated state. In fact for the forward simulation one can choose the initial sign to finish in the positive copy. Any number of initial padding factors is allowed. A successful product $U$ of length $m$, taken before specialization, satisfies

$$
 US=X^m H_fY_n.
$$

Conversely, before initialization only padding or initialization can be used legally. At a legal encoded column the top row of a generator at zero is $(1,-b_y-\epsilon_y e)$ for an arithmetic edge and $(1,0)$ for the two other types. Thus exactly the permitted state and digit choices give a first coordinate vanishing modulo $p$ on the normalized column. A violation yields a column with first coordinate a unit and second coordinate zero modulo $p$. Every remaining generator preserves this property before any further normalization. Such a line cannot equal the target, whose second coordinate is a unit. A path of padding alone also misses the target. This proves the claim, including arbitrary unordered choices of the generators.

## Uniformly bounded correction digits

Use the frame $H_y C_n\operatorname{diag}(\epsilon_y,1)$ at a signed program boundary of period $n+1$. Its determinant is one. For initialization the source frame is the identity, and for the positive terminal copy the target frame is $H_f C_n$. In these frames the matrix of an entire legal instruction of length $l$ is necessarily

$$
 \begin{pmatrix}1&0\\ b(X)&X^l\end{pmatrix}.
$$

The second column follows from the simulation, and the upper left entry from the determinant. Initialization has the same form with $b=0$.

There are fixed integers $d\ge1$ and $J\ge1$ such that every instruction satisfies

$$
 b\in X\mathbb Z[X],\qquad
 \deg b\le l+d,\qquad |[X^j]b|\le J.
$$

Indeed, let $V$ be the product of its local matrices $T$, with the changes of state coordinates cancelled. Then $b=\epsilon_y(X,1)VW$, because the second row of every $C_n^{-1}$ is $(X,1)$. This expression vanishes at zero. If there are at most $a$ exceptional factors of maximum entry degree $D$, and all other factors are $D_0$, its degree is at most $l+aD+2$. The sum of absolute coefficients in each coordinate of a polynomial column cannot increase on multiplication by $D_0$. Each exceptional matrix increases the maximum of those two sums by at most a fixed factor, for example the largest row sum of entrywise absolute coefficient sums, enlarged to at least one. This proves the asserted uniform bound.

In a product of complete instructions the successive contributions to the lower left entry are $X^s b$, with $s$ the number of factors in the instructions to their left. The intervals of exponents $[s+1,s+l]$ are disjoint, and the extensions $[s+l+1,s+l+d]$ have distinct left endpoints. Thus every coefficient of the total correction is bounded in absolute value by $M=(1+d)J$. Right multiplication by $L$ padding factors $D_0$ leaves the correction unchanged. Choosing $L\ge d$ ensures degree at most the total length $m$, including padding. Consequently

$$
 U=H_f C_n K_{j_1}\cdots K_{j_m},\qquad
 K_j=\begin{pmatrix}1&0\\jX&X\end{pmatrix},\quad
 -M\le j\le M .
$$

Indeed the product on the right of the terminal frame has lower left entry $\sum_{i=1}^m j_i X^i$. Conversely any such equality, even projectively and without equal lengths, yields the required line on applying the two sides to $S$.

## Strict positivity and fixed integral alphabets

For a positive rational $r$, let $P_r$ have columns $(1,-r)^t,(1,r)^t$. The interior of its positive cone consists of vectors with positive first coordinate and slope strictly between $-r$ and $r$.

Choose fixed positive integers $R_K,R_F$, first $R_K>M+1$, then $R_F>R_K+3$, also large enough that $R_F$ exceeds $2+|[X]F_{21}|$ for every $F\in\mathcal F$. Take $q$ sufficiently large so that $x=p/q$ is small and $q>2M$. Write $P=P_{R_F x}$, $Q=P_{R_K x}$. The following matrices have strictly positive entries.

$$
 P^{-1}F(x)P,\qquad Q^{-1}K_j(x)Q,\qquad
 A_0=P^{-1}Q,\qquad B_{0,n}=P^{-1}H_f C_n(x)Q.
$$

For the first assertion apply $F(x)$ to $(1,\pm R_F x)^t$. The first coordinate tends to one and the second divided by $x$ tends to $[X]F_{21}$, since $F_{22}(0)=0$. For $K_j$ the slope map is $t\mapsto x(j+t)$, and for $A_0$ the inclusion of cones is strict. Finally for $|t|\le R_K x$ the vector $C_n(x)(1,t)^t$ has first coordinate within $R_K x$ of one and second coordinate of magnitude at most $(1+R_K)x$, uniformly in $n$. Applying $H_f$ leaves the second coordinate unchanged and the first still tends uniformly to one. Thus the assertion for $B_{0,n}$ holds simultaneously for all $n$. These are effective strict inequalities on a finite list and a uniform bound.

Clear the denominators of the first two families by a common integer $c>0$. Use them as the two alphabets $G,K$ respectively, with one modification. Multiply the padding element of $G$ by the additional factor $q$. For a fixed positive integer $c_0$ take

$$
 A=c_0 A_0,\qquad B_n=c_0 q^{n+1+d} B_{0,n}.
$$

One can take $c_0$ clearing the fixed denominators in $P^{-1},Q$ and their products since $q^{n+1} C_n(x)$ is integral. All these matrices have positive determinant. Distinct digit strings give nonproportional products in $K$. Before scalar multiplication and the change of basis the upper left entry is one and the lower right entry determines the length. A nonzero difference of digit polynomials vanishing at $p/q$ would have leading coefficient divisible by $q$, contrary to its absolute value being at most $2M$.

If the desired graph state and unary column are reached, take exactly $L=n+1+d$ initial padding factors. The preceding polynomial equality after the changes of basis gives an exact integral equality with $m$ factors from each alphabet, since each side receives the same scalar $c^m c_0 q^L$. Conversely any proportionality between a product in $G^+ A$ and one in $B_n K^+$ gives, on undoing the basis changes and scalar multipliers, a product of $\mathcal F(x)$ taking $S$ into the target line. Hence it forces the desired reachability.

Taking $n=2^\rho-1$ gives the same halting reduction for all three questions. Each is computably enumerable by direct verification of finite witnesses. This proves the theorem.

## Unrestricted semigroup intersection with one varying generator

**Theorem.** There are fixed finite sets $G_0,K_0'$ of strictly positive two-by-two integer matrices of positive determinant such that each of the following problems is computably enumerable complete. The only input is a strictly positive two-by-two integer matrix $E$ of positive determinant.

1. Do $(G_0\cup\{E\})^+$ and $(K_0')^+$ intersect?
2. Do they contain proportional matrices?
3. Does $(G_0\cup\{E\})^+$ contain a matrix with equal column sums?

The right alphabet $K_0'$ generates freely even up to proportionality. Both semigroups allow all nonempty products of their respective generators. The equal row sums problem has the same conclusion with the fixed left alphabet transposed.

**Proof.** Keep the signed graph and the polynomial alphabets above. Remove the padding generator $D_0$ from the left alphabet and replace each initialization matrix $I_y$ by $I_y D_0^d$, where $d$ is the fixed degree allowance in the correction estimate. Give this new letter weight $d+1$ and each arithmetic edge weight one. Adjoin the single terminal matrix of weight $n+1$

$$
 E_n = D_0^{n+1}(H_f C_n)^{-1}
     =\begin{pmatrix}1-X^{n+1}&-X^n\\ X^{n+2}&X^{n+1}\end{pmatrix}H_f^{-1}.
$$

Use the letters $K_j$ on the right, all of weight one. Every letter of weight $l$ has determinant $X^l$.

Suppose $Y_n$ is reached at $f$. Choose the signs to end in the positive copy. Initialization already supplies all $d$ padding factors needed for the bounded correction. Thus a product $U$ of modified left letters before the terminal satisfies

$$
 U=H_f C_n K_{j_1}\cdots K_{j_m},
 \qquad E_n U= K_0^{n+1} K_{j_1}\cdots K_{j_m},
$$

where $m$ is the total weight of $U$. The words in the second identity have equal total weight.

Conversely work at $X=x=p/q$. Every right product fixes the line of $S$. Before the first terminal letter, the argument enforcing legal paths on the left still applies. The extra padding inside the initialization letter does not affect its check, since the top row modulo $p$ remains $(1,0)$. A second initialization at a legal encoded state fails. Any failed move leaves a column proportional to one with first coordinate a unit at $p$ and second coordinate zero modulo $p$. This property is preserved by all left letters, including $E_n$, since the top left entry is one and the bottom row vanishes modulo $p$. Such a line cannot be the line of $S$. A nonempty legal word without a terminal also misses that line because its encoded residue is nonzero.

Consider the first terminal in a word taking $S$ into its own line. The top row of $E_n$ modulo $p$ is

$$
 (1,-b_f-\mathbf 1_{\{n=0\}}).
$$

Use at the initial column, at another state or at the other sign copy fails by the same unit argument. The only remaining possibility is a legal column $H_fY_j$ at the designated program boundary. Here

$$
 E_n H_fY_j=\binom{X^j-X^n}{X^{n+1}}.
$$

If $j\ne n$, the valuation of the upper coordinate is $\min(j,n)\le n$. Dividing by that power of $x$ gives the same persistent failure. Hence the first terminal forces $j=n$.

To obtain strictly positive integer generators use one fixed cone of slopes between $-Rx$ and $Rx$ for both alphabets. Take the integer $R>4$ larger than $2+|[X]F_{21}|$ for every fixed letter $F$ on either side. Each fixed letter satisfies the previous cone estimate. For the terminal, write $H_f^{-1}(1,t)^t=(1-b_ft,t)^t$ with $|t|\le Rx$. Its image under the remaining displayed factor of $E_n$ has first coordinate tending uniformly to one and second coordinate bounded in absolute value by

$$
 x^{n+2}(1+|b_f|Rx)+x^{n+1}Rx.
$$

This is uniformly $O(x^2)$ for $n\ge0$. Thus for a single sufficiently large prime $q$, conjugation by $P_{Rx}$ gives strict positivity for every letter and every $n$.

Choose one positive integer $c$ so that multiplying each conjugated letter of weight $l$ by $c^l$ clears all denominators. Indeed the terminal entries before conjugation have denominators dividing $q^{n+2}$, and $n+2\le2(n+1)$. One may therefore take $c$ divisible by $q^2$ times a common denominator for the products of entries of the two fixed change-of-basis matrices, and enlarge it to clear the fixed alphabet entries. The equal-weight identity remains exact. Any proportionality gives a proportionality before the basis change and rescaling. Freeness on the right follows as before from $q>2M$.

Finally $P_{Rx}^{-1} S$ spans the line of $(-1,1)^t$. A nonsingular matrix preserves this line precisely when its two column sums are equal, as the image of $(-1,1)^t$ is the difference of its columns. Thus reachability implies an exact intersection, which implies a proportionality, which implies a left product with equal column sums. The first-terminal argument gives the converse from this last property alone. Transposition reverses words bijectively and exchanges the two sum conditions.

Only the rescaled conjugate of $E_n$ varies. Taking $n=2^\rho-1$ completes the reductions, with computable enumerability given by finite witnesses. This proves the theorem.
