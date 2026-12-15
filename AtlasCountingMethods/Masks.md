# Packing subexpressions for Kazhdan–Lusztig polynomials

A mask chooses letters of a reduced word. We pack sets of masks of shorter words into one finite board. The holes give a positive formula for ordinary equal-parameter Kazhdan–Lusztig polynomials. One board works for every lower endpoint. A longest parabolic suffix can be discarded before making the board.

This is an alternative answer to the explicit nonrecursion question in [ProofAtlas, 13 December 2026, rank 399](https://www.proofatlas.ai/open-problems/). [Brenti, Problem 1.10](https://www.samuelfhopkins.com/OPAC/files/proceedings/brenti.pdf) explains the broader interpretation question. Joseph M. Shunia's earlier [*Nested masks for Kazhdan–Lusztig polynomials*](https://hexagonmath.org/pdf/2612.01387v1) proposes a general rule using a generic endomorphism and integer balances. Here membership is a matching test on finite coloured sets. The global packing condition encodes an algebraic identity, and the proof uses established positivity. No claim of priority, an elementary proof of positivity, or a local membership test is made.

## The board

Let $(W,S)$ be any Coxeter system, with length $\ell$ and Bruhat order $\le$. Choose $J\subseteq S$ with finite parabolic subgroup $W_J$ and longest element $w_J$. Write $g=g^Jg_J$ for the length-additive factorization with $g^J$ shortest in $gW_J$ and $g_J\in W_J$. Fix an upper endpoint

$$
v=z w_J,\qquad z=z^J,\qquad h=\ell(z).
$$

Taking $J=\varnothing$ works for every $v$. Choose a reduced word for $z$. The rows are the elements $x=x^J$ with $x\le z$. For each row $y$ take a reduced subword for $y$, choosing the lexicographically first binary indicator string. This uses only the subword property.

For a row word of length $r$, a mask is a binary string $b$ of length $r$. Let $g_i$ be the product of the letters selected through position $i$, starting at the identity. A defect is a position $i$ where $g_{i-1}s_i$ is shorter than $g_{i-1}$, regardless of the bit. For $g=g_r$ define

$$
D(b)=\#\{\text{defects}\}+\ell(g_J),\qquad
\operatorname{col}(b)=(x,j)=(g^J,r-\ell(g^J)-2D(b)).
$$

The multiset $A_y$ consists of one chip of the indicated colour for each mask on the word for $y$. Every chip has $x\le y$. Its height $j$ has absolute value at most $r-\ell(x)$ and has that parity. Indeed, if $a$ selected positions are descents and $c$ positions are skipped, the number of defects is at most $a+c$, and $r-\ell(x)=2a+c+\ell(g_J)$. In $A_y$ the only chip with $x=y$ is the all-ones mask of height zero.

For each proper row $y<z$ and each $0\le k\le h-\ell(y)$ of the same parity as $h-\ell(y)$, make a **tile type**. For $k=0$ take $A_y$. For $k>0$ take two copies of $A_y$ with every height shifted by $+k$ in one and $-k$ in the other. A placement occupies any distinct board positions matching the colours of all the chips of the tile, including multiplicities.

Put $A_z$ on the board as the main positions, keeping their mask labels. Add $(h+1)^h$ copies of each tile type as auxiliary positions. All positions are distinct. Allow any collection of disjoint placements of the listed tile types subject to three conditions.

1. Every auxiliary position is covered.
2. Every main position in a row $x<z$ of height at most zero is covered.
3. Among main masks of each colour, uncovered masks form an initial segment in lexicographic order with $0<1$.

Each type may be placed as often as space permits. A mask passes if **some** such packing leaves it uncovered. This is a finite hypergraph matching test. No earlier passing sets appear in the test. For $u\le v$ let $M(u,v)$ consist of the passing main masks of row $u^J$.

**Theorem.** A legal packing exists. Every legal packing leaves the same set of masks uncovered, and

$$
P_{u,v}(q)=\sum_{b\in M(u,v)}q^{D(b)}.
$$

In particular, all endpoints in a coset $uW_J$ have identical objects and statistics. For $J=\varnothing$ the statistic is the ordinary defect number. A cyclic version below avoids constructing the auxiliary board.

## Why the colours work

Use the standard Hecke basis $H_g$ with $H_s^2=1+(t^{-1}-t)H_s$. The bar involution sends $t$ to $t^{-1}$ and $H_s$ to $H_s^{-1}$. Write $C_y$ for the bar-invariant canonical basis with leading term $H_y$ and strictly positive powers of $t$ on smaller elements. In this convention its coefficient at $H_u$ is $t^{\ell(y)-\ell(u)}P_{u,y}(t^{-2})$ for $u\le y$. We use ordinary Coxeter subword and parabolic decomposition facts as in Björner and Brenti, *Combinatorics of Coxeter Groups*, §§2.2 and 2.4. In infinite rank we can restrict to the finite set of letters in the input and $J$, since the standard parabolic Hecke subalgebra preserves bar and the triangular characterization.

Put $L=\ell(w_J)$ and

$$
F=\sum_{a\in W_J}t^{L-\ell(a)}H_a,\qquad E_x=H_xF.
$$

Pairing $a$ and $sa$ shows $H_s F=t^{-1}F$ for $s\in J$. Conversely the eigenvalue equations within the parabolic subalgebra force all coefficients from the one at $w_J$, by comparing neighbours along ascents. The bar of $F$ has the same eigenvalue equations and the same leading coefficient, so $F=C_{w_J}$. Thus $H_gF=t^{-\ell(g_J)}E_{g^J}$. The supports of the $E_x$ are disjoint cosets, and the coefficient at $xw_J$ in $E_x$ is one.

Interpret a chip $(x,j)$ as $t^j E_x$. Then $A_y$ represents exactly

$$
A_y=(H_{s_1}+t)\cdots(H_{s_r}+t)F.
$$

In fact multiplication on the right by $H_s+t$ offers a step from $g$ to $gs$ of weight one or a stay of weight $t$ on an ascent and $t^{-1}$ on a descent. Before multiplication by $F$ the weight exponent is $r-\ell(g)-2\#\{\text{defects}\}$, by counting selected descents. Multiplication by $F$ gives the stated colour. Each factor is bar-invariant, and every tile is bar-invariant by the paired shifts.

Every row satisfies $xw_J\le v$ by appending a reduced word for $w_J$ to a reduced subword for $x$. Conversely $u\le v$ implies $u^J\le z$ by taking the part of a reduced subword for $u$ before the suffix and passing to the minimal representative of its coset.

For any legal packing, the uncovered sum is bar-invariant by comparing the entire board and the placed tiles. No tile reaches row $z$. Thus the sum has $H_v$ as its leading term and strictly positive powers on every proper lower term, including the terms of $E_z$ below $v$. It equals $C_v$ by canonical basis uniqueness. The numbers of holes follow by reading the coefficients at $xw_J$, so the initial segment rule forces the masks themselves. At $u=xa$ with $a\in W_J$, a hole of height $j$ contributes

$$
t^{j+L-\ell(a)}=t^{\ell(v)-\ell(u)-2D(b)}.
$$

This proves the formula once existence is known.

## Why the finite board suffices

Work in the free Laurent polynomial span of the $E_x$. The $A_y$ form a unitriangular basis of that span. To see directly that $C_v$ belongs to it, start with $A_z$ and process proper rows in decreasing length. At a row $y$, eliminate the coefficient of each nonpositive height $-k$ by subtracting that multiple of the tile $(y,k)$. This works because the tile has one chip at $(y,-k)$, only the possible partner at $(y,k)$ in the same row, and otherwise strictly lower rows. All heights stay in the allowed bounds and parity by the triangle inequality for the shifts. The result has the defining properties of $C_v$. This argument establishes span membership and is separate from the definition of passing.

By [Elias and Williamson, Corollary 1.2](https://arxiv.org/pdf/1212.0791), both canonical basis coefficients in the standard basis and multiplication constants in the canonical basis are nonnegative. The product $A_z$ of canonical elements contains $C_v$ exactly once, by its unique leading term. Consequently $A_z-C_v$ has nonnegative standard coefficients. Reading at $xw_J$ shows that both $C_v$ and $A_z-C_v$ are represented by submultisets of the main chips. Call the latter multiset $R$.

Expand $R$ in the $A_y$ basis. Its coefficients are invariant under $t\mapsto t^{-1}$ by uniqueness. We bound the absolute values of their integer coefficients. In the expansion replace each $E_y$ by $A_y$ minus the sum of the chips of $A_y$ below row $y$. Each resulting term can be indexed by a strictly descending chain from $z$, with a mask on each step. The first mask comes from $R$, choosing once and for all distinct main masks for its chips. Subsequent masks come from the current row word. A step lands at the row of its mask. Heights add, so the final height has the allowed bound and parity.

There are at most $(h+1)^h$ such decorated chains, including all stopping points. Start with $h$ live positions. At step $i$ mark the skipped live positions with $i$. At least one position is marked since the step descends. Retain the first $\ell(x)$ selected positions as the new live positions, where $x$ is the landing row. There are enough by the length bound. Give all unmarked positions label zero at the end. The maximum label gives the number of steps for a nonempty chain. At each step its label identifies exactly the skipped positions among the current live ones, which recovers the mask, landing row and next live positions. This proves injectivity into the claimed set of labels.

Combining opposite shifts now writes $R$ as an integral combination of tile types with each coefficient at least $-(h+1)^h$. Adding the auxiliary positions makes every tile multiplicity nonnegative. Place the resulting tiles by matching equal colours, leaving the initial segments specified by $C_v$ in the main positions. This finishes the proof, including $h=0$ where there are no proper rows.

## Cyclic compression and a worked example

Let $m$ be one more than the largest multiplicity of a main colour. Label each tile type by an integer from $0$ through $m-1$. Start with the main chips and add the indicated numbers of whole tiles. Require that every proper colour of nonpositive height can be partitioned into groups of $m$ identical chips. For each colour keep the initial segment of main masks whose length is the remainder of its total chip count on division by $m$.

There is exactly one valid labelling. Each constraint has a distinguished tile $(y,k)$ with one occurrence at its own pivot colour $(y,-k)$. All other occurrences at that pivot come from strictly higher rows or the main chips. Thus the simultaneous constraints form a unitriangular system even over composite moduli. Reducing the negatives of the tile coefficients of $R$ modulo $m$ gives a valid labelling. The resulting counts are congruent to those of $C_v$, which lie between zero and $m-1$ by the main chip bound. This proves the compression and shows that it works with any larger modulus as well.

In $S_4$ write $i$ for the adjacent transposition $(i,i+1)$. For the word $12321$ and empty $J$, the masks ending at the identity are $00000,01010,10001,11011$, of heights $5,3,3,1$. The sole nonzero label modulo three is two copies of the unshifted tile for $121$. The identity counts become $1,4,3$ at heights $5,3,1$, so the survivors are $00000$ and $01010$. They give $1+q$.

For a shortened example take the word $2132$ and $J=\{s_2\}$. The board uses $213$. Both $000$ and $100$ in the identity coset survive. Neither has an ordinary defect, but the second ends at $s_2$ and gains one from its parabolic factor. Both $P_{e,v}$ and $P_{s_2,v}$ are $1+q$.

These tests are global. With the entire lower interval listed and simple steps available, colour multiplicities can be tabulated by counting paths by prefix, endpoint and height. A lexicographic rank can likewise be computed by counting completions after the first differing bit. The cyclic linear system has at most $(h+1)$ variables per row. This gives polynomial work in the size of that expanded input, which may be exponential in the word length.

## Reproduction

Save the block as `parabolic.py` and run `python parabolic.py` with Python 3.11 or later and assertions enabled. The reference calculation uses the usual simple-generator KL multiplication formula independently of the packing criterion. The script checks every reduced prefix word of length at most six in $S_3,S_4,S_5$ and every subset of its right ascents as $J$. That gives 2,090 inputs including 572 with empty $J$, with 39,744 cosets counted over those inputs. The exact tile multiplicities are also checked. In 1,170 inputs a type has fewer placements than its auxiliary copies. Equivalently its coefficient in $R$ is negative, so a board with no auxiliary positions cannot work with these tile types, by basis uniqueness. The optional flag `--engine` uses the Universal Engine module `graphs.py` beside the script to solve and verify the simultaneous finite constraints independently for all 14 inputs in $S_3$. These finite tests check examples only.

~~~python
"""Finite type A checks. Run with Python 3.11 or later."""
from itertools import product
from collections import Counter
from functools import cache
import sys

def mul(x, i):
    return x[:i] + (x[i+1], x[i]) + x[i+2:]

def desc(x, i):
    return int(x[i] > x[i+1])

@cache
def length(x):
    return sum(a > b for i, a in enumerate(x) for b in x[i+1:])

def rep(x, J, high=False):
    for i in range(len(x)):
        for j in J:
            if desc(x, j) != high:
                x = mul(x, j)
    return x

def masks(e, w, J=()):
    for bits in product((0, 1), repeat=len(w)):
        x, d = e, 0
        for i, b in zip(w, bits):
            d += desc(x, i)
            if b:
                x = mul(x, i)
        y = rep(x, J)
        D = d + length(x) - length(y)
        yield bits, (y, len(w)-length(y)-2*D)

def put(dst, src, shift=0, scale=1):
    for (x, j), c in src.items():
        dst[x, j+shift] += scale*c

# Independent reference via the simple-generator KL multiplication rule.
@cache
def reference(v):
    if not length(v):
        return Counter({(v, 0): 1})
    i = next(i for i in range(len(v)-1) if desc(v, i))
    c = reference(mul(v, i))
    out = Counter()
    for (x, j), a in c.items():
        out[mul(x, i), j] += a
        out[x, j+1-2*desc(x, i)] += a
        if j == 1 and desc(x, i):
            put(out, reference(x), scale=-a)
    assert min(out.values()) >= 0
    return +out

def cyclic(e, w, J=(), engine=False):
    top = list(masks(e, w, J))
    v = top[-1][1][0]
    n = len(w)
    assert n == length(v)
    raw = Counter(c for _, c in top)
    mod = 1 + max(raw.values())
    words = {}
    for b, (x, j) in top:
        if x != v and sum(b) == length(x):
            words.setdefault(x, tuple(i for i, z in zip(w, b) if z))
    packets, pivots = [], []
    for y in sorted(words, key=length, reverse=True):
        p = Counter(c for _, c in masks(e, words[y], J))
        for k in range((n-length(y)) % 2, n-length(y)+1, 2):
            h = Counter()
            put(h, p, k)
            if k:
                put(h, p, -k)
            packets.append(h)
            pivots.append((y, -k))
    # Accelerated evaluation of the same simultaneous congruences.
    bag, labels = raw.copy(), []
    for p, h in zip(pivots, packets):
        assert h[p] == 1
        a, = [a for a in range(mod) if (bag[p]+a) % mod == 0]
        labels.append(a)
        put(bag, h, scale=a)
    if engine:
        import graphs
        rules = []
        for p in pivots:
            scope = [i for i, h in enumerate(packets) if h[p]]
            rows = [list(r) for r in product(range(mod), repeat=len(scope))
                    if (raw[p]+sum(a*packets[i][p]
                                   for a,i in zip(r, scope))) % mod == 0]
            rules.append(dict(scope=scope, allowed=rows))
        problem = dict(kind='graphs', domains=[mod]*len(labels), constraints=rules)
        ans = graphs.solve(problem)
        assert graphs.verify(problem, ans)
        assert ans['certificate']['count'] == 1
        assert ans['certificate']['witness'] == labels
    residues = +Counter({p: a % mod for p, a in bag.items()})
    assert residues <= raw
    # Verify exact positive tile multiplicities on the auxiliary board.
    copies = (n+1)**n
    board, placed = raw.copy(), Counter()
    for h in packets:
        put(board, h, scale=copies)
    needed = False
    for p, h, a in zip(pivots, packets, labels):
        amount = board[p] - placed[p]
        assert amount >= 0 and (amount+a) % mod == copies % mod
        needed |= amount < copies
        put(placed, h, scale=amount)
    assert placed + residues == board
    c = reference(rep(v, J, True))
    expected = Counter({(x,j):a for (x,j),a in c.items() if rep(x,J,True)==x})
    assert Counter({(rep(x,J,True),j):a for (x,j),a in residues.items()}) == expected
    for (x,j),a in c.items():
        y = rep(x,J,True)
        assert residues[rep(x,J),j-length(y)+length(x)] == a
    seen, selected = Counter(), {}
    for b, p in top:
        seen[p] += 1
        if seen[p] <= residues[p]:
            selected[b] = p
    assert Counter(selected.values()) == residues
    if n and not J:
        assert all(b[:-1]+(1-b[-1],) in selected for b in selected)
    return mod, needed, selected

def check():
    counts = Counter()
    for size, stop in [(3, 3), (4, 6), (5, 6)]:
        e = tuple(range(size))
        todo = [(e, ())]
        while todo:
            x, w = todo.pop()
            engine = size == 3 and '--engine' in sys.argv
            ascent = [i for i in range(size-1) if not desc(x, i)]
            for b in product((0,1), repeat=len(ascent)):
                J = tuple(i for i,z in zip(ascent,b) if z)
                m, a, selected = cyclic(e, w, J, engine)
                counts['inputs'] += 1
                counts['padding'] += a
                counts['ordinary'] += int(not J)
                counts['cosets'] += len(set(y for y, j in selected.values()))
                counts['engine'] += engine
            if len(w) < stop:
                for i in range(size-1):
                    if not desc(x, i):
                        todo.append((mul(x, i), w+(i,)))
    print(dict(counts))
    e = (0,1,2,3)
    for w,J in [((0,1,0),()), ((0,1,2,1,0),()), ((0,1,0,2,1,0),()), ((1,0,2),(1,))]:
        m,a,selected = cyclic(e,w,J)
        print(m,a,[''.join(map(str,b)) for b,(x,j) in selected.items() if x==e])

if __name__ == '__main__':
    check()
~~~
