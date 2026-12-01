# Pure periodicity tests for three-move subtraction games

In the normal-play subtraction game with move set $S=\{a,b,c\}$, where $0<a<b<c$, a move subtracts any member of $S$ that does not exceed the heap size. A losing position, or $\mathcal P$-position, has Sprague–Grundy value zero. A period in this manuscript holds from heap size zero.

Put $M=a+b$, $\delta=b-a$, and $\rho=c\bmod M$. Let $Z\subseteq\mathbb Z/M\mathbb Z$ be the losing residues of the two-move game $\{a,b\}$, and let $z(x)$ be its periodic zero-one losing-position indicator. Write

$$
D=[a,b)\setminus Z,\qquad
\Lambda=[\delta,b)\setminus Z
        =\{u:z(u)=z(u+a)=0\}.
$$

Intervals denote sets of integers and are taken in their displayed representatives before passing to residues. In particular $\Lambda\subseteq D$ since $[0,a)\subseteq Z$.

**Theorem.** For every $0<a<b<c$, each candidate $P$ below is a period of the losing-position indicator of $S$ if and only if the corresponding condition holds. All translates and differences of subsets of $Z$ and the associated residue sets are computed modulo $M$.

$$
\begin{array}{c|l}
P & \text{Condition}\\ \hline
a+b & Z\cap (Z+\rho)=\varnothing\\
c+a & Z\cap [0,\delta)\cap(Z+\delta-\rho)=\varnothing\\
c+b & (\rho+\Lambda)\cap Z=\varnothing,\qquad
      (\rho+D)\cap\Lambda=\varnothing .
\end{array}
$$

These are Manabe's conditions (T0)–(T2). Since a period of the full Grundy sequence is a period of its zero indicator, the theorem proves Manabe's Conjecture 57 in full. His sufficiency theorem for the Grundy sequence uses the primitive non-additive hypotheses of that conjecture. The outcome theorem above includes nonprimitive and additive games as well. The period restriction in Conjecture 56 is a separate question. [Hikaru Manabe, *Purely Periodic Three-move Subtraction Games*, Definition 19, Theorems 23 and 34, and Conjecture 57](https://arxiv.org/pdf/2609.05358v2)

## 1. The finite block and its wrap constraints

Let $Y(x)$ indicate the actual losing positions of the three-move game. For $0\le x<c$, the move $c$ is unavailable and $Y(x)=z(x)$. For $0\le u<b$,

$$
Y(c+u)=(1-z(u))(1-z(c+u-b)).
$$

If $z(u)=1$, the $c$-move wins. If $z(u)=0$, then $u\ge a$ and $z(u-a)=1$, by the two-move recurrence below $b$. The $a$-option from $c+u$ has a winning move subtracting $c$, and its $c$-option $u$ is winning as well. Its remaining $b$-option lies below $c$, so the displayed formula follows. In particular there are no losing positions in $[c,c+a)$. This is Manabe's first-block identity, applied before assuming a period. [Manabe, §3](https://arxiv.org/pdf/2609.05358v2)

For $P>c$, let $H_P=\{x\in[0,P):Y(x)=1\}$. The indicator has period $P$ if and only if $H_P$ has no two elements at one of the distances $P-a,P-b,P-c$. In fact, if such a pair exists, one can translate the earlier element forward by $P$ to obtain a legal move between two proposed losing positions. Conversely, repeat $H_P$ in consecutive periods. Distances $a,b,c$ are already excluded inside its first block because $H_P$ is the actual losing set there. The new distances across adjacent blocks are ruled out by the test, and blocks farther apart cannot interact by one move. Every winning position in the first block has a move to an earlier losing position in that block. This move remains legal in each translated block. The repeated pattern therefore satisfies the losing-position recurrence and equals the actual pattern by induction. This is the cyclic consistency test underlying Manabe's repetition argument. [Manabe, §3](https://arxiv.org/pdf/2609.05358v2)

For $P=M$, first suppose $c<M$. Then $0$ and $M-c<a$ are losing. A period $M$ would make heap $M$ losing, though subtracting $c$ reaches the losing heap $M-c$. Also (T0) fails since $0,M-c\in Z$. If $c\ge M$ and $M$ is a period, the initial period block is the base block. It has losing residues $Z$, and no move subtracting $c$ can join two of them. This says (T0). Conversely (T0) ensures the full base pattern's losing positions are still independent under the new move, and every winning position retains a base move to a losing one. It follows that the base pattern is unchanged.

For $P=c+a$, $H_P$ is the set of base losing positions below $c$. Distances $P-a=c$ and $P-c=a$ are already ordinary move distances. A pair at the remaining distance $P-b=c-\delta$ must be $x,x+c-\delta$ with $0\le x<\delta$. Both are losing exactly when $x\in Z$ and $x+\rho-\delta\in Z$ modulo $M$, giving precisely (T1).

For $P=c+b$, the complementary distances $P-b=c$ and $P-c=b$ are ordinary move distances. At the remaining distance $P-a=c+\delta$, the first point is $r\in[0,a)$ and is always losing. The second is $c+u$ with $u=r+\delta\in[\delta,b)$. The exact first-block formula shows that this pair is a collision precisely if $u\in\Lambda$ and $z(c+u-b)=0$. Since $-b\equiv a\pmod M$, eliminating all these collisions is equivalent to

$$
\rho+\Lambda\subseteq Z-a.
$$

The complement of $Z-a$ is $Z\cup\Lambda$, because $Z$ and $Z-a$ are disjoint and $\Lambda$ is the set of residues for which neither $u$ nor $u+a$ is in $Z$. Thus the actual block gives the exact test

$$
\rho\notin (Z-\Lambda)\cup(\Lambda-\Lambda).
$$


## 2. One reflection identifies the two tests

The arithmetic invariant is an involution of the base circle which acts compatibly on the two gap sets. Specifically,

$$
\Lambda-D\ \subseteq\ (Z-\Lambda)\cup(\Lambda-\Lambda).
$$

If $\Lambda=\varnothing$, there is nothing to prove. Otherwise write $b=(\eta+1)a+\varepsilon$, with $0\le\varepsilon<a$, and $t=\lfloor\eta/2\rfloor$. Define the reflection $J(x)=2ta-1-x\pmod M$.

Here is the block calculation. The base losing residues include the even blocks $[2ja,(2j+1)a)$, $0\le j\le t$. If $\eta$ is odd they also include the terminal partial block $Z_*=[(\eta+1)a,(\eta+1)a+\varepsilon)$. There are no other losing residues. If $\eta=2t$, then $D$ consists of the full odd blocks $[(2k-1)a,2ka)$, $1\le k\le t$, and the interval $\Lambda=[(2t+1)a,(2t+1)a+\varepsilon)$. If $\eta=2t+1$, then $D$ consists of the full odd blocks $1\le k\le t+1$, and $\Lambda=[(2t+1)a+\varepsilon,(2t+2)a)$ is contained in the last of them. These descriptions follow from the alternating blocks of the two-move game. [Manabe, Proposition 7 and Lemma 22](https://arxiv.org/pdf/2609.05358v2)

In both cases the sum of the smallest and largest points of $\Lambda$ is congruent to $2ta-1$, so $J(\Lambda)=\Lambda$. For $1\le k\le t$, $J$ maps the odd block $[(2k-1)a,2ka)$ to the even losing block $[2(t-k)a,(2(t-k)+1)a)$. In the odd case $J$ maps the remaining odd block to $[(2t+1)a+\varepsilon,(2t+2)a+\varepsilon)=\Lambda\cup Z_*$. This proves $J(D)\subseteq Z\cup\Lambda$ for all $a,b$, including $\varepsilon=0$. For $\ell\in\Lambda,d\in D$ we have $\ell-d=J(d)-J(\ell)$, giving the inclusion. Since $D$ contains $\Lambda$, it follows that

$$
(Z-\Lambda)\cup(\Lambda-D)=(Z-\Lambda)\cup(\Lambda-\Lambda).
$$

The left-hand side is exactly Manabe's forbidden set for (T2). Thus his test is equivalent to the condition from the actual block, proving the last row of the theorem.

## 3. Locating a least period through $c+b$

**Corollary.** Suppose $c\ge a+2b$ and the losing-position indicator or the full Grundy sequence is purely periodic, with least period $p\le c+b$. Then either the whole game has the two-move Grundy sequence, or $p$ is $c+a$ or $c+b$. The same conclusion holds for $b\le2a$ with any $c>b$. In the primitive non-additive setting of Manabe's conjectures the base-case least period is $a+b$. This gives a range of Conjecture 56, in addition to the closure of Conjecture 57.

First, any period $p\le c$ of the losing indicator presents as its cyclic word a prefix of the base losing pattern of length $p$. Its losing positions cannot differ by $a$ or $b$ modulo $p$, since these give legal moves between losing heaps after translating far enough. Manabe's prefix rigidity lemma then gives $\mu\mid p$, where $\mu=2a$ for $b$ an odd multiple of $a$ and $\mu=a+b$ otherwise. Since $\mu$ is the least period of the base losing indicator, the two losing indicators coincide completely. By Manabe's Proposition 25 their full Grundy sequences coincide as well. If $a\ge2$ and $b$ is an odd multiple of $a$, equality to the base requires $c\equiv a\pmod{2a}$, since only this shift can make the two length-$a$ arcs of losing residues disjoint on the base circle of length $2a$. Then $a\mid c$, so this case cannot occur for a primitive triple. [Manabe, Remarks 8 and 50, Proposition 25, and Lemma 63](https://arxiv.org/pdf/2609.05358v2)

Now write $p=c+d$ with $0<d\le b$. If $d<a$, the two losing heaps $0,d$ in the first block give a wrapped $c$-move and rule out this period. The endpoints $d=a,b$ are the two larger candidates. It remains to consider $a<d<b$.

When $b\le2a$, write $d=a+s$ with $0<s<\delta$. The initial losing residues of the base are exactly $[0,a)$. For each $u\in[a,a+s)$, heap $c+u$ cannot be losing because its distance from the initial losing heap $u-s<a$ is $p-a$. The first-block formula has $z(u)=0$, forcing $z(c+u-b)=1$. Thus $z$ is one throughout $[c-\delta,c-\delta+s)$. For $x\in[0,\delta-s)$, the losing heap $x<a$ rules out the base zero at $x+p-b=x+c-\delta+s<c$. Thus $z$ is zero throughout the immediately following interval $[c-\delta+s,c)$. The transition from one to zero for the length-$a$ base arc must be at residue $a$. Hence $c-\delta+s\equiv a\pmod M$, so $\rho=b-s\in[a,b]$. This is an inert shift for the base losing set, yielding equality to the base by the theorem and Proposition 25.

For $b>2a$, use $c\ge M+b$. Any cyclic collision between two base losing residues at difference $d$ would lift to two actual base losing heaps $x,x+d<c$ by taking $0\le x<M$. This is forbidden by the complementary move distance $p-c=d$. Thus $d$ belongs to Manabe's inert shift set. Unless $b$ is an odd multiple of $a$, that set is $\{a,b\}$, which rules out the strict intermediate range. For $b$ an odd multiple of $a$, $d$ must be an odd multiple of $a$. Now $v=b-d\ge2a$ is an even multiple of $a$. For every $x\in[0,a)$, the complementary distance $p-b=c-v$ forces $z(c-v+x)=0$, as $c-v+x<c$ and $x$ is losing. A complete length-$a$ gap in the base pattern of period $2a$ must start at residue $a$. Since $v\equiv0\pmod{2a}$, this gives $c\equiv a\pmod{2a}$, again the inert base case. [Manabe, Lemma 14](https://arxiv.org/pdf/2609.05358v2)

The proofs are informal. Finite checks of the candidate theorem across additive, non-additive, primitive, and nonprimitive games are consistent with the argument.
