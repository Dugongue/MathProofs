# Finite identification in subtraction games

A heap contains a nonnegative number of tokens. A subtraction set $S$ specifies the positive amounts that a player may remove. In the wall game, a player may subtract only when enough tokens remain. In the sink game, every subtraction is allowed from a positive heap. A move to a nonpositive heap ends play. In the one-pass wall game, a player may spend one shared pass while a subtraction is legal. All three use normal play. Write $g_S$ for the wall Sprague–Grundy sequence, $h_S$ for the one-pass sequence with the pass unused, and $s_S$ for the sink sequence on positive heaps.

We identify all subtraction sets producing two specified types of infinite sequence from exact finite observations. For the one-pass sequence, the horizon depends on a bound on the largest move, and we give the first differing output for each first error in the move set. For the sink sequence, the observed first zero supplies a move bound. The sink classification also gives a full wall–sink duality for subtraction sets of unbounded cardinality.

## The one-pass fiber of consecutive moves

Fix $m\ge2$ and put $B=\{1,\ldots,m-1\}$. The complete sequence $h_B$ is
$$
h_B(n)=
\begin{cases}
0,&n=0,\\
n+1,&0<n<m,\ n\text{ odd},\\
n-1,&0<n<m,\ n\text{ even},\\
m,&n=m,\ m\text{ odd},\\
m-1,&n=m,\ m\text{ even},\\
(n-1)\bmod m,&n>m.
\end{cases}
$$

**Theorem 1.** For every subtraction set $U$, the equality $h_U=h_B$ holds exactly when $U$ contains $B$ and every $z\in U\setminus B$ has $z\bmod m\in\{3,\ldots,m-1\}$. All matching sets also have $g_U(n)=n\bmod m$.

If $U$ fails this condition, let $z$ be the least positive integer witnessing a failure. The first heap where $h_U$ differs from $h_B$ is given below.

| First error in the move set | First differing heap |
| --- | --- |
| Missing odd move $z<m$ | $z$ |
| Missing even move $z<m$ | $z+1$ |
| Added move $z\ge m$ with $z\bmod m=1$ | $z$ |
| Added move $z=m$ with $m$ odd | $z$ |
| Every other forbidden addition $z\ge m$ | $z+1$ |

In particular, under a move bound $L\ge m-1$, observing heaps $0,\ldots,L+1$ decides membership in the fiber. The exact least sufficient horizon is the maximum of the applicable detection times in the table over all possible mistakes $z\le L$. Every term of that maximum is attained by a single addition to or deletion from $B$. Without a move bound, agreement with $h_B$ on any initial finite interval admits a later disagreement.

To prove the formula, first use the ordinary mex recurrence to get $g_B(n)=n\bmod m$. For $0<n<m$ the pass-state recurrence takes the mex of $h_B(0),\ldots,h_B(n-1)$ and $n$. The positive values are interchanged in consecutive pairs. At $n=m$ the previous pass-state values are those of heaps $1,\ldots,m-1$, while the pass has value $0$, giving the displayed parity-dependent value. At $n=m+r$ with $1\le r<m$, the already determined options with index greater than $m$ supply the values $0,\ldots,r-2$. All other options have value at least $r$, including the pass, so the mex is $r-1$. From $n=2m$ onward the preceding $m-1$ pass-state values run through every residue except $(n-1)\bmod m$, and the pass has residue $n\bmod m$.

We show that the allowed extra moves preserve both functions. A move whose residue is in $\{3,\ldots,m-1\}$ always changes $g_B$. It changes $h_B$ as well. To see this, compare $h_B(k+z)$ with $h_B(k)$. The former is always $(k+z-1)\bmod m$, since such an extra $z$ exceeds $m$. For $k=0$, equality would require $z\bmod m=1$. For $1\le k<m$, equality with the displayed prefix could hold only when $z\bmod m=2$ for odd $k$, or $z\bmod m=0$ for even $k$. For $k=m$, equality would require $z\bmod m=0$ if $m$ is even, and is impossible if $m$ is odd. For $k>m$, equality would require $z\bmod m=0$. Existing options supply the lower values that certify the old mex, and the extra options avoid it. Induction on the heap proves simultaneous preservation, including for infinitely many allowed moves because each heap has finitely many legal moves.

We now prove the table. Up to the first erroneous move $z$, the lower heaps are unaffected. If $z$ is a missing odd move, then heap $z$ has at most $z$ options including the pass and cannot have value $z+1$. If $z$ is a missing even move, the ordinary value at $z$ becomes $0$. The remaining subtraction options supply $\{1,\ldots,z-2,z\}$ in the pass-state recurrence, and the pass supplies $0$, so $h_U(z)=z-1$. If $z+1<m$, the option count makes $h_B(z+1)=z+2$ impossible at the next heap. If $z+1=m$, necessarily $m$ is odd. The ordinary value at $m$ becomes $1$. The missing subtraction would have reached heap $1$, whose pass-state value is $2$. No other available option at $m$ has value $2$, including a possible subtraction of all $m$ tokens and the pass of value $1$. Thus the required value $m$ fails at this next heap.

For a forbidden addition $z\bmod m=1$, the value $h_B(z)$ is $0$, and the added move reaches heap zero, so there is a collision at $z$. For $z\bmod m=2$, the added option to heap zero leaves both functions unchanged at $z$. At $z+1$, that move reaches heap $1$ and has pass-state value $2=h_B(z+1)$, so it causes a collision. For $z\bmod m=0$, the move to heap zero gives ordinary value $m$ at $z$. If $z=m$ is odd, this pass option collides immediately with $h_B(m)=m$. In the other cases $h_B(z)=m-1$. When $z>m$, the ordinary subtraction options already supply all lower pass-state values. When $z=m$ is even, the new subtraction supplies the $0$ that the old pass option supplied, retaining the other lower witnesses. Thus $h_U(z)=m-1$ in both cases. At $z+1$, either another added move goes to heap zero and collides with $h_B(z+1)=0$, or the ordinary value is zero there and the pass causes the collision. Indeed, the only possible ordinary move to a previously zero-valued residue at $z+1$ would require a subtraction congruent to $1$ modulo $m$. Among the earlier moves only $1$ has that residue, and it reaches heap $z$, whose ordinary value changed to $m$. This finishes the table.

This problem is an inverse version of pass-equivalent expansion. Low's compatibility and rigidity theorems for two-move and short-interval bases give the nearest comparison. The classification above allows arbitrary candidate sets, including deletions, and gives exact first disagreement times for arbitrarily long consecutive bases. [Low, *Compatible expansions and rigidity in subtraction games with a single pass*](https://arxiv.org/html/2611.30147v2)

## A wall–sink family characterized by its first zero

Let $1\le d\le a$, $c=2a+d$, and $p=3a+d$. A word $j^\ell$ denotes $\ell$ successive copies of the symbol $j$.

**Theorem 2.** For any subtraction set $U$, the following are equivalent.

1. Its sink values on the first $c+1$ heaps agree with the word $1^a2^a3^d0^a$.
2. Its entire sink sequence repeats $1^a2^a3^d0^a$ from heap $1$.
3. The set $U$ is contained in $[a,c]$, contains $a,c$, and meets every integer interval
$$
I_j=[a+j+1,2a+j],\qquad 0\le j<d.
$$

For every such $U$, its wall sequence repeats $0^a1^a2^a3^d$ from heap $0$. Both least periods are $p$, and on periodic extensions
$$
g_U(x)=\sigma(s_U(-(a+d)-x)),\qquad
\sigma=(0\ 2).
$$
In particular this gives the duality even for sets omitting the move $a+d$. For $d<a$ and $a\ge2$, the nonadditive set $\{a,a+d+1,2a+d\}$ is one example, and $[a,c]\setminus\{a+d\}$ gives sets of unbounded cardinality when $a$ increases.

For the necessity of condition 3, let $b$ be the smallest allowed move. Sink values at heaps $1,\ldots,b$ are all $1$. At heap $b+1$, the subtraction of $b$ reaches heap $1$ so the value cannot still be $1$. Thus the initial $1$-block forces $b=a$. If the set is unbounded, every heap has a move into the sink and no positive heap can have value zero. If its largest element is $c'$, the first zero is at $c'+1$. Every earlier positive heap can reach the sink, whereas the options at $c'+1$ are all earlier positive heaps with nonzero values. Therefore the first observed zero forces $c'=c$. At heap $x=2a+1+j$, the observed value $3$ requires an option of value $1$. Among the earlier positive heaps only the first $a$ have that value. The move must thus lie in $[x-a,x-1]=I_j$.

For sufficiency, consider the two proposed words on the cycle of length $p$. Each symbol occupies a single interval of length at most $a$. Hence no shift in $[a,p-a]=[a,c]$ connects equal symbols. The mex checks below supply the lower option values. This exclusion also applies whenever a move remains inside the first period.

For wall residues in $[0,a)$ nothing lower is needed. At a residue in $[a,2a)$, subtracting $a$ reaches a $0$. At $x\in[2a,3a)$, it reaches a $1$, while a $0$ is obtained by subtracting $c$ if $x\ge c$, and otherwise by using a move in $I_{x-2a}$. At $x=3a+j$, $0\le j<d$, subtracting $a$ and $c$ reaches values $2$ and $0$, while a move in $I_j$ reaches a $1$. All these witness subtractions are legal in the first period and hence in every period.

For sink representatives $x\in[1,p]$, first consider the very first period. The move $c$ supplies a sink-zero option for every $x\le c$. At $x\in[a+1,2a]$ subtraction of $a$ gives a $1$. At $x=2a+1+j$ it gives a $2$, and an element of $I_j$ gives a $1$. At $x>c$ no move goes into the sink, and the cyclic exclusion precludes an option of value $0$.

In later periods the same nonzero witnesses apply. For a representative $x\in[1,a]$, subtraction of $a$ reaches the final zero block of the preceding period. For a representative $x\in[a+1,2a]$, subtraction of $c$ reaches that block if $x>a+d$. If $x=a+1+j$ with $0\le j<d$, a move in $I_j$ gives a representative in the final zero block instead. Indeed, such a move lies between $x$ and $x+a-1$, so the resulting representative is between $p-a+1$ and $p$. For a representative in $[2a+1,c]$, subtraction of $c$ gives a representative in $[3a+1,p]$, also in that block. These witnesses complete the mex checks.

Each word has a unique starting point of a run of zeros within its period, so its least period is $p$. In the proposed reflection, the wall intervals of values $0,1,2,3$ map respectively to the sink intervals of values $2,1,0,3$, giving the identity.

The finite horizon $c+1$ is sharp. Starting from a valid set, add the move $c+1$. Through heap $c$ its only effect is to duplicate the existing option of value $0$ from a move into the sink. At heap $c+1$ its new terminal option changes the value. In contrast with Theorem 1, no independent cap on candidate moves is needed. An observed sink zero itself gives that cap.

## Transporting expansions through a duality

Let a finite nonempty base $B$ have purely periodic wall and sink nimbers with $g_B(x)=\pi(s_B(t-x))$ on periodic extensions, for an integer $t$ and a permutation $\pi$ of the colors. Then an expansion $U\supseteq B$ preserves both sequences exactly when every added move $z$ is at most $\max B$ and
$$
g_B(n+z)\ne g_B(n)\qquad\text{for all }n\ge0 .
$$
The inequality characterizes ordinary wall-sequence preservation by the mex recurrence. Reflection and relabeling transport it to the same inequality for the periodic sink sequence. For $z\le\max B$, any new sink option at a positive heap with $x-z\le0$ only duplicates a terminal option from the largest original move. Thus the new moves preserve the sink mex as well. If $z>\max B$, that move gives a terminal option at the first positive zero of the old sink sequence, namely at $\max B+1$, so preservation is impossible.

For the words in Theorem 2, the compatible wall moves are exactly the positive $z$ whose residue modulo $p$ lies in $[a,c]$. All such residues change the color because each color block has length at most $a$. Every other residue connects two points of the wall $0$-block. The compatible moves for both games are exactly the integers of $[a,c]$. This gives the identical wall outputs and different sink outputs explicitly when an addition uses any larger representative of a compatible residue.

The additive case of wall–sink reflection was proposed by Bhagat, Larsson, Manabe and Yamashita. Ho's expansion work is the closest wall-only comparison. The window condition above gives the full sink fiber directly, including when the original additive triple is absent. [Bhagat et al., *Additive sink subtraction*](https://arxiv.org/html/2601.18715v3) · [Ho, *On the expansion of three-element subtraction sets*](https://arxiv.org/abs/1202.2986)


## General sink observation horizons

Every finite nonempty sink subtraction set is identifiable up to equality of its entire sink sequence from finitely many values, even if candidate move sets are allowed to be arbitrarily large or infinite. Let $c$ be the reference's largest move. For a reference sequence that is periodic with period $p$ from heap $T\ge1$, agreement through
$$
\max\{c+1,T+c+p-1\}
$$
is sufficient. Independently of any measured period, agreement through $c+(c+1)^c$ is sufficient.

Indeed, observing the first zero at $c+1$ identifies the candidate's largest move as $c$. From heap $T+c$ onward all options are positive and the reference inputs and outputs are periodic with period $p$. For a fixed candidate move set, verifying the mex recurrence on the reference at $p$ consecutive heaps in that range suffices to verify it everywhere in that range. Earlier heaps are covered by agreement, and uniqueness follows by induction on the heap.

For the period-free bound, a window of $c$ successive values determines the next entry for either fixed rule set after heap $c$. Every value is in $\{0,\ldots,c\}$, even if some heaps have fewer distinct options, so there are at most $(c+1)^c$ windows. Agreement through $c+(c+1)^c$ supplies $(c+1)^c+1$ common windows counting the first window, forcing a repetition. Both recurrences then follow the same observed cycle, since each individually sends every window on that cycle to its observed successor.

## Minimal move sets in the interval family

The interval fiber in Theorem 2 has an explicit classification of its minimal representatives under move deletion. Put $J=[a+d,2a]$. Each move in $J$ meets every interval $I_j$. A smaller interior move of the form $a+i$, $1\le i<d$, covers exactly the intervals with $j<i$. A larger one of the form $2a+k$, $1\le k<d$, covers exactly those with $j\ge k$. Consequently the minimal representatives are the $a-d+1$ triples $\{a,t,c\}$ with $t\in J$, and the $d(d-1)/2$ quadruples
$$
\{a,a+i,2a+k,c\},\qquad 1\le k\le i<d.
$$
In particular every valid move set contains a representative of size at most four. The smallest cardinality is three. The one-pass fiber in Theorem 1 has a single minimal representative, namely its consecutive base $B$.
