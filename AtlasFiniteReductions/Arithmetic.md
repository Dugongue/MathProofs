# Bounded partial quotients for two families of prime powers

**Theorem.** For every $n\ge1$ in the ranges below, the indicated denominator has a coprime numerator giving a regular continued fraction with all partial quotients at most five. The first and last positive quotients can both be chosen in $\{2,3,4\}$.

| Denominator | Condition on the odd part of $n$ |
|---|---|
| $7^n$ | at most 65 |
| $11^n$ | at most 53 |

**Stronger bound for seven.** For $7^n$ with odd part at most 47, four suffices, with both endpoint digits in $\{2,3\}$.

Here the odd part of $n$ is $n/2^{v_2(n)}$. In particular the result includes $7^{47\cdot 2^j}$ for every $j\ge0$.

This is a quantitative subcase of [Zaremba's conjecture, ProofAtlas rank 458](https://www.proofatlas.ai/collaboration/zarembas-conjecture/). The [general preprint by Zhang](https://arxiv.org/abs/2605.02518) claims a proof for an unspecified absolute bound. Our argument for the specific bound five is independent of it. For powers of seven the [Math Discoveries results page](https://mathdiscoveries.org/results/zaremba-powers-of-7) reports towers for odd parts through 41 and cites [Correia's certificates](https://doi.org/10.5281/zenodo.24867026) for 43 and 45. It identifies 47 as the first exponent outside those two results. The question of a bound of five for **all** powers of seven is beyond the theorem above.

## Two simultaneous continued fractions

Write $D(a,q)$ for the canonical positive quotient list of $[0;d_1,\dots,d_k]=a/q$ with $0<a<q$ and $d_k\ge2$. Call a list admissible if it has length at least two, has digits at most five and has both endpoint digits in $\{2,3,4\}$.

Let $q$ be odd, $0<a<q/2$ and $\gcd(a,q)=1$. Reduce the search for a numerator at denominator $(2d+1)q^2$ to two Euclidean algorithms at denominators $q$ and $2q$. Form

$$
U=D(a,q),\qquad V=D(q-2a,2q).
$$

If both lists have digits at most five and both final digits are at most four, then **every** $d\in\{1,2,3,4,5\}$ gives an admissible list
$\operatorname{rev}(U),d,V$ of denominator $(2d+1)q^2$.

Indeed, the product of the matrices $\left(\begin{smallmatrix}u&1\\1&0\end{smallmatrix}\right)$ for the digits of $U$ has first column $(q,a)^T$. Reversal transposes the product. The complete quotient $[d;V]=d+1/2-a/q$ has reduced numerator $(2d+1)q-2a$ and denominator $2q$ by oddness and coprimality. Thus the concatenated product has upper left entry

$$
q((2d+1)q-2a)+2aq=(2d+1)q^2.
$$

Every matrix has determinant $-1$, so no cancellation is possible. For instance, $q=7^{23}$ and $a=5668254790811102774$ with $d=3$ give the 105-digit list for

$$
\frac{2314384599336046960872628883236755419754}{7^{47}}.
$$

**Finding the pair.** Screen the two Euclidean algorithms together. The first quotient tests already restrict $a$ to $q/6<a<q/3$. One can skip entire intervals of candidates. In either algorithm, after a fixed prefix the next dividend and divisor are affine functions $B(a),A(a)$ since each Euclidean step replaces them by $A,B-kA$ for a fixed digit $k$. If $B\ge6A$ with $A>0$, every integer in the interval defined by those two linear inequalities fails. In fact, reversing the prefix recovers strictly positive proper remainders at all earlier steps from $B>A>0$, so every point of the interval has that prefix. The interval can be found by integer division. Resume just beyond its right endpoint when scanning upwards. Only the successful pairs enter the proof.

## Infinite extension by folding

We recall the folding step, as used for powers in [Komatsu](https://sjm.ba/index.php/sjm/article/view/448) and in the bound-five work cited above. Suppose $W=(w_1,\ldots,w_m)$ is admissible and its matrix product has top row $(Q,R)$. Then $R/Q=[0;w_m,\ldots,w_1]$. For any integer $1\le z\le6$ append the complete quotient $z-R/Q$. Its numerator and denominator are $zQ-R,Q$, so the new denominator is $zQ^2$.

For $z\ge2$ this appends the digits $z-1,1,w_m-1,w_{m-1},\ldots,w_1$. For $z=1$ the initial zero in that expression merges $w_m,0,1$ into $w_m+1$. Both rules keep the result admissible. This proves closure under $Q\mapsto zQ^2$, in particular under squaring. The same proof for digits at most four and endpoints in $\{2,3\}$ allows $1\le z\le5$.

## Finite certificates

For each base $p$ the list below gives the auxiliary integer $a$ at position $e$, counting from one, with $q=p^e$. Choose $d=(p-1)/2$ for $p^{2e+1}$. The single missing pair at $p=7,e=2$ is handled directly. The code also checks the other central digits, so every supplied pair yields the five families with starting denominators $3q^2,5q^2,7q^2,9q^2,11q^2$ and all iterates of the folding rule. The second list uses the same split for the stronger bound, with a few direct small numerators instead. Since each exponent splits uniquely into its odd part times a power of two, repeated squaring gives the theorem.


```python
from math import gcd

def digits(a, q):
    result = []
    while a:
        k, r = divmod(q, a)
        result.append(k)
        a, q = r, a
    return result

def fraction(w):
    a, q = 0, 1
    for k in reversed(w):
        a, q = q, a + k*q
    return a, q

def check(w, Q, bound=5):
    a, q = fraction(w)
    assert q == Q and 0 < a < q and gcd(a, q) == 1
    assert digits(a, q) == w and len(w) >= 2
    assert min(w) >= 1 and max(w) <= bound
    assert 2 <= w[0] < bound and 2 <= w[-1] < bound

aux = {
    7: [
        2, None, 81, 557, 3215, 21814, 152702, 1065689, 7454651, 52163683,
        365257731, 2555896580, 17890867672, 125237835854, 876661213755,
        6136567117648, 42955974530386, 300691782298196, 2104842446066613,
        14733897090865536, 103137279429823827, 721960957000094033,
        5053726692042796637, 35376086836920360190, 247632607859158981694,
        1733428255109388628137, 12133997785086883061275,
        84937984495864889559502, 594565891467982278504622,
        4161961240275387658390947, 29133728681927816030196043,
        203936100773493048248599688],
    11: [
        3, 25, 300, 2798, 29756, 327213, 3602371, 39593093, 435419604,
        4789475420, 52683815537, 579521800622, 6374729773832, 70122022029993,
        771342243091348, 8484764525752026, 93332409775482783,
        1026656507543208538, 11293221570500152344, 124225437267515474173,
        1366479809932515471357, 15031277909252700775924,
        165344057002064375369837, 1818784627015908371646566,
        20006630897174361454275627, 220072939868892699215581726],
}
for p, top in {7: 65, 11: 53}.items():
    check(digits({7: 2, 11: 3}[p], p), p)
    assert len(aux[p]) == (top-1)//2
    for e, a in enumerate(aux[p], 1):
        if a is None:
            assert p == 7 and e == 2
            check(digits(3469, 7**5), 7**5)
            continue
        q = p**e
        assert 0 < 2*a < q and gcd(a, q) == 1
        u = digits(a, q)
        v = digits(q-2*a, 2*q)
        for d in range(1, 6):
            w = u[::-1] + [d] + v
            check(w, (2*d+1)*q*q)

direct = {1: 2, 5: 4397, 7: 215125, 11: 583297145}
pairs = [
    2, None, None, 638, None, 25841, 180473, 1368551, 8379199,
    58648049, 410774354, 2866918571, 20118448524, 140482103856,
    984775958080, 6882847495740, 48179742741126, 337258034982233,
    2360911635554881, 16525663567135867, 115678675872080028,
    809752884604640413, 5668254790811102774]
for n in range(1, 48, 2):
    if n in direct:
        w = digits(direct[n], 7**n)
    else:
        e = n//2
        a, q = pairs[e-1], 7**e
        w = digits(a, q)[::-1] + [3] + digits(q-2*a, 2*q)
    check(w, 7**n, 4)
assert len(w) == 105
assert fraction(w)[0] == 2314384599336046960872628883236755419754
```
