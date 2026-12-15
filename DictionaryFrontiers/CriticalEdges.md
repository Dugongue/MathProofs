# A single edge critical for rational Shannon capacity

The Petersen example extends to arbitrarily large denominators. In each family there is an entire orbit of individual edge additions, each of which strictly decreases capacity while leaving the independence number unchanged. This permits a dynamic test at every sufficiently large nonintegral rational threshold of any fixed denominator.

Use the notation and the positive semidefinite bound from [Dynamic Shannon capacity](Capacity.md). For $k\ge2$ put

$$
v=2k+1,\qquad A=\binom{2k}{k-1},\qquad \tau=\frac{2k+1}{k},\qquad M=\binom{2k+1}k=A\tau .
$$

Let $P$ be the Kneser graph of $k$-subsets of $[v]$, adjacent for disjointness. Write $D=\overline P$. Take $1\le b\le k-1$ and $s\ge0$ integral.

**Theorem.** The disjoint union $G$ of one $P$, $b$ copies of $D$ and $s$ isolated vertices satisfies

$$
\alpha(G)=A+2b+s,\qquad
\Theta(G)=A+b\tau+s.
$$

No finite power attains the capacity. Adding **any one** missing edge inside any one $D$ leaves $\alpha$ unchanged and decreases $\Theta$ by at least some $\delta_k>0$ depending only on $k$. In particular every reduced rational $a/k$ with $a/k\ge A+2k$ occurs as the high value of such a one-edge pair.

## A certificate for the Kneser graph

Let $B$ be the adjacency matrix of $P$. Its least eigenvalue is at least $-k$. To see this, filter functions on the $k$-sets by the span of $f_S(X)=1_{S\subseteq X}$ for $|S|\le j$, $j=0,\ldots,k$. The filtration ends in all functions. For $|S|=j$,

$$
(B f_S)(X)=(k+1-j)1_{S\cap X=\varnothing}
=(k+1-j)\sum_{T\subseteq S}(-1)^{|T|} f_T(X).
$$

Indeed there are $k+1$ points outside $X$, of which all but one must be selected. Hence on the successive quotients the action is scalar $(-1)^j(k+1-j)$. This proves the eigenvalue bound.

Thus $I+B/k$ is positive semidefinite, with constant row sum $\tau$. Multiplication by $A=M/\tau$ dominates the all-ones matrix in positive semidefinite order. This certifies capacity at most $A$, and the star of sets containing one fixed point attains $A$.

## Rigidity of the complementary certificate

Use the vector maximization in the [rational threshold proof](Capacity.md) for $D$. Write $z_E$ for the vectors, with $\sum_E\|z_E\|^2=1$ and distinct intersecting labels orthogonal. Put $s_i=\sum_{E\ni i}z_E$. Then

$$
\sum_i\|s_i\|^2=k,\qquad \sum_i s_i=k\sum_E z_E.
$$

Cauchy–Schwarz gives $\|\sum_E z_E\|^2\le\tau$, with equality only if every $s_i$ is equal. We show the entire maximizing Gram matrix is forced whenever equality holds.

Fix $E$ and write $C=[v]\setminus E$. It has $k+1$ elements. For $j\in C$ put $a_j=\langle z_E,z_{C\setminus\{j\}}\rangle$. For $i\in E$ we have $\langle z_E,s_i\rangle=\|z_E\|^2$. Equality of the sums therefore gives

$$
\sum_{j\in C\setminus\{i\}}a_j=\|z_E\|^2\qquad(i\in C).
$$

Subtraction and substitution give $a_j=\|z_E\|^2/k$ for every $j$. By symmetry norms agree on disjoint pairs. The disjointness graph is connected, since two $k$-sets differing by one exchange have a common disjoint $k$-set and exchanges connect all sets. Consequently every squared norm is $1/M$. The only possible Gram matrix is $(I+B/k)/M$, which indeed attains the bound by the preceding spectral proof.

Adding any missing edge imposes a zero where the unique optimizer has $1/(kM)$. Compactness of the trace-one positive semidefinite feasible set gives a strict drop $\delta_k>0$, common to every such edge by permutations. The ordinary independence number of $D$ is two, since at most two $k$-sets are pairwise disjoint and many such pairs exist. It stays two after the edit.

## Attainment in the limit

The certificates add under disjoint union, giving the desired upper bound and the strict decrease after editing. To match the upper bound before editing, first omit the isolated vertices. For a component pattern of length $j$ with $i\le j/2$ positions of type $D$, pair each of these with a different $P$ position. Repeating a label on the two positions gives a code of size $M$ by complementarity. Use a star on all remaining positions. Distinct component patterns are distinguished, including which copy of $D$ occurs. Thus

$$
\alpha_j\ge \sum_{i\le j/2}\binom ji b^i M^i A^{j-2i}
=(A+b\tau)^j\Pr\left\{\operatorname{Bin}\left(j,\frac{b\tau}{A+b\tau}\right)\le j/2\right\}.
$$

Here $b\tau\le(k-1)(2+1/k)<2k\le A$, so the probability tends to one. Isolated vertices add $s$ to capacity by the same component-pattern argument. Explicitly the lower bound is the binomial sum of $\binom ji s^{j-i}$ times the code size at length $i$ for the original union. The preceding probability is bounded below by a positive constant uniformly in $i$, so this sum is at least a constant times $(A+b\tau+s)^j$.

The independence count follows by addition. Since $0<b<k$, no positive integral power of the displayed rational capacity is an integer. For a prescribed reduced $a/k$ choose $b$ to be the residue of $a$ modulo $k$ in $1,\ldots,k-1$, then $s=\lfloor a/k\rfloor-A-2b$ is nonnegative under the assumed bound. This proves the theorem.

## Dynamic consequence

For each fixed threshold above, take the complements of the one-edge pair. Use the clone construction at the end of [the companion proof](Capacity.md), choosing the two inactive images in the $P$ component at distinct intersecting labels. They are adjacent in the distinguishing graph and both see every label in the edited $D$ component. The same maps therefore work. Add one isolated vertex to the distinguishing template before cloning to give diameter two in the maintained graph. This leaves every code size unchanged.

At query times exactly two independence sequences are possible and their first terms agree. At intermediate edits the first term stays fixed. A constant number of edits, depending on the fixed threshold, suffices per test. The [dictionary argument](Dynamic.md) now gives the $\Omega(N\log\log\log N)$ deterministic probe lower bound on $O(N)$ operations with linear storage. This statement takes the threshold as fixed before $N$ grows.
