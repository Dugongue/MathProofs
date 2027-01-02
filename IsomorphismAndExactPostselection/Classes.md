# Exact postselection with restricted totals

On a polynomial number of fair bits output 1, output 0 or discard. Write $a,c$ for the two output counts and require $S=a+c>0$ everywhere. Any two #P counts give such a test via disjoint tags and canonical padding. All tests run in polynomial time.

Define two classes here for a language bit $\chi$.

* In $\mathcal D$ the total $S$ is a power of two and $a/S=(1+2\chi)/4$.
* In $\mathcal O$ the total is odd and on a polynomial-size list printable in polynomial time from the input, and $a/S=(1+\chi)/3$.

Both lie in PostBPP. In the first class the survival probability is an inverse power of two with a possibly hidden exponent. Compare [Morimae and Nishimura](https://arxiv.org/abs/1502.00067) for the different requirement of an FP normalization.

**Theorem 1.** With separate tests allowed,

$$
 \mathcal D\cap\mathcal O=\mathcal D\cap\mathsf{SPP}.
$$

One can further restrict the odd totals to $3(2^k+1)$ or instead to $3(2^k-1)$, $k\ge 2$. The argument relativizes.

GapP consists of differences of #P counts and SPP requires $\chi$ in GapP. Sums over polynomial-length words and polynomially many products preserve gaps by tracking signs. Polynomial-bit integer weights use bounded tags.

**Two tests give a unit gap.** The gaps $4a-S$ and $3a'-S'$ from the respective tests vanish on negatives and give $2S,S'$ on positives. Take lists covering these positive values, using powers of two up to twice the domain size and the given list filtered to positive odd numbers. Include 1 if needed. For each list $W$ put

$$
 K_W=\prod_{w\in W}w,\qquad P_W(X)=K_W-\prod_{w\in W}(w-X).
$$

Applying the polynomial gives $K_W\chi$. The two constants are coprime, so use their extended Euclidean coefficients. All coefficients have polynomial bit length by the product bound $\prod(1+w)$. See also [Common prime counting](../CommonPrimeCounting/README.md).

**Producing the second test.** Suppose $\chi$ is a gap and the first test exists. Put $f=5a+c$ and $g=a+5c$. These are $2S,4S$ on negatives and $4S,2S$ on positives.

For any everywhere positive #P count $f$ on a printable polynomial list $W$ of positive integers, and gap $u-v$, we can realize $Cf+u-v$ as a count for a sufficiently large power of two $C$. Indeed $z=(P_W(X)/X)(f)$ is a gap since the quotient is an integer polynomial computable by multiplication. Then $fz=K_W$. Write $zv=b-d$ for counts $b,d$. Use

$$
 f(C-b+d)+u+(K_W-1)v=Cf+u-v .
$$

Embed the domain for $b$ in $[0,C)$ and reject only its successful words. Choose a common $C\ge 2$ for both shifts. Shift $f,g$ by $\pm(1+\chi),\pm(2-\chi)$ respectively with the same sign. The resulting counts are in ratio $1:2$ or $2:1$ and sum to $3(2CS\pm1)$, as claimed.

## Relative comparisons

**Theorem 2.** For one recursive oracle, $\mathcal D$, $\mathcal O$ and SPP are pairwise incomparable. The intersection of all three contains a language outside NP and a language outside coNP.

Always UP and coUP lie in the intersection. For a UP count $w$ take $a=1+11w,c=3+w$. The totals are 4 and 16. Interchange outputs for the complement. Both characteristic functions are gaps.

Use disjoint tagged tables with $N=2^n$ positions for unary inputs $1^n$, $n\ge1$. Reject other inputs.

**A dyadic test outside SPP.** Promise weight $w=0$ or $w=t$ for $t=2^{\lfloor n/2\rfloor}$ and accept the latter. Use $a=t+11w,c=3t+w$. For a candidate unit gap with path clock $d<t$ its parity is a multilinear polynomial over $\mathbb F_2$ of degree at most $d$ in the table. Expand each path's decision tree into products of literals and sum. If correct at zero it has zero constant term. Restrict to $2t-1$ positions. Summing over weight-$t$ inputs, each monomial of degree $1\le j<t$ occurs $\binom{2t-1-j}{t-j}$ times, even since adding $t-j$ and $t-1$ has a binary carry. Yet $\binom{2t-1}t$ is odd by the same parity criterion. Hence some setting defeats the candidate. Compare the [earlier parity argument](../IsomorphismAndRestrictedCounts/Intersection.md).

**An odd test outside both SPP and the dyadic class.** Use a separate table with weight zero or $t=3^{\lfloor n/4\rfloor}$ and accept weight $t$. Use $a=t+5w,c=2t+w$. The totals are $3t$ and $9t$, both odd and printable, and the conditional probabilities are $1/3$ and $2/3$. Every dyadic test gives the characteristic function modulo 3 by squaring $4a-S$, since $2S$ is a unit modulo 3. A unit gap works modulo 3 directly. For either candidate the degree of the resulting polynomial on table bits is at most twice the clock. Repeat the preceding slice sum over $\mathbb F_3$ with degree below $t$. The same carry occurs in base three because $t-1$ has all digits 2 below its leading power, whereas adding $t$ and $t-1$ has no carry. This defeats each candidate. The dyadic example outside SPP is also outside $\mathcal O$ by Theorem 1.

**A unit gap outside PostBPP.** A second table has weight $m=N/2$ or $m+1$, with the latter positive. Subtract $m$ for the gap. Average a candidate's output counts over each uniform slice. For any random tape and feasible transcript with $u$ distinct ones and $v$ distinct zeros queried in this table, the ratio of its probabilities on the larger and smaller slices is

$$
 \frac{m+1}{m+1-u}\frac{m-v}{m}.
$$

This follows by sampling without replacement, even for adaptive queries. For polynomially many queries the ratio lies between $3/4$ and $4/3$ for large $n$. These bounds as inequalities hold for both averaged counts by summation. Correctness requires average $c\ge 2a$ on the smaller slice and average $a\ge 2c$ on the larger, contradicting the bounds and positive survival.

**One-sided distinctions.** A third table is empty or a singleton. Nonemptiness lies in UP. Against an NP machine for emptiness take the empty setting if it rejects there. Otherwise preserve an accepting path and place a singleton in an unqueried position. Taking complements supplies the other distinction.

Interleave these requirements over all clocked candidates. At each stage choose a sufficiently large fresh length with table addresses beyond earlier frozen positions. Set other unsettled positions within the clock to zero and freeze through at least the clock and the table address length after choosing a defeating setting. The finite choices are effective and the frozen length tends to infinity. This gives a recursive oracle. No ordinary separation is asserted.
