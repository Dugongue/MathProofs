# Canonical inverse rules from ultimately periodic sink observations

A sink subtraction ruleset $U$ is any set of positive integers, finite or infinite. At a positive heap $x$, removing $s\in U$ goes to $\max(0,x-s)$, and heap zero is terminal. The sink value at a positive heap is the mex of its option values, with value zero assigned to the terminal heap. There are only finitely many distinct targets at each heap, even for infinite $U$.

**Theorem.** Given an explicitly represented ultimately periodic sequence $H(1),H(2),\ldots$ of nonnegative integers, there is a polynomial-time algorithm that decides whether $H$ is realized by a sink subtraction ruleset. Whenever it is realizable, the algorithm outputs the unique maximum ruleset, as a finite set or as an ultimately periodic membership sequence. If $H$ has any zero, the algorithm also gives finite hitting conditions describing every realizing ruleset and can return the lexicographically first inclusion-minimal one.

An explicit representation consists of the values before the periodic tail and one entire period word. The time bound is polynomial in the bit length of this representation.

## A positive zero gives a finite inverse problem

An empty ruleset realizes precisely the constant zero sequence. Any nonempty ruleset has value $1$ at heap $1$. A finite nonempty ruleset with maximum $c$ has its first positive zero at $c+1$: all earlier positive heaps have a move into the sink and all options at $c+1$ are among those earlier nonzero heaps. An unbounded set has a terminal option at every positive heap, so its values are all positive.

Suppose the first zero of the proposed word has index $c+1>1$. This determines the largest move of every realization. Let the tail start at heap $T\ge1$ with period $p$. Put
$$
N=\max(c+1,T+c+p-1),
$$
and assign $H(0)=0$. For moves $s\in[1,c]$, both the target value $H(x)$ and the candidate option value $H(\max(0,x-s))$ are periodic in $x$ once $x\ge T+c$. Thus checking the mex equation through $N$ is equivalent to checking it everywhere. The same finite reduction applies separately to each lower-value reachability requirement and to each forbidden equality.

Delete a move $s$ from $[1,c]$ if there exists $1\le x\le N$ with $H(\max(0,x-s))=H(x)$, leaving a set $A$. For each $x\le N$ and $j<H(x)$ form
$$
E_{x,j}=\{s\in A:H(\max(0,x-s))=j\}.
$$
Any realizing rule set must be a subset of $A$ and meet all the sets $E_{x,j}$. Conversely, those constraints verify the complete mex equation, first on the tested range and then on the entire sequence by periodicity. In particular, $H$ is realizable exactly when the maximal candidate $A$ passes the mex test. If $A$ passes, it is the unique maximum. All realizations form the upward-closed family of subsets of $A$ satisfying the given hitting conditions.

An inclusion-minimal set can be found without enumerating the family. In increasing order of possible move size, discard a move whenever the remaining candidate continues to satisfy the conditions. If discarding a move fails, discarding it together with more moves cannot restore the missing hit. Thus the procedure gives the lexicographically first incidence vector in the order that prefers $0$ to $1$ at each index. It is inclusion-minimal, whether or not it has minimum cardinality.

Any zero in an ultimately periodic input that has one occurs within the displayed prefix and first cycle. Hence $c$ and $N$ are linear in the number of displayed entries. All tests above are polynomial in this number. A value larger than $c$ immediately rules out realization, so explicitly listing the lower-value conditions also takes polynomial space.

## A zero-free word gives an ultimately periodic maximum ruleset

Suppose $H$ never has value zero. Every realizing ruleset must be unbounded. For such a rule set, the sink option of value zero is always available. Its positive options at heap $x$ are indexed by subtractions $s<x$. If $g_U$ is the ordinary wall sequence, the defining mex recurrence yields
$$
H(x)=1+g_U(x-1).
$$
Indeed, the positive option values are $1+g_U(x-1-s)$ by induction, and having zero available shifts the mex by one.

Define $G(n)=H(n+1)-1$ for $n\ge0$, and express the periodic tail of $G$ as starting at $T\ge1$ with period $p$. The complete set of candidate moves that avoid a collision is
$$
M=\{s\ge1:G(n+s)\ne G(n)\text{ for every }n\ge0\}.
$$
For any fixed $s$, it is enough to test $0\le n<T+p$. For $s\ge T$ these tests depend only on $s\bmod p$. Thus $M$ is explicitly computed from the shifts $s<T$ and one representative at least $T$ for each residue. If no residue is admitted, $M$ is bounded and no unbounded realization exists.

Suppose $M$ is unbounded. Any realization must be a subset of $M$. Therefore, if a realization exists, $M$ itself realizes the wall word $G$: the added moves supply extra options without any equal-value collision, and the original realization supplies every lower value. This follows directly from the mex equation. Conversely, if $M$ realizes $G$ then it realizes the sink word by the unbounded-rule identity above.

It remains to check the wall equation of $M$ on finitely many heaps. For $n\ge K=2T+p-1$, split the legal moves $s\in M$, $s\le n$, into three cases: $s<T$, $n-s<T$, or both $s$ and $n-s$ at least $T$. In the first case, membership of the fixed small move is known and the large target depends only on $n\bmod p$. In the second case, a fixed small target determines a large move, whose membership depends only on $n\bmod p$. In the third case, $s$ ranges over the full interval $[T,n-T]$, which contains every residue modulo $p$. The membership of $s$ and value at $n-s$ are determined by their two residues, which sum to $n\bmod p$. The set of option values in each case is therefore periodic with period $p$ from $K$ on. It suffices to test the wall mex recurrence through $K+p-1=2T+2p-2$, using the explicit description of $M$.

This algorithm decides existence and gives the unique maximum when it exists. It uses polynomially many comparisons and mex evaluations in the displayed prefix and period lengths. No unbounded simulation is needed.

## Relation to inverse subtraction problems

Maki's maximum-set theorem gives an inverse test for a prescribed set of wall losing positions. The criterion above uses collision constraints for every nimber and lower-value witnesses for each mex. It also uses the first sink zero to recover a missing move bound, or computes an ultimately periodic unbounded maximum when that zero is absent. [Maki](https://arxiv.org/html/2612.03786v1) · [Bhagat et al., *Additive sink subtraction*](https://arxiv.org/html/2601.18715v3)


## Does the binary observation retain every nimber?

For an actual finite sink sequence $H$, use the same horizon $N$. Let $A_0$ consist of every move in $[1,c]$ that never joins two zero positions in the tested window, treating the terminal sink as zero. At each tested $x$ with $H(x)>0$, form
$$
B_x=\{s\in A_0:H(\max(0,x-s))=0\}.
$$
The rulesets with the same binary zero sequence are exactly the subsets of $A_0$ that meet every $B_x$. This is the zero/nonzero version of the mex test, and the periodic horizon applies unchanged. Since the reference ruleset exists, $A_0$ itself realizes the binary observation.

Consequently there is a polynomial-time test for whether the binary observation determines the full nimber sequence. First compare $A_0$ with the full maximum $A$ described above. If they differ, $A_0$ itself realizes the binary observations but changes a nimber. If they agree, check for every full requirement $E_{x,j}$ that some binary requirement $B_y$ is contained in it. When such containment holds, hitting all $B_y$ implies hitting all $E_{x,j}$. If there is a full requirement $E_{x,j}$ containing no $B_y$, then $A\setminus E_{x,j}$ hits every $B_y$ and misses that full requirement. It gives an explicit witness that the binary observation loses information about the nimbers.

For example, $\{1,2,3,6\}$ has sink prefix $1234$ followed by repeated $1203$. The set $\{1,2,3,5,6\}$ has prefix $12341204$ followed by the same repeated $1203$. Both facts can be checked by testing the indicated mex recurrences through heaps $14$ and $18$, respectively, since the maxima are $6$ and the period is $4$. Their binary observations agree at every heap, but the values at heap $8$ are $3$ and $4$.
