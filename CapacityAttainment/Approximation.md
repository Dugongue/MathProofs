# Approximating Shannon capacity from graphs with nearly uniform neighborhoods

Suppose we could estimate capacity only for certain Cayley graphs of the alternating group on $M$ letters. The estimate could err by a multiplicative factor as large as $2^{\lfloor M/\log_2 M\rfloor}$. The graphs could be required to have diameter two, as could their complements, and every prescription of adjacency to almost $\log_2 N$ other vertices would have many witnesses, where $N=M!/2$.

**Even this would suffice to compute Shannon capacity to arbitrary precision on every finite graph.** The reduction below gives a rational stopping test. It does not provide the required estimator. It is a worst-case reduction, with no inference about the difficulty of a typical random graph.

For background, [Agentic Information Theory](https://www.gokhanmergen.com/agentic-information-theory/problems/shannon-capacity-computability.html) discusses the computability question. Its earlier alternating-group reduction is also recorded in the [audit of finite product tests](https://itsdavis.com/solved-conjectures/results/shannon-capacity/audit/). We include the type argument to quantify the errors. The additional step is to prescribe a whole subgroup and still impose simultaneous estimates on all neighborhood patterns while allowing coarse oracle answers.

## 1. The restricted estimation problem

All graphs are finite, simple and nonempty. A code of length $k$ in $G$ is a set of words such that each distinct pair has distinct, nonadjacent letters somewhere. Write $\alpha_k(G)$ for its maximum size. Concatenation makes these numbers supermultiplicative, so

$$
\Theta(G)=\lim_{k\to\infty}\alpha_k(G)^{1/k}
         =\sup_{k\ge1}\alpha_k(G)^{1/k}.
$$

Indeed, repeating a fixed code and padding the remainder gives the corresponding lower bound on the limit inferior. In particular the strong power $G^m$, whose independent sets are length $m$ codes, has capacity $\Theta(G)^m$.

Fix any computable sequence of positive integers $h=h(M)$ with $h\to\infty$ and $h/M\to0$. For $M\ge 5$ let

$$
N=M!/2,\quad \ell=\lfloor\log_2 N\rfloor,\quad
r=\ell-8\lceil\log_2\ell\rceil .
$$

Use only orders with $r\ge2$. Given disjoint sets of vertices $U,V$, let $W(U,V)$ count vertices outside $U\cup V$ adjacent to every member of $U$ and to no member of $V$. Put $k=|U|+|V|$. Impose both promises

$$
\begin{aligned}
W(U,V)&\ge (1-2/\ell)N2^{-k} &&(k\le r),\\
\left|W(U,V)/N-2^{-k}\right|&\le 2^{-h} &&(0\le k\le N).
\end{aligned} \tag{1}
$$

The first condition implies that the graph and its complement each have diameter two. It also excludes twins by taking one vertex in each of $U,V$. The second gives high absolute accuracy even for small sets.

**Theorem 1.** Uniform computability of $\Theta$ on all graphs is equivalent to the following task. On an undirected Cayley graph $F$ of $A_M$ of degree $\lfloor(N-1)/2\rfloor$ satisfying (1), return a positive rational $y$ with

$$
2^{-h}\Theta(F)\le y\le 2^h\Theta(F).
$$

The group labels may be provided. No behavior is required outside the promise. Neither a running-time bound nor a computable rate in the two limits for $h$ is needed.

**Theorem 2.** At each sufficiently large $M$ two graphs satisfying the same promises, including the same prescribed degree, have integer capacities attained in one use and capacity ratio at least

$$
N\,2^{-O(h+\log_2 M)}.
$$

They agree on every first-order graph sentence of quantifier depth at most $r$. Thus near-uniform pattern counts and even exact agreement for these logical tests allow a capacity ratio of $N^{1-o(1)}$.

## 2. Prescribing a subgroup

For the rest of the proof take $M$ sufficiently large. Put

$$
d=\left\lceil\frac{4h+24\lceil\log_2 M\rceil}
                        {\lfloor\log_2(M/2)\rfloor}\right\rceil,\quad
m=M-d,\quad H=A_m\subset A_M,\quad L=M!/m!.
$$

The subgroup fixes the last $d$ letters. Since $d=o(M)$, we have $m\ge M/2$, and

$$
4h+24\log_2 M\le\log_2 L\le d\log_2 M=O(h+\log_2 M)=o(M).
\tag{2}
$$

**Completion lemma.** Every undirected Cayley graph $J$ on $H$ extends to an undirected Cayley graph $F$ on $A_M$ satisfying (1) and having degree $D_0=\lfloor(N-1)/2\rfloor$. We may additionally prescribe an inverse-closed set of at most $L^2$ differences outside $H$, specifying each inverse pair as present or absent. For every such extension,

$$
\Theta(J)\le\Theta(F)\le L\Theta(J). \tag{3}
$$

Here edges between $a,b$ depend on membership of $a^{-1}b$ in an inverse-closed set excluding the identity. Prescribe membership on $H$ according to $J$. Honor the additional prescriptions. Every left coset induces a copy of $J$. This gives the lower bound in (3). In a length $t$ code, partition words by the cosets of their letters. Each of the $L^t$ parts has size at most $\alpha_t(J)$ by translating its coordinates into $H$. This gives the upper bound with no randomness.

**Involutions and the degree.** For any permutation $g$ of $M$ letters the equation $z^2=g$ has at most

$$
B_M=4^M M^{M/2}
$$

solutions. A square root commutes with $g$ and permutes its $c$ cycles by an involution. There are at most $2^c c^{c/2}$ such involutions by choosing the moved cycles and pairing them successively. A fixed cycle allows at most one shift squaring to one step. Two exchanged cycles must have the same length $b$, with at most $b$ choices for the initial shift, since the other is then determined. Their product of choices is at most $2^M$. This proves the estimate, and $B_M/N=N^{-1/2+o(1)}$ by the factorial estimate.

Prescribe the remaining nonidentity involutions outside $H$ as well. At least one remains available for a parity correction. Indeed, if $a=4\lfloor M/4\rfloor$, products of $a/2$ disjoint transpositions covering a fixed set of $a$ letters including the last are even and outside $H$. Their number $(a-1)(a-3)\cdots 1$ exceeds $L^2$ for large $M$ by (2). Thus we can set enough of the remaining involutions present (zero or one suffices) that the number still needed for degree $D_0$ is even.

At most $F_0=N/L+L^2+B_M$ differences have now been prescribed, including the identity. The $t$ remaining inverse pairs are of size two. To reach the target degree we need exactly $j$ of these pairs, where $0<j<t$ for large $M$, since $F_0=o(N)$. Select each independently with probability $\rho=j/t=1/2+O(F_0/N)$. The exact degree event has probability at least $1/(t+1)$ because $j$ is a mode of this binomial law, as is seen by taking ratios of successive probabilities.

**How many dependent tests?** Fix a pattern on distinct vertices $a_1,\ldots,a_k$ with $1\le k\le r$. Discard candidates $z$ with any prescribed difference $a_i^{-1}z$, and those for which $a_i^{-1}z$ and $a_j^{-1}z$ are inverse for some distinct $i,j$. The latter equation gives $(a_i^{-1}z)^2=a_i^{-1}a_j$. Distinct indices never produce equal differences. Hence at most a fraction

$$
\eta_k=k F_0/N+k^2 B_M/N
$$

of all vertices is discarded. At a retained candidate, all $k$ bits are independent, and the success probability is $p=\rho^{|U|}(1-\rho)^{|V|}=2^{-k}(1+O(k F_0/N))$. Let $X$ be the number of retained successes and $\mu$ its expectation. Thus $(1-\eta_k)Np\le\mu\le Np$ and $X\le W(U,V)\le X+N\eta_k$.

Two candidate tests can share randomness only if some pair of differences is equal or inverse. Given one candidate and the two indices, there are at most two possible other candidates. The dependency graph therefore has a greedy coloring with $D=2k^2+1$ colors. Within each color the tests are mutually independent.

For completeness, if $X_j$ counts the successes of color $j$, Hölder's inequality gives, for all real $s$,

$$
\mathbb E e^{sX}
\le\prod_{j=1}^{D}\left(\mathbb E e^{sD X_j}\right)^{1/D}
\le\exp\!\left(\mu(e^{sD}-1)/D\right).
$$

Using $s=D^{-1}\ln(1\pm u)$ in the two exponential tail bounds gives

$$
\Pr(|X-\mu|>u\mu)\le 2\exp(-\mu u^2/(3D))
\quad(0<u<1).
$$

The constants follow by integrating $\ln(1+v)\ge v-v^2/2$ and $-\ln(1-v)\ge v$ from zero to $u$.

**All patterns simultaneously.** Uniformly for $k\le r$, the bound (2) and the square-root count give

$$
\eta_k+|2^k p-1|\le\min(1/(3\ell),2^{-h-4})
$$

for large $M$. Indeed $k=O(M\log M)$, $L^2/N=N^{-1+o(1)}$ and $h=o(M)$. In particular $\mu\ge(1-1/\ell)N2^{-k}$ and $N2^{-k}\ge\ell^8$. With $u=1/\ell$ the failure probability per pattern is at most $2\exp(-c\ell^4)$ for an absolute $c>0$. On success the first inequality of (1) follows.

For $k\le h+1$, which eventually lies below $r$, also apply the bound with $u=2^{-h-3}$. Its exponent in magnitude is at least a constant times $N2^{-3h}/\ell^2$, exceeding $\ell^4$ for large $M$. On success the absolute discrepancy in (1) is at most $u+2\eta_k+|2^kp-1|\le 3\cdot2^{-h-3}$. If $k>h+1$, restrict to any $h+1$ prescribed vertices. Its witness count bounds the original count from above and is at most $(1/2+3/8)N2^{-h}$. The lower discrepancy bound follows from nonnegativity. The empty pattern is automatic.

There are at most $(r+1)(2N)^r=\exp(O(\ell^2))$ patterns to check in the probability bound. The union bound gives failure probability smaller than $1/(t+1)$ since $t<N$. Thus some completion passes both the pattern and degree tests. Checking these tests by enumeration and searching all inverse-closed extensions makes this a finite deterministic construction whenever one exists.

## 3. From a general graph to type classes

Let $G$ have $q$ vertices and take $m>q$. A type $a$ is a list of $q$ nonnegative integer counts with sum $m$. Let $T_a$ be the subgraph of $G^m$ on words with those counts, and $P_m=\max_a\Theta(T_a)$. We claim

$$
\frac{\Theta(G)^{m-q}}{(m+1)^q}\le P_m\le\Theta(G)^m.
\tag{4}
$$

The upper bound follows by inclusion. For the other bound set $n=m-q$. Take a maximum code of length $nt$ and retain its largest class of words with the same counts $b_i$. It has size at least $\alpha_{nt}(G)/(nt+1)^q$. Choose integers $a_i\ge\lceil b_i/t\rceil$ summing to $m$, possible since the ceiling sum is at most $n+q$. Append the same string to each word, with $ta_i-b_i$ added occurrences of letter $i$. All resulting words have counts $ta_i$.

Apply a common uniformly random coordinate permutation to the extended words. For each one, the probability that every consecutive block of length $m$ has counts $a_i$ is at least $(m+1)^{-qt}$. Indeed its law is that of independent letters with probabilities $a_i/m$ conditioned on the total counts. The desired block event implies those totals, so conditioning can only increase its probability. In one independent block, $a$ is a most likely type. Moving one count from a letter exceeding its prescribed count to one below its prescribed count increases the multinomial probability whenever the starting type has positive probability, by the ratio of the two masses. A type involving a zero-probability letter has probability zero. There are at most $(m+1)^q$ types.

A permutation achieving at least the expected number of survivors gives a code in $T_a^t$ because all previous distinctions persist. Consequently

$$
\alpha_{nt}(G)\le (nt+1)^q(m+1)^{qt}P_m^t.
$$

Take $t$-th roots and pass to the limit. This argument avoids any need to assume that capacity is additive over disjoint unions.

To realize $T_a$ on $H$, fix one of its words $w$. The alternating group is transitive on the type because some letter repeats. A transposition fixing $w$ corrects the parity of any coordinate permutation sending $w$ to a specified word. On $H$ join distinct $\sigma,\tau$ when $\sigma w,\tau w$ are equal or adjacent in $T_a$. This defines a Cayley graph $J_a$ by invariance under common left translation. The projection preserves every distinction, and choosing one representative per word lifts any code. Thus $\alpha_t(J_a)=\alpha_t(T_a)$ at every length.

## 4. Effective bounds and termination

For $q=1$ return one. For $q>1$ try successively larger $M$ with $r\ge2$, $m\ge \max(5,q+1)$ and $m\ge M/2$. For each type, test whether some extension in the completion lemma exists. Discard an order if any of these finite searches fails. Every sufficiently large order passes.

Let $Y$ be the largest of the rational estimates returned for one successful extension per type. Equations (3) and (4) give the following interval, using also $\Theta(G)\le q$.

$$
\left(\frac{Y}{2^h L}\right)^{1/m}
\le \Theta(G)\le
\left(2^h (m+1)^q q^q Y\right)^{1/m}. \tag{5}

$$

The ratio of the endpoints equals

$$

\left(2^{2h} L(m+1)^q q^q\right)^{1/m}.
$$

Its logarithm tends to zero by (2) for fixed $q$. Given precision $s$, insist before querying on a ratio at most $1+2^{-s-1}/q$, tested by raising to power $m$ over the rationals. The interval width is then at most $2^{-s-1}$. Rational bisection to within $2^{-s-1}$ of the lower endpoint gives the required answer. The queries at the chosen order are independent of one another. Conversely an unrestricted algorithm with absolute error $1/4$ suffices since every capacity is at least one and $h\ge1$. This proves Theorem 1.

The quantifier over orders can be weakened. It is enough to have the promised estimator for any prescribed infinite computably enumerable set of degrees $M$. Enumerate that set in place of all degrees, using the same finite checks.

## 5. Almost maximal separation

Take a transversal $T$ of the left cosets of $H$. All differences $x^{-1}y$ of distinct members of $T$ lie outside $H$, and together they form an inverse-closed set of size at most $L^2$. Apply the completion lemma twice. In the first graph make $H$ independent and $T$ a clique. In the second reverse the roles. In each graph the displayed independent set and clique have sizes $a,b$ with $ab=N$.

At **every** length $j$ the maximum code size is exactly $a^j$. The product of the independent sets gives the lower bound. For the upper bound translate the product clique by a uniform element of $(A_M)^j$. Each word has probability $b^j/N^j$ to lie in it, and any code intersects it at most once. Hence the two capacities are $N/L$ and $L$ exactly. Equation (2) gives the claimed ratio $N/L^2$.

To see the logical agreement, start with two empty tuples in the two graphs. Whenever fewer than $r$ choices have been made, a repeated choice can be copied by repeating the corresponding entry. A fresh vertex can be matched in the other graph by prescribing its adjacencies and nonadjacencies to the earlier distinct entries, using (1). This preserves equality and adjacency and works in either direction. Induction on formulas now gives agreement for all sentences of the stated depth. Atomic formulas agree by construction, Boolean operations preserve agreement, and existential quantification is handled by matching a witness, with the reverse direction obtained by exchanging graphs.

For example one may take $h=\lceil\sqrt M\rceil$. Then both graphs pass every normalized count test in (1) to additive error at most $2^{-\sqrt M}$, yet the ratio exceeds $N\,2^{-C\sqrt M}$ for an absolute constant $C$ at all large orders.

## 6. A small example

On $A_5$ two degree-29 graphs have capacities 12 and 5. In the first graph the point stabilizer is independent and the cyclic subgroup generated by a five-cycle is a clique. In the other graph the roles are reversed. The product argument above proves both exact values. The asymptotic cutoff $r$ is not useful at this order. Instead, both graphs realize every pattern on three vertices at least twice. All normalized pattern counts differ from $2^{-k}$ by at most $1/4$. For $k\ge 3$ this follows by restriction to a triple, and for $k=1,2$ by the degree and the pair bounds below.

This Python check uses zero-based letter labels, with one bit for each inverse pair outside the stabilizer. Translation moves the first prescribed vertex to the identity, so it suffices to test sets containing that vertex.

~~~python
from itertools import permutations, product, combinations

def mul(a,b):
    return tuple(a[i] for i in b)

def inv(a):
    return tuple(a.index(i) for i in range(5))

def even(a):
    return sum(x > y for i,x in enumerate(a) for y in a[i+1:]) % 2 == 0

A = [a for a in permutations(range(5)) if even(a)]
H = {a for a in A if a[4] == 4}
e = A[0]
P = [a for a in A if a not in H and a <= inv(a)]
assert len(A) == 60 and len(H) == 12
assert len({frozenset(mul(x,y) for y in H) for x in A}) == 5

for complete,mask in [(False,761670943), (True,508680192)]:
    S = H-{e} if complete else set()
    for j,a in enumerate(P):
        if mask >> j & 1:
            S.update((a,inv(a)))
    assert e not in S and {inv(a) for a in S} == S and len(S) == 29
    assert S & H == (H-{e} if complete else set())
    rows = [sum(1 << A.index(mul(x,y)) for y in S) for x in A]
    for k in (2,3):
        counts = []
        for rest in combinations(range(1,60),k-1):
            ids = (0,)+rest
            for bits in product((0,1),repeat=k):
                ok = (1<<60)-1-sum(1<<i for i in ids)
                for i,b in zip(ids,bits):
                    ok &= rows[i] if b else ~rows[i]
                counts.append(ok.bit_count())
        print(complete,k,min(counts),max(counts))
        if k == 2:
            assert min(counts) >= 11 and max(counts) <= 19
        else:
            assert min(counts) >= 2 and max(counts) <= 15

    cycle = (1,2,3,4,0)
    a = e
    for _ in range(4):
        a = mul(cycle,a)
        assert (a in S) != complete
    assert mul(cycle,a) == e
~~~
