# Isolating witnesses in hidden affine cosets

The proposed EP proof for finite-field tensor comparison gives positive counts of the form $b^{T+m\Omega(|H|)}$ with $H$ the source stabilizer. Could one flatten this exponent by operations on positive verifiers? We give a sharp restriction in a membership model, then a separate positive result using explicit tensor entries. The restriction does not imply a lower bound for explicit tensors.

## 1. The threshold

Fix a prime $p$. An oracle tests membership in $H\le V=\mathbb F_p^n$ and $X$, either empty or one coset of $H$. Every $H$ allows empty $X$. A deterministic verifier of proposed binary words makes at most $q$ adaptive probes per word. Count accepted words, requiring zero when $X$ is empty. Lower bounds allow arbitrary finite word domains and nonuniform predicates independent of the hidden data. Write $d=\dim H=\Omega(|H|)$.

**Theorem 1.** Fix $b\ge2$ integral and not a power of $p$. Given a polynomially bounded nonnegative integer $m=m(n)$, a polynomial-time verifier of count $b^{md}$ on all nonempty instances exists exactly when
$$
                   n-m\log_p b\le O(\log(n+2)).
$$
Necessity holds even after multiplying all positive counts at each length by a common arbitrary positive integer. More precisely
$$
        \log_p q\ \ge\ n-m\log_p b-O_{p,b}(\log(n+2)).
$$
The construction uses $O((n+1)p^k)$ probes with $k=\max(0,\lceil n-m\log_p b\rceil)$. If $b=p^a$ and $m\ge1$, guessing $am$ points of $X$ instead gives the desired count immediately. A fixed positive count independent of $d$ requires exponentially many probes in every characteristic.

For acceptance by powers of two see [Borchert, Hemaspaandra and Rothe](https://arxiv.org/abs/cs/9907041).

## 2. Counting affine subspaces

Write $B_{i,r}={i\brack r}_p$ for the number of $r$-subspaces in dimension $i$, zero for $r<0$ or $r>i$. Projection along a line, distinguishing spaces containing the line from graphs of maps into it, gives
$$
                 B_{i+1,r}=p^r B_{i,r}+B_{i,r-1}.
$$
There are $p^{i-r}B_{i,r}$ affine $r$-flats inside an $i$-flat. For $z\ge p^N$ and $i\le N$ we have a positive counting identity
$$
           z^i=\sum_{r=0}^i p^{i-r} B_{i,r}
                  \prod_{t=1}^r(z-p^t).
$$
Indeed the recurrence combines the weights at rank $r$ into the multiplier $p^{r+1}+(z-p^{r+1})=z$, starting at one. Guess an affine subflat by its reduced echelon direction basis and unique representative zero at its pivot positions. Check the representative in $X$ and each basis vector in $H$. Give the word the indicated product of tags by a binary range with unique padding.

Take $z=b^m$. Enumerate a fixed $k$-space $U$ and determine $u=\dim(H\cap U)$ by counting. In $V/U$ simulate each membership query by checking the corresponding translate of $U$. The image of $X$ is empty exactly when $X$ is, and otherwise has dimension $d-u$. Apply the identity with $N=n-k$ and give an extra $z^u$ tags. All integers have polynomial bit length and $k$ is computable by integer comparisons. This proves sufficiency.

## 3. What accepting transcripts force

Let $c_i$ be the mean count on a uniform affine $i$-flat, with its direction supplied as $H$. Put $h_i=c_i/p^i$. There are nonnegative real numbers $a_r$ independent of $i$ such that
$$
 G_i=\sum_r B_{i,r}a_r,\qquad
 (1-qp^{i-n})G_i\le h_i\le G_i. \tag{1}
$$

Unfold the verifier for each word. Every realizable accepting transcript has an affirmative $X$ probe, since otherwise it would accept with the same $H$ and $X$ empty. Choose one affirmative point $x$. The positive replies force containment of
$$
 F=x+\operatorname{span}\big(\{y-x : \ X(y)=1\text{ on the transcript}\}
                \cup\{v : \ H(v)=1\text{ on the transcript}\}\big).
$$
If $F$ has dimension $r$, the chance a uniform $i$-flat contains it is $p^{i-r}B_{i,r}/(p^{n-r}B_{n,r})$ by double counting. Conditional on containment for $i\ge r$, a negative probe forbids one further vector outside the forced direction space, translating by $x$ for an $X$ probe. Its chance of entering the random direction space is $(p^{i-r}-1)/(p^{n-r}-1)\le p^{i-n}$ when $r<n$. For $r=n$ no negative probe is possible. A union bound suffices. Satisfying all replies reproduces the transcript even with adaptive queries. Sum over words and transcripts to obtain (1), with $a_r$ the number of realizable accepting transcripts of rank $r$, counting distinct words separately, divided by $p^n B_{n,r}$.

Since $G_i\ge G_0\ge c_0$, if $c_i=c_0>0$ then $q\ge(1-p^{-i})p^{n-i}$ for $i\ge1$. Already $i=1$ rules out a polynomial-query UP test or any positive count fixed in advance. This needs no external estimate. It even works when just points, lines and corresponding empty instances are allowed.

A single relativized separation follows by taking disjoint blocks indexed by $1^n$, each encoding both membership tables at addresses of length at least $n$. Enumerate clocked polynomial-time candidate UP predicates. At a fresh large $n$ fix unrelated blocks at earlier choices or default empty comparisons with $H=0$. Choose a legal assignment to the fresh block defeating the candidate on $1^n$, by the bound just proved. Freeze every reachable block within its time limit and repeat. The unary nonemptiness language then fails UP relative to this oracle, although in the point and line version it has at most $p$ natural witnesses.

## 4. A constraint on three consecutive dimensions

Suppose $c_i=A b^{e_i}$, with $A>0$ common and $e_i$ nonnegative integers. Put $s_i=e_i-e_{i-1}$ for $i\ge1$. We will use only indices $i$ with $qp^{i-n}<1/2$. For these indices $G_i\ge G_{i-1}$ implies $c_i>c_{i-1}$, since $p\ge2$. Thus $s_i\ge1$.

For $j=d+2\le n$ suppose
$$
 s_j\le s_{j-1},\qquad T=b^{s_j}/p,\qquad
 |p^r-T|\ge\delta T\quad(0\le r\le n),\qquad 0<\delta\le1 .
$$
We claim that at least one of the following holds,
$$
             qp^{j-n}>\delta^2/100,\qquad
             T>\delta^2 p^d/128 . \tag{2}
$$

Suppose both fail. Put $y=p^r$. By the subspace recurrence,
$$
\begin{split}
 B_{d+2,r}-2T B_{d+1,r}+T^2 B_{d,r}
 ={}&(y-T)^2 B_{d,r}\\
 &+(y+y/p-2T) B_{d,r-1}+B_{d,r-2}.
\end{split}
$$
This is at least $\delta^2 T B_{d+1,r}/10$. For $y>4T$, compare the first coefficient with $Ty$ and the second with $T$. Otherwise $r\le d$ and
$$
 B_{d,r-1}/B_{d,r}=(p^r-1)/(p^{d-r+1}-1)
       \le 2y^2 p^{-d}\le \delta^2 T/4 .
$$
Here the equality follows by counting pairs of incident subspaces of dimensions $r-1,r$ for $r>0$, and both sides of the equality vanish at $r=0$. The expression is then at least $\delta^2 T^2 B_{d,r}/2$, whereas $B_{d+1,r}\le (4+1/4)T B_{d,r}$. This proves the comparison for each rank.

Sum with weights $a_r\ge0$ from (1). The result is
$$
          G_j-2T G_{j-1}+T^2G_{j-2}\ge
                     \delta^2 T G_{j-1}/10 .
$$
But $h_j=T h_{j-1}$ and $T h_{j-2}\le h_{j-1}$. By (1) the left side is at most $2\varepsilon T G_{j-1}/(1-\varepsilon)$ with $\varepsilon=qp^{j-n}\le\delta^2/100$. This contradicts positivity of $G_{j-1}$ and proves (2).

**Proof of necessity in Theorem 1.** For $m=0$ use Section 3. Otherwise the slopes are all $m$. If $m\log_p b\ge n$, the claimed bound is immediate from $q\ge1$. In the remaining case $m=O_{p,b}(n)$. There is a constant $C$ depending only on $p,b$ such that $\delta=(n+2)^{-C}$ works in (2). Indeed $b$ and $p$ are multiplicatively independent, and the nonzero form $(r+1)\log p-m\log b$ is bounded away from zero by an inverse polynomial by [Matveev, Theorem 2.1](https://doi.org/10.1070/IM2000v064n06ABEH000314). The field is rational, both heights are fixed and the coefficients are $O_{p,b}(n)$. Exponentiation gives the stated relative separation, using $|e^u-1|\ge \min(1,|u|)/2$ for real $u$.

Take $j=\lfloor n-\log_p q+\log_p(\delta^2/100)\rfloor$. If $j<2$, the desired lower bound on $q$ already holds. Otherwise the second alternative of (2) forces $m\log_p b\ge j-O_{p,b}(\log(n+2))$. This proves the quantitative bound. $\square$

**Corollary 2.** Fix $p,b$ as in Theorem 1, with $b$ not a power of $p$. Even for a nonlinear exponent profile, if the positive counts $A b^{e_i}$ depend only on dimension and $q$ is polynomial, then for $D\le\lfloor n/2\rfloor$ and sufficiently large $n$,
$$
 e_D-e_0\ \ge\ \tfrac12\min(1,\log_b p)D^2-O_{p,b}(D\log(n+2)).
$$
In fact the same uniform $\delta$ works whenever $s_j\log_p b\le n$. For larger slopes the following lower bound already holds. Thus for each $2\le j\le D$, either $s_j\ge s_{j-1}+1$ or $s_j\ge j\log_b p-O_{p,b}(\log(n+2))$. Induct from $s_1\ge1$ and sum. The bound is quadratic at $D=\lfloor n/2\rfloor$, as is the exponent in Section 2 for $m=\lceil n\log_b p\rceil$. This conclusion concerns a common dimension profile. It does not assume that every EP verifier has such a profile.

## 5. Why the ordinary counting conversions do not isolate a word

The oracle family admits unusually strong positive tests. The additive group embeds in $\mathrm{SL}_{n+1}(p)$ by sending a column $v$ to the identity matrix with $v$ added above the final diagonal entry in the last column. Guesses of echelon bases of subspaces contained in $H$, scored by dimension, have a unique optimum reporting $|H|$. Likewise subflats in $X$ have a unique optimum. If $u_j$ counts rank-$j$ subspace records in $H$, then for any polynomial-bit polynomial-time weight $f$ the signed sum
$$
            \sum_j f(j)u_j\prod_{k>j}(1-u_k)=f(d)
$$
recovers dimension statistics exactly. For a comparison use flat counts in this formula with $f=1$. Every expanded term contains a flat record, so both signs vanish on empty instances. The construction of Section 2 also gives unsigned $b^{md}$ counts with a **common** $m=\lceil n\log_2 p\rceil$ for all binary bases $b\ge2$. Thus the obstruction persists with access to the verification predicates for all these records, each simulable with polynomially many probes. An oracle returning their exact total would be stronger.

A conversion giving exactly one target witness over each accepting word leaves the accepted count unchanged. Adding an arbitrary permutation of three palette colors introduces the constant factor six when that is the only freedom. Fixing the palette removes just that factor. The parsimonious and palette routes of the Universal Engine have this limitation when used as counting identities. The argument allows any polynomial amount of such local verification followed by further membership probes. A method analyzing an explicit formula for the membership relation can use information outside the query model.

## 6. Explicit tensors with a polynomial number of comparison cosets

Use the dense model of the [finite-field tensor EP audit](../FiniteFieldTensorEPAudit/README.md), including repeated and dual slots and simultaneous determinant conditions. The ambient group $G$ is a product of general linear groups, $H$ the source stabilizer with homogeneous determinant conditions, and $X$ empty or $gH$. The only substantial input to this section is the [graded section lemma, Section 3](../FiniteFieldTensorEPAudit/circuits.md). For prescribed source and target flags with fixed splittings, and a graded translate $rA^\times$ of the units of a commutative reduced unital graded block algebra, it verifies the exact number of feasible graded maps with a unique transcript. For a single prescribed graded matrix the triangular correction procedure also computes an actual lift when one exists. These claims are used with the original determinant characters.

Take supplied or deterministically computed source flags and algebra $A$. Let $B$ be the flag stabilizer, and write $\pi$ for the map to their graded block group. Set $P=\pi^{-1}(A^\times)$ in $B$.

**Proposition 3.** Suppose on positives the exact integer $k=[H:H\cap P]$ is polynomially bounded and supplied or uniquely verifiable. Then there is a UP test on this family. It requires no target flags or stabilizer generators. A supplied numerical promise gives a promise result. For a language the input construction must guarantee the hypotheses or enforce them unambiguously.

**Proof.** A canonical label of $xP$ consists of the target flags, given by echelon bases, and the subspace $rA$ where $r$ is the graded map of $x$ in fixed adapted bases. Equal flags put the ratio in $B$ and equality of the subspaces puts its projection in $A^\times$, using the identity and inverse closure. Hence these are exact labels. To verify a proposed subspace, take for each primitive idempotent $e$ of $A$ the first echelon vector $v_e$ of the subspace with $v_e e\ne0$. Set $r_0=\sum_e v_e e$. For a genuine subspace $r^{-1}r_0$ is a unit in every field factor of $A$. Check the shape, invertibility and equality of the subspace with $r_0 A$. Apply the graded lemma to $r_0 A^\times$, testing positivity. For splittings $S,T$ the constant determinant character factor is evaluated on $T r_0 S^{-1}$. This verifies with one transcript exactly the labels meeting $X$. Ignore zero-dimensional blocks and use the singleton graded group when there are no remaining blocks.

On positives there are exactly $k$ such labels by orbit counting. Require a strictly sorted list of exactly $k$ with their unique transcripts and canonical padding. The full list passes uniquely. Empty $X$ permits no label, and $k=0$ is always rejected. A mere upper bound on $k$ would permit incomplete lists. $\square$

One can replace the supplied index with a uniquely certified source order, provided the index remains polynomial. The section count at the source identity times the triangular kernel order gives $|H\cap P|$. Conversely the case $k=1$ just requires a guaranteed containment $H\le P$, with no order information. This allows arbitrary subgroups of the indicated source group and arbitrary images of the source flags.

## 7. A chain with exponentially many terminal cosets

There is a useful extension when labels can be composed. Let
$$
       G=P_0\ge P_1\ge\cdots\ge P_t=P,\qquad H_i=H\cap P_i
$$
be a polynomial-length chain. Require a deterministic polynomial-time label $L_i(x)$ for $xP_i$, equal precisely on equal cosets. Assume $L_t$ is the label of Section 6 or has an equivalent uniquely verified section test. A proposed terminal label must be testable for intersection with $H$ and with $X$.

**Proposition 4.** Suppose that each $k_i=[H_i:H_{i+1}]$ for $0\le i<t$ is polynomially bounded, and either the individual sizes or just their product are supplied or uniquely certified on positives. The same UP conclusion holds if either of the following conditions is met.

* The terminal section test supplies a fixed feasible representative for each successful terminal label, deterministically or with one transcript.
* $H$ normalizes $P$, and one can compute a fixed matrix representing each valid terminal coset, without requiring feasibility of that matrix.

The product of the sizes can be exponential. In particular the first condition holds for $P=\ker\pi$ with the terminal label consisting of the target flags and the prescribed graded matrix itself, by triangular correction. It also holds for $P=1$ with the full matrix label. In the second condition for the algebra of Section 6, the lift with graded matrix $r_0$ and zero off-diagonal blocks gives the required matrix.

**Proof.** For an element $x$ represented at terminal level, all coarser labels are computable from a representative. Membership in $P_i$ means $L_i(x)=L_i(1)$. Given terminal labels of $x$ meeting $X$ or $H$ and of $y$ meeting $H$, we can compute the label of the product of selected feasible elements. In the first case use the fixed feasible representatives. In the second case the product label is independent of the choices since $y$ normalizes $P$. A product reached during the computation can again be represented by its matrix product, since in the first case this is itself feasible and in the second case any representative suffices.

Build tables from $i=t-1$ down to zero. The table at $i$ contains one terminal label from each coset in $H_i/H_{i+1}$, interpreted as a set of left cosets. Require each terminal label to meet $H$ and to lie inside $P_i$. Sort strictly by $L_{i+1}$, so the number of entries is at most $k_i$ even in an incorrect table. Check all lengths, or check their product. In the latter case equality of the product forces equality at each level. Enforce polynomial bounds on individual lengths. For $t=0$ the product is one.

To force each representative uniquely, consider a terminal label in the table at $i$ with representative $x$. Normalize the coset $xH_{i+1}$ down to terminal level. For $j=i+1,\ldots,t-1$ try the products of the current representative on the right by each entry of the table at $j$, retain the product with least $L_{j+1}$ in a fixed order, and continue with that product. Distinct entries give distinct next labels because left multiplication preserves equality and inequality of cosets. Exactly the possible child cosets occur by completeness of the deeper table. The possible terminal labels in the chosen child are precisely those from the new representative times $H_{j+1}$. In the normal case these assertions follow by considering any feasible representatives of the recorded labels, since right factors normalize $P$ and computed products give the same labels. Consequently the final terminal label depends only on $xH_{i+1}$ and is achieved there. Require the original terminal label to equal it.

Downward induction gives one complete collection of tables, since the bottom table already consists of distinct forced terminal labels. Finally guess a terminal label meeting $X$ and impose the same normalization from $j=0$ onward. The full set $X$ is one coset of $H_0$ when nonempty, so exactly one terminal label passes. No label passes on negatives. The verifier recomputes the greedy choices using the recorded tables, without recursively expanding earlier computations. The total work is polynomial in the input and the sum of the table lengths. $\square$

For example take $P_i$ to fix the first $i$ vectors of an ordered basis list in the named spaces and use their ordered images as labels. The terminal group is trivial. Known polynomial orbit sizes of each successive vector suffice even when the group has exponential order. Alternatively stop at the unipotent kernel of a source flag, constructing the chain by fixing the flag and then imposing pointwise action on successive graded basis vectors. The polynomial size hypotheses apply at every step, including the flag step. They do not follow just from having short labels.

The signed source statistic of the audit does not certify these lengths uniquely. The exact signed order bits of the audit still use cancellation and supply no unambiguous transcript of the order. These conditions leave unrestricted UP membership for finite-field TI and its special-linear variant open.
