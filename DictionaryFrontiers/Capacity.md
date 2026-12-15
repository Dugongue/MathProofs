# Dynamic Shannon capacity with a fixed independence prefix

For a finite graph $G$, write $\alpha_j(G)=\alpha(G^{\boxtimes j})$, $a_j(G)=\alpha_j(G)^{1/j}$ and $\Theta(G)=\sup_{j\ge1}a_j(G)$. A code of length $j$ is a family of words in which each distinct pair has a position occupied by two distinct nonadjacent vertices. Then $\alpha_j$ is the largest code size. We work mostly with the complement $H=\overline G$, whose edges are precisely the distinguishing pairs. A homomorphism $H\to H'$ carries codes injectively to codes, coordinate by coordinate. In particular, homomorphisms in both directions preserve the entire independence sequence.

## A two-value promise

**Theorem.** Let $N$ be large, and let $L$ be any sufficiently large integer with $L\le \frac12\log_2 N$. There is a family of graphs on $n=\Theta(N)$ fixed vertices and an integer

$$
k=\left\lfloor\frac{\sqrt L}{100\log_2 L}\right\rfloor-1
$$

with the following properties.

* Every graph is connected of diameter two. For one fixed integer $T$, every graph has $\alpha_j=T^j$ through $j=k$.
* Over all permitted states, including intermediate edits, there are only two possible full independence sequences. Their Shannon capacities differ by a factor greater than $1+2^{-4L}$.
* Even deciding which capacity holds requires $\Omega(N\log\log\log N)$ probes on some $O(N)$ operations for deterministic structures using $O(N)$ words of $\Theta(\log N)$ bits. Preprocessing of the fixed initial graph is free. Only $O(N)$ pairs ever change relative to that graph. The query asks for a single global bit.

The conclusion also holds for deletion-only updates and sensitivity queries asking for the capacity class after two specified hypothetical edge deletions. In the fully dynamic version each sensitivity query uses two deletions, one global test and two restorations.

Taking $L=\lfloor\frac12\log_2 N\rfloor$ hides the answer through $\Omega(\sqrt{\log n}/\log\log n)$ powers. For any fixed required prefix we can instead fix $L$ independent of $N$, giving a constant relative gap. A separate version with the same parameters distinguishes two values of $\alpha_{k+1}$ directly, with all preceding powers held fixed.

## A finite construction

Put $m=k+1$. By the prime number theorem choose $m$ distinct primes $p_1,\ldots,p_m$ strictly between $\sqrt L$ and $2\sqrt L$. Use $m$ channels, each with vertices the binary words of length $L$. In the graph $F$ there are no edges between channels. Two distinct words in channel $i$ are adjacent if their Hamming distance is divisible by some $p_s$ with $s\ne i$. Add two isolated vertices $a,b$ to $F$.

For $j\le k$, partition a code by the sequence of channels, treating $a,b$ as two additional singleton channels. Each class omits some ordinary channel $s$. Over $\mathbb F_{p_s}$ use the matrix with entries $1-d(x,y)^{p_s-1}$ in each ordinary channel used, where $d$ denotes Hamming distance. This matrix has diagonal one and is zero on distinct nonadjacent pairs. For fixed $y$, the distance is affine in the binary coordinates of $x$. The rank is at most

$$
R=(L+h)^h,\qquad h=\lceil 2\sqrt L\rceil,
$$

by counting monomials of degree at most $h$. For singleton channels take the one-by-one identity. The tensor product of the $j$ matrices restricts to the identity on the code class, so $\alpha_j(F)\le ((m+2)R)^j$.

In contrast, at length $m$ repeat the same binary word in each of the $m$ ordinary channels, in order. A nonzero distance at most $L$ cannot be divisible by two primes larger than $\sqrt L$. If it has one such divisor among the chosen primes, the channel omitting that divisor distinguishes the pair. Otherwise every channel does. Thus $\alpha_m(F)\ge 2^L$.

Let $T=2k(m+2)R$ and join $F$ completely to an independent set of size $T$. To check the short powers, fix a pure word $z$ from the independent set. A codeword using $F$ in positions $A$ is compatible with $z$ if it agrees with $z$ outside $A$. Give it weight $T^{-|A|}$ when compatible. If $z$ occurs in the code then only $z$ is compatible. Otherwise the total compatible weight for $j\le k$ is at most

$$
\sum_{r=1}^j\binom jr\frac{\alpha_r(F)}{T^r}
\le (1+1/(2k))^k-1<1 .
$$

Indeed the compatible words with fixed $A$ project to a code on $A$. Summing over $z$ counts each codeword once. The upper bound $T^j$ is attained by the pure words. Meanwhile $a_m\ge 2^{L/m}>2T$ for large $L$, since $\log_2 T\le 4\sqrt L\log_2 L$ eventually.

## One edge and two controls

Pass to the complement. Keep the separate clique $K_T$ fixed. In the other component keep $a,b$ joined to each other and to every ordinary vertex. Initially give the ordinary vertices no edges. The resulting graph is $T$-colorable and contains $K_T$, so its complement has capacity $T$ by homomorphisms. Add the remaining complement edges of the construction one at a time. Every intermediate graph still has the same first $k$ code sizes by inclusion between the endpoints.

There are at most $(m2^L)^2\le2^{3L}$ steps. The product of successive capacity ratios exceeds two. Hence some single edge $uv$ increases capacity by a factor greater than $1+2^{-4L}$, since $(1+2^{-4L})^{2^{3L}}<2$. Denote the consecutive distinguishing graphs by $H_0,H_1=H_0+uv$. Here and below capacity of a distinguishing graph means capacity of its complement. The choice is existential and may depend on $L$. For the finite version use the same argument with $a_m$ in place of capacity. This second choice can be made by finite enumeration and need not be the same edge.

Keep $H_0$ intact. For $p=2^{\lceil\log_2 N\rceil}$ add two independent classes $u_1,\ldots,u_p$ and $v_1,\ldots,v_p$. Each $u_i$ has precisely the old neighbors of $u$ except $b$, and each $v_j$ those of $v$ except $a$. Put a cross edge $u_i v_j$ for each stored dictionary key $(i,j)$. A test activates $u_i$ by adding $u_i b$ and $v_j$ by adding $v_j a$. At most one vertex on either side is active. No added vertex meets $K_T$.

Map every inactive $u$-vertex to $b$, every inactive $v$-vertex to $a$, and the active ones to $u,v$ respectively. Fix the original vertices. This preserves every edge into $H_0$ unless both selected vertices are active and joined. Indeed $a,b$ see each other and every ordinary vertex, and no inactive vertex sees its own image. In the exceptional case the map goes into $H_1$, which also occurs as an induced subgraph by replacing $u,v$ by the active pair. In all other cases the original $H_0$ gives the reverse inclusion. This proves the full two-sequence assertion. Taking complements gives diameter two because the independent set of size $T$ is joined to everything outside it.

## Probe transfer

The old core has $m2^L+2+T=o(N)$ vertices. Each fresh insertion is one edge deletion in the graph being maintained. Each lookup uses only the two control edges and the test, then restores the controls. All indices are computed from the key without probes. A fixed threshold between the two answers suffices, and the decision problem can be specified by the two fixed templates even without a general capacity algorithm. The gap allows two-sided multiplicative estimates of factor $1+2^{-4L-2}$ since the square of that factor is below $1+2^{-4L}$.

Apply [amortized bound](Dynamic.md) to keys of $2\lceil\log_2 N\rceil$ bits split into two equal parts. Word simulation costs a constant factor. For sensitivity, one lookup is one test and all real edits are permanent deletions. In the same word model, a fixed test deadline $d$ therefore also forces $\Omega_d(N^{1+1/(2A_d)})$ total cell changes over at most $N$ deletions by [changes bound](Dynamic.md). The same proof applies to the finite version. These are online bounds with linear persistent storage, independent of the computational cost of evaluating the invariant from a fully available graph.

## An explicit rational threshold

**Theorem.** The same amortized global lower bound holds for distinguishing $\Theta=13/2$ from $\Theta\le13/2-\delta$ for an absolute $\delta>0$, with diameter two, independence number six and only two possible full independence sequences at query times. No finite power attains the upper capacity. Here the number of control edges per test is bounded by an absolute constant.

On the ten pairs of a five-element set let $P$ join disjoint pairs and $D$ join intersecting pairs. Put $G_1=P\sqcup D$. Form $G_0$ by adding one edge between disjoint labels $u,v$ in $D$, producing $D'$. Both graphs have independence number six. In $P$ an intersecting family is contained in a star or a triangle, giving four. In $D$ a matching gives two and a matching avoiding the added edge still exists.

For the upper bound use the following form of the Lovász bound. A real symmetric matrix $M$ with diagonal one and zeros at distinct nonadjacent pairs certifies the bound $t>0$ if $tM-J$ is positive semidefinite, where $J$ is all ones. Then $M$ is positive semidefinite and tensoring gives $t^j M^{\otimes j}\succeq J^{\otimes j}$. Restriction to a code proves $\alpha_j\le t^j$. Certificates add on disjoint unions by taking block diagonals and using $(x+y)^2\le(t+s)(x^2/t+y^2/s)$ on the two coordinate sums.

For $P$ take $M=I+A_P/2$ where $A_P$ is its adjacency matrix. Each vertex has three neighbors, adjacent vertices have no common neighbor and distinct nonadjacent vertices have one. Thus $A_P^2=2I-A_P+J$, so on the orthogonal complement of the constants the eigenvalues are in $\{1,-2\}$. The constant row sum of $M$ is $5/2$, giving $t=4$.

For $D$ and $D'$ use the equivalent optimization

$$
t_*=\max\left\{\left\|\sum_e z_e\right\|^2:\ \sum_e\|z_e\|^2=1,\quad z_e\perp z_f\text{ on every edge}\right\}.
$$

Indeed the Gram matrix $X$ ranges over positive semidefinite matrices of trace one with edge entries zero, and the objective is $\langle J,X\rangle$. The dual minimizes $t$ with $tI+Y-J\succeq0$ for symmetric $Y$ supported on edges. The normalized identity is strictly feasible, so semidefinite duality gives equality and a dual optimum. Then $M=I+Y/t$ is the required certificate.

For $i=1,\dots,5$ let $s_i=\sum_{e\ni i} z_e$. Orthogonality gives $\sum_i\|s_i\|^2=2$ and $\sum_i s_i=2\sum_e z_e$. Cauchy–Schwarz yields $t_*\le5/2$. Equality requires all $s_i$ equal. Fix $e$. For $i\in e$, $\langle s_i,z_e\rangle=\|z_e\|^2$. For each of the three other $i$, this same quantity is the sum of the two inner products with labels through $i$ disjoint from $e$. Solving the three triangle equations gives

$$
\langle z_f,z_e\rangle=\|z_e\|^2/2\quad(f\cap e=\varnothing).
$$

By symmetry the squared norms agree along $P$, which is connected. They are therefore all $1/10$, contradicting $z_u\perp z_v$ in $D'$. Compactness gives the strict gap $\delta=5/2-t_*(D')>0$.

For the matching lower bound on $G_1$, in a length-$j$ component pattern with $r\le j/2$ occurrences of $D$ pair each with a different occurrence of $P$. Identical labels on each paired block give a ten-word code by complementarity. Use a four-word star in each remaining $P$ position. Different patterns are automatically distinguished. Hence

$$
\alpha_j(G_1)\ge\sum_{r\le j/2}\binom jr 10^r4^{j-2r}
=(13/2)^j\,\Pr\{\operatorname{Bin}(j,5/13)\le j/2\}.
$$

The probability tends to one by the law of large numbers. Thus $\Theta(G_1)=13/2$, and $(13/2)^j$ is never integral for positive $j$.

Finally use $H_i=\overline{G_i}$ in the control construction, adjoining one isolated vertex to both distinguishing graphs to give diameter two after complementation. This preserves all code sizes by mapping the isolated vertex to any old vertex. Choose $a,b$ in the $P$ part adjacent in $H_0$, so both see $u,v$ across the components. Start each clone with no old neighbors. Activate a selected clone by inserting all its old-template incidences in $H_0$ one at a time. Query only after activating both selected clones fully, then undo. The previous map works at query times since inactive clones meet only the opposite clone class. Even during partial activation there is always a map into $H_1$ and an inclusion of $H_0$, so independence remains six. This gives the claimed transfer with a constant number of edits.
