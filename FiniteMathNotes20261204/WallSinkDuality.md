# Wall–sink duality for additive subtraction games

Let $0<a<b$ and $c=a+b$. In wall subtraction a move removes $a$, $b$, or $c$ tokens if enough are present. In sink subtraction every move is permitted from a positive heap, and a move to a heap of size at most zero ends the game. Let $W$ and $H$ denote the respective Sprague–Grundy sequences, with $W$ starting at heap $0$ and $H$ starting at heap $1$.

**Theorem.** Both sequences are periodic from their first heap and have the same least period $p$, also the least period of the wall outcome sequence. Extend both sequences periodically to the integers. For every integer $x$,
$$
W(x)=\sigma(H(-b-x)),
\qquad
\sigma(0)=2,\quad\sigma(1)=1,\quad\sigma(2)=0,\quad\sigma(3)=3.
$$
This is the identity conjectured in Equation (3) of Bhagat, Larsson, Manabe and Yamashita's *Additive Sink Subtraction*. [Paper](https://arxiv.org/html/2601.18715v3)

## The wall zero set

First suppose $\gcd(a,b)=1$. Write $b=(2k+1)a+d$, where $k\ge 0$ and $0\le d<2a$. Set
$$
N=
\begin{cases}
(k+1)a,&d\le a,\\
(k+1)a+(d-a),&d>a,
\end{cases}
\qquad
Q=\operatorname{lcm}(a,N),
\qquad
p=2Q+bQ/N .
$$
For $0\le i<Q$ put
$$
u(i)=i+a\lfloor i/a\rfloor,\qquad
z(i)=u(i)+b\lfloor i/N\rfloor.
$$
Let $P$ be the set of residues $z(i)$, and use $P$ also for its periodic extension to the integers. The known bracket description of the wall zero set has this form. The following argument includes a verification. [Manabe, Theorem 36 and Table 2](https://arxiv.org/html/2609.05358v2#S4)

The list $z(i)$ is strictly increasing, starts at zero, and ends at $p-c-1$. Indeed, both $a$ and $N$ divide $Q$, so evaluating at $Q-1$ gives the last term. Consequently $P$, $P+a$, $P+b$ and $P+c$ in one period are ordinary shifts of the displayed finite list, with representatives in $[0,p)$.

For $h=qa+r>0$ with $0\le r<a$,
$$
u(i+h)-u(i)=2qa+r+a\chi,\qquad
\chi=\begin{cases}1,&i\bmod a+r\ge a,\\0,&i\bmod a+r<a.\end{cases}
$$
In particular this difference is never $a$.

If $d\le a$, then $Q=N=(k+1)a$. Differences of two list entries are smaller than $b$, and none is $a$. A difference of $b-a=2ka+d$ occurs exactly $a-d$ times. For $d<a$, the formula forces $h=ka+d$ without a carry, and the possible starting indices are precisely $0,\ldots,a-d-1$. If $d=a$, the proposed difference is an odd multiple of $a$ and cannot occur.

If $d>a$, put $\varepsilon=d-a$, so $0<\varepsilon<a$, $b=(2k+2)a+\varepsilon$, $N=(k+1)a+\varepsilon$ and $Q=aN$. Divide the indices into the $a$ intervals of length $N$. Within one interval the $b\lfloor i/N\rfloor$ term cancels. A difference of $b$ or $c$ would force an index gap of $N$, by the displayed formula, and cannot occur inside one interval. Between intervals the list difference is at least $b+1$. It could equal $c$ only if the intervals were consecutive and the $u$-difference were $a$, which is impossible. A difference of $b-a=(2k+1)a+\varepsilon$ must occur inside one interval and forces $h=N-a$ with a carry. The first $a$ indices in that interval are the only possible starting indices. Exactly $\varepsilon$ of their residues modulo $a$ cause the carry. There are therefore $a\varepsilon$ differences of $b-a$.

The three translates $P+a$, $P+b$, and $P+c$ are disjoint from $P$, since no pair of entries differs by $a$, $b$, or $c$. Among the three translates, the only possible intersection is between $P+a$ and $P+b$, represented exactly by the counted pairs with difference $b-a$. Their union thus has size $3N-(a-d)=p-N$ in the first case, and $3aN-a\varepsilon=p-aN$ in the second, using $b=2N-\varepsilon$. In either case it equals the complement of $P$ in $[0,p)$. The translates do not wrap, so every position outside $P$ has a legal subtraction into $P$, including in its first period. No position in $P$ has a subtraction into $P$. This proves the zero classification. Its largest gap between successive zeros in one cycle has length $c+1$ and is unique. The gap from the final zero $p-c-1$ to the next zero $p$ has that length, while each gap inside the list is at most $b+a+1$ and equality would require crossing a multiple of $N$ and a multiple of $a$ at the same index. There is no such index strictly between $0$ and $Q$. This proves that $p$ is least.

The list is invariant under reflection about its two endpoints. For $D\in\{a,N\}$, the two floors $\lfloor i/D\rfloor$ and $\lfloor(Q-1-i)/D\rfloor$ add to $Q/D-1$. Thus $z(i)+z(Q-1-i)=p-c-1$, or, on the residue circle,
$$
-P=P+c+1 .
$$

## Recovering the wall values

The wall classes of values $0,1,2$ are respectively $P$, $P+a$ and $P-b$. These classes are disjoint by the exclusion of differences $a$, $b$, and $c$ in $P$. Here and below the class of value $3$ is the complement.

The cyclic mex verification uses the two properties of $P$: its own residues have no predecessor in $P$, and every other residue has a predecessor in $P$. For the class $P+a$, subtracting $a$ reaches value $0$ and no move stays in that class. A residue in $P-b$ has a predecessor of value $0$ by applying reachability at $x$, and one of value $1$ by applying it at $x-a$. In the latter case $x-a$ is outside $P$ because $x+b\in P$ and those two residues differ by $c$. No move stays in $P-b$. A residue in the complement has predecessors of values $0,1,2$ by applying reachability at $x$, $x-a$, and $x+b$, respectively. Exclusion of the value of the current position and presence of all lower values give the claimed mex in each class.

For $x<c$ some predecessors are unavailable. The verification for the first three classes still holds. Value $0$ follows from the wall-zero argument. For value $1$, the predecessor from subtracting $a$ is legal, since $P+a$ has no wrapping entries. For value $2$, the ordinary wall-zero reachability at $x$ and $x-a$ gives legal witnesses. Here $x\ge a$ since $[0,a)$ is in $P$. It remains to see that the fourth class is absent below $c$. For $x<b$, the wall zero pattern is alternating blocks of size $a$, because only subtraction by $a$ is legal. Thus every $x<b$ lies in $P$ or $P+a$. For $b\le x<c$, the predecessor $x-b<a$ is in $P$, so $x\notin P$. The points left after excluding $P+a$ are exactly those for which $\lfloor x/a\rfloor$ is even. In the case $d\le a$ these form $[(2k+2)a,c)$, and adding $b$ maps them modulo $p$ to $[0,d)\subseteq P$. In the case $d>a$ they form $[b,(2k+3)a)$, and adding $b$ maps them to the entries $z(N+j)=2b+j$ for $0\le j<a-\varepsilon$. They therefore lie in $P-b$ in either case. This establishes the full wall class formulas, including the boundary.

## Recovering the sink values

Use the shifted coordinate $n=x-1$, where $x$ is the sink heap. Define the cyclic candidate to have value $1$ on $P$, value $2$ on $P+a$, value $0$ on $P+c$, and value $3$ elsewhere. The three indicated classes are disjoint by the wall-zero exclusion.

For $n\in P+c$, no predecessor remains in this class, giving mex $0$. For $n\in P$, no predecessor remains in $P$, while $n-c\notin P$ and hence has a predecessor in $P$. Translating its move by $c$ gives a predecessor of $n$ in $P+c$, so the mex is $1$. For $n\in P+a$, no predecessor remains in $P+a$, subtraction by $a$ reaches $P$, and applying reachability at $n-c\notin P$ gives a predecessor in $P+c$. This gives mex $2$. For the fourth class, apply reachability at $n$, $n-a$, and $n-c$ to obtain predecessors in the three lower classes and hence mex $3$.

This verifies the cyclic mex. At the initial positive sink heaps $1\le x\le c$, the position has a move into the sink and its value class cannot be $0$, since $P$ has no entry in $[-c,-1]$ modulo $p$. If $n\in P$, no positive option is in that class. If $n\in P+a$, subtracting $a$ reaches a positive option of value $1$ since $n\ge a$, and no positive option has value $2$. In the remaining class, the ordinary wall-zero reachability at $n$ and $n-a$ gives positive options of values $1$ and $2$; here $n\ge a$ because otherwise $n\in P$. The move into the sink supplies the value $0$ in all three cases. Thus the same mex holds at the boundary. After $x=c$, all options reach positive heaps, and induction proves the sink class formulas. In heap coordinates its classes of values $0,1,2$ are $P+c+1$, $P+1$, and $P+a+1$, respectively.

## The duality and arbitrary common divisors

The involution $x\mapsto-b-x$ maps the wall classes $P$, $P+a$, and $P-b$ onto the sink classes $P+a+1$, $P+1$, and $P+c+1$, respectively, by $-P=P+c+1$. It maps the complement to the complement, giving the theorem for coprime moves. In particular the outcome least period $p$ is a period of both full sequences and is their least period, since their zero sets are translates of $P$.

For a common divisor $g=\gcd(a,b)$, divide the moves by $g$. For the wall, the scaled heap $x$ has the value of the quotient heap $\lfloor x/g\rfloor$. For the sink the quotient heap is $\lceil x/g\rceil$, because $x\le0$ if and only if $\lceil x/g\rceil\le0$. Thus on the periodic extensions
$$
\left\lceil\frac{-b-x}{g}\right\rceil=-b/g-\left\lfloor\frac{x}{g}\right\rfloor ,
$$
so the identity carries over. Each symbol is repeated $g$ times by dilation. Any period of the dilated sequence must be a multiple of $g$, since a shift of $kg+r$ with $0<r<g$ takes a single constant block into two adjacent blocks and would force all adjacent symbols of the original sequence to agree. Hence the least periods are multiplied by $g$.

Bhagat, Larsson, Manabe and Yamashita proved sink periodicity and the outcome relation. Manabe's September preprint gives the wall bracket formula and wall value classes. A conference abstract by Manabe with the same coauthors announces a correspondence for some additive games. Its available description does not specify the identity or the covered parameter range. The argument above includes direct mex verifications on both sides. [Sink paper](https://arxiv.org/html/2601.18715v3) [Wall paper](https://arxiv.org/html/2609.05358v2) [Conference abstract](https://deguchikikaku.sakura.ne.jp/abstracts/)

