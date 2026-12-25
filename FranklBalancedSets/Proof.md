# Balanced sets in union-closed families

**Status:** written proofs, by hand, not independently audited. Frankl's union-closed sets conjecture remains **open**. Theorem 1 is an equivalence, Theorem 3 is unconditional, and Theorem 4 assumes Frankl's conjecture and uses a recent theorem of Long. Searches for earlier appearances are described in Section 7.

## 1. Statements

$F$ is a finite union-closed family of distinct finite sets, not $\{\varnothing\}$ and not empty, $V=\bigcup F$, $n=|V|$, $m=|F|$. For $B\subseteq V$ put
$$N^+(B)=\#\{S\in F:B\subseteq S\},\qquad N^-(B)=\#\{S\in F:S\cap B=\varnothing\}.$$
Call $B$ *good* if $N^+(B)\ge N^-(B)$. The empty set is good, and $V$ is good because $N^+(V)=1\ge N^-(V)$. A one-point set $\{x\}$ is good iff $x$ lies in at least half of the members. A pair $\{x,y\}$ is good iff the frequencies of $x$ and $y$ add up to at least $m$, since $f_x+f_y=m+N^+-N^-$.

Bouchard (*Conjectures on union-closed families of sets*, arXiv:2310.02482) conjectured that good sets of every size exist. With his index $x$, the statement $UC_x$ asks for a good set of size $n-x+1$, so $UC_n$ is Frankl's conjecture. He proved $UC_x$ for $x\le\lceil n/3\rceil+1$, i.e. for sizes from about $2n/3$ up, and showed that $UC_{n-1}$ (pairs) implies $UC_n$. He asked for the converse, more generally whether $UC_n$ implies every $UC_x$ (his Question 2.5), and he asked a question on set systems (Question 2.2) that would give $x\le\lfloor n/2\rfloor+1$.

> **Theorem 1.** For each $N\ge1$ the following are equivalent.
> 1. Frankl's conjecture holds for all families on at most $N$ points.
> 2. In every family on $n\le N$ points, every good set $B\ne V$ is contained in a good set with exactly one more point.
> 3. Every family on $n\le N$ points has an ordering $x_1,\dots,x_n$ of $V$ such that $\{x_1,\dots,x_k\}$ is good for every $k=1,\dots,n$.

So, as statements about all families, $UC_n$ implies $UC_x$ for every $x$. With Bouchard's implication from pairs to points:

> **Corollary 2.** Frankl's conjecture is equivalent to this statement: in every union-closed family on at least two points, there are two points whose frequencies add up to at least $m$. Statements 2 and 3 of Theorem 1 hold for all families on at most 12 points.

> **Theorem 3 (unconditional).** Every union-closed family on $n$ points has a good set of each size $k$ with $\lceil n/2\rceil\le k\le n$. That is, $UC_x$ holds for $x\le\lfloor n/2\rfloor+1$.

> **Theorem 4.** Assume Frankl's conjecture. Let $F$ be separating (distinct points lie in different sets of members) and not a power set. Then there is an ordering of $V$ with
> $$N^+(\{x_1,\dots,x_k\})>N^-(\{x_1,\dots,x_k\})\qquad\text{for all }1\le k\le n-1.$$

In a power set, $N^+(B)=N^-(B)$ for every $B$. For $k=n$ there is equality in every family containing $\varnothing$. So Theorem 4 is best possible in both respects.

Theorem 3 rests on a lemma about set systems, which also answers Question 2.2.

> **Lemma 5.** Let $C_0,\dots,C_u$ be $u+1$ subsets of a $u$-element set, repetitions allowed. There is a nonempty $J\subseteq\{0,\dots,u\}$ with $\bigl|\bigcap_{i\in J}C_i\bigr|=|J|-1$.

The number $u+1$ cannot be lowered. For $u\ge1$ copies of the whole $u$-set, every intersection has $u$ elements, while $|J|-1\le u-1$.

## 2. Proof of Theorem 1

**(1) ⇒ (2).** Let $B\ne V$ be good. If $B=\varnothing$, the claim is Frankl's conjecture for $F$. Let $B\neq\varnothing$,
$$K=\{S\in F:S\cap B=\varnothing\},\qquad G=\{S\in F:B\subseteq S\},\qquad \kappa=|K|\le|G|.$$
We look for $b\in V\setminus B$ with
$$\#\{S\in G:b\in S\}\ \ge\ \#\{S\in K:b\notin S\},\tag{1}$$
since the two sides are $N^+(B\cup b)$ and $N^-(B\cup b)$.

If $\kappa=0$, every $b$ works. If $K=\{\varnothing\}$, every $b$ works, because $V\in G$ contains $b$ and the right side is 1. In the remaining cases $\kappa\ge1$ and $K\ne\{\varnothing\}$. Remove inclusion-minimal members from $G$, one at a time, until a subfamily $H$ with $|H|=\kappa-1$ is left. Then $H$ is closed under passing to larger members of $G$. Let $a$ be a new point and
$$F'=K\cup\{(S\setminus B)\cup\{a\}:S\in H\}.$$

* $F'$ is union-closed. For $S\in K$, $T\in H$ we have $S\cup T\in F$ and $B\subseteq S\cup T$, so $S\cup T\in G$. It contains $T$, so it lies in $H$. Unions within $K$ and within $H$ stay in $K$ and in $H$.
* $F'$ has $2\kappa-1$ members, uses at most $n-|B|+1\le n$ points, and is not $\{\varnothing\}$.
* $a$ lies in $\kappa-1$ members, which is fewer than half.

By (1) of the theorem some point of $F'$ lies in at least $\kappa-\frac12$, hence in at least $\kappa$ members. It is not $a$, so it is a point $b\in V\setminus B$, and
$$\#\{S\in K:b\in S\}+\#\{S\in G:b\in S\}\ \ge\ \#\{S\in K:b\in S\}+\#\{S\in H:b\in S\}\ \ge\ \kappa .$$
Subtracting $\#\{S\in K:b\in S\}$ gives (1).

**(2) ⇒ (3).** Start at $\varnothing$ and extend $n$ times. **(3) ⇒ (1).** Take $k=1$. $\square$

*Remarks.* (i) The argument uses Frankl's conjecture only for the auxiliary family, which has at most $n-|B|+1$ points and, for $B\ne\varnothing$, fewer than $m$ members. So Theorem 1 also holds with "on at most $N$ points" replaced by "with at most $N$ members" throughout. (ii) The ordering can start at any point lying in at least half of the members. In particular, under Frankl's conjecture, if $x$ is such a point then some other point has frequency at least $m-f_x$ (for $n\ge2$).

**Proof of Corollary 2.** If Frankl's conjecture holds, Theorem 1 gives a good pair. Conversely, let every family on at least two points have a good pair. Then one of the two points has frequency at least $m/2$. A family on one point is trivial. The last sentence uses the known case of at most 12 points (Vučković–Živković). $\square$

## 3. Proof of Lemma 5

Induction on $u$. If some $C_i$ is empty, take $J=\{i\}$. This covers $u=0$. Suppose all $C_i$ are nonempty, and let $d(p)$ be the number of indices $i$ with $p\in C_i$.

If $d(p)\le|C_i|$ whenever $p\in C_i$, then
$$u+1=\sum_i\sum_{p\in C_i}\frac1{|C_i|}\ \le\ \sum_{p:\,d(p)>0}\ \sum_{i:\,p\in C_i}\frac1{d(p)}\ \le\ u,$$
a contradiction. So there are $i$ and $p\in C_i$ with $d(p)\ge|C_i|+1$. Put $c=|C_i|-1$, so $0\le c\le u-1$. At least $c+1$ indices $j\ne i$ have $p\in C_j$. Apply induction to $c+1$ of the sets $C_j\cap(C_i\setminus\{p\})$, which are subsets of a set of size $c$. This gives a nonempty $J'$, not containing $i$, with
$$\Bigl|\bigcap_{j\in J'}C_j\cap(C_i\setminus\{p\})\Bigr|=|J'|-1 .$$
All sets with index in $J=J'\cup\{i\}$ contain $p$, so $|\bigcap_{j\in J}C_j|=|J'|=|J|-1$. $\square$

## 4. Bouchard's Question 2.2

> **Corollary 6.** Let $T_1,\dots,T_N$ be finite sets, repetitions allowed, with $N\ge|\bigcup T_i|+2$. There is $J\subseteq\{1,\dots,N\}$ with $N-|J|=|\bigcup_{i\in J}T_i|+1$. Already $N-1$ of the sets contain such a subfamily.

*Proof.* Put $u=N-2$ and let $U\supseteq\bigcup T_i$ have $u$ elements. Apply Lemma 5 to the complements $U\setminus T_i$ of $u+1=N-1$ of the sets. For the resulting $J$,
$$\Bigl|\bigcup_{i\in J}T_i\Bigr|=u-(|J|-1)=N-1-|J|.\qquad\square$$

This is the affirmative answer to Question 2.2, where the hypothesis is $N>|\bigcup T_i|+1$. For $N=|\bigcup T_i|+1$ it can fail: take $T_1=T_2=\{1\}$.

## 5. Proof of Theorem 3

$V$ is good. We show that a good set $B$ of size $k\ge\frac n2+1$ yields a good set of size $k-1$. Starting from $V$, this gives all sizes down to $\lceil n/2\rceil$. If $n=1$ there is nothing to prove. For $n\ge2$ we have $k\ge2$.

*Case 1: some $y\in B$ is such that no member $S$ has $S\cap B=\{y\}$.* Then a member disjoint from $B\setminus y$ is disjoint from $B$. So $N^-(B\setminus y)=N^-(B)\le N^+(B)\le N^+(B\setminus y)$, and $B\setminus y$ is good.

*Case 2: for each $y\in B$ there is $S_y\in F$ with $S_y\cap B=\{y\}$.* Put $T_y=S_y\setminus B$. These are $k$ sets inside $V\setminus B$, and $|V\setminus B|=n-k\le k-2$. So $k\ge|\bigcup T_y|+2$, and Corollary 6 gives $J\subseteq B$ with $|J|+|\bigcup_{y\in J}T_y|=k-1$. Here $J\neq\varnothing$, since $k\ge2$. The set $C=\bigcup_{y\in J}S_y$ is a member of $F$ and has $|J|+|\bigcup_{y\in J}T_y|=k-1$ elements. Every member of $F$ is good, because $S\mapsto S\cup C$ maps the members disjoint from $C$ injectively to members containing $C$. $\square$

*Remarks.* The two cases and the reduction to a question like 2.2 are Bouchard's. New here is Lemma 5. The step in Case 2 cannot be continued in the same way: if $n-k=k-1$, the members $S_y=\{y\}\cup(V\setminus B)$ and their unions all have at least $k$ elements, so no member of size $k-1$ is forced.

## 6. Proof of Theorem 4

We use the following theorem of Long (Hexagon 2612.06645, Theorem 1): if Frankl's conjecture holds, then a separating union-closed family whose largest frequency is exactly half of its size is a power set. We read its proof but did not audit it.

We may assume $n\ge2$. By Frankl's conjecture and Long's theorem some point lies in more than half of the members, which is the case $k=1$. Now let $1\le|B|\le n-2$ and $N^+(B)>N^-(B)$. We show that some $b\in V\setminus B$ has $N^+(B\cup b)>N^-(B\cup b)$. Let $K,G,\kappa$ be as in Section 2, so $|G|\ge\kappa+1$. Suppose no such $b$ exists. For every $b\in V\setminus B$ this says
$$\#\{S\in K:b\in S\}+\#\{S\in G:b\in S\}\le\kappa.\tag{2}$$

If $\kappa=0$, this contradicts $V\in G$. So $\kappa\ge1$. As in Section 2 remove minimal members from $G$ until $H$ with $|H|=\kappa$ is left, and form $F'$ from $K$ and $H$. It is union-closed with $2\kappa$ members, $a$ lies in exactly $\kappa$ of them, and by (2) every other point lies in at most $\kappa$. After identification of points with equal columns, Long's theorem says that $F'$ is a power set. So every $b\in V\setminus B$ lies in exactly $\kappa$ members of $F'$. (Each such $b$ occurs, since $V\in H$.) By (2), no member of $G\setminus H$ contains a point of $V\setminus B$. As $G\setminus H\ne\varnothing$, we get $G\setminus H=\{B\}$.

Let $A_0$ be the set of points of $V\setminus B$ with the same column in $F'$ as $a$. A power set contains $\varnothing$ and every one-point set. So $\varnothing\in K$, and $\{a\}\cup A_0\in F'$, that is $B\cup A_0\in H$. Since $B\notin H$, $A_0\ne\varnothing$.

Suppose $K$ has a nonempty member $T$. It does not contain $a$, so it misses $A_0$. The set $T\cup B$ lies in $G$ and is not $B$, so it lies in $H$. It misses $A_0$ too, although all sets in $H$ contain $A_0$. This is a contradiction. So $K=\{\varnothing\}$, $\kappa=1$, $H=\{V\}$ and $G=\{B,V\}$.

For every $X\in F$ we have $X\cup B\in G$, so $X\setminus B$ is $\varnothing$ or $V\setminus B$. Hence all points of $V\setminus B$ have the same column in $F$. Since $F$ is separating, $|V\setminus B|=1$, contrary to $|B|\le n-2$. $\square$

## 7. What is not settled, and credits

* **Smaller sizes without assumptions.** For fixed $k$ no unconditional result is given here. $k=1$ is Frankl's conjecture and $k=2$ is equivalent to it by Corollary 2. Does the existence of good sets of a fixed size $k\ge3$ in all families with $n\ge k$ imply Frankl's conjecture? Does $UC_x$ hold unconditionally for some $x\geq cn$ with $c>\frac12$?
* **Reading of Question 2.5.** Bouchard's question speaks of "a union-closed family $\mathcal A$". Theorem 1 answers it for the statements quantified over all families. We do not claim the implication for a single family without further assumptions; for a single family it follows if Frankl's conjecture holds on at most $n$ points.
* **Relation to frequency rankings.** Das and Wu (arXiv:2412.03862) study the $k$th largest frequency, following Nagel, and show that Nagel's bound follows from Frankl's conjecture by deleting the most frequent points. The statements above concern joint containment and avoidance and are different for $k\ge2$.
* **Sources.** C. Bouchard, arXiv:2310.02482 (Graduate J. Math. 9 (2024)): the statements $UC_x$, the range $x\le\lceil n/3\rceil+1$, $UC_{n-1}\Rightarrow UC_n$, and the reduction used in Section 5. C. D. Long, *Frankl's conjecture and the equality case for union-closed families*, Hexagon 2612.06645. B. Vučković and M. Živković, *The 12-element case of Frankl's conjecture*. The counting in Lemma 5 is the one used in standard proofs of the de Bruijn–Erdős theorem.
* **Search.** We looked through the arXiv and Hexagon listings for union-closed families up to 25 December 2026, the index of this repository, and ran web searches for Bouchard's questions, for the pair form in Corollary 2 and for Lemma 5. We found no earlier answer. Lemma 5 is short and may exist elsewhere in another form.
