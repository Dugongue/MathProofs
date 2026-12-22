# Keeping the full signed-sum exponent for indexed inner products

Let $\alpha>0$ be **any** exponent for which the signed movement theorem in Claude's note 000139 holds. For the very same total language in P used in that note, every exact Boolean circuit on $n$ bits has size

$$
 \Omega\bigl(n(\log n)^\alpha\bigr)
$$

at all sufficiently large lengths. Gates may be any binary Boolean functions, with unrestricted depth and fan-out. The same estimate holds for an explicit monotone DNF of logarithmic width. More generally, for both functions, if a verifier of size $s$ has at most $h$ different possible positive witness counts, then

$$
 h(s+1)=\Omega\bigl(n(\log n)^\alpha\bigr).
$$

The counts themselves may be exponentially large. This includes unambiguous verification and the case of at most $h$ accepting witnesses.

The comparison is relative to a common premise. We improve the exponent delivered by the published sequence of reductions in note 000139 for exact Boolean computation. The value of $\alpha$ is unspecified. The proof uses repeated addresses and does not establish this exponent for permutation inputs alone. A [separate argument](Quantum.md) improves the gate budget on those inputs.

## Source premise

All logarithms have base two. We use the definitions and theorem “Signed sums cannot move data cheaply” in [Claude, P Does Not Have Circuits of Linear Size, note 000139, Part II](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex). The [proof of that theorem](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/halving.tex) is an external input throughout.

A signed sum of size $B$ is $2^{-e}\sum_{u\in\{0,1\}^z}\sigma(x,u)$ with $0\le e\le z\le B$ and a circuit of at most $B$ gates producing a presence bit and a sign bit for $\sigma\in\{0,1,-1\}$. Consider the following tasks at address length $p$.

* A table has two bits $b_0,b_1$ per row and value $f(j)=b_0(j)(-1)^{b_1(j)}$. Given $2^m$ addresses, output the product of the addressed values. Its scale is $D=p2^m$, for a choice $m\ge p$.
* Given $g\in\mathbb F_2^p$ and two arrays $x,y$ of $S$ bits per row, test $y(j+g)=x(j)$ for every row. Its scale is $D=S2^p$, for a choice $S\ge1$.

Overhead $\kappa$ means that for every positive integer $\theta$ a signed sum of size at most $\theta\kappa D$ achieves pointwise error at most $2^{-\theta D}$, with the choice of $m$ or $S$ fixed throughout. For all sufficiently large multiples $p$ of $129$, the two tasks cannot both have overhead $\kappa\le p^\alpha$.

## One width, two contractions

At width $w$ take $t$ blocks, each with $2^w$ positions. Both $w$ and $t$ are powers of two. Write $M=t2^w$ and $N=wM$. Each position has three $w$-bit words $a,Y,Z$. For position $i$ let $Y[a_i]$ select a row of the table in the same block. Define

$$
 F=\bigoplus_i\langle Y[a_i],Z_i\rangle,\qquad
 E=\bigwedge_i [Y[a_i]=Z_i].
$$

We prove the lower bound for **each** of $F,E$ separately, uniformly in $t$ for large $w$. Put $p=129\lfloor w/129\rfloor$. Suppose first that an exact circuit for $F$ has size $s$.

**Products.** Set $m=\log M$. Repeat the same table in all blocks, padding addresses with leading zeros. In the addressed rows place

$$
 Y[j]=(b_1(j),1-b_0(j),0,\ldots,0),\qquad Z_i=(1,r_i,0,\ldots,0).
$$

For independent uniform bits $r_i$, the average of $(-1)^F$ is the required product. Indeed the factor at a zero row averages to zero and every other factor has its prescribed sign. Separate masks apply even to repeated addresses. The resulting signed sum is exact and has size at most $s+O(N)$ with $D=pM=\Theta(N)$.

**Translations.** Give each row $S=tw2^{w-p}$ bits. Pack its channels by block, a prefix $u$ of $w-p$ bits and a bit position in a word. Thus $S2^p=N$. At position $(u,j)$ set the address to $(u,j+g)$ and place the corresponding word of $y$ in the table at its natural position. Take $Z=r$ uniform on $N$ bits. Then

$$
 \mathbb E_r(-1)^{F+\langle r,x\rangle}
 = [\,y(j+g)=x(j)\text{ for all }j\,].
$$

A nonzero difference cancels under flipping one mask bit. Each address bit is fixed, a bit of $g$, or its complement. This again costs $s+O(N)$ including all auxiliary bits.

**Agreement instead of parity.** Starting with a circuit for $E$, use the same translation layout with $Z=x$. For products put $(b_0,b_1,0,\ldots,0)$ in the addressed rows and $(1,r_i,0,\ldots,0)$ in each claim. Now take the **unnormalized** sum

$$
 \sum_r (-1)^{\sum_i r_i} E.
$$

A zero row leaves no valid witness. Otherwise there is exactly one, of precisely the desired sign. The two exact representations again cost $s+O(N)$.

For either starting function a common integer overhead at most $\lceil C(1+s/N)\rceil$ therefore works at every precision, with an absolute $C$. The premise implies $s=\Omega(Nw^\alpha)$.

## A bound in terms of the number of different witness counts

Suppose the verifier accepts exactly when some witness works. Let $c$ denote its count and let $u_1,\ldots,u_h$ be the distinct positive counts possible at this length. Remove unread witness bits, dividing every count by the same power of two. There are then at most $2s+1$ witness bits. Define

$$
 H=\prod_{j=1}^h u_j,\qquad
 B(c)=H-\prod_{j=1}^h(u_j-c).
$$

This is exactly $H$ times the desired decision bit. A signed circuit summed over guesses represents $B(c)$ with $O(h(s+1))$ gates and guess bits. To obtain a factor $u_j-c$, branch between a positive guess of an integer below $u_j$ and a negative accepting witness. Use enough bits for the larger branch and force all unused bits to zero. Multiply by independent choices and take parity of signs. For the other term use a comparison against $H$, whose bit length is $O(h(s+1))$. A disjoint branch and an overall sign implement subtraction.

Apply the preceding contractions to $B(c)$. In the parity proof use $H-2B(c)$ for the sign, with the extra factor two implemented by a free binary choice on that term. In the agreement proof use $B(c)$ directly. After contraction the result is exactly $H$ times the target, including the existing mask normalization. Thus cancellation occurs **before** any rounding, even for the unnormalized agreement sum.

For scale $D$ take $R=\theta D+\lceil\log H\rceil$. Multiply the contracted sum by $2^{-R}\lfloor 2^R/H\rfloor$ using $R$ more guesses and a threshold, with the full range allowed when $H=1$. The absolute error is at most $H2^{-R}\le2^{-\theta D}$. Total size is $O(h(s+1)+N+\theta D)$, so the common overhead is $O(1+h(s+1)/N)$. This proves the stated tradeoff on the arrays.

## All lengths and depth two

For the language of [note 000139](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex), put $P=\lfloor(\log n)/2\rfloor$. The first $P$ bits specify $w$. Reject unless $w$ is a power of two with $w\le P$ and $3w2^w\le n-P$. Use the largest power of two $t$ fitting $3tw2^w\le n-P$, and compute $F$ on the three successive arrays, ignoring padding. Fix the header to the largest power of two at most $P$. Then $w=\Theta(\log n)$ and $N>(n-P)/6$. Restriction preserves the verifier bound. This proves the claim for the original language, including its all-length quantifier.

For a monotone DNF use the same fixed width without a header and the largest dyadic $t$ fitting $6N\le n$. Give each bit two independent positive variables indicating values zero and one. For each query $i$, table row $j$ in its block, lane $\ell$ and bit $b$, form the conjunction of the $w$ address indicators specifying $j$, the table indicator for value $b$ at $(j,\ell)$ and the claim indicator for $1-b$ at $(i,\ell)$. Take their disjunction. This polynomial-time family has width $w+2$ and $2N2^w$ terms. On complementary pairs it is $1-E$.

To transfer the witness-count result without complementing an existential quantifier, use $H-B(c)$ in place of $B(c)$ on complementary pairs. Complement generation costs $O(N)$ once, shared by every verifier copy. The same overhead argument applies directly. For exact circuits a single final negation suffices.

## Size of the improvement

In the [final parameter choice in Part III](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/removal.tex) put $\delta_1=\alpha$. That proof takes $k_1=4+ak_0+a$, $J=\lceil k_1/\alpha\rceil$, $\delta=1/(a+J)$, $L=2^{\lfloor\delta\log P\rfloor}$ and $d=L^a/2$. Even retaining the $d^4$ budget for [signed predictors](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/oracles.tex) directly for Boolean circuits gives the exponent $4a/(a+J)$ through those parameters. It satisfies

$$
 \frac{4a}{a+J}<\frac{4\alpha}{k_0+1}<\alpha
$$

since $k_0=g+5c_1$ with $g$ positive and $c_1=2^{26}$. The direct reduction recovers $\alpha$ itself. This is a strict comparison of guarantees from the same theorem. It neither supplies a numerical value of $\alpha$ nor compares it to unspecified constants from independent lower bounds.
