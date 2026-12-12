# At most one forced point in a minimal height-six counterexample to Frankl’s conjecture

## Abstract

Let a nonempty union-closed family of nonempty finite sets have height at most six, counting members in a strict inclusion chain. Suppose every point occurs in at most half the members and the ground set has minimum possible size subject to these conditions. We prove that at most one point can be forced by another. Consequently the forcing graph is either empty or a single directed edge with isolated vertices. The number of isolates is unrestricted. The proof counts the sets omitted by two-point avoidance maxima and matches certain low members of a height-three subfamily to distinct members on the opposite side of a frequency inequality.

## 1. Statement and context

Write $G$ for a nonempty finite union-closed family of nonempty finite sets, $U=\bigcup G$, and $n=|U|$. Its height is the largest number of members in a strictly increasing chain. A point means an element of $U$. Throughout, suppose that

* the height is at most six,
* each point occurs in at most $|G|/2$ members, and
* $n$ is minimum among all families with these properties.

These are the strict-majority formulation and the height convention that omit the empty set. Indeed, adjoining the empty set to $G$ gives the usual requirement of frequency at least $(|G|+1)/2$, equivalent by integrality to strict majority in $G$.

For distinct points $x,y$, write $x\to y$ if every member containing $x$ contains $y$. Call a point **terminal** if it has no outgoing arrow, a **leaf** if it has an incoming arrow, a **center** if it has an outgoing arrow, and an **isolate** if it has neither.

**Theorem.** Under the three hypotheses above, there is at most one leaf. If any arrow exists, the entire forcing graph consists of one arrow and isolates.

The preliminary reduction to outward stars and the use of two-point avoidance maxima follow [Malek, Lemma 1 and Corollary 2](https://hexagonmath.org/pdf/2612.00751v1#page=2). That paper obtains a lower bound of fourteen centers in the one-isolate case with a nonempty forcing graph. We also use the method of counting low members in a family of height three and comparing line incidences, as in [the height-five argument, Sections 4–5](https://we-solve.github.io/contributions/frankl-s-union-closed-sets-conjecture-964c25bb/attempt-3/r1/). For earlier height reductions see [Tian](https://arxiv.org/abs/2608.25147). We give the proofs needed here. The key additional step is to count lines through leaves and arbitrary terminals, then cancel the contribution of certain members missing only isolates outside a prescribed line.

## 2. Avoidance and forcing

No singleton $\{x\}$ belongs to $G$. Otherwise adjoining $x$ injects the members avoiding $x$ into those containing it and misses $\{x\}$, contradicting the frequency assumption.

Deleting a point from every member therefore gives a family of nonempty sets. This operation preserves union closure and cannot raise height. Indeed, lift an increasing chain in the image by choosing preimages and taking their successive cumulative unions. If deletion were injective, the frequencies of all remaining points and the size of the family would be unchanged, contradicting minimality. Thus each point $x$ admits a pair $A,A\cup\{x\}\in G$ with $x\notin A$. In particular, distinct points cannot always occur together.

Let $T_x$ be the union of all members avoiding $x$. This is a member, as at least one member avoids $x$. It omits precisely $x$ and all points forcing $x$. The $T_x$ are distinct, since equality of two of them would imply mutual forcing. An arrow strictly increases frequency, so every point is terminal or forces a terminal. At least two terminals exist, since a unique terminal would occur in every member.

For distinct terminals $s,t$, let $G_{st}$ be the family avoiding both, and $T_{st}$ its union. The number avoiding both is at least the number containing both, by adding the two frequency inequalities. The latter number is at least $n-1$, from $U$ and all $T_x$ for $x\notin\{s,t\}$. In particular $T_{st}$ is a member. We will repeatedly use the following observation.

**Four-extension obstruction.** There is no chain of the form
$$
T_{st}\subsetneq A_1\subsetneq A_2\subsetneq A_3\subsetneq A_4
\quad (A_j\in G).
$$
Otherwise $G_{st}$ has height at most two. In a union-closed family of height at most two with maximum $T$, the complements in $T$ of the proper members are nonempty and pairwise disjoint, since any two distinct proper members have union $T$. Thus
$$
n-1\le |G_{st}|\le 1+|T_{st}|\le n-1.
$$
Equality would require $|T_{st}|=n-2$, leaving only two points to add in four strict extensions. This is impossible.

A terminal $s$ cannot have two distinct predecessors $p,q$ with one forcing the other. Indeed, if $p\to q\to s$, then for any other terminal $t$,
$$
T_{st}\subsetneq T_s\subsetneq T_q\subsetneq T_p\subsetneq U
$$
violates the obstruction. The first inclusion is strict because $t\in T_s$, and the next two follow from forcing and absence of mutual forcing. By transitivity and the existence of terminal successors, this rules out any directed path on three distinct points. Hence each center has no predecessor and each leaf is terminal.

If $p,q$ are distinct predecessors of a leaf $s$, the deletion pair for $s$, united with $T_s$, gives $T_s\cup\{s\}\in G$. Since $T_p=U\setminus\{p\}$, we obtain the impossible chain
$$
T_{st}\subsetneq T_s\subsetneq T_s\cup\{s\}
\subsetneq T_p\subsetneq U.
$$
Here $q$ witnesses the penultimate strict inclusion. Thus each leaf has a unique center. This proves the outward-star reduction.

Write $V$ for the terminals, $P\subseteq V$ for the leaves, and put
$$
a=|P|,\quad i=|V\setminus P|,\quad h=|U\setminus V|,\quad n=a+i+h.
$$
Suppose henceforth that $a\ge2$, so $h\ge1$. For each leaf $s$ write $c(s)$ for its center. Then
$T_s=U\setminus\{s,c(s)\}$.

**Compression observation.** On members avoiding a fixed leaf $s$, restriction to $V$ is injective and reflects inclusion. The center $c(s)$ is absent. For any other center $b$ and any leaf $t$ of $b$, membership of $t$ is equivalent there to membership of $b$. Indeed, if a member $A$ avoiding $s$ contained $t$ but omitted $b$, then
$$
T_{st}\subsetneq T_{st}\cup A\subsetneq T_s
\subsetneq T_{c(s)}\subsetneq U
$$
would be strict, since $T_{st}$ omits $t,b$ and $T_s$ contains $b$. The reverse implication is the arrow $b\to t$. Thus all center coordinates are determined monotonically by the terminal coordinates as asserted.

## 3. Lines through leaves

For $s\in P$ and $t\in V\setminus\{s\}$ put
$$
B_{st}=V\setminus T_{st}.
$$
Call the distinct such sets lines and denote their family by $\mathcal B$, with $b=|\mathcal B|$. Each line contains at least one leaf and at least two terminals. A pair consisting of a leaf and a different terminal lies on exactly one line. More precisely, if $u,v\in B_{st}$ are distinct and $u$ is a leaf, then $T_{st}=T_{uv}$. Indeed $T_{st}\subseteq T_{uv}$, and strict inclusion would give four extensions by continuing through $T_u,T_{c(u)},U$. This proves uniqueness and gives a well-defined member $T_B$ for each line $B$. No uniqueness for pairs of isolates is assumed.

Let $r_s$ denote the number of lines through the leaf $s$. Choose $p$ of minimum degree $r=r_p$, then choose $q\ne p$ of minimum degree among the remaining leaves, and write $r'=r_q$. Put $d=\max(0,r-a+1)$. We claim that
$$
 b\ \ge\ \binom{r+1}{2}-\binom d2+(r'-r). \tag{1}
$$

Write $u_B=|B\cap P|\ge1$. For each leaf $s$,
$$
\sum_{B\ni s}u_B=a-1+r_s,
$$
because each other leaf is counted exactly once. If $r\le a-1$, Cauchy–Schwarz yields
$$
 b=\sum_{s\in P}\sum_{B\ni s}\frac1{u_B}
 \ \ge\ \sum_{s\in P} f(r_s),\qquad f(x)=\frac{x^2}{a-1+x}.
$$
The function $f$ is increasing and convex for $x\ge1$. For $a\ge3$,
$(a-1)f'(1)=(a-1)(2a-1)/a^2\ge1$. Consequently
$$
 b\ge a f(r)+(a-1)f'(r)(r'-r)\ge a f(r)+r'-r.
$$
The identity
$$
 a f(r)-\binom{r+1}2=\frac{r(r-1)(a-1-r)}{2(a-1+r)}
$$
proves (1) in this case. If $a=2$ and $r\le a-1$, then $r=1$ and $b\ge r'$, as required.

If $r>a-1$, use $1\ge u-\binom u2$ for every integer $u\ge1$. Counting pairs of leaves once gives
$$
 b\ge\sum_B\left(u_B-\binom{u_B}2\right)
 =\sum_{s\in P}r_s-\binom a2
 \ge ar-\binom a2+(r'-r).
$$
Here $ar-\binom a2=\binom{r+1}2-\binom d2$, proving (1).

## 4. Counting the members avoiding $p,q$

Set $B=B_{pq}$, $T=T_{pq}$ and $M=T\cap V=V\setminus B$, with $m=|M|=a+i-|B|$. The subfamily $G_{pq}$ has height at most three, since $T$ extends through $T_p,T_{c(p)},U$. By the compression observation its terminal traces form a union-closed family $\mathcal H$ of the same size and height, with maximum $M$.

Let $Q_1,\dots,Q_j$ be the maximal proper members of $\mathcal H$, and let
$$
D_\nu=M\setminus Q_\nu,\qquad D_0=M\setminus\bigcup_{\nu=1}^jD_\nu .
$$
The $D_\nu$ for $\nu\ge1$ are nonempty and disjoint, since distinct maximal proper members have union $M$. Each $D_\nu$ accounts for a different line through $p$ other than $B$. Indeed, choose $x\in D_\nu$. The member with trace $Q_\nu$ avoids $p,x$, so $B_{px}\subseteq B\cup D_\nu$. It contains $x\notin B$, and the disjointness shows that the lines so obtained are distinct. Thus $j\le r-1$.

Call all members of $\mathcal H$ except the maximum and the maximal proper members low. For a low member $X$ write
$$
J_X=\{\nu\ge1:X\subseteq Q_\nu\},\qquad E_X=D_0\setminus X.
$$
Here and below the index $\nu$ runs only up to $j$. The set $J_X$ is nonempty and
$$
M\setminus X=E_X\ \cup\!\!\bigcup_{\nu\in J_X}D_\nu.
$$
Indeed $X\cup Q_\nu$ is $Q_\nu$ or $M$. Distinct low members are incomparable by the height bound. Their union is therefore the maximum or a maximal proper member, so their $E_X$'s are disjoint and their $J_X$'s intersect in at most one index.

At most $|D_0|$ low members have $E_X\ne\varnothing$. All others have $|J_X|\ge2$, since a single missing block would make $X$ maximal proper. Among these remaining low members let $e$ count those for which every $D_\nu$, $\nu\in J_X$, consists entirely of isolates.

Each of the other remaining low members can be assigned a distinct pair of indices in $J_X$, at least one of whose blocks contains a leaf. At most $a-2$ blocks can contain a leaf, since $p,q\notin M$. Pad the list of $j$ blocks to $r-1$ slots by empty slots. At least $d=\max(0,r-a+1)$ slots have no leaf, so the number of usable pairs is at most $\binom{r-1}2-\binom d2$. Using $j+|D_0|\le m$ gives
$$
 |G_{pq}|\le 1+m+\binom{r-1}2-\binom d2+e. \tag{2}
$$

## 5. Matching the exceptional members

For each of the $e$ low traces $X$ just singled out, choose different $\nu,\mu\in J_X$ and isolates $x\in D_\nu,\ y\in D_\mu$. Write $\widehat X$ for the original member with terminal trace $X$. Then $\widehat X\subseteq T_{xy}$.

**Claim.** The member $T_{xy}$ contains every leaf.

Indeed, every leaf in $M$ belongs to $X$, since $E_X=\varnothing$ and only blocks of isolates are missing. Suppose a leaf $s\in B$ were absent from $T_{xy}$. Then $T_{xy}\subseteq T_{sx}$, with equality forced by the four-extension obstruction applied to the terminal pair $x,y$, continuing through $T_s,T_{c(s)},U$. But the original member with trace $Q_\nu$ avoids $s,x$ and contains $y$, contradicting $T_{sx}=T_{xy}$. This proves the claim.

The resulting $T_{xy}$'s are distinct for different $X$. If the same member were assigned to another low trace $X'$, it would contain $\widehat X'$, so $X'$ would also omit $x,y$. Then $J_X,J_{X'}$ would share $\nu,\mu$, which is impossible. None of the assigned members equals $U$ or any $T_z$, since each omits at least two terminals whereas $T_z$ omits at most one terminal. None equals a line maximum $T_C$, since every line contains a leaf.

Now count members containing both $p,q$. There are $n-1$ from $U$ and the one-point maxima, another $b-r-r'+1$ line maxima from lines through neither $p$ nor $q$, and the $e$ distinct members just constructed. These classes are disjoint, since each line maximum omits at least two terminals. Thus
$$
 |G_{pq}|\ge n+b-r-r'+e. \tag{3}
$$
Combining (2) and (3) cancels $e$. Substituting $n=a+i+h$ and $m=a+i-|B|$, we obtain
$$
\begin{aligned}
 b&\le 1-h-|B|+r+r'+\binom{r-1}2-\binom d2\\
 &=\binom{r+1}2-\binom d2+(r'-r)+2-|B|-h.
\end{aligned}
$$
Since $|B|\ge2$ and $h\ge1$, this contradicts (1). Therefore $a\le1$. The outward-star reduction now proves the theorem. $\square$

The argument leaves two possibilities for a minimum-ground counterexample at this height. All points could be terminal with no forcing relations, or a single pair of points could form a directed edge. A proof of the full height-six assertion must also exclude these possibilities.
