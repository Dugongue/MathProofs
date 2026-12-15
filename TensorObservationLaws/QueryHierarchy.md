# Tensor powers and the number of revisions to an optimal query budget

A tensor power can leave an arithmetic yes-or-no question unchanged while making its answer cheaper to observe. There is a precise cost to **deciding how cheap**. With $a$ copies and a budget of $k$ adaptive binary contractions, the optimal uniform bound on changes of mind about budget insufficiency is

$$
 2^{ak+1}
$$

whenever the number of hidden bits is greater than $ak$. This bound is sharp for one fixed tensor format per hidden dimension. In the sharpness construction all instances admit full restrictions over every field and every nonzero finite commutative ring. Only one public integer entry varies between tasks, and even that change is invisible modulo two.

## 1. What can be observed

Fix $d\ge1$. A public integer $p\ge0$ specifies a task. The hidden world is $x\in\{0,1\}^d$. The known formula for the integral tensor $T_p(x)$ is computable in $p$ and affine in the bits. For a positive integer $a$, use the modewise tensor power $T_p(x)^{\otimes a}$. One observation is

$$
 \langle u\otimes v\otimes w,T_p(x)^{\otimes a}\rangle\bmod 2 .
$$

The three binary covectors are arbitrary on the three grouped modes. In particular each may couple the copies within its mode. Queries are chosen classically and adaptively. The price is deterministic worst-case depth, with unrestricted computation and no charge for describing the covectors.

For a tensor of format $n\times n\times m$, **full integral subrank** means that three integer linear maps take it to $\sum_{i=1}^n e_i\otimes e_i\otimes e_i$. On the power the target size is $n^a$. Write $D_a(p)$ for the minimum depth of a tree deciding this predicate on all $2^d$ worlds, or infinity if none exists. This is a separate optimization for each public task. A tree need not be obtainable effectively from $p$.

An $r$-c.e. set has a computable binary approximation starting at zero, converging to its indicator with at most $r$ changes per input. Completeness means membership in that class and computable many-one hardness for every set in it. This is the finite [Ershov hierarchy](https://link.springer.com/article/10.1007/s11229-023-04056-y).

**Theorem 1.** Fix $a\ge1$ and $k\ge0$ with $ak<d$.

1. For every tensor family just described, $\{p:D_a(p)>k\}$ is $2^{ak+1}$-c.e.
2. For each $d$ there is a single family attaining completeness at this level simultaneously for all such $a,k$. In this family each bit occurs in its own entry and $2p$ occupies one other entry. All other entries are fixed integers. Full integral subrank is independent of the positive power, even though the optimal depth depends on the power.
3. On a computably specified subfamily indexed by enumerating programs, let $m$ now denote the number of distinct natural numbers printed, capped at $2^d$. For all $a\ge1$ the exact price is

$$
 D_a=\left\lceil\frac{d-\min(d,\nu_2(m))}{a}\right\rceil,\qquad \nu_2(0)=\infty .
$$

Already this subfamily attains the completeness in part 2. For example with $d=5$ and $m=12$, full subrank requires three single-copy probes, two two-copy probes or one three-copy probe. For $m=13$ the corresponding costs are five, three and two.

## 2. Why the revision bound is uniform

All Boolean degrees below are in the unique multilinear representation over $\mathbb F_2$. Each observation has degree at most $a$, by expansion and the relations $x_i^2=x_i$. Any depth-$k$ tree computes a polynomial of degree at most $ak$. Sum the path indicators of its accepting leaves, using the query polynomial or one plus that polynomial at each step.

A nonzero polynomial function of degree at most $r\le d$ is supported on at least $2^{d-r}$ inputs. For a nonconstant function choose a variable with nonzero difference between its two restrictions. The difference has degree at most $r-1$ in $d-1$ variables. Wherever it is nonzero at least one of the two original values is nonzero. Induct from the constant case. Thus two distinct truth tables of depth at most $k$ differ in at least

$$
 L=2^{d-ak}
$$

positions. This is the minimum-distance argument for binary Reed–Muller codes.

For fixed $p$ enumerate integer triples of maps and mark each world as soon as a witness is found. The marked sets increase from the empty set to the true yes-set. At each stage test whether the current marked set has depth greater than $k$, by finite enumeration of binary covectors and trees. The approximation starts at zero and converges, because there are only finitely many worlds.

Among the marked sets having depth at most $k$, each strict increase adds at least $L$ worlds. Include the full cube as a last easy set if necessary. There are at most $2^d/L=2^{ak}$ gaps between consecutive distinct easy sets. Each gap permits at most two changes of the answer, proving part 1. The argument allows all linear functionals on the grouped power, and even any finite menu of binary observations of degree at most $a$ whose complete list is computable from the public input.

## 3. One tensor family implementing arbitrary enumerations

We give the construction to specify both the integral semantics and the observable coordinates. Let $E(p,x)$ be any computably enumerable predicate. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://isa-afp.org/entries/DPRM_Theorem.html) and four squares, there is an integer polynomial $P$ such that $E(p,x)$ is equivalent to $P(p,x,y)=0$ for some integer tuple $y$. Introduce variables $h,z_1,\ldots,z_d,w$ and require

$$
 2h-2p=0,\qquad z_i-x_i=0,\qquad
 P(h,z,y)(2w-1)(3w-1)=0.
$$

Over the integers this is equivalent to $E(p,x)$. Over a nonzero local ring, take $h=p,z=x$ and invert whichever of $2,3$ is a unit for $w$. Over a finite commutative ring solve on each local factor. Name the intermediate values of the last equation to obtain a quadratic system, leaving the first $d+1$ equations intact. None of its other coefficients depends on $p,x$.

### A matrix space with a compulsory column

For each variable and each equation of the quadratic system take a separate pair of indices. Denote their union by $I$, the mate of $i$ by $i^*$, and the first index for variable $j$ by $r_j$. Use coordinates $\{0\}\sqcup I\sqcup\bar I$ on each side, of total size $n$. Specify a matrix space by the following linear rules.

* Outside the core $\{0\}\sqcup I$ only the positions $(i,\bar i)$ and $(\bar i,i)$ are allowed. Each is free.
* The core $M$ is symmetric with $M_{0i}=M_{0i^*}$ and $M_{ii}=M_{ii^*}=M_{i^*i^*}$. For equation pairs $M_{0i}=0$.
* For each equation $f=0$, set the common value of its pair block equal to the linear form obtained from $f$ by replacing $1,Y_j,Y_jY_l$ with $M_{00},M_{0r_j},M_{r_jr_l}$, respectively. Here $Y$ lists all variables, including intermediate values.

The unspecified coordinates, one per equality class, freely parametrize this space over every ring. Take as slices the matrices obtained by setting one such coordinate to one and the others to zero. Call the tensor before the final basis changes $T$. A solution $Y$ gives the vector $v$ equal to one at zero, to $Y_j$ on both members of the corresponding pair, and to zero elsewhere. Then $vv^t$ belongs to the space. Together with the $n-1$ auxiliary matrix units it supplies $n$ outer products whose left and right vectors each form a basis. Expanding these products in the slices and taking inverse bases gives the full restriction, hence one at every power.

For necessity over the integers we prove more. Suppose $T\otimes S$ has full subrank $nb$ for some integral tensor $S$ of format $b\times b\times c$, $b\ge1$. This includes every power by choosing the remaining factors for $S$, or the scalar one for a single copy. Let $A,B$ be the first two square restriction maps and $N_j$ the slice combinations given by the third map. Then $A N_j B^t=E_{jj}$. Summing and taking determinants shows $A,B$ are unimodular. Thus $N_j=u_jv_j^t$ for the paired columns of two unimodular bases.

Suppress the column number. The vectors now have blocks $u_i,v_i$ of length $b$. All matrix-space equations above hold on the blocks $u_i v_j^t$, with symmetry exchanging outer indices alone. Over the rationals select $b$ columns independent in the left block row $\bar i$. In each, the right vector is supported only at $i$ by the support rule. The left vector has no other auxiliary block. Core symmetry forces its core to be supported at $i$ alone and $M_{ii}=M_{ii^*}$ kills this last block. Thus the selected columns are supported precisely on $(\bar i,i)$. Reversing the sides gives $b$ more supported on $(i,\bar i)$. All classes for all $i$ are disjoint.

The remaining $b$ columns have zeroth blocks forming unimodular bases on both sides, by factoring the two integral determinants in block triangular form. In each such column the auxiliary blocks vanish by the forbidden positions against zero. Symmetry gives

$$
 u_i v_0^t=u_0 v_i^t .
$$

Choose an integral functional taking $u_0$ to one, possible by unimodularity. Applying it gives $v_i=\lambda_i v_0$ with $\lambda_i$ integral, and then $u_i=\lambda_i u_0$. All core rules reduce to scalar equations by canceling the nonzero matrix $u_0v_0^t$. The scalars at variable pairs solve the original system over the integers. This proves power independence without passing from a rational solution to an integral one.

### The probes see every low-degree polynomial

All variable entries occur in the slice for $M_{00}$. In that slice the equation blocks for the first $d+1$ equations are respectively $-2p$ and $-x_i$ times the two-by-two all-ones matrix. On each such pair subtract its first coordinate from its second on both legs. Negate the corresponding first row on the left leg. These fixed unimodular changes concentrate each parameter in one entry with positive sign. The submatrix on index zero and the selected first indices is now

$$
 \operatorname{diag}(1,2p,x_1,\ldots,x_d).
$$

The off-diagonal entries here were zero in this slice by the free-coordinate choices and the constraints on equation pairs. Denote the resulting tensor by $T_p(x)$. Its whole reduction modulo two is independent of $p$.

On the grouped power select this slice in every copy, and use only the indices for $1,x_1,\ldots,x_d$. The resulting matrix is diagonal with all length-$a$ products of those symbols. Take the right covector to have all ones on these strings and the left covector to select one representative per desired monomial, padding shorter monomials by ones. Thus **a single rank-one contraction realizes every binary polynomial of degree at most $a$**. Combined with the upper degree bound this identifies the entire probe menu as functions on the hidden worlds.

## 4. Thresholds attain the bound

Take $E(p,x)$ to mean that program $p$ eventually prints the integer represented by the $d$ bits of $x$. A computable transformation of programs prints $0,1,2,\ldots$ in order, one new value each time its input program emits a previously unseen natural number. For these transformed indices the yes-set consists of exactly the first $m$ worlds in binary order.

For $0<m<2^d$ discard the last $\nu_2(m)$ bits. The comparison is now with an odd threshold on $s=d-\nu_2(m)$ bits. Its multilinear polynomial has degree exactly $s$. Indeed the sum modulo two of its values is one, and summing each monomial over the cube kills every monomial except the product of all $s$ bits. Therefore at least $\lceil s/a\rceil$ probes are necessary.

Compare the retained number to the threshold in blocks of at most $a$ bits, starting with the **least significant** block. Keep one bit recording strict inequality for the suffix processed so far. At the next block the new comparison is decided by that block if unequal, and by the previous bit if equal. With the previous bit known this is a Boolean function on at most $a$ bits and hence one permitted probe. This proves the formula, including the constant cases by using zero probes.

Consequently $D_a>k$ holds exactly when $L$ does not divide $m$. To reduce an arbitrary $2^{ak+1}$-c.e. set, on a given input run its approximation. At change $2j+1$ print enough fresh numbers to bring the count to $jL+1$. At change $2j+2$ bring it to $(j+1)L$. Because $L\ge2$, counts increase and never exceed $2^d$. At stabilization the count is a nonmultiple of $L$ exactly for a positive input. The program index and its threshold transformation are computable from the input. This proves Theorem 1.

## 5. Mixed powers, prices and adversarial erasures

The same classification holds if each node chooses its own positive power $a$ from a fixed nonempty finite menu. Charge $c_a\ge1$ integer units for the probe, including a probe whose answer is erased. Fix a total budget $B\ge0$ on each branch. An adversary may mark up to $t$ answers as erased. The target question is full integral subrank of the original tensor. Our constructed family has the same target at every power.

Define $r(B,t)$ by a recursion with maximum zero when no choice is affordable,

$$
\begin{aligned}
 r(B,0)&=\max_{c_a\le B}\big(a+r(B-c_a,0)\big),\\
 r(B,t)&=\max_{c_a\le B}\min\big\{a+r(B-c_a,t),\ r(B-c_a,t-1)\big\}
 \qquad(t>0).
\end{aligned}
$$

**Theorem 2.** When $r(B,t)<d$, insufficiency of budget $B$ is $2^{r(B,t)+1}$-c.e. for every computable affine family, and complete at this level for the same threshold family. For all budgets the threshold task fits exactly when

$$
 d-\min(d,\nu_2(m))\le r(B,t).
$$

**Proof.** On any promised subset of worlds a successful tree computes a function agreeing there with some polynomial of degree at most $r(B,t)$. Induct on $B$. The assertion for a leaf follows from constancy. If the first query has power $a$ and polynomial $q$, the two ordinary child trees give polynomials $f_0,f_1$ on their respective promises. The function $(1+q)f_0+qf_1$ works on the entire current promise. If an erasure remains possible, the erased child also works on that entire promise. Taking the smaller degree bound, then maximizing over the first choice, gives the recursion. Finite enumeration of candidate trees includes all legal erasure patterns. The distance argument of Section 2 therefore applies with $ak$ replaced by $r(B,t)$.

Conversely the recursion is exactly the guaranteed sum of the powers of unerased answers in a scheduling problem. A maximizing first choice guarantees this sum by induction, branching only on whether an erasure occurred. Use each power $a$ to process up to $a$ more suffix bits in the comparison of Section 4. On erasure leave the comparison bit and position unchanged. Thus a threshold fits whenever its degree is at most $r(B,t)$. The same alternating-count construction with $L=2^{d-r(B,t)}$ proves completeness. $\square$

**A strict gain from adapting just the powers.** For one power at unit price the recursion gives $a\max(B-t,0)$. If instead one must announce the sequence of powers in advance but can still adapt the covectors, replace $r(B,t)$ throughout Theorem 2 by the maximum, over affordable lists, of the sum after deleting the $t$ largest powers (or the entire list if shorter). The adversary may fix those erasures in advance for the degree bound, and suffix comparison again attains it.

Take powers $1,3,5$ at prices $1,2,3$ respectively, budget $5$ and one erasure. A fixed list guarantees at most $4$. If it includes power five, erase that probe and at most three units of degree remain. Otherwise two power-three probes and a single power-one probe attain the maximum, as is seen by counting how many power-three probes occur. An adaptive schedule starts with power three. On erasure spend the remaining budget on power five. On success buy three power-one probes, of which at least two succeed. Thus the guarantee is at least $5$, and the recursion gives equality since the three first choices give $4,5,3$ respectively. For a five-bit odd threshold only the adaptive power schedule succeeds. For $d\ge6$ the two budget questions on threshold programs are respectively complete at the $32$-change and $64$-change levels.

## 6. The other budgets and an unbounded hierarchy

For arbitrary enumerations the answer beyond $ak<d$ need not follow the threshold formula. There is an exact finite recurrence for every $d,a,k$. Write $H(U)$ for the bit saying that the indicator of a subset $U$ of the cube has depth greater than $k$ with the full degree-$a$ probe menu. It is computable by finite search. Set $R(\varnothing)=0$ and

$$
 R(U)=\max_{x\in U}
 \left(R(U\setminus\{x\})+
 \left|H(U)-H(U\setminus\{x\})\right|\right).
$$

For the family of all enumerating programs the exact level is $R(\{0,1\}^d)$. If it vanishes the language is empty. Otherwise the language is complete for that many changes. Indeed the recurrence maximizes alternations on chains adding single worlds. Enumerating the true worlds one at a time gives the upper bound. For hardness fix a maximizing chain and, at each change of a given approximation, enumerate up to the next switch along that chain. No efficiency of this finite search is assumed.

**Beyond the degree bound.** Suppose $ak\ge d$. Although every threshold is easy, the level for arbitrary programs is at least $2^{d-s+1}$ for any $1\le s\le d$ satisfying

$$
 (2^k-1)\sum_{i=0}^{\min(a,s)}\binom si+2^k<2^s.
$$

The left side counts bits sufficient to specify a complete depth-$k$ tree on $s$ variables, writing a polynomial at every internal node and a bit at every leaf. Padding shorter trees is allowed. Thus some Boolean table on $s$ bits is hard. Traverse the cube by consecutive blocks of $2^s$ worlds with a common prefix. Within each block add first the positive set of that hard table on the suffix, then the rest. At block boundaries the marked set is a threshold, hence easy. At the intermediate stage it is hard because fixing the prefix would give a tree for the hard table without increasing polynomial degree. This gives at least two changes per block.

For example take $a=2$, $d=2k$, and $s=k+\lceil 2\log_2(2k)\rceil+1$ for sufficiently large $k$. Then $s\le2k$ and the inequality holds since $2^{s-k}\ge 8k^2$ and $2+s+\binom{s}{2}<8k^2$. The revision level is at least $2^k/(8k^2)$ even when the naive degree bound no longer rules out any truth table.

Finally allow $d$ to vary and use just **one** probe, with $a=d-1$ for $d\ge2$. On threshold programs, the question whether one probe is insufficient is complete for sets having a computable input-dependent bound on changes, the $\omega$-c.e. sets. The upper bound is $2^d$. Given such an approximation with bound $B(z)$, choose $d$ effectively with $2^d\ge B(z)$ and print one fresh number per change. Now $L=2$, so the final parity is precisely the desired answer. The tensor family is effective in $d$ by using a single universal polynomial on program indices and the integer represented by the bits, introducing the latter by one linear equation.

These results concern optimal information cost. They do not supply a uniform method to compute optimal trees, or a time bound on evaluating a probe on a large tensor power.
