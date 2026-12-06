# Sharp observation horizons and canonical rules for block-colored subtraction games

A ruleset is a set of positive integers. A wall move may remove $s$ tokens from heap $x$ only if $s\le x$. A sink move may remove any allowed $s$ from a positive heap, and any resulting nonpositive heap is terminal. In both games a player with no move loses. Denote the Sprague–Grundy sequences by $g_U(x)$ for the wall and $h_U(x)$ for the sink, with the terminal value $0$. A position is losing exactly when its nimber is zero. The mex of a set of option values is the least absent nonnegative integer.

## Full nimbers

Fix integers $1\le a\le c$, write $c=ka+d$ with $0\le d<a$, and put $p=a+c$. A word $j^e$ consists of $e$ copies of the symbol $j$, so a final block of length zero is omitted. Consider the two periodic words
$$
G=0^a1^a\cdots k^a(k+1)^d,\qquad
H=1^a2^a\cdots k^a(k+1)^d0^a,
$$
starting at heap $0$ and heap $1$, respectively.

**Theorem 1.** For any candidate ruleset $U$, the following conditions are equivalent.

1. Its sink nimbers on heaps $1,\ldots,c+1$ match $H$.
2. Its entire sink sequence is the repetition of $H$.
3. Its minimum and maximum moves are $a$ and $c$, and every consecutive move gap is at most $a$.

For such $U$, the entire wall sequence repeats $G$, and both least periods are $p$. Extend both sequences periodically to the integers. Then
$$
g_U(x)=\pi(h_U(ka-x)),\qquad
\pi(j)=k-j\quad(0\le j\le k),\qquad \pi(k+1)=k+1.
$$
The horizon $c+1$ is sharp over all candidate rulesets, with no assumed move bound.

We first verify two basic ways to read sink values. If $U$ is nonempty with minimum move $b$, the initial run of $1$ has length exactly $b$. At heaps $1,\ldots,b$ all moves go into the sink. At heap $b+1$ subtracting $b$ reaches heap $1$ and so makes value $1$ impossible. If $U$ has maximum move $e$, its first positive zero is at heap $e+1$. All earlier heaps have a terminal option, while every option at $e+1$ has positive heap at most $e$ and hence nonzero value. If $U$ is unbounded, every positive heap has a terminal option and no positive zero exists. An empty ruleset has value zero everywhere.

Matching the first $c+1$ symbols therefore forces the minimum and maximum to be $a,c$. A gap between consecutive moves larger than $a$ would leave a missing interval $[b,b+a-1]$ with $b>a$ and $b+a-1<c$. At heap $x=b+a$ the prescribed value is at least $2$, so a move to value $1$ is required. Up to this heap only sizes $1,\ldots,a$ have value $1$. The required move lies in the missing interval. This contradiction proves the gap condition.

Conversely, assume the extrema and gap condition. Every interval of $a$ integers with lower endpoint in $[1,c]$ meets $U$. An interval that contains neither endpoint $a,c$ lies within them, where a missing interval would contradict the gap condition. On either periodic word an individual color occupies one block of length at most $a$. Since $U\subseteq[a,c]=[a,p-a]$, no allowed shift joins two equal colors.

For the wall take an initial-period representative $x\in[0,p-1]$. A lower color $j<\lfloor x/a\rfloor$ occupies $[ja,(j+1)a-1]$. Its required moves lie in $[x-(j+1)a+1,x-ja]$. This interval has length $a$ and lower endpoint in $[1,c]$, and any of its moves is legal at $x$. Thus every lower color is reached already in the first period. The witnesses also work at every later representative.

For the sink take the representative $x\in[1,p]$. When $x\le c$, a lower positive color $j$ occupies $[(j-1)a+1,ja]$. The required move interval is $[x-ja,x-(j-1)a-1]$ and has length $a$ with lower endpoint in $[1,c]$. The witness leads to a positive heap and works in every period. At a position in the first period with $x\le c$, move $c$ supplies zero. At any later period with $x\le c$, a move in $[x,x+a-1]$ reaches the preceding final zero block. At a position of prescribed value zero, the heap is above $c$, and cyclic color exclusion forbids reaching zero. This verifies the mex recurrence.

The start of the single zero block is unique in each period, proving leastness. For $0\le j\le k$, the reflection $x\mapsto ka-x$ maps the wall color-$j$ block onto the sink color-$(k-j)$ block, with the residue zero interpreted as heap $p$. It maps the optional short block onto itself. Finally, add the move $c+1$ to a valid set. At each heap at most $c$, the new move duplicates the terminal option already supplied by move $c$, so all these nimbers remain unchanged. At $c+1$ the new terminal option precludes the target zero. This proves sharpness.

## Binary observations

Let the binary observation at a heap record only whether its sink nimber is zero.

**Theorem 2.** The exact least prefix horizon for identifying the entire sink nimber sequence of Theorem 1 from binary observations, against arbitrary candidate rulesets, is
$$
N_{\mathrm{bin}}(a,c)=
\begin{cases}
2c,&c=a\text{ or }c\ge2a+1,\\
c+a+1,&a<c\le2a.
\end{cases}
$$

The first positive zero still determines $c$. The run of consecutive zeros beginning at $c+1$ has length exactly $b=\min U$: for $0\le j<b$, every option at $c+1+j$ is positive and at most $c$, and at $c+1+b$ move $b$ reaches the first zero. Thus a wrong minimum $b<a$ is detected by heap $c+b+1\le c+a$. If $b>a$, it is detected by heap $c+a+1$. When $a=c$ the latter alternative is impossible. Once the extrema are correct and $c\le 2a$, every gap condition already holds.

For correct extrema and $c\ge2a+1$, we use the outcome shift
$$
h_U(c+1+n)=0\quad\Longleftrightarrow\quad g_U(n)=0\qquad(n\ge0).
$$
For completeness, at heap $c+1+n$ a subtraction by $s>n$ reaches a positive heap at most $c$, of nonzero value. A subtraction by $s\le n$ gives a heap $c+1+(n-s)$, whose zero status agrees with that of wall heap $n-s$ by induction. Having no zero option is exactly the condition for a position to have value zero. This proves the relation.

Let $u$ be the left end of the first gap larger than $a$. In the wall game all heaps below $a$ are losing. For each $n$ from $a$ through $u+a-1$, at least one move meets $[n-a+1,n]$, so the position can reach one of those initial losing heaps. At $n=u+a$, no move meets the required interval. All earlier losing heaps are in $[0,a-1]$, so this is the first extra zero relative to $G$. Since $u+a<c$, the sink outcome first differs at $c+1+u+a\le2c$. This proves sufficiency of the stated horizons.

For sharpness when $c\ge2a+1$, use the ruleset $\{a,a+1,\ldots,c-a-1,c\}$. Its first wrong wall zero is at $c-1$, and by the outcome shift its first wrong sink bit is at $2c$. When $a<c\le2a$, the ruleset $\{a+1,c\}$ first differs at the end of the target's first zero run, at $c+a+1$. When $c=a\ge2$, the rule set $\{c-1,c\}$ first differs at heap $2c$. For $c=a=1$, use $\{1,2\}$, first differing at heap $2$.

## Minimal and canonical representatives

Every ruleset in this fiber has an ordered gap list $(g_1,\ldots,g_r)$ with total $L=c-a$ and each $1\le g_i\le a$. It is inclusion-minimal exactly when every adjacent sum $g_i+g_{i+1}$ exceeds $a$. Indeed deleting a single interior move merges its two incident gaps. If deleting several moves could keep all gaps at most $a$, then deleting any one of those moves could also keep them at most $a$.

If $L=0$, the singleton $\{a\}$ is the only ruleset. For $L>0$, put $r=\lceil L/a\rceil$ and $D=ra-L$. The minimum possible number of moves is $r+1$. The smallest gap lists arise by distributing $D$ units of deficit among the $r$ gaps of size $a$. Since $0\le D<a$, every weak composition of $D$ gives positive gaps. There are exactly $\binom{D+r-1}{r-1}$ minimum-cardinality rulesets. In the order that compares lists of increasing moves lexicographically, a canonical minimum has first gap $a-D$ and all further gaps $a$. The largest ruleset in the fiber is the full interval $[a,c]$.

The number of inclusion-minimal presentations can nevertheless be exponential in $c$. For $a=2$, their gaps are compositions of $L=c-2$ into $1$ and $2$ with no consecutive $1$s. Such a word decomposes uniquely into parts $(2)$ and $(1,2)$, with an optional final $(1)$. Its generating function by total gap length is
$$
\frac{1+z}{1-z^2-z^3}.
$$
Writing its coefficients as $A_L$ gives $A_L=A_{L-2}+A_{L-3}$ for $L\ge3$ and $A_0=A_1=A_2=1$. Therefore $A_L=\Theta(\lambda^L)$ for the root $\lambda>1$ of $\lambda^3=\lambda+1$, by comparison with constant multiples of $\lambda^L$ in the recurrence. Thus producing one canonical minimum can require far less work than enumerating the inclusion-minimal presentations.

## Relation to prior work

Zhang gives the wall word $G$ for the full interval of moves. Theorems 1 and 2 characterize all rulesets that yield the sink word, and show how few nimbers or outcome bits suffice to recognize the entire class. The wall–sink outcome shift is the general relation stated in Equation (1) of Bhagat, Larsson, Manabe and Yamashita. Their Equation (3) concerns additive triples. Maki's inverse problem concerns common wall losing sets. [Zhang, §4](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf) · [Bhagat et al.](https://arxiv.org/html/2601.18715v3) · [Maki](https://arxiv.org/html/2612.03786v1)
