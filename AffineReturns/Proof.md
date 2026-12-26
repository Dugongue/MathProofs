# Frequent misses of nonlinear images outside small sets of translating centers

## 1. Results

Let $v_i>0$, $v_{i+1}\le q v_i$ for a fixed $0<q<1$. There is no lower ratio bound. Use the maximum norm in $\mathbb R^d$. At index $i$ allow a finite list of displacements of the form

$$
 v_i^\ell u,\qquad 1\le\ell\le D,\qquad R^{-1}\le\|u\|\le R,
$$

with $D\ge1,R\ge2$ integers. The positive integer exponent and the vector may change at every entry. A row is missed at $x$ if **none** of its displacements sends $x$ into $E$. All logarithms are natural.

**Theorem 1.** For any $0<\eta<1$ and $g(n)\ge0$ with $g(n)=o(n)$, there is one compact $E\subset[0,1]^d$ of volume greater than $1-\eta$ with the following property. For every fixed $R,D,K$, there are arbitrarily large common window lengths $n_j$ such that for every sequence of lists of size at most $K$, at least $g(n_j)$ rows are missed in

$$
 n_j<i\le2n_j
$$

at every $x\in\mathbb R^d$ outside an exceptional set, for all sufficiently large $j$ depending on $x$. The exceptional set has zero Hausdorff measure for each gauge $(\log(1/r))^{-1-\epsilon}$ near zero, $\epsilon>0$. In particular its Hausdorff dimension is zero. The window lengths can be drawn from any prescribed unbounded set of positive integers.

The lists may be chosen after $E$ and the window lengths. They are shared by all centers. The exceptional set can depend on the lists. At a missed row no choice of an entry, even depending on the center, works.

For example, for any infinite bounded subset of the line, choose a one-sided subsequence $a_*+\sigma v_i$ at an accumulation point with $\sigma\in\{1,-1\}$ and $q=1/2$. For **any finite menu of nonconstant real analytic germs** from the line to $\mathbb R^d$ at $a_*$, take the displacements

$$
 f(a_*+\sigma v_i)-f(a_*).
$$

Each has norm comparable to $v_i^\ell$ eventually, by the first nonzero vector Taylor coefficient of positive order. Thus one set works for all such menus, including mixtures of different orders of vanishing. In particular for each nonzero real slope, the dimension conclusion on missed rows holds for the translates of its dilated sequence.

The sublinear rate is sharp in this formulation. Even with just one choice $v_i e_1$, no fixed positive fraction is possible eventually on common windows for almost every $x\in E$ of a positive-volume compact set. Indeed the integral over $E$ of the missed fraction tends to zero by translation continuity in measure, contradicting such a bound by Fatou's lemma.

**Theorem 2.** For a prescribed integer bound $K(n)\ge1$ with

$$
 K(n)=o\big(\log n/\log\log\log n\big),
$$

one can require the following at $n_j=\lceil\exp(\exp(\sqrt j))\rceil$, with lists of size at most $K(n_j)$ in that window. At least $n_j^{1-o(1)}$ rows are missed eventually outside an exceptional set with the same gauge bound as above. For each fixed $\epsilon>0$, the centers with fewer than $n_j^{1-\epsilon}$ missed rows for **all sufficiently large** $j$ form a set of packing dimension zero. More precisely, if the condition is imposed from a fixed stage onward, those centers can be covered by

$$
 (\log(1/r))^{1+o(1)}
$$

cubes of side $r$ as $r\downarrow0$, uniformly over the lists.

Countably many requests in a fixed target dimension can use one $E$ by dividing the budget. This includes all integer parameters. The bounds leave open the possibility of exceptional centers, hence do not settle the unrestricted Erdős similarity conjecture.

For background see [the reverse frequency construction for sumsets](https://hexagonmath.org/2612.05234v1) and [Kovač's logarithmic gap criterion](https://hexagonmath.org/pdf/2610.00176v1). Compare *Uniform logarithmic bounds for all sets of translating centers* on exact fits, *Sharp counts of missing blocks for families of contracting trajectories* on sublinear rates, and *Growing menus of nonlinear images under an average logarithmic gap bound*. Here the probes can be arbitrarily sparse. To handle mixtures of powers we select rows by a graph on their scales, then count simultaneous hits even when the frequency tests for distinct rows interleave.

## 2. A circle test in vector directions

Use the unit circle and put $0<p<1/20$. For fixed $d,R$ and arbitrary $K\ge1$ set

$$
 Q=\left\lceil(C_{d,R}/p)^{4K}\right\rceil ,
$$

where the constant is sufficiently large. There is an open circle set $B$ of length less than $p$ with the following property. Given any $K$ phases $\gamma_l$ and any speeds $u_l$ as in Section 1, some digit $a\in\{0,\ldots,Q-1\}^d$ satisfies

$$
 \operatorname{dist}\big(\gamma_l+\langle a,u_l\rangle/Q,\ \mathbb T\setminus B\big)>1/Q
 \quad(1\le l\le K). \tag{2}
$$

Choose $e\in\{1,\ldots,4K\}^d$ with $|\langle e,u_l\rangle|\ge1/(4R)$ for each $l$. For each speed, fixing all coordinates but a largest one in absolute speed leaves at most one forbidden value, so a union bound suffices.

For fixed data try digits $16R j e$ with $0\le j\le\lfloor Q/(256d R^2K)\rfloor$. They are in the cube of digits. Each phase moves monotonically through distance at most $1/4$ with steps of magnitude at least $4/Q$. Mark the $Q$ equal half-open circle cells independently with probability $p/40$ and use the open $3/Q$ neighborhoods of the marks for $B$. Each cell is used in at most $K$ trials, each trial uses at most $K$ cells, so at least $Q/(256 d R^2 K^3)$ trials with disjoint cell lists can be chosen greedily. The chance no trial has all cells marked is at most

$$
 \exp\left(-\frac{Q(p/40)^K}{256dR^2K^3}\right).
$$

Take a net of the data of mesh $1/(10(d+1)Q)$ in maximum distance with admissible representatives. Its cardinality is at most $(C'_{d,R}Q)^{(d+1)K}$. The union bound gives failure probability below $1/2$ by increasing $C_{d,R}$, since $Q(p/40)^K$ grows exponentially in $K\log(C_{d,R}/p)$ whereas $K^4\log(C'_{d,R}Q)$ grows only polynomially in that quantity. The expected length is at most $7p/40$. This proves existence, as net errors change each phase by less than $1/Q$.

## 3. One window

Put $K=K(n)$ or a constant, and work along stages at which $Q=n^{o(1)}$. Every estimate is for sufficiently late stages. Consider all $D$ scales $v_i^\ell$ in each of the $n$ rows of the window, and put $A_0=1000dRQ$. Within a row consecutive scales differ by factors at least $A_0$ eventually since $v_i$ decays at least geometrically.

Join two distinct rows by an edge if some ratio of their scales belongs to $[1/A_0,A_0]$. The degree is at most

$$
 D^2\left(1+\frac{2\log A_0}{|\log q|}\right),
$$

by counting a geometrically decreasing sequence in each such range. Greedy selection gives $m\ge c_0 n/\log Q$ independent rows with $c_0>0$ depending only on $q,d,D,R$. Sort their $J=Dm$ scales into one decreasing list $V_1,\ldots,V_J$. Successive ratios are at most $1/A_0$. Place the corresponding speed vectors in lists $u_{jl}$ at these slots. Fill to $K$ entries by repetition or by admissible dummies if a slot was empty. Hitting all entries at all $D$ slots of a row with the deletion is sufficient to miss that row.

Set

$$
 s=m Q^{-dD},\qquad
 c_1=\min\{1/(1000d),|\log q|/2\},\qquad
 M=\lceil e^{c_1 s}\rceil .
$$

Thus $s=n^{1-o(1)}$. Use the $2^d$ grids of cubes of side $1/M$ obtained by choosing either zero or half a mesh as origin in each coordinate. In every grid keep all cubes meeting $[-1,2]^d$, at most $(5M)^d$ cubes. Every point of $[-1,2]^d$ has distance at least $1/(4M)$ from the grid faces for some such grid. Since $R V_1\le R v_1 q^n<1/(4M)$ eventually, its selected probes stay inside the corresponding open cube.

Work first in one grid. In each cube independently choose $J$ independent uniform vector digits $a_j\in\{0,\ldots,Q-1\}^d$ and use the vector frequency

$$
 F=\sum_{j=1}^J \frac{a_j}{Q V_j}.
$$

Call a cube good for a list system if, for every phase $\gamma$, there are at least $s/2$ selected rows for which every slot $j$ of the row satisfies

$$
 \gamma+ V_j\langle F,u_{jl}\rangle\in B\qquad(1\le l\le K).
$$

First fix the lists and phase. At slot $j$ omit the terms of $F$ with index below $j$. The change of each phase is bounded by $dR/(A_0-1)<1/(100Q)$. Reveal the digits in decreasing order. Given those already seen, the truncated phases satisfy (2)'s margin simultaneously with probability at least $Q^{-d}$, by applying the circle test to the remaining choice of $a_j$.

The successful slots dominate independent Bernoulli variables of parameter $Q^{-d}$. Indeed one can use a fresh independent uniform variable in $[0,1)$ to choose each digit, listing successful choices first given the previous history. This retains the law and makes every value below $Q^{-d}$ a success. Consequently the number of rows successful in **all** their slots dominates a binomial variable with parameters $m,Q^{-dD}$, since the groups of slots are disjoint. This works regardless of interleaving. The probability of fewer than $s/2$ such rows is at most $e^{-s/8}$ by the Chernoff bound.

Take a phase net of $20Q$ equally spaced values. For the speeds, record all the following scalars modulo one, in $W=100d Q^2J$ equal bins,

$$
 \frac{V_j (u_{jl})_h}{Q V_k}
 \quad (j\le k\le J,\ 1\le l\le K,\ 1\le h\le d).
$$

Take one realized list system per occupied record, at most $W^{dKJ^2}$ in total. Each truncated phase changes by at most $dJQ/W=1/(100Q)$ within a record because the digit components are integers below $Q$. Thus success with the stated margin on the net gives goodness throughout that record, including the phase error and the previously omitted terms.

For each representative the chance of failure of its net test in a cube is at most $20Q e^{-s/8}\le e^{-s/10}$. Put

$$
 H=\left\lceil100 d K J^2\log W/s\right\rceil=n^{1+o(1)} .
$$

By independence between cubes the probability some representative fails in at least $H$ cubes is at most

$$
 W^{dKJ^2} (5M)^{dH} e^{-Hs/10}<1 ,
$$

since $d\log(5M)\le s/100$ eventually. Fix successful digits. Inside each cube delete those interior points $y$ with $\langle F,y\rangle+\theta\bmod1\in B$. Choose one common $\theta$ by averaging, making the additional cost less than $p$. This leaves a compact set. Take these relative open deletions on the unit cube for each grid, with total cost at most $2^d p$.

At a center $x\in[-1,2]^d$ use the grid giving the indicated distance to the faces. In a good cube the phase $\gamma=\langle F,x\rangle+\theta$ gives at least $s/2$ missed rows. Each tested point is either outside the unit cube or deleted. Outside $[-1,2]^d$ the selected probes miss automatically. Thus even without requiring $x$ to belong to the remaining set, the centers with fewer than $s/2$ misses are covered by $2^d H$ cubes of side $1/M$, for every choice of lists.

## 4. Summation and covering

For each request take $p_j=\delta/(j+1)^2$ with $\delta>0$ sufficiently small. Use the compact intersection over the stages and requests, choosing budgets with total loss below $\eta$. All missed-row estimates persist.

In Theorem 1 choose $n_j\ge e^j$ increasing so large that $g(n_j)\le c_0 n_j Q_j^{-dD}/(2\log Q_j)$, with $Q_j$ given by Section 2 at $p_j$. This is possible even in the prescribed unbounded set. Then $Q_j=n_j^{o(1)}$ and $g(n_j)\le s_j/2$. In Theorem 2 use the displayed $n_j$ of its statement. Again $Q_j=n_j^{o(1)}$ because $\log Q_j=O_{d,R,\delta}(K(n_j)\log j)=o(\log n_j)$.

Fix the lists. The centers failing at infinitely many windows are covered, for every late starting index, by the bad cubes from that index onward. With gauge $h(r)=(\log(1/r))^{-1-\epsilon}$ the per-stage cost is at most

$$
 2^d H_j h(1/M_j)=n_j^{-\epsilon+o(1)} ,
$$

summable in both cases. This proves the gauge assertions.

Finally suppose in Theorem 2 that fewer than $n_j^{1-\epsilon}$ rows are missed at every stage from a fixed index onward. Since $s_j=n_j^{1-o(1)}$, the centers in question are in the bad cubes at **each** sufficiently late stage. Choose the first such late $j$ with $1/M_j\le r$. Then

$$
 \log(1/r)>\log M_{j-1}\ge n_{j-1}^{1-o(1)},\qquad
 \log n_j/\log n_{j-1}\longrightarrow1 .
$$

Thus $2^d H_j\le(\log(1/r))^{1+o(1)}$. This gives upper box dimension zero from each fixed starting stage, hence packing dimension zero for their countable union.

