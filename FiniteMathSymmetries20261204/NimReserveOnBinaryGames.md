# A shared Nim reserve for games with binary ordinary values

Let a finite impartial game have ordinary Sprague–Grundy values only $0$ and $1$. Attach a shared reserve of $m$ tokens. On a turn a player may make one board move, or remove any positive number of reserve tokens while leaving the board unchanged. Reserve moves are allowed only while a board move is legal. Write $F_m(x)$ for the value at board position $x$. The operation $m\mathbin{\mathrm{xor}}1$ flips the least significant binary digit of $m$.

**Theorem.** For every reserve size $m$ and board position $x$,
$$
F_m(x)=
\begin{cases}
0,&x\text{ terminal},\\
m,&x\text{ nonterminal with ordinary value }0,\\
m+1,&x\text{ of ordinary value }1\text{ with a terminal option},\\
m\mathbin{\mathrm{xor}}1,&x\text{ of ordinary value }1\text{ without a terminal option}.
\end{cases}
$$
The same proof applies to well-founded games with finitely many distinct option values at each position.

Use induction on the board position, with induction on the reserve size for the reserve options at that position. At a terminal position no move is legal. Every board edge joins opposite ordinary values, because a move never preserves a Grundy value and there are only two possible values.

At a nonterminal ordinary-$0$ position, the reserve options have values $0,\ldots,m-1$. Each board option has value either $m+1$ or $m\mathbin{\mathrm{xor}}1$, neither equal to $m$. Thus the mex is $m$. At an ordinary-$1$ position with a terminal option, that move supplies $0$, and the reserve moves supply $1,\ldots,m$. Other board options have value $m$, so the mex is $m+1$. At an ordinary-$1$ position without a terminal option, its board options all have value $m$, and there is at least one. The reserve options have values $j\mathbin{\mathrm{xor}}1$ for $j<m$. If $m$ is even they fill $0,\ldots,m-1$, making the mex $m+1$. If $m$ is odd they fill $0,\ldots,m-2$ and include $m$, making the mex $m-1$. Both answers equal $m\mathbin{\mathrm{xor}}1$.

## An exact inverse result for odd subtraction

Let the move set be $aT$, where $a>0$ and $T$ is a set of positive odd integers containing $1$. Set $q=\lfloor x/a\rfloor$. Without a reserve, the value is $q\bmod 2$, since all moves flip quotient parity and move $a$ is always available at positive quotient. From an odd quotient, an ordinary move reaches a terminal position exactly when $q\in T$. Thus
$$
F_m(x)=
\begin{cases}
0,&q=0,\\
m,&q>0\text{ even},\\
m+1,&q\in T,\\
m\mathbin{\mathrm{xor}}1,&q\text{ odd and }q\notin T.
\end{cases}
$$

For fixed $m$, the entire reserve profile determines $a$ even among arbitrary competing subtraction sets. The first positive heap of nonzero value is the minimum move: at that heap the only board option is to zero and the reserve values form $0$ at board-terminal heaps and $1,\ldots,m$ as smaller reserve options at the minimum heap, making its value $m+1$.

The profile also forces every competing move to be an odd multiple of $a$. Write a competing move as $s=ak+r$ with $0\le r<a$. If $r=0$ and $k$ is even, it connects two positive heaps of even quotient. If $r>0$, the starting heap within an even-quotient block may be chosen to make the quotient shift either $k$ or $k+1$, one of which is even. Either would give a legal move between two positions of value $m$, which is impossible. Thus the competing set is also of the form $aT'$ with minimum $a$.

If $m$ is odd, the labels $m+1$ and $m-1$ differ, so the profile identifies $T$ exactly: read membership at the heaps $a q$ with odd $q$. If $m$ is even, both labels are $m+1$, and every odd move set with minimum $a$ gives the same entire profile. This includes $m=0$. With a bound $B$ on both move sets, observations through $B+3a-1$ already suffice for these conclusions. Every forbidden shift at most $B$ can be tested for the equal-value collision using a starting heap in $[2a,3a-1]$, and all relevant membership-reading heaps lie at most $B$.

## Relation to pass games

When $m=1$ the reserve is a single shared pass. When the reserve has $m$ tokens but only one token may be spent per turn, its independent nimber is $m\bmod 2$. The split-sum replacement of the auxiliary component by its nimber is established in Carret's Proposition 1. The formula here evaluates that split sum for every binary ordinary board position and gives the complete inverse distinction between even and odd auxiliary nimbers for the scaled odd family. [Carret](https://arxiv.org/html/2608.14230v1) · [Larsson, Manabe and Miyadera](https://arxiv.org/html/2605.14321v1)
