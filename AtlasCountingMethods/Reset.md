# Reset words from one pair of states

[Problem 270](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether every synchronizing deterministic automaton on $n$ states has a reset word of length at most $(n-1)^2$. This note gives bounds for a restricted family, including the three binary configurations excluded in Theorem 5.9 of [Goel](https://hexagonmath.org/pdf/2611.00635v1). In those configurations we obtain $(5/4)n^2+O(n)$ under strong connectivity and synchronization, and the conjectured bound in a distance range specified below. Uniform completions conditioned on strong connectivity and synchronization violate the conjectured bound with probability at most $\exp(-\Omega(n\log n))$. The worst case at large distances remains open.

## An equality graph

Write $q.w$ for the state reached from $q$ by reading $w$ from left to right. A reset word sends all states to one state. Suppose $Q=E\sqcup X$, with $s\in E$, $y\in X$ and $r=|X|\ge2$.

* Every letter $c$ acts on $X$ by a permutation $P_c$ of $X$ followed by replacing output $y$ by $s$.
* All states in $E$ are reachable from $s$. Let $D$ be their maximum shortest distance from $s$.
* There are strictly positive letter probabilities and positive state weights $\alpha_q$ stationary under the random letter. Writing $Kc^{-1}=\{q:q.c\in K\}$ and $\alpha(K)=\sum_{q\in K}\alpha_q$, this means $\mathbb E_c\alpha(Kc^{-1})=\alpha(K)$ for all $K$. The weights on $E$ are integral and those on $X$ have a common nonzero fractional part.

**Theorem 1.** Join $y.w$ to $s.w$ for all words of length at most $D+r-1$, including the empty word. Synchronization holds exactly when this undirected graph is connected. If the edges through depth $h$ already connect it, the shortest reset length satisfies

$$
 \operatorname{rt}\le (h+1) \left(\left|\{\alpha(K): K\subseteq Q,\ \alpha(K)\ge\max_q\alpha_q\}\right|-1\right).
$$

For half-integral weights this gives $\operatorname{rt}\le 2(D+r)(\alpha(Q)-\max_q\alpha_q)$ in the synchronizing case.

**Proof.** Suppose a nonconstant binary labeling $f$ agrees along every edge through depth $D+r-1$. Write $P_w x$ for the result of the permutation word alone. Then

$$
 f(x.w)=f(P_w x)\quad(x\in X,\ |w|\le D+r).
$$

Indeed, if the first permutation outputs $y$, its actual output $s$ agrees with $y$ in label after the remaining suffix. Induct on word length. Likewise $f(s.w)=f(P_w y)$ through length $D+r-1$. Consequently $f$ is nonconstant on $X$, since every $q\in E$ has a word $v_q$ of length at most $D$ from $s$.

Identify points of $X$ agreeing in label after every permutation word. Words of length at most $r-2$ suffice for this test. The partition by labels starts with two parts, and each refinement by one more step either stabilizes or increases the number of parts. The permutations induce permutations on the final classes by stability and surjectivity. Map $q\in E$ to the class of $P_{v_q}y$ and $x\in X$ to its own class. This map commutes with the letters. Indeed the chosen representative of each state agrees with it in label through suffixes of length $r-1$, since $D+(r-1)=D+r-1$. After one letter this leaves the required $r-2$ tests. The permutation quotient has at least two classes and prevents a reset.

Conversely let $f=1_K$ for a nonempty proper $K$. A letter changes $\alpha(K)$ modulo one by the common fractional part times $f(s)-f(y)$, since the exceptional images replace $y$ by $s$. If the graph is connected through depth $h$, a word $w$ of length at most $h$ separates the two labels. Apply this calculation to $Kw^{-1}$ to get two distinct preimage weights at lengths at most $h+1$. At least one differs from $\alpha(K)$. At any fixed length the expected preimage weight is $\alpha(K)$ by stationarity. Thus some word of length at most $h+1$ increases the weight strictly. Starting at a heaviest singleton, repeat until reaching $Q$. Prepending the successive words to the accumulated word gives the bound. This uses the stationary extension method of [Berlinkov](https://arxiv.org/abs/1203.3402). $\square$

Breadth-first search on ordered pairs forms the graph. Given a word changing the weight, take its shortest suffix of nonzero change. If that suffix decreases the weight, replace its first letter using stationarity on the preimage under the remaining suffix. Some replacement increases the weight.

## Three binary configurations

Use $X=\{y,x\}$ in that order, letters $a,b$, and $m=|E|=n-2$. Let $F$ swap $y,x$ and $I$ fix them. From $E$ there are two incoming edges to each ordinary state other than $s$. The remaining two target slots of edges from $E$ are given below. These are Goel's exceptions in order with $x=x_1$ and $y=x_2$.

| Case | $P_a$ | $P_b$ | remaining slots | $(\alpha_y,\alpha_x)$ | $T=\alpha(Q)$ |
|---|---|---|---|---|---|
| A | $F$ | $I$ | $y,s$ | $(1/2,1/2)$ | $n-1$ |
| B | $F$ | $F$ | $y,s$ | $(1/2,1/2)$ | $n-1$ |
| C | $F$ | $I$ | $y,x$ | $(1/2,3/2)$ | $n$ |

Use uniform letter probabilities and weight one on $E$. In A and C the exceptional inputs contribute $\alpha_y+\alpha_x$ to each of $x,s$ before division by two. In B they contribute $2\alpha_y$ to $x$ and $2\alpha_x$ to $s$. Adding the two remaining slots proves stationarity.

**Theorem 2.** Assume strong connectivity and synchronization in any row. Put $N=2(T-\max_q\alpha_q)$. Then

$$
 \operatorname{rt}\le N+\sum_{j=1}^{D+1}
 \left(\min\{T-1,2(m-j)\}+m-j+2\right).
$$

In particular if $D/n\le c<1-1/\sqrt{6}$ for fixed $c$, the Černý bound holds for all sufficiently large $n$.

**Proof.** Write $l(K)$ for the shortest length of a weight-increasing word, and take shortest such words in the extension procedure. Every shorter word leaves the weight unchanged by stationarity. Thus if $l(K)>j\ge1$, the labeling $1_K$ agrees along pair edges through depth $j-1$ by the fractional part calculation. On the ball of ordinary states at distance at most $j-1$ from $s$, labels are determined by the labels on $X$ by the suffix induction above. Shortest paths from $s$ to ordinary states never visit $X$, since they would return through $s$. Thus $D\le m-1$ and this ball contains at least $j$ points for $j\le D+1$.

At an integer weight both exceptional labels coincide and that same label fills the ball. With label zero at most $m-j$ positive integer weights are possible, and complementation gives the same bound for label one among proper sets. There are also at most $T-1$ positive proper integer weights overall.

At a nonintegral weight the exceptional labels are opposite. We may count the weight in the orientation $1_K(y)=0$. If it is one, replace $K$ for counting purposes by $Ka^{-1}$. Its weight is unchanged, its exceptional labels swap since $1_K(s)=1_K(y)$, and its cost is at least $l(K)-1$. Thus after orientation the labels on at least $j-1$ ordinary states are fixed by the ball of radius $j-2$ (empty for $j=1$). There are at most $m-j+2$ possible weights since each remaining ordinary state has weight one.

Each weight occurs at most once in the procedure, with at most $N$ steps. Summing the numbers of costs exceeding $j$ from $j=0$ through $D+1$ gives the formula by Theorem 1. For $u=D/n$ the bound divided by $n^2$ is

$$
 \int_0^u \big(\min(1,2-2v)+1-v\big)\,dv+O(1/n).
$$

For $u\ge 1/2$ this integral is $5/4-3(1-u)^2/2$, proving the stated conclusions. $\square$

## Uniform completion

**Theorem 3.** Fix a row and assign the $2m$ target slots uniformly to the labeled outgoing positions of $E$. With probability tending to one the automaton is strongly connected and has a reset word of length $O(n\log n)$. Conditional on strong connectivity and synchronization, the probability that the reset length exceeds $(n-1)^2$ is at most $\exp(-\Omega(n\log n))$.

**Proof.** Redirect both remaining slots to $s$. This yields the uniform two-in, two-out model on $E$ with labeled outgoing positions. Shortest distances from $s$ to ordinary vertices are unchanged because the modified edges now lead straight back to $s$. If $s$ reaches every ordinary vertex then the original automaton is strongly connected. Indeed $y$ is reached from an ordinary vertex and $x$ from $y$. In the redirected graph all vertices can get back to $s$ by equality of incoming and outgoing counts on every cut. Restore the edges and continue through $X$ to $s$ whenever necessary.

Expose redirected targets in breadth-first order, starting with $s$. Process both arcs of each vertex in order. If exploration terminates early, expose the unused positions in a fixed order to finish the list. This is still a uniform sequence of the target slots by deferred decisions. Before termination, after $i$ vertices have been processed the queue size $q_i$ is the number of distinct vertices in the first $2i$ targets together with $s$, minus $i$. This formula includes the step where the queue first empties.

For $1\le i\le m/2$, the probability that the first $2i$ targets touch at most $k=\lfloor(1+\delta)i\rfloor$ vertices, with $\delta=1/100$, is at most

$$
 \frac{\binom mk\binom{2k}{2i}}{\binom{2m}{2i}}
 \le \left[(m/i)^{\delta-1}
 (e(1+\delta)/\delta)^{2\delta}\right]^i
 \le (i/m)^{0.8i}.
$$

Indeed $\binom{2m}{2i}\ge\binom mi^2$, $\binom mk/\binom mi\le(m/i)^{k-i}$ and $\binom mi\ge(m/i)^i$. Bound the second numerator factor by choosing the $2(k-i)$ omitted slots using $\binom ab\le(ea/b)^b$ and monotonicity of that upper bound in $b\le a$. The same estimate holds for the last $2i$ targets. The sums tend to zero by domination by a geometric series. For any cut after $2i$ targets, the number of distinct targets on either side minus half its length is the same, namely half the number of split pairs. Hence with high probability $q_i\ge\delta\min(i,m-i)$ for every $1\le i<m$ reached by the search. This prevents premature termination. At a layer boundary the next layer processes the entire current queue. Thus the processed count first grows geometrically up to half, then the unprocessed count shrinks geometrically, giving $D=O(\log m)$.

By Theorem 1 and its proof, failure to synchronize under strong connectivity requires a two-coloring flipped by $a$, and preserved by $b$ in A and C or flipped by $b$ in B. If $l$ ordinary vertices have color zero, $2l+O(1)$ original slots have color zero. The required number of zero targets from ordinary positions is $m$ in A and C and $2(m-l)$ in B. In every feasible case the number of zero slots is $m+O(1)$. Their positions are uniform, so a prescribed coloring succeeds with probability at most $O(m)4^{-m}$. Even summing over $2^{m+2}$ colorings gives a vanishing probability. The first assertion follows by Theorem 1.

For the stronger tail, assume strong connectivity and $D\ge m/3$. There are at least $m/3$ nonempty layers. At most $m/16$ layers have more than 16 vertices. Even after omitting the initial layer and layers starting after $7m/8$ vertices have been processed, at least $m/8$ layers of size at most 16 remain for large $m$. Consequently there are at least $m/8$ steps starting with $q_i\le16$ and $i\le7m/8$.

Call a target a repeat if already discovered, including $s$ and any vertex seen at the first arc of the current step. Each step changes the queue by one minus the number of repeats. Up to the stated cutoff a positive step starting at size at most 16 increases $\min(q_i,17)$ by one. Decreases of this truncated queue require a repeat at a step starting at size at most 17. Since its range has length 17, at least $(m/8-17)/2$ steps must contain a repeat while starting at size at most 17. For such a starting size there are at most $2q_i\le34$ unused slots belonging to discovered vertices. After one fresh target this increases by at most one. Thus, conditionally on all previous exposures, the probability of a step starting at size at most 17 and containing a repeat before the cutoff is at most $70/(m/4-1)$. Declare the event false after early termination.

For large $m$ choose $\lfloor m/20\rfloor$ of these steps. A union bound over at most $2^m$ choices and successive conditioning bound the probability by $\exp(-\Omega(m\log m))$. Theorem 1 gives the conjectured bound for $D<m/3$ and large $m$. Conditioning costs a factor tending to one by the first assertion. $\square$

## Finite checks

Use Python 3.11 or later with assertions enabled and the Universal Engine module `graphs.py` from EngineArithmetic in the same directory. Its SHA-256 is `fb639f5f3f8c9ddf9f370ecd0255ae54d255c8c0872f5cbbd8fccfd3bafeb364`. The equality graph is a constraint system with one binary variable per state. Each edge permits exactly the two equal pairs. Variable elimination counts admissible labelings and direct enumeration checks that count. A separate subset search computes the exact shortest reset length. We use three ordinary vertices and include a fourth example with three exceptional states. The columns count distinct completions, completions reaching all ordinary states from $s$, synchronizing completions among these, and the largest finite threshold among these. These finite tests do not verify the general proofs.

~~~text
180 148 148 13
180 148 148 12
180 148 132 15
180 148 144 12
~~~

~~~python
from itertools import permutations
from collections import deque
import graphs

def threshold(A, n):
    start = frozenset(range(n))
    queue = deque([(start, 0)])
    seen = {start}
    while queue:
        S, d = queue.popleft()
        if len(S) == 1:
            return d
        for c in A:
            T = frozenset(c[u] for u in S)
            if T not in seen:
                queue.append((T, d + 1))
                seen.add(T)

def test(r, P, last, weights):
    # exceptional labels 0 through r-1, ordinary labels r through r+2
    s, n = r, r + 3
    base = [[i or s for i in p] for p in P]
    total = connected = synced = largest = 0
    for z in sorted(set(permutations((0, last, s+1, s+1, s+2, s+2)))):
        total += 1
        A = [base[j] + list(z[j::2]) for j in range(2)]
        for v, w in enumerate(weights):
            assert sum(weights[i] for c in A for i in range(n)
                       if c[i] == v) == 2*w
        labels, D = {s}, 0
        while True:
            new = labels | {c[i] for i in labels for c in A if c[i] >= s}
            if new == labels:
                break
            labels, D = new, D+1
        if len(labels) < 3:
            continue
        connected += 1
        edges = {(0, s)}
        for _ in range(D+r-1):
            edges |= {tuple(sorted((c[i], c[j]))) for i, j in edges for c in A}
        problem = dict(kind='graphs', domains=[2]*n, constraints=[
            dict(scope=[i, j], allowed=[[0, 0], [1, 1]])
            for i, j in sorted(edges) if i != j])
        result = graphs.solve(problem)
        assert graphs.verify(problem, result)
        count = result['certificate']['count']
        assert count == sum(all((mask >> i ^ mask >> j) & 1 == 0
                                for i, j in edges) for mask in range(1 << n))
        length = threshold(A, n)
        assert (count == 2) == (length is not None)
        if length is not None:
            synced += 1
            assert length <= (sum(weights)-max(weights))*(D+r)
            if r == 2:
                T = sum(weights)//2
                bound = sum(weights) - max(weights)
                bound += sum(min(T-1, 2*(3-j)) + 5-j for j in range(1, D+2))
                assert length <= bound
            largest = max(largest, length)
    print(total, connected, synced, largest)

assert __debug__
test(2, [[1, 0], [0, 1]], 2, [1, 1, 2, 2, 2])
test(2, [[1, 0], [1, 0]], 2, [1, 1, 2, 2, 2])
test(2, [[1, 0], [0, 1]], 1, [1, 3, 2, 2, 2])
test(3, [[1, 2, 0], [1, 0, 2]], 3, [1, 1, 1, 2, 2, 2])
~~~
