# Four strengths of agreement in finite windows

Work in $\mathsf{RCA}_0$. A row is a binary function on the natural numbers. An array codes all its rows by one set. A sample is a strictly increasing sequence $f$ satisfying the additional separation rule

$$
i<j\implies g(f(i))<f(j)
$$

for an arbitrary input function $g$. In a window of positions the votes for row $r$ are its values at the corresponding sample points. All windows below have positive odd length, so each row has a majority bit. A window **agrees through** $k$ if all its points have the same word of bits on rows $0,\dots,k$. We will also allow the weaker requirement that a strict majority of the points carry one common word. A separate majority in every coordinate need not give such a word. For example, the three words $100,010,001$ have coordinate majorities $000$.

## 1. Arbitrarily long windows with independent answers

**Theorem.** Given an array, any sequence of finite row bounds $d(k)$ and any prescribed positive odd window lengths $w(k)$, there is a sample whose consecutive windows of those lengths agree through $d(k)$ in window $k$. This holds in the base theory, even if the sample must lie inside an additional given unbounded set $S$.

**Proof.** To fill one window put $q=2^{d(k)+1}$ and $m=w(k)$. Take $q(m-1)+1$ candidate points in $S$, each the least point above every previously chosen point and every value of $g$ at a previously chosen point. Include the earlier windows in this test. At the very first choice use the least element of $S$. Give each candidate its word as a number below $q$. If every word occurred at most $m-1$ times, summing the occurrence counts would give at most $q(m-1)$ candidates. Keep the first $m$ occurrences of the least word meeting the quota.

This procedure requires no infinite homogeneous reservoir. All searches for the next candidate terminate by unboundedness. Finite counting uses bounded induction, and existence of a completed finite run through any given stage follows by $\Sigma^0_1$ induction on codes of runs. The deterministic runs are compatible, giving the sample by $\Delta^0_1$ comprehension. In particular the construction works when $d(k)$ grows much faster than the total length of all preceding windows. $\square$

## 2. A finite list of persistent majorities

**Theorem.** The following principle is equivalent to $\mathsf{B}\Sigma^0_2$. For every finite list of $a$ rows there is a sample in consecutive triples such that for each row its majority is the same in every triple. The reversal still holds if only eventual constancy is required, with one common starting triple for the finite list.

**Proof.** In the forward direction color each natural number by its $a$-bit word. If each of the $2^a$ classes is bounded, apply $\Sigma^0_2$ bounding to the assertions that there is a cutoff after which a given word never occurs. A common bound would exclude every word beyond it. From an unbounded class greedily choose a separated sample. This gives unanimous triples.

Conversely let $p$ be any coloring with $b>0$ colors. Use the $b$ rows testing $p(x)\le i$, for $i<b$. Take $g$ identically zero. The least threshold with a positive majority in a triple is its median color. After the common starting triple this least threshold is fixed, since all threshold answers agree with those in the starting triple. The median occurs among the three colors even when all are different. Hence its class is unbounded.

To derive bounding explicitly, let $\theta(i,u,v)$ be bounded with arbitrary set parameters and suppose

$$
\forall i<b\ \exists u\ \forall v\ \theta(i,u,v).
$$

If no common strict bound on $u$ exists, then at each stage $s$ there is some $i<b$ such that every $u<s$ has a counterexample. For this $i$, $\Sigma^0_1$ bounding collects those finitely many counterexamples below a single $t$. Search in code order for the first pair $(i,t)$ with $i<b$ and $\forall u<s\ \exists v<t\ \neg\theta(i,u,v)$, and color $s$ by its first coordinate. The search is total. An unbounded color class for $i$ contradicts any witness $u$ for that $i$ by taking a stage $s>u$ in the class. This proves the bounding scheme in its usual normal form, with any extra existential witnesses paired into $u$. $\square$

## 3. Separate unknown tails and a common local vote

**Theorem.** The following assertion is equivalent to cohesiveness, $\mathsf{COH}$. Given countably many rows and arbitrary positive odd window lengths, there is a sample such that

* in window $k$ a strict majority carries one common word through row $k$,
* for each row its majority bit is eventually constant across windows.

No function giving the stabilization times or final answers is requested. Length three alone suffices for the reversal.

**Proof.** Apply cohesiveness to the sets where the rows are one. The resulting unbounded set $S$ is eventually on one side of each row separately. Use Theorem 1 inside $S$ with $d(k)=k$. For any fixed row the windows eventually start beyond its cutoff in $S$, so the second requirement follows. This reasoning uses only one cutoff at a time.

In the other direction, in each triple $k$ take the first sample point whose word through $k$ occurs at least twice in that triple. The local promise makes this bounded selection total. For every $r\le k$ the selected point realizes the majority bit of row $r$. Thus for any fixed $r$ the selected points eventually all take its final bit. The points increase strictly and their range exists by bounded search, giving a cohesive set. The length-three example in the introduction explains why a decoder that simply reads the coordinate majorities needs the joint local promise. $\square$

## 4. Known error budgets on sparse pairs

**Theorem.** The following assertion is equivalent to $\mathsf{ACA}_0$. The inputs are binary pair colorings $c_n(x,y)$ for $x<y$, a budget $e(n)$, a gap function $g$, and arbitrary pairs of positions

$$
k\le a(n,k)<b(n,k).
$$

There is a sample such that for each $n$ some bit agrees with

$$
c_n(f(a(n,k)),f(b(n,k)))
$$

for all but at most $e(n)$ indices $k\ge n$. The output consists solely of the sample. Even requiring this for the fixed disjoint pairs $(2k,2k+1)$ and the fixed growing budget $e(n)=n$ implies the full assertion.

**Proof of the upper bound.** We prove a stronger conclusion with no errors and all pairs of positions $n\le i<j$. A useful operation in arithmetical comprehension takes a given list of unary binary tests and constructs nested unbounded classes by successively fixing a side of each test. Form once the set of all finite binary words whose matching class is unbounded. Membership is arithmetical relative to the test array. The empty word qualifies, and at least one of the two successors of any qualifying word qualifies, since two bounded classes have bounded union. Always take the first qualifying successor. This constructs a single sequence of sides without iterating comprehension along an infinite sequence of new set parameters.

Apply the operation to all tests $y\mapsto c_n(x,y)$ indexed by pairs $(n,x)$, setting the test to zero when $y\le x$. Call the chosen sides $L(n,x)$. Construct an increasing sequence $h$ greedily. When choosing $h(j)$, require agreement with $L(n,h(i))$ for every $i<j$ and $n\le i$. Require also separation from all earlier points according to $g$. A sufficiently long finite initial segment of the chosen sides covers this finite list of tests, and its matching class is unbounded. Thus

$$
c_n(h(i),h(j))=L(n,h(i))\qquad(n\le i<j).
$$

Apply the unary operation a second time to the rows $i\mapsto L(n,h(i))$. Choose increasing indices $u(j)$ matching the first $j+1$ selected sides. Then $f(j)=h(u(j))$ works because $u(i)\ge i$. The two applications have fixed finite depth. In particular this argument does not assume the existence of a sequence of successively chosen infinite Ramsey solutions.

**Proof of the reversal.** Let $p$ be an injection and use

$$
c_n(x,y)=1\quad\Longleftrightarrow\quad (\exists t<x)\ p(t)=n.
$$

Set $g$ identically zero. Use the fixed pairs and budget in the statement. For each $n$ take the majority of the $2n+1$ observations with $n\le k\le 3n$. At most $n$ can disagree with the promised bit, so this bounded calculation recovers that bit without a sequence of witnesses. If $n$ is absent from the range, all observations are zero. If $p(t)=n$, all observations with $k>t$ are one, forcing the promised bit to be one by considering $n+1$ such indices. The bounded majority calculation therefore gives the range by comprehension.

For completeness, ranges of injections give existential number projection of any set $A$ of pairs. At stage $s$ decode $(n,t)$ from $s$ and output $2n$ if $t$ is the least witness to $(n,t)\in A$, and $2s+1$ otherwise. The outputs are injective and their even part codes the projection. Complements and finitely many projections give comprehension for each arithmetical formula. $\square$

The upper bound allows tests on every pair of a tail. The reversal reads only disjoint edges and ignores the second endpoint. The information used by the reversal is a known bound on the number of wrong answers, even though their locations are unrestricted.
