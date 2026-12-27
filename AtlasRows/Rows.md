# A shared row decoder for partial circuit minimization

We study [Hirahara's Problem 8](https://wiki.simons.berkeley.edu/doku.php?id=mc23:list-of-open-problems) with gate count and partial truth tables. We use the source gap and walk amplification in [Werby, *Partial MCSP is NP-hard for constant-depth AC0 circuits counted by gates or by wires*, v1](https://hexagonmath.org/pdf/2612.07651v1), hereafter W. W obtains randomized hardness from depth five. Section 7 asks about depths three and four and deterministic reductions.

**Result.** For every fixed $d\ge4$, the gate version at depth at most $d$ is NP-hard under one-sided randomized polynomial-time many-one reductions. For table length $N$ the gap for large instances is at least
$$
 c_0\frac{(\log N)^{\alpha/2}}{\sqrt{\log\log N}}
$$
where $c_0>0$ is constant and $\alpha$ is from W, Theorem 2.2. We give a deterministic sufficient condition involving a single simultaneous predictor. We do not prove deterministic NP-hardness.

Include a common row index as ordinary input bits. The walk changes columns only. Soundness is imposed for each fixed row and aggregated against **one** circuit description. The useful variables may vary between rows.

## Parameters

Use W, Theorem 2.2, obtained there from [Hirahara's partial MCSP reduction](https://eccc.weizmann.ac.il/report/2022/119/). For CNF length $m$ put $\Delta=\lfloor\log_2 m\rfloor$, $\gamma=\Delta^\alpha$. There are $\nu$ monotone DNFs on $n\ge m$ variables, each with at most $\Delta$ occurrences in terms of constant width $D$ with distinct variables. Positive integer weights $w_k$, the budget $\theta=D\nu$, $n$ and $\nu$ are polynomially bounded in $m$. A yes instance has a set of weight at most $\theta$ containing a term of each DNF. On a no instance every set of weight at most $\gamma\theta$ satisfies fewer than a $1/\gamma$ fraction of the DNFs. Handle an empty DNF as a known no instance and bounded small lengths by direct decision.

Let $L$ be the smallest power of two at least $(10n\nu\Delta(1+\max w_k))^{16}$. Put
$$
 \epsilon=1/(8\Delta),\qquad K=1+256\lceil\log_2(8\Delta)\rceil,\qquad
 K\theta L\le R<2K\theta L
$$
with $R$ a power of two. For each row $a$ among $R$ rows and variable $k$, use an independent table $f_{ak}$ on $b_k=\lceil\log_2(w_k L)\rceil$ bits, uniform on its first $w_k L$ entries and zero elsewhere. Binary addresses start at zero.

Let $h_{ak}$ be its walk amplification as in W, Lemma 2.4. Use an ordered list of $2^{d_k}$ shifts in the binary $b_k$-cube, where $d_k=16+\lceil\log_2(b_k+2)\rceil$. Choose a list whose average sign on each nonconstant binary character has magnitude at most $1/128$. This step can be deterministic. For each character compute the conditional probability that its final imbalance violates the bound, given a partially filled list. For independent uniform remaining shifts this is a binomial tail with the current signed sum added. Initially the sum of these probabilities is below one by W, Lemma 2.5. At each step enumerate all shifts and minimize the sum. Averaging ensures it never increases. Enumeration and exact binomial arithmetic take polynomial time.

Start at the first $b_k$ bits of $y$, successively add shifts indexed by $K-1$ fresh blocks of $d_k$ bits, and output the XOR of the $K$ entries visited. Pad $y$ with ignored bits to length $\ell=2\lceil\log_2(L\max w_k)\rceil$, sufficient for large $m$. Use a fixed family of $n\Delta$ subsets $S_{kp}$ of a seed of length $O(\ell)$, each of size $\ell$, with pairwise intersections of size at most $\rho=\lceil\ell/4\rceil$. The greedy design bound after W, Lemma 2.3, applies.

Inputs are $(a,j,z,\xi)$, with $j$ the DNF index, $z$ the seed, and $\xi$ a vector of $\Delta$ bits. Give each occurrence in DNF $j$ a different coordinate and each occurrence of variable $k$ there a different rank $p$ among occurrences of $k$. At each occurrence form
$$
 \xi_{\rm occurrence}\oplus h_{ak}(z|_{S_{kp}}).
$$
If the XORs of these bits within the terms all have the same value, label the input by that value. Otherwise leave it undefined. Invalid indices are undefined. This is W's support condition within each row. The input length $q$ is $O(\log m)$, so the table of length $N=2^q$ can be written in polynomial time.

## Four levels on yes instances

Fix a witnessing variable set and a contained term for each $j$. In every row concatenate the selected tables in the same order of decreasing $b_k$. There are $B<2\theta L$ columns. Every starting offset is divisible by the length of its table, so forming a column address amounts to prefixing bits. There are $DK$ slots, one for each variable of the selected term and walk step. Their column addresses depend on $j,z$ alone.

1. Compute all $R$ row indicators by AND gates on literals, **once**. For each slot and address bit compute the terms of a DNF for either polarity. For fixed $j$ the bit depends on at most one starting bit and $(K-1)\max d_k$ shift bits. Include the test for that $j$ in each AND. Also form terms for each polarity of each of the $D$ selected $\xi$ bits using its index for that $j$.
2. For each slot, column $\beta$ and value $v$ use one OR gate. Include every row indicator whose entry in column $\beta$ equals $v$, and all first-level terms witnessing any mismatch of this slot's column address with $\beta$. Thus the conjunction over $\beta$ tests the desired lookup value. Also OR the selected input terms for each bit and polarity.
3. For each odd pattern on the $DK+D$ bits AND all corresponding second-level tests, including every column for each lookup.
4. OR these pattern gates. The result is the defining parity on the selected term.

First-level terms other than row indicators number at most
$$
 O(DK\nu\log L)\,2^{1+(K-1)\max d_k}=o(L).
$$
There are $2DKB+2D$ second-level gates and at most $2^{D(K+1)}+1=o(L)$ further gates. Use threshold $s=(4D+3)R$. This proves completeness for **every** table choice.

## Extracting simultaneous predictions

Fix any agreeing circuit $C$ and row $a$. Call $k$ predictable on this row if the following data give agreement at least $1/2+\epsilon$ with $h_{ak}$ on uniform $y$.

* Fix $j$ and an occurrence of $k$ of rank $p$. Place $y$ on $S_{kp}$ and constants elsewhere in $z$.
* Feed $C$ that seed, the fixed row and DNF index, and a constant at the selected occurrence. For every other occurrence of rank $p'$ of variable $k'$ allow an arbitrary table on $S_{kp}\cap S_{k'p'}$ as its input bit. Fill unused positions by constants.
* Take the output or its complement.

Let $B_a$ be the predictable variables. It must contain a term of **every** DNF. Otherwise fix an uncovered DNF and draw a fair bit $b$. Independently per term conditional on $b$, draw uniform strings of parity $b$. XOR the respective mask bits into the occurrences and fill unused positions uniformly. With a uniform seed, $C$ is correct on $b$ with certainty. Replace the masks of variables outside $B_a$ one occurrence at a time by independent fair bits. At the end every term has a fresh bit, so the entire input is independent of $b$ and success is $1/2$.

Some replacement therefore decreases success by at least $1/(2\Delta)$. Fix $b$, the parity strings, fill bits, earlier fresh bits and seed outside the selected set so this decrease holds on average over $y$ and the current fresh bit. For a given $y$ write $c_0,c_1$ for the two success indicators using trial masks zero and one. The decrease is the expectation of
$$
 (-1)^{h_{ak}(y)}(c_0-c_1)/2.
$$
The correlations of $2c_0-1$ and $1-2c_1$ with the target sign have this decrease as their average. One therefore predicts with advantage at least $1/(4\Delta)$. The other unfixed masks use only the allowed intersections. This contradicts exclusion from $B_a$.

## One finite condition for deterministic tables

Put $H=\gamma\theta RL$, $t=\lfloor\sqrt H/100\rfloor$. For fixed depth $d\ge4$ consider the following condition, independent of the actual DNF terms.

> For every depth at most $d+10$ circuit $P(a,k,y)$ of at most $4t$ gates, the sum of $w_k$ over pairs $(a,k)$ on which $P(a,k,\cdot)$ agrees with $h_{ak}$ on at least a $1/2+\epsilon$ fraction of inputs is at most $\gamma\theta R$.

This condition implies soundness at threshold $t$. Indeed if a depth at most $d$ circuit with at most $t$ gates agrees on a no instance, then $w(B_a)>\gamma\theta$ for **every** row. Choose one predictive restriction per predictable pair. All these restrictions can be addressed in one circuit, as follows.

Use a table on $(a,k)$ for the DNF index, the complement flag and the routing of $y$ bits or constants to the seed positions and to $\rho$ address positions for each occurrence, padding shorter intersections. A control bit for each possible routing choice can be computed with its complement at depth three using $O(\sqrt{Rn})$ gates by the split lookup of W, Lemma D.1. There are only $\operatorname{polylog}(L)$ control bits. Two more levels of AND and OR gates implement the multiplexers in both polarities. For the occurrence outputs use a further depth-three lookup on $(a,k)$ and the routed address. This gives eight levels before $C$. This uses at most
$$
 O(\Delta\sqrt{Rn2^\rho})+\operatorname{polylog}(L)O(\sqrt{Rn})=o(L)
$$
gates since $R=O(L^{9/8})$, $n\le L^{1/16}$ and $2^\rho=O(L^{17/32})$. Unused pairs may be filled arbitrarily.

Compute $C$ and its De Morgan dual side by side, and select the required output by AND–OR using the complement flag. The total depth is at most $d+10$. The size is at most $2t+o(L)+3\le4t$. The resulting predictor violates the condition.

## Density and the gap

Fix any predictor $P$ and pair $(a,k)$. W, Appendix B, gives a list bound of
$$
 (2/(3\epsilon^2))\,2^{H_2(1/64)2^{b_k}}
$$
for the number of tables whose amplified words have the required agreement, even before imposing the padding. Here $H_2$ is binary entropy. Indeed for tables at fractional distance between $1/64$ and $63/64$, the sign inner product of their walk words is bounded in absolute value by $(1-1/64)^{(K-1)/2}\le\epsilon^2$ by W, Lemma B.1. For each table there are at most twice the volume of a radius $2^{b_k}/64$ Hamming ball of exceptions. Squaring the norm of the sum of the list's sign vectors, its projection onto the predictor contributes at least $4\epsilon^2$ times the squared list size. Comparing these bounds gives the displayed estimate.

Since $H_2(1/64)<0.117$ and $2^{b_k}<2w_kL$, the probability of success on this pair is at most $2^{-0.7 w_k L}$ for large $m$. For fixed $P$ these events are independent. Union bounding over all subsets of pairs gives failure probability at most $2^{Rn-0.7H}$ for this predictor. On $q'=O(\log m)$ bits, $g=4t$ gates can be described with at most $g(g+2q'+4)+O(\log g)$ bits by recording each gate type and its predecessor subset, padding if necessary and specifying an output. As $Rn=o(H)$, failure for any predictor has probability at most $2^{-H/2}$ for large inputs.

This proves randomized hardness since $t/s=\Omega(\sqrt{\gamma/K})$ and $\log N=\Theta(\log m)$. It also gives the stated deterministic implication if tables satisfying the finite condition can be constructed uniformly in polynomial time. Failure has polynomially verifiable certificates consisting of one predictor, since all $y$ can be enumerated. A single polynomial-length advice string per input length suffices unconditionally by padding the random tape and union bounding over all CNFs of that length.

## Why the deterministic step remains

For a deterministic polynomial-time choice made from the input formula, the entire partial table has a total completion described in $m+O(\log m)$ bits. Encode the formula, run the construction and fill undefined entries with zero. Thus W's lower bound on unrestricted program length cannot hold at the required scale for such a choice. The finite condition instead restricts the predictor's size and depth. Counting shows it is typical, but gives no polynomial-time selection procedure. Neither depth three nor deterministic hardness is established.
