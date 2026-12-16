# Exact counts by switching chord endpoints

Consider the single-permutation instance of [Atlas 203](README.md).
In cyclic order the vertices are $u_0,v_0,\ldots,u_{N-1},v_{N-1}$.
The boundary edges are blue, and chord $i$ joins $u_i$ to $v_{\pi(i)}$.
Assume the three edges at each vertex are distinct.

**Result.** There is a symmetric binary matrix defined below with two
switches and a free diagonal bit per chord. Given a choice of rank $d$,
we recover **all exact matching counts** with at most $2^{d+1}$ univariate
determinants and $2^{O(d)}\operatorname{poly}(N)$ bit operations.
We can find such a choice of rank at most $d$, or certify none exists,
in $N^{O((d+1)^2)}$ time. This is deterministic polynomial time for
fixed $d$. We give cubic braces where every choice has linear rank.
The unrestricted decision problem remains unresolved by this method.

## Where the signs come from

Use a bipartite determinant, signing the entry in row $i$, column $j$
positive for $i\le j$ and negative otherwise. Weight each red edge by
$t$. The sign of a perfect matching with red subset $S$ is
$(-1)^{q_A(x)}$, where $x$ is the indicator of $S$, $A$ is the binary
chord crossing matrix, and

$$
q_M(x)=\sum_{i<j}M_{ij}x_ix_j\pmod 2.
$$

Indeed, write the matched pairs in row order, each row immediately
followed by its partner. The sign relative to the cyclic list cut before
$u_0$ is the column permutation sign. Sorting each pair internally
contributes the entry signs. Reordering pairs costs even parity, and
each pair of sorted pairs contributes odd inversion parity precisely
when they interleave. Boundary edges never cross.

Write $f_i<l_i$ for the endpoint positions of chord $i$, numbered from
zero. Let $h$ indicate use of the blue wrap edge $u_0v_{N-1}$. If any
chord is used, the selected endpoints alternate row and column, since
the intervening paths have even size. The first selected position has
parity $h$, by tiling the initial path with or without the wrap edge.
Consequently, for each endpoint $e$ of chord $i$,

$$
x_i\left(h+e+\sum_j x_j\big([f_j<e]+[l_j<e]\big)\right)=0
\quad\text{over }\mathbb F_2.
$$

These identities also hold for the two all-blue matchings. Put
$L_j(e)=[f_j<e<l_j]$. Choose bits $s_i,b_i$ at $f_i,l_i$ independently,
and a free diagonal for the symmetric matrix

$$
M_{ij}=A_{ij}
+s_iL_j(f_i)+b_iL_j(l_i)+s_jL_i(f_j)+b_jL_i(l_j)
\qquad(i\ne j).
$$

Adding the endpoint identities with those multipliers gives, on every
matching,

$$
q_A(x)=q_M(x)+\sum_i (s_i+b_i)(h+f_i)x_i .
$$

Here $l_i+1$ and $f_i$ have the same parity. In particular taking
$s_i=b_i$ removes all crossings between two chosen sides of a partition.
This expresses the fact that each selected chord crosses an even number
of other selected chords.

## Recovering counts

Take a nonsingular principal block $B=M[P,P]$ of size $d=\operatorname{rank} M$.
Such a block exists by selecting a basis among the coordinate vectors
modulo the radical of the symmetric form. Write $v_i=M[P,i]$,
$W=B^{-1}$. Then $M_{ij}=v_i^T Wv_j$. Empty blocks work at rank zero.
For a binary vector $v$ set $Q(v)=v^TWv\bmod 4$ using integer lifts
of the bits. Symmetry gives

$$
Q(v\oplus w)=Q(v)+Q(w)+2v^TWw\bmod 4
$$

since changing any coordinate of an integer vector by two preserves
its quadratic value modulo four.

For each $h$ keep only matchings with that wrap bit, by deleting the
wrap edge or forcing it (zero its competing entries). For each
$a\in\mathbb F_2^d$ multiply red entry $i$ by

$$
(-1)^{(s_i+b_i)(h+f_i)+a^T v_i}\,\mathrm i^{-Q(v_i)}.
$$

Let $D_{h,a}(t)$ be this signed determinant. For $u=\bigoplus_{i\in S}v_i$
the matching now contributes
$t^{|S|}(-1)^{a^T u}\mathrm i^{-Q(u)}$. Thus the ordinary counting
polynomial is

$$
2^{-d}\sum_{h=0}^1\sum_u\mathrm i^{Q(u)}
\sum_a(-1)^{a^T u}D_{h,a}(t).
$$

This follows by character orthogonality. Exact evaluation at $N+1$
small integers and interpolation suffice. Minors over the Gaussian
integers have polynomial bit length by the determinant expansion, and
exact elimination and interpolation take polynomial bit cost per
determinant. A witness can be recovered by successively deleting edges
when the desired coefficient stays positive. The same certificate
works on every subgraph.

## Finding both switches and the diagonal

For each candidate rank through the bound, guess $P$, its switch pairs
and its diagonal bits. Reject singular $B$. For any nonpivot chord its
label $(s_i,b_i)$ determines $v_i$ by the displayed formula for $M$.
It suffices to enforce

$$
M_{ij}=v_i^T Wv_j \tag{1}
$$

for distinct nonpivots. Their diagonal is then set by the same formula.
This is exactly the zero Schur complement condition. We reduce the
four-label constraints to a polynomial number of 2-SAT instances for
fixed rank.

The pivot endpoints cut the line into at most $2d+1$ gaps. A chord
internal to gap $g$ has $v_i=z_i p_g$ where $z_i=s_i+b_i$ and $p_g$
indicates pivot intervals containing the gap. Branch in each gap.

* If the internal intervals with $z_i=1$ have a common point, guess a
  cut between positions through all of them, and split the gap there.
  Require $z_i=0$ on chords internal to either new gap. This also
  covers an empty family.
* Otherwise guess two disjoint internal intervals with $z_i=1$, which
  exist by taking the greatest left and least right endpoints. Leave
  this gap unsplit and call its internal chords free. Require the
  two guessed bits $z_i$ to be one. By (1) these disjoint intervals
  force $p_g^T Wp_g=0$. For any two such unsplit gaps $g,g'$ their
  guessed intervals also force $p_g^T Wp_{g'}=0$. Reject a violation.

All other chords are called ordinary. For an ordinary chord $j$ and
an unsplit gap of the second kind, $p_g^T Wv_j$ is forced to a
constant. Indeed at most one endpoint of $j$ belongs to the gap.
Choose one guessed interval containing no endpoint of $j$. It is
either inside $j$ or disjoint from it. Equation (1) forces the constant
to be one or zero respectively. Filter the labels of $j$ accordingly.

Group ordinary chords joining different refined gaps by their ordered
pair of gaps. Within a group, $v_i$ depends only on the label. Two
chords $i,j$ in the group have all first endpoints before all last
endpoints. If both orders put $i$ first, the left side of (1) is
$1+b_i+s_j$. Reversing just the first order changes it by
$1+s_i+s_j$, and reversing just the last changes it by $1+b_i+b_j$.
The two changes add when both orders reverse. Hence for two labels
agreeing in just one coordinate their relative order in **one**
endpoint list is forced. All occurrences of one label precede all
occurrences of the other there. Guess the separating threshold in
that list, allowing extremes if a label is absent. Do this for all
four such pairs in the group. Each chord has at most two surviving
labels, since any two survivors differ in both coordinates. Ordinary
chords internal to a refined gap already have $z_i=0$.

Use one Boolean variable per ordinary chord to choose its label and
two variables per free chord for its switches. Conditions on ordinary
pairs forbid individual pairs of values. For two free chords the right
side of (1) vanishes, and the left side uses at most two bits, as two
intervals are disjoint, nested or interleaved. For a free $i$ and
ordinary $j$ the right side is a fixed bit times $z_i$. If they cross,
this toggles which one of $s_i,b_i$ occurs on the left, leaving a
condition on one free bit and the ordinary label. Otherwise the
interval of $i$ is disjoint from or contained in $j$, so only $z_i$
can occur. All these constraints are 2-CNF. Test satisfiability by the
implication graph. There are $O((d+1)^2)$ thresholds, $O(d+1)$ gap
choices, and $N^{O(d+1)}$ pivot choices including their bits. Every
genuine completion occurs in a branch, giving the stated bound.

## Scope and obstructions

For odd $N\ge3$ take diametrically opposite chords. They all meet in
the sense of interleaving. The crossing matrix with diagonal set to
one has rank one even though $N$ chords are simultaneously open.
Consecutive runs of at most $N-2$ rows have a red neighbor outside
their blue neighborhood, and multiple runs already have two extra
blue neighbors. These are cubic braces.

Even multivariate displacement weights can cancel. On the cubic brace
$\pi=(1,4,5,6,0,8,7,2,3)$, exactly two red subsets of size five work,
$(0,2,3,6,7)$ and $(0,2,5,6,8)$. Both use wrap bit zero and have
red signed displacements $j-i$ with multiset $(-5,1,1,3,3)$.
The blue displacements are $(-1,-1,-1,0)$ in each. Their crossing
parities differ, so a variable per color and signed displacement gives
zero coefficient even with the wrap bit separated. This example
concerns this particular compression of determinant variables.

**Linear lower bound for every switch choice.** For odd $m\ge3$ use
the double occurrence word

$$
U\,V\,T_1\cdots T_m\,U\,V\,T_m\cdots T_1,
$$

where $T_i$ is a triple of distinct private letters in the same order
both times. Equal letters form a chord. Every chord has endpoints of
opposite parity, since it crosses an even number of chords (four for
a private letter and $3m+1$ for either special letter). None joins
neighbors. Thus this is a single permutation of size $3m+2$.

To check the brace property only a single run of rows needs attention.
If all red neighbors of a run of $r$ rows belong to its $r+1$ blue
neighbors, the interval from its first blue column to its last has
just one chord leaving. Since $1\le r\le N-2$, the shorter of this
interval and its complement has odd length at least three and at most
$N=3m+2$. It cannot contain both occurrences of any special letter
since these are $N$ apart. If it contains a whole $UV$ pair, both
special chords leave. Otherwise it meets at most one string of private
letters, all distinct, and all its chords leave. This excludes the
failure.

Now restrict $M$ to private letters. For $i<j$ the entire block from
$T_i$ to $T_j$ consists of identical rows with entries $z_k$ for
$k\in T_j$, since the intervals nest. For each $i=2,\ldots,m$ produce
a row combination vanishing on all later blocks and nonzero on $T_i$.
If the internal block has two distinct rows take their difference.
Otherwise the symmetric internal block is constant, say $\delta$.
For its three labels in order the off-diagonal entries are
$1+b_1+s_2,1+b_1+s_3,1+b_2+s_3$. Equality forces
$z_2=1+\delta$. Subtract a row of $T_{i-1}$ from a row of $T_i$.
The middle column of $T_i$ now gives one. These combinations are
independent by their last nonzero blocks. Thus $d\ge m-1$ even with
all switches and diagonal bits available.

## Replay

The block uses Python 3.10 or later and SymPy. The certificate consists
of the pivot indices, binary pivot rows packed into integers with bit
zero first, and endpoint labels. The counting routine checks (1) and
uses one evaluation at $3^N+1$ per determinant. After the character sum
the digits are exact counts, each bounded by $3^N$ by row choices.
The independent enumeration in the tests is only for small examples.
The nine-chord example above admits rank one and fails rank zero.
For diametrical chords one can even set $s_i=0,b_i=1$ everywhere
and use zero diagonal to obtain rank zero.

~~~python
from itertools import combinations, product
from bisect import bisect_left
from sympy import Matrix, I, expand

labels = list(product((0, 1), repeat=2))


def endpoints(pi):
    n = len(pi)
    assert sorted(pi) == list(range(n))
    assert all((j-i) % n not in (0, n-1) for i, j in enumerate(pi))
    return [tuple(sorted((2*i, 2*j+1))) for i, j in enumerate(pi)]


def entry(e, i, j, a, b):
    f, l = e[i]
    g, k = e[j]
    return ((g < f < k) ^ (g < l < k) ^
            (a[0] & (g < f < k)) ^ (a[1] & (g < l < k)) ^
            (b[0] & (f < g < l)) ^ (b[1] & (f < k < l)))


def inverse(rows):
    # Binary vectors as bit masks, one per row.
    d = len(rows)
    rows = [x | (1 << (i+d)) for i, x in enumerate(rows)]
    for i in range(d):
        j = next((j for j in range(i, d) if rows[j] >> i & 1), None)
        if j is None:
            return None
        rows[i], rows[j] = rows[j], rows[i]
        for j in range(d):
            if i != j and rows[j] >> i & 1:
                rows[j] ^= rows[i]
    return [x >> d for x in rows]


def form(W, x, y):
    return sum((row & y).bit_count() for i, row in enumerate(W) if x >> i & 1)


def sat(nbits, tests):
    # Tabulate each constant-size predicate. Add all its unary and
    # binary consequences and check that they describe it exactly.
    adj = [set() for _ in range(2*nbits)]
    for bits, ok in tests:
        table = list(product((0, 1), repeat=len(bits)))
        good = [row for row in table if ok(dict(zip(bits, row)))]
        if not good:
            return None
        for row in table:
            if row in good:
                continue
            support = next((pair for pair in combinations(range(len(bits)), 2)
                            if all(any(r[i] != row[i] for i in pair) for r in good)),
                           None)
            assert support is not None
            a, b = (2*bits[i]+row[i] for i in support)
            adj[a].add(b ^ 1)
            adj[b].add(a ^ 1)
    # Reachability closure and greedy consistent extension.
    reach = []
    for start in range(2*nbits):
        seen, todo = {start}, [start]
        while todo:
            new = adj[todo.pop()] - seen
            seen.update(new)
            todo.extend(new)
        reach.append(seen)
    fixed = set()
    for i in range(nbits):
        for bit in (0, 1):
            trial = fixed | reach[2*i+bit]
            if all((x ^ 1) not in trial for x in trial):
                fixed = trial
                break
        else:
            return None
    return {i: int(2*i+1 in fixed) for i in range(nbits)}


def thresholds(e, allowed, groups, vec, W):
    # Branch only while a chord still has more than two labels.
    big = next((i for i in allowed if len(allowed[i]) > 2), None)
    if big is None:
        yield allowed
        return
    group = next(g for g in groups.values() if big in g)
    a, b = next((a, b) for a, b in combinations(allowed[big], 2)
                if a[0] == b[0] or a[1] == b[1])
    axis = int(a[1] == b[1])
    pred = form(W, vec[big, a], vec[big, b]) & 1
    if (1 ^ a[1] ^ b[0]) != pred:
        a, b = b, a
    order = sorted(group, key=lambda i: e[i][axis])
    for k in range(len(order)+1):
        new = allowed.copy()
        for j, i in enumerate(order):
            forbidden = b if j < k else a
            new[i] = [p for p in new[i] if p != forbidden]
        if all(new.values()):
            yield from thresholds(e, new, groups, vec, W)


def extend(e, P, fixed, W):
    rest = [i for i in range(len(e)) if i not in P]
    cuts = sorted(x for i in P for x in e[i])
    gap = lambda x: bisect_left(cuts, x)
    vec = {(i, a): sum(entry(e, i, j, a, fixed[j]) << h
                        for h, j in enumerate(P)) for i in rest for a in labels}

    def options(g):
        local = [i for i in rest if gap(e[i][0]) == gap(e[i][1]) == g]
        # Cutting immediately after a first endpoint is enough whenever
        # some z=1. An empty local family needs no cut.
        if not local:
            yield None, None
        for i in local:
            yield e[i][0], None
        for i, j in combinations(local, 2):
            if e[i][1] < e[j][0] or e[j][1] < e[i][0]:
                yield None, (i, j)

    for modes in product(*(options(g) for g in range(len(cuts)+1))):
        guesses = {g: pair for g, (_, pair) in enumerate(modes) if pair}
        p = {g: vec[pair[0], (0, 1)] for g, pair in guesses.items()}
        if any(form(W, a, b) & 1 for a in p.values() for b in p.values()):
            continue
        refined = sorted(cuts + [c for c, _ in modes if c is not None])
        allowed, free, groups = {}, set(), {}
        for i in rest:
            f, l = e[i]
            if gap(f) == gap(l) and gap(f) in guesses:
                free.add(i)
                continue
            pair = (bisect_left(refined, f), bisect_left(refined, l))
            if pair[0] == pair[1]:
                allowed[i] = [(0, 0), (1, 1)]
            else:
                allowed[i] = labels
                groups.setdefault(pair, []).append(i)
            for g, witnesses in guesses.items():
                j = next(j for j in witnesses if all(
                    not e[j][0] < x < e[j][1] for x in e[i]))
                target = int(f < e[j][0] < l)
                allowed[i] = [a for a in allowed[i]
                              if form(W, p[g], vec[i, a]) % 2 == target]
        if not all(allowed.values()):
            continue
        bits, nbits = {}, 0
        for i in rest:
            bits[i] = list(range(nbits, nbits+1+int(i in free)))
            nbits += len(bits[i])
        for domain in thresholds(e, allowed, groups, vec, W):
            def choose(i, x):
                if i in free:
                    return tuple(x[k] for k in bits[i])
                return domain[i][x[bits[i][0]] % len(domain[i])]

            def tests():
                for witnesses in guesses.values():
                    for i in witnesses:
                        yield bits[i], lambda x, i=i: sum(choose(i, x)) == 1
                for i, j in combinations(rest, 2):
                    def ok(x, i=i, j=j):
                        a, b = choose(i, x), choose(j, x)
                        return entry(e, i, j, a, b) == form(
                            W, vec[i, a], vec[j, b]) % 2
                    yield bits[i]+bits[j], ok
            x = sat(nbits, tests())
            if x is not None:
                result = fixed | {i: choose(i, x) for i in rest}
                return [result[i] for i in range(len(e))]
    return None


def certificate(pi, bound):
    e = endpoints(pi)
    for d in range(min(len(e), bound)+1):
        for P in combinations(range(len(e)), d):
            for flags in product(labels, repeat=d):
                fixed = dict(zip(P, flags))
                base = [sum(entry(e, i, j, fixed[i], fixed[j]) << h
                            for h, j in enumerate(P) if i != j) for i in P]
                for diag in product((0, 1), repeat=d):
                    B = [row | (diag[i] << i) for i, row in enumerate(base)]
                    W = inverse(B)
                    if W is None:
                        continue
                    switches = extend(e, P, fixed, W)
                    if switches is not None:
                        return P, B, switches
    return None


def counts(pi, cert):
    # Pack the coefficients at a base larger than the count of all
    # possible row choices. Perform the character sum before unpacking.
    n = len(pi)
    e = endpoints(pi)
    P, B, switches = cert
    W = inverse(B)
    d = len(P)
    assert W is not None
    v = [B[P.index(i)] if i in P else sum(
        entry(e, i, j, switches[i], switches[j]) << h
        for h, j in enumerate(P)) for i in range(n)]
    for i, j in combinations(range(n), 2):
        assert entry(e, i, j, switches[i], switches[j]) == form(W, v[i], v[j]) % 2
    base = 3**n+1
    total = 0
    for h in (0, 1):
        for a in range(1 << d):
            mat = Matrix.zeros(n)
            for i, j in enumerate(pi):
                sign = (-1)**(sum(switches[i])*(h+e[i][0]) +
                               (a & v[i]).bit_count() + int(i > j))
                mat[i, j] = base * sign * I**(-form(W, v[i], v[i]) % 4)
                mat[i, i] = 1
                mat[i, (i-1) % n] = 1 if i == 0 else -1
            if h:
                for k in range(1, n):
                    mat[0, k-1] = mat[k, n-1] = 0
            else:
                mat[0, n-1] = 0
            weight = sum((-1)**((a & u).bit_count()) * I**(form(W, u, u) % 4)
                         for u in range(1 << d))
            total += weight * mat.det(method="domain-ge")
    packed = expand(total / (1 << d))
    assert packed.is_Integer and packed > 0
    return [(int(packed) // base**r) % base for r in range(n+1)]


def selections(pi):
    e = endpoints(pi)
    for r in range(1, len(pi)+1):
        for S in combinations(range(len(pi)), r):
            pos = sorted(x for i in S for x in e[i])
            if all((a-b) % 2 for a, b in zip(pos, pos[1:])):
                q = sum(entry(e, i, j, (0, 0), (0, 0)) for i, j in combinations(S, 2))
                yield S, pos[0] % 2, q % 2


def check_brace(pi):
    n = len(pi)
    endpoints(pi)
    for start in range(n):
        for length in range(1, n-1):
            assert any((pi[(start+j) % n]-start+1) % n > length
                       for j in range(length))


def check_counts(pi, bound):
    check_brace(pi)
    cert = certificate(pi, bound)
    assert cert is not None
    expected = [2]+[0]*len(pi)
    for S, h, q in selections(pi):
        expected[len(S)] += 1
    assert counts(pi, cert) == expected
    return len(cert[0])


def test():
    for n in (3, 5, 7, 9):
        pi = [(i+n//2) % n for i in range(n)]
        assert check_counts(pi, 1) == 0
    pi = (1, 4, 5, 6, 0, 8, 7, 2, 3)
    assert check_counts(pi, 1) == 1
    rows = [(S, h, q) for S, h, q in selections(pi) if len(S) == 5]
    assert rows == [((0, 2, 3, 6, 7), 0, 0), ((0, 2, 5, 6, 8), 0, 1)]
    for S, _, _ in rows:
        assert sorted(pi[i]-i for i in S) == [-5, 1, 1, 3, 3]
    for m in (3, 5, 7):
        word = [-1, -2]+list(range(3*m))+[-1, -2]
        word.extend(3*i+j for i in reversed(range(m)) for j in range(3))
        odd = {x: i for i, x in enumerate(word[1::2])}
        check_brace([odd[x] for x in word[::2]])


test()

from itertools import permutations
cases = 0
for n in range(3,7):
    for pi in permutations(range(n)):
        if any(j in (i,(i-1)%n) for i,j in enumerate(pi)):
            continue
        cert = certificate(pi,n)
        assert cert is not None
        expected = [2]+[0]*n
        for S,h,q in selections(pi):
            expected[len(S)] += 1
        assert counts(pi,cert) == expected
        cases += 1
assert cases == 96
print("Switched determinant checks passed",cases)
~~~
