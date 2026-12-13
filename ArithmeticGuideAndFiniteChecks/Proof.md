# Quadratic forms, approximation and first-order decision

These informal notes present proposed proofs. They have not been independently refereed or formalized. Their novelty relative to the literature remains to be checked. Two strands meet at a common question. How much of the global arithmetic of a family of squareclasses is recorded by its local pairings?

## Classical Witt rings

Start with **The first-order theory of the Witt ring of a number field**, especially the extension lemma in §3. Earlier work on existential systems organizes auxiliary primes by residue symbols. For arbitrary quantifier alternations, the key is to extend a *specified* tuple without changing its existing arithmetic. Reciprocity allows one fresh prime splitting in all old square roots to enforce independence of the new class. Counts of the exceptional local types then suffice for first-order decision.

**Exact complexity of equations and first-order truth in a nonreal global Witt ring** gives a polynomial certificate for existential satisfiability and bounded thresholds for the counts at successive quantifiers. The full first-order lower bound comes from interpreting points and finite subsets, with quantified Boolean functions represented by their tables. Its source problem is [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050).

**Naming prime classes recovers arithmetic from quadratic forms** shows what changes if one can also recognize the squareclasses of prime elements. It combines the same finite sets with a version of [Cameron's quadratic-residue construction](https://www.math.uni-bielefeld.de/~rehmann/ECM/cdrom/3ecm/pdfs/pant3/camer.pdf). Exact finite cardinalities then interpret addition and multiplication. The classical Witt ring of quadratic forms is different from the Witt vector rings studied in [*Polynomial equations at the top of the analytical hierarchy*](https://hexagonmath.org/2612.00734v1).

## Bilinear feasibility and local conditions

The starting problem is the small-left-dimension version of [Manin's bilinear systems](https://arxiv.org/abs/2007.10632), studied in [The decidability frontier of Diophantine problems, §4.5](https://hexagonmath.org/pdf/2612.00860v1). On an open rank stratum, Smith normal form produces a divisibility problem on the left variables.

**Deciding divisibility by an indefinite ternary quadratic form** gives the argument over the integers. It treats the open stratum when the remaining common denominator is a smooth indefinite conic, allowing arbitrary finite base loci. It leaves lower ranks and general three-variable feasibility open.

**Deciding infinitely many local conditions outside a quadric** gives the projective decision procedure over a number field. **Prescribing the ideal class of a projective solution** supplies the additional step needed for integral vectors over nonprincipal rings. Its §4 uses disjointness forced by one ramified prime to replace the primes where a unit squareclass might otherwise disagree with the chosen global value.

**Simultaneous local tests on products of quadric complements** treats joint predicates across several blocks. The finite calculation in §1 uses the symmetry left by pairwise quadratic reciprocity. It is a generalization of the finite configuration method for Hilbert symbols. **Quadratic denominators with a radical** records the precise changes when some quadratic forms have a kernel.

## Strong approximation

**Strong approximation after adding a divisor of odd multiplicity to a quadric complement** gives a geometric result over number fields. Its final section applies to pencils of conics with an integral parameter. The two companion notes **When an even boundary repairs strong approximation on a split conic complement** and **The even-boundary criterion for arbitrary conics** distinguish surfaces where a spinor obstruction survives all ordinary Brauer classes from those where it can be removed.

The principal approximation inputs are [Cao and Huang](https://arxiv.org/abs/1906.06967), [Cao, Huang and Zhang](https://arxiv.org/abs/2509.23320), and [Cao, Liang and Xu](https://arxiv.org/abs/1701.07259). For the effective local logic see [Derakhshan, §§3.2 and 6.2](https://arxiv.org/abs/2007.09237).

## Scope of the finite checks

One JavaScript check compares direct enumeration of symmetric-matrix images with the alternating-form criterion in small dimensions. The second checks the support interpretation on seven points and the threshold argument for selected small counts. These computations test only finite combinatorics. The arithmetic and approximation steps rely on the written proofs.


---

## Alternating criterion
~~~javascript
// Exhaustive linear algebra checks for the alternating-form criterion.
// Run with a standard JavaScript runtime. No dependencies or input files.
function wedge(x, y, m) {
    let z = 0
    for (let i = 0; i < m; ++i) {
        for (let j = i + 1; j < m; ++j) {
            const a = ((x >> i) & (y >> j)) ^ ((x >> j) & (y >> i))
            z = (z << 1) ^ (a & 1)
        }
    }
    return z
}

function span(generators) {
    const values = new Set([0])
    for (const g of generators) {
        for (const v of Array.from(values)) values.add(g ^ v)
    }
    return values
}

// Rows of the right-hand side are concatenated m-bit vectors.
// The generators below describe direct changes from symmetric matrix entries.
function directImage(rows, m) {
    const generators = []
    for (let i = 0; i < rows.length; ++i) {
        generators.push(rows[i] << (m * i))
        for (let j = 0; j < i; ++j) {
            generators.push((rows[i] << (m * j)) ^ (rows[j] << (m * i)))
        }
    }
    return span(generators)
}

function criterion(rows, m, t, vectors) {
    let alternating = 0
    for (let i = 0; i < rows.length; ++i) {
        const column = (t >> (m * i)) & ((1 << m) - 1)
        if (!vectors.has(column)) return false
        alternating ^= wedge(rows[i], column, m)
    }
    return alternating === 0
}

function check(m, n) {
    let cases = 0
    function extend(rows) {
        if (rows.length < n) {
            for (let x = 1; x < (1 << m); ++x) extend(rows.concat(x))
            return
        }
        const image = directImage(rows, m)
        const vectors = span(rows)
        for (let t = 0; t < 1 << (m * n); ++t) {
            if (image.has(t) !== criterion(rows, m, t, vectors)) {
                throw new Error(JSON.stringify({m, n, rows, t}))
            }
            ++cases
        }
    }
    extend([])
    return cases
}

let tested = 0
for (let m = 1; m <= 4; ++m) {
    for (let n = 1; n <= [0, 6, 5, 4, 2][m]; ++n) {
        tested += check(m, n)
    }
}
console.log('All ' + tested + ' comparisons passed')
~~~


---

## Membership and multiplicities
~~~javascript
// Finite checks for the support interpretation and the count threshold.
// Run with a standard JavaScript runtime. This does not test arithmetic inputs.
function assert(condition) {
    if (!condition) throw new Error('A finite comparison failed')
}
function size(s) {
    let result = 0
    while (s) {
        ++result
        s &= s - 1
    }
    return result
}
function supports(n) {
    const subsets = Array.from({length: 1 << n}, (_, i) => i)
    const even = subsets.filter(x => !(size(x) & 1))
    const edges = even.filter(x => size(x) === 2)
    function meets(x, y) { return x === y || size(x ^ y) === 2 }
    let tests = 0
    for (const a of edges) for (const b of edges) for (const c of edges) {
        if (!(a < b && b < c && meets(a,b) && meets(b,c) && meets(c,a) && (a ^ b ^ c))) continue
        const anchor = a & b & c
        assert(size(anchor) === 1)
        const points = edges.filter(x => [a,b,c].every(y => meets(x,y)))
        const others = edges.filter(x => !points.includes(x))
        assert(points.length === n - 1)
        const encoded = new Set()
        for (const u of even) {
            let value = 0
            for (const x of points) {
                const member = !(x & ~u) || others.some(y => !(y & ~u) && meets(x,y))
                if (member) value |= x ^ anchor
                ++tests
            }
            assert(value === (u & ~anchor))
            encoded.add(value)
        }
        assert(encoded.size === 1 << (n - 1))
    }
    return tests
}
function threshold(t) {
    const old = 4 * (t + 1)
    function cap(x) { return x < t ? x : t + ((x - t) & 1) }
    let tests = 0
    for (let arity = 1; arity <= 4; ++arity) {
        const table = []
        for (let sum = old; sum <= old + 8; ++sum) {
            const possible = new Set()
            function distribute(left, remaining, key) {
                if (remaining === 1) {
                    possible.add(key * (t + 2) + cap(left))
                    ++tests
                } else {
                    for (let i = 0; i <= left; ++i) {
                        distribute(left - i, remaining - 1, key * (t + 2) + cap(i))
                    }
                }
            }
            distribute(sum, arity, 0)
            const previous = table[sum & 1]
            if (previous) {
                assert(previous.size === possible.size)
                for (const x of previous) assert(possible.has(x))
            }
            table[sum & 1] = possible
        }
    }
    return tests
}
console.log('Membership comparisons passed', supports(7))
console.log('Parent distributions checked', threshold(1) + threshold(8) + threshold(17))
~~~


---

# Rank-one matrix codes over the ternary field

This additional check tests equality of both supports for 59,049 words of the seven by seven example and 6,561 words of the minimum five by five example.
~~~python
"""Exhaust both support equalities for the ternary 7 by 7 example."""
from itertools import product


def row_basis(rows):
    """Reduced row echelon form over F_3 without zero rows."""
    pivots = {}
    for row in rows:
        v = list(row)
        for j in sorted(pivots):
            if v[j]:
                v = [(a - v[j] * b) % 3 for a, b in zip(v, pivots[j])]
        if not any(v):
            continue
        k = next(j for j, x in enumerate(v) if x)
        v = [(v[k] * a) % 3 for a in v]
        for j, w in list(pivots.items()):
            if w[k]:
                pivots[j] = [(a - w[k] * b) % 3 for a, b in zip(w, v)]
        pivots[k] = v
    return [pivots[j] for j in sorted(pivots)]


def outer(u, v):
    return tuple((a * b) % 3 for a in u for b in v)


def verify():
    basis = [tuple(int(i == j) for i in range(7)) for j in range(7)]
    circuit = basis[:5] + [(1, 1, 1, 1, 1, 0, 0)]
    lines = [basis[5], basis[6], (0, 0, 0, 0, 0, 1, 1),
             (0, 0, 0, 0, 0, 1, 2)]
    for j in range(6):
        assert len(row_basis(circuit[:j] + circuit[j + 1:])) == 5
    generators = [outer(x, x) for x in circuit[:2]]
    generators.extend(outer(a, z) for a, z in zip(circuit[2:], lines))
    generators.extend(outer(z, a) for a, z in zip(circuit[2:], lines))
    assert len(row_basis(generators)) == 10
    entries = [[(i, x) for i, x in enumerate(col) if x]
               for col in zip(*generators)]

    def matrix(coefficients):
        data = [sum(coefficients[i] * x for i, x in entry) % 3
                for entry in entries]
        return [data[i:i + 7] for i in range(0, 49, 7)]

    counts = [0] * 8
    for c in product(range(3), repeat=10):
        m = matrix(c)
        n = matrix(c[:1] + ((2 * c[1]) % 3,) + c[2:])
        rows = row_basis(m)
        assert rows == row_basis(n)
        assert row_basis(zip(*m)) == row_basis(zip(*n))
        counts[len(rows)] += 1
    print(sum(counts), 'words checked. Rank counts from 0 to 7', counts)


if __name__ == '__main__':
    verify()

"""Enumerate all words of the smallest ternary example."""
from itertools import product



def verify_sharp():
    e = [tuple(int(i == j) for i in range(5)) for j in range(5)]
    z = [(1, 1, 1, 1, t) for t in range(3)] + [e[4]]
    g = [outer(e[i], z[i]) for i in range(4)]
    g += [outer(z[i], e[i]) for i in range(4)]
    assert len(row_basis(g)) == 8

    def word(coeff):
        a = [sum(c * v for c, v in zip(coeff, column)) % 3
             for column in zip(*g)]
        return [a[i:i + 5] for i in range(0, 25, 5)]

    counts = [0] * 6
    for c in product(range(3), repeat=8):
        m = word(c)
        n = word(tuple((2 * a) % 3 for a in c[:4]) + c[4:])
        rows = row_basis(m)
        assert rows == row_basis(n)
        assert row_basis(zip(*m)) == row_basis(zip(*n))
        counts[len(rows)] += 1
    print(sum(counts), 'words checked. Rank counts from 0 to 5', counts)


if __name__ == '__main__':
    verify_sharp()
~~~


---

# Density cutoffs for cyclic norm equations of prime degree

Partial research sketch. The arguments below are proposed extensions of *A sharp density threshold for one quadratic equation over subrings of the rationals*. They have not undergone a full proof audit. For the fixed-torus qualitative finiteness theorem with positive split density see [Cao and Wang, Corollary 5.4](https://arxiv.org/pdf/2511.00824).

Fix a prime $\ell$. Consider norm equations with a rational affine invertible change of coordinates in degree-$\ell$ cyclic extensions $K/\mathbb Q$, allowing the field to vary. Unknowns take values in $R_D=\mathbb Z[p^{-1}:p\in D]$ for a computable prime set $D$. The candidate upper-density thresholds are
$$
1-1/\ell\quad\text{for each fixed }D,\qquad
1-1/\ell+1/\ell^2\quad\text{for a uniform algorithm}.
$$

## Upper-bound argument

Write $\sigma$ for a generator of the cyclic group. Use the norm-one torus quotients of §1 of the quadratic note with cofinal $\sigma$-stable compact opens, obtained by intersecting all conjugates. The map $z\mapsto z/\sigma z$ gives the same idelic presentation by Hilbert 90. At an unramified prime a lift of an integral norm-one unit has equal valuations on all factors, so can be scaled to a unit by a local rational scalar. The finite quotient $C$ is killed by $1+\sigma+\cdots+\sigma^{\ell-1}$. If nontrivial it has at least $\ell$ elements, since a nontrivial action gives an orbit of size $\ell$, while a trivial action gives exponent $\ell$.

Its abelian class field $L/K$ is Galois over $\mathbb Q$. All split primes of $K$ in $D$ split completely in $L$. Consequently the upper density satisfies
$$
d\le 1-1/\ell+1/(\ell |C|).
$$
This gives the uniform cutoff and bounds quotient orders above the lower cutoff. For finiteness across varying $K$, intersect finitely many of these Chebotarev conditions and write $e$ for the resulting density. A new $K$ outside the compositum is independent of those restrictions since its degree is prime. The part of the intersection splitting in $K$ has density $e/\ell$. A nontrivial obstruction leaves at most $1/\ell^2$ of all primes in this part. Thus the loss is at least $(e-1/\ell)/\ell$, bounded below by a positive constant if $d>1-1/\ell$. Only finitely many exceptional fields can result. The proposed decision procedure uses the cyclic Hasse norm theorem followed by the finite ray class tests as in §2 of the quadratic note.

## Lower-bound construction

Fix one $K$. Choose a prime $r$ split in $K$, congruent to $1$ modulo $2\ell$, such that every rational prime ramified in $K$ is an $\ell$-th power modulo $r$. Finitely many additional primes may be required to be powers as well by complete splitting in the corresponding Kummer extensions. Choose $b$ not an $\ell$-th power in $\mathbb F_r^\times$. In the split residue algebra put $v=(b,1,\dots,1)$ and choose an integral lift $\alpha$ of $v/\sigma v$. Test
$$
N_{K/\mathbb Q}(\alpha+rX)=1
$$
where $X$ has $\ell$ coordinates in an integral basis.

Suppose $r\notin D$ and all split primes of $K$ in $D$ are $\ell$-th powers modulo $r$. A solution would give $t=z/\sigma z$ by Hilbert 90. It is an integral unit outside $D$, so at each split prime outside $D$ all valuations of $z$ agree. Scale by a rational power of $r$ to make $z$ a unit over $r$. Its residue differs from $v$ by a diagonal scalar. Therefore $N(z)$ has class $b$ modulo $\ell$-th powers at $r$. Yet split primes outside $D$ and inert primes contribute exponents divisible by $\ell$ to $N(z)$, all remaining prime factors are powers modulo $r$, and so is the sign. This contradicts the class of $b$.

A single extra split prime generated upstairs by a prime element $z$ congruent to $v$ suffices, since then $z/\sigma z$ is an admissible solution. Such generators exist by the ray class prime theorem, with arbitrary additional invertible residue conditions at other test primes.

At the lower endpoint invert all inert primes and add exponentially sparse split primes for halting events. At stage $n$ choose a new test prime as above requiring all previously added split primes to be powers. For each halting event use a generator with the desired tuple at its own test prime and $1$ at all other current test primes. Increase the added primes strictly, adding harmless primes with residue $1$ as needed to ensure unbounded enumeration. This gives the proposed fixed-ring hardness.

For the uniform endpoint use one test prime $r$ and invert all inert primes and all split primes which are $\ell$-th powers modulo $r$. The two splitting conditions are independent since the degree-$\ell$ cyclotomic subfield of conductor $r$ is ramified at $r$ and $K$ is unramified there. Add one witness prime larger than the halting time if halting occurs. This preserves density and allows uniform membership testing by bounded simulation.

A full treatment should spell out the variable-field input encoding, the local ray class computations and the exact scope of the affine model hypothesis. No degree-spectrum assertion is made here.


---

# One representative per prime suffices to recover arithmetic

*Written research argument pending independent review. The two supporting proofs on squareclasses and Milnor rings give the finite-set interpretations used here.*

## 1. A robustness theorem

Fix a number field $k$ and a prime $p$. Use either of the following structures.

* For $p$ odd or $k$ totally imaginary, take the ungraded ring $K^M_*(k)/p$.
* For $p=2$ and any $k$, take the group of squareclasses with $-1$ and the binary quaternion splitting relation.

Both have decidable first-order theory by the accompanying proofs. Fix any finite Galois extension $F/k$. Let $P$ be **any** collection of classes in $k^\times/k^{\times p}$ represented by generators of nonzero prime ideals. Assume that for each principal prime splitting completely in $F$, except possibly a set of Dirichlet density zero, at least one class of a generator occurs in $P$. Other principal primes may be represented or omitted arbitrarily. In the ring use a unary predicate naming the corresponding degree-one elements.

**Theorem.** The expanded structure interprets standard arithmetic, uniformly in the choice of the representatives and exceptional set for fixed $k,p$. Its first-order truth has the degree of true arithmetic whenever the predicate on power classes is computable. The same holds for the Witt ring of a totally imaginary number field with the predicate on one-dimensional forms for $p=2$.

Thus keeping only one prime generator modulo powers is enough. The proof works even though the choice can distort all the unit residue classes at some primes. It uses a directed incidence relation and checks the required finite extension property inside the structure.

## 2. The information available without the predicate

In the ring put $I=\{x:x^3=0\}$ and interpret $V=I/I^2$ as the power classes. Products in $I$ give the degree-two symbols and $I^2$ is the definable set of single products. Project the named classes to $V$. By Section 6 of the accompanying Milnor proof we have points for all finite places with $\mu_p\subset k_v$, possibly omitting one auxiliary point, and all finite subsets of the points. In the squareclass structure use Sections 1–2 of the accompanying quadratic proof, which also include real places and omit an auxiliary point. For Witt rings use the interpretation by signed discriminants in Section 5 of that proof.

Local triviality of $a\in V$ at an interpreted point $v$ is definable. Indeed local nontriviality is the existence of a symbol with first entry $a$ whose support contains $v$. Here actual support membership away from the auxiliary point is given by the finite-set interpretation. This criterion follows by local nondegeneracy and weak approximation of the second argument. Hence local equality of power classes is definable. By approximation all local classes occur. Restrict to points having precisely $p^2$ local classes. These are exactly the represented finite primes away from $p$ with $\mu_p\subset k_v$, by the unit structure of local fields. At primes over $p$ containing those roots the dimension is $[k_v : \mathbf Q_p]+2$, and real places have just two squareclasses.

## 3. Selecting vertices

Temporarily use as parameters a list $U$ of representatives of the finite group of global units modulo $p$th powers and a finite set $S$ of points including all represented primes ramifying in the compositum $L$ of $F$, the Hilbert class field, $k(\mu_p)$ and the splitting fields of $p$th roots of the chosen units. Require the following of a point $v$ in the restricted domain.

1. It lies outside $S$, and all elements of $U$ are locally trivial there.
2. Some local equality class inside $P$ at $v$ has between one and $|U|$ elements. Exactly one such class exists.

For these parameter choices the second test says precisely that $v$ has a representative in $P$. The distinguished finite class consists of all its representatives. Indeed any two generators differ by a unit, and prime generators elsewhere are local units at $v$. We must show that every unit residue class modulo powers at $v$ occurs infinitely often among $P$.

Consider the ray class field of modulus $v$. The image of the residue units in the ray class group is the inertia group at $v$, by the ray class exact sequence and local reciprocity. Every such element acts trivially on the intersection with $L$ since $L$ is unramified at $v$. For any nonzero prescribed residue choose the ray class of the principal ideal of an element with that residue. Chebotarev therefore gives a positive-density set of primes splitting in $L$ with this ray class. Each has a generator with the required residue by the definition of ray classes. Removing the allowed density-zero exceptions leaves infinitely many, and changing the generator does not change its local power class at $v$. Distinct primes give distinct global classes by valuation. This proves the test.

## 4. The directed extension property

On the resulting vertices define $R(w,v)$ for $w\ne v$ if a member of the distinguished class at $v$ is locally nontrivial at $w$. The answer is independent of the generator since all units are locally trivial at $w$.

Given finitely many vertices $v_i$ and any bits, choose representative generators $\pi_i$. The $\pi_i$ are independent modulo $p$th powers over $L$ by valuation at primes above $v_i$, unramified in $L$. Thus the Galois group over $L$ obtained by adjoining their $p$th roots is a full product of cyclic groups of order $p$. Choose the identity coordinate for each zero bit and a nonidentity coordinate for each one bit. The extension over $k$ is Galois, and conjugation preserves this zero pattern. Chebotarev gives a positive-density set of new primes $w$ splitting in $L$ with this pattern. They are principal, contain the requisite local roots and make all global units local powers. Outside the exceptional set and the finite exclusions they are vertices. The Frobenius test on the roots gives exactly the requested $R(w,v_i)$. Only one direction was prescribed, so reciprocity between a pair of residue tests is unnecessary.

## 5. Dispensing with the parameters

The required assertion about $R$ is first-order because all finite sets are represented. For every pair of disjoint finite vertex sets there must be a vertex outside their union with outgoing relation to every vertex of the first and none of the second. This also allows arbitrary finite exclusions by enlarging the second set outside the prescribed domain.

Choose the auxiliary parameters for the point interpretation as in the supporting proofs. Existentially choose the fixed-length list $U$ and a finite $S$, using their formulas above, and require the extension assertion. Genuine choices exist by Sections 3–4. Even a spurious choice passing the assertion gives all of arithmetic. In fact, finite vertex sets represent numbers by cardinality. Equicardinality of disjoint sets is witnessed by a finite set of distinct new vertices having exactly one outgoing neighbor in each set and hitting every vertex exactly once on each side. For overlapping sets compare their disjoint differences. Any bijection can be witnessed by the extension assertion. Addition uses disjoint copies and union. For multiplication use disjoint copies and one new vertex per ordered pair, requiring exactly one outgoing neighbor in each copy for each new vertex and exactly one new vertex for each pair. This is possible by the same assertion. The quotient is exactly the standard natural numbers since sets are finite and all finite cardinalities occur. The argument gives a single translation independent of the omitted primes and all choices of generators.

For a computable predicate the converse reduction uses ordinary arithmetic on codes. In the ring the degree-one component of an expression is computable, and its other components can be tested for zero by the local descriptions in the supporting proof. For quadratic forms use isometry and signed discriminants. This gives the claimed degree.


---

# Any infinite selection of prime squareclasses recovers true arithmetic

*Research proof pending independent review and a priority check.*

## 1. No density or distribution assumption

Let $k$ be any number field. On $k^\times/k^{\times2}$ retain multiplication, the constants $1,-1$ and the binary relation saying that the quaternion symbol splits. Expand this structure by **any infinite subset** $P$ of the squareclasses of prime elements. Here a prime element generates a nonzero prime ideal. It is permissible to take only one generator per selected ideal, to choose different numbers of generators, and to make the selected primes arbitrarily sparse.

**Theorem.** The expansion interprets standard arithmetic. When $P$ is computable its first-order theory has the Turing degree of true arithmetic. Over a totally imaginary number field the same holds in the Witt ring on naming just the corresponding one-dimensional forms.

There is also a power-class version. Let $p$ be prime with $p$ odd or $k$ totally imaginary. In the ungraded Milnor ring $K_*^M(k)/p$ name any collection $P$ of degree-one classes of prime elements, requiring only that infinitely many of the represented primes $v$ have $\mu_p\subset k_v$. The same conclusions hold. This condition is automatic for infinite $P$ if $k$ contains $\mu_p$.

The unexpanded theories here are decidable, with the complexity bounds in the supporting proofs. In particular, even a computable infinite thinning of an already sparse squareclass predicate cannot restore decidability. Given any computable increasing bound, one can choose a computable example whose successive prime norms exceed it, by choosing principal primes split in $k(\mu_p)$ of strictly increasing norms exceeding the successive bounds. Existence follows by also imposing complete splitting in the Hilbert class field. Membership can be decided by factoring the input ideal, locating the only possible prime by its valuation modulo $p$, and searching up to that norm.

## 2. What the unexpanded structure supplies

Use $p=2$ in the squareclass case. We work with the power classes $V=k^\times/k^{\times p}$ and a point domain $\Omega$ consisting of the finite places away from $p$ with $\mu_p\subset k_v$, possibly omitting one point. We have all finite subsets of $\Omega$ with membership, and the relation
$$
 a\sim_v b\quad\Longleftrightarrow\quad a/b\in k_v^{\times p}.
$$
For the squareclass structure see Sections 1–2 of *Naming prime classes recovers arithmetic from quadratic forms* below. The Witt ring passes to that structure by signed discriminants as explained in Section 5 there. In the Milnor case use Section 6 of *First-order complexity of Milnor K-rings without a full set of roots of unity* below. Take $I$ defined by $x^3=0$ and $V=I/I^2$, projecting the predicate to the quotient. The symbols are products of representatives from $I$. Local nontriviality of $a$ at a point is equivalent to the existence of a symbol with first entry $a$ containing that point in its support, by local nondegeneracy and weak approximation. This gives local equality. For both constructions restrict the interpreted points to those with precisely $p^2$ local power classes. This removes real places and places over $p$ since for $v\mid p$ containing $\mu_p$ the local dimension is $[k_v : \mathbf Q_p]+2$. Approximation supplies every local class.

## 3. A finite list containing any prescribed entries

Let $U\subset V$ be the image of the global units and $h=|U|$, a finite constant. For $v\in\Omega$ put
$$
 C_v=\{a\in P:|\{b\in P:b\sim_v a\}|\le h\}.
$$
This is definable by a formula of fixed size. In particular $|C_v|\le hp^2$. If $a$ represents a generator of the prime at $v$, it belongs to $C_v$. Indeed any generator of a different prime is a unit there, hence has a different valuation modulo $p$. At most $h$ classes of generators of the same prime are possible. There may be other members of $C_v$, and we will leave them in place.

Use $U$ for the moment as a list of parameters. On $P$ identify classes whose ratio lies in $U$. These equivalence classes are exactly the underlying represented prime ideals by valuations. Let $D$ consist of the quotient classes represented in at least one $C_v$. It is infinite by hypothesis. For a finite set $S$ of points take the image in $D$ of
$$
 \bigcup_{v\in S} C_v .
$$
This is always finite, and every finite subset of $D$ is contained in one of these images.

## 4. A single prime selects any subset of the list

For $w\in\Omega$ and $d\in D$ let $R(w,d)$ mean that every representative in $P$ of $d$ is a local $p$th power at $w$. On any distinct $d_1,\ldots,d_t$ this relation realizes all binary patterns at infinitely many $w$.

Indeed let $L=k(\mu_p,\sqrt[p]{U})$, taking actual unit representatives. This finite Galois extension is unramified away from $p$, since the defining root equations of units are étale there. Generators $\pi_i$ of the represented ideals are independent modulo $p$th powers over $L$ if those ideals avoid $p$, by valuation at the primes above them. To ensure this, exclude from $D$ the finitely many classes over $p$ by parameters, as detailed below. The Kummer group for adjoining the $p$th roots of the $\pi_i$ to $L$ is then a full product of cyclic groups of order $p$. Choose identity coordinates at the desired positive incidences and nonidentity coordinates elsewhere. The total extension over $k$ is Galois and the zero pattern is preserved by conjugation. Chebotarev gives infinitely many new primes splitting in $L$ with this pattern. All units there are local powers, so the choice of representatives is immaterial. This proves the assertion.

Consequently a finite set of points $S$ together with one point $w$ codes the subset of the finite list in Section 3 selected by $R(w,d)$. **Every finite subset of $D$ has such a code** after the indicated deletions. The selecting prime need not come from the named collection. This is why a distribution hypothesis on that collection is unnecessary.

## 5. Elimination of the extra parameters and arithmetic

The auxiliary parameters for the point and finite-set interpretation are chosen with the conditions in the supporting proofs. Their choices always give the stated domains up to the single possible omitted point. Guess a list of $h$ elements of $V$ forming a subgroup. Use that subgroup in the quotient in Section 3. Delete a list of at most $[k : \mathbf Q]$ quotient elements to form the final $D$. These are bounded first-order choices. For the genuine unit subgroup the list can remove every represented prime over $p$.

Impose the following first-order conditions, referring to the codes just defined.

1. There is an empty code. Given any code and any element of $D$, some code has exactly that subset with the element adjoined.
2. Given any code, some element of $D$ is outside it.
3. For any disjoint coded subsets of $D$ and any finite set of points, some point outside the finite set has relation $R$ to every member of the first subset and to no member of the second.

The genuine choices satisfy these conditions. For **all** choices passing them, every code represents a finite set by the uniform bound on $C_v$ and finiteness of $S$. External induction using condition 1 now gives all finite subsets. Condition 2 forces $D$ infinite, and condition 3 gives arbitrary finite patterns with repetition at fresh points.

Use the cardinalities of coded sets as natural numbers. For disjoint coded sets $X,Y$ require a finite set of points each related to exactly one member of $X$ and exactly one member of $Y$, with every member on each side hit exactly once. This is equivalent to equicardinality. A chosen bijection is witnessed one matched pair at a time by condition 3. For overlapping sets compare their two differences. This defines equality of numbers. Addition uses disjoint copies and union. For multiplication take disjoint copies of the two factors and a disjoint coded set for the proposed product. Require a finite set of points each related to exactly one member of each of the three sets. Each ordered pair from the first two must have exactly one such point, and each member of the last must have exactly one such point. This is equivalent to the required product by the same pattern argument, including empty sets. The empty set and singletons give zero and one.

Thus all permitted parameters yield standard arithmetic. Existentially choosing them gives a reduction of true arithmetic without named parameters. The interpretation here allows parameters, with a uniform first-order test for admissible choices.

Conversely, for computable $P$ the structures have arithmetical presentations. In the Milnor case the degree-one component of an expression is computable and its other components can be tested for zero by the local description in the supporting proof. For the quadratic structures use squareclass calculations and quadratic form isometry. This gives the asserted Turing degree.


---

# Naming prime classes recovers arithmetic from quadratic forms

Research note. Informal proof, pending independent verification and a full check of priority. The arguments for the positive decision bounds use the companion notes on Witt ring decision and complexity.

## The result

Let $k$ be a number field. Put $V=k^\times/k^{\times2}$, written multiplicatively, and let $Z(a,b)$ mean that the quaternion algebra $(a,b)$ over $k$ is split. Define

$$
\mathcal V_k=(V,\cdot,1,-1,Z).
$$

This is interdefinable with the usual squareclass structure with binary form isometry, known as the special group of $k$. For the general language see [Astier, *Some model-theoretic results in the algebraic theory of quadratic forms*](https://maths.ucd.ie/~astier/research/apal-corrected.pdf).

Let $P$ consist of the squareclasses represented by prime elements of $\mathcal O_k$. A prime element generates a nonzero prime ideal. No choice of generator modulo units is made.

**Theorem.**

1. For every fixed number field $k$, first-order truth in $\mathcal V_k$ is $\mathrm{AEXP}(\mathrm{poly})$-complete. In particular it is decidable even for fields with real embeddings.
2. For every number field $k$, the expansion $(\mathcal V_k,P)$ interprets standard arithmetic $(\mathbb N,+,\cdot)$. Its first-order theory has the Turing degree of true arithmetic.
3. For every totally imaginary number field $k$, the same change of degree occurs for the Witt ring $W(k)$ upon adding the single unary predicate selecting the one-dimensional forms $\langle\pi\rangle$ for prime elements $\pi$.

Assertions 2 and 3 still hold if the predicate is restricted to generators of prime ideals splitting completely in any fixed finite Galois extension of $k$.

Thus even a computable predicate on one-dimensional forms can make a decidable theory as hard as full arithmetic. The mechanism is a definable copy of a graph with the extension property together with **all its finite vertex subsets**.

## 1. Recovering quaternion supports

The binary isometry relation is definable by

$$
\langle a,b\rangle\simeq\langle c,d\rangle
\quad\Longleftrightarrow\quad ab=cd\text{ in }V
\quad\text{and}\quad Z(-ab,c/a).
$$

Indeed $c/a$ must be a norm from the quadratic étale algebra of $-ab$, and the second coefficient is then determined by the determinant. Conversely $Z(a,b)$ says $\langle1,-a\rangle\simeq\langle b,-ab\rangle$.

Isometry in any fixed dimension is definable by boundedly many binary replacements. To give the argument, suppose a nonsingular diagonal form represents a nonzero $c$. In dimension at least two choose a representing vector for which every nonempty initial partial sum of the diagonal values is nonzero. This is possible by Zariski density of rational points on the smooth affine level with a rational point. Each partial sum is nonzero on a nonempty open, as one sees over an algebraic closure by using only the first coordinate. Successively replace the current first coefficient and the next unused coefficient by a pair whose first entry is the next partial sum. This is a binary isometry, since that value is represented using the preceding partial sum and the next original coordinate. For the first step one may first rescale the first coefficient by the square of the first vector coordinate. After the first target entry is reached, apply cancellation and induction to the remainder. Dimension one uses squareclass equality.

Represent a quaternion class by a pair $(a,b)$. Equality of classes is isometry of the norm forms $\langle1,-a,-b,ab\rangle$, and hence definable. Here we use the usual classification of quaternion algebras by their norm forms. By Brauer–Hasse–Noether and the quaternion classification, the classes are in bijection with finite even subsets of the infinite set $\Omega$ of finite and real places. The subset is the support of the nonsplit local algebras.

Addition of classes is also definable. Given two classes, choose $a$ nonsquare at every place of their combined support by weak approximation. Both classes split over $k(\sqrt a)$ and thus have the form $(a,b),(a,c)$ by the cyclic algebra theorem. Their sum is $(a,bc)$. Existentially quantifying such a common presentation gives the graph of addition. In supports this is symmetric difference.

For a class $u$ write $D(a,u)$ when $u=(a,b)$ for some $b$. This means that $a$ is nonsquare at every point of the support of $u$, by exactly the same splitting argument. Hence support inclusion is definable as

$$
u\preceq v\quad\Longleftrightarrow\quad
\forall a\ (D(a,v)\Rightarrow D(a,u)).
$$

For the reverse implication, if the support inclusion fails, choose $a$ locally square at one point of the difference and locally nonsquare throughout the support of $v$.

## 2. Points, finite sets and local squareclasses

Minimal nonempty supports are the two-element sets, called edges. Distinct edges meet exactly when their sum is an edge. Choose three pairwise meeting distinct edges with nonzero sum. They have a common endpoint $p$, since otherwise they are a triangle. The edges meeting all three, counting equality as meeting, are precisely those of the form $\{p,v\}$. Regard these as the points $v\in\Omega\setminus\{p\}$.

Every finite subset of the points is encoded by a unique even support $u$, adding $p$ when needed. A point edge belongs to this finite set precisely when it is contained in $u$ or it meets an edge contained in $u$ outside the point family. This condition is first-order. To test that $a$ is nonsquare at a point $v$, ask whether some even support $u$ containing $v$ satisfies $D(a,u)$. This is sufficient, and it is necessary because a nonsquare global class is nonsquare at infinitely many places by Chebotarev. Consequently local equality of squareclasses at a variable point is definable by applying the square test to a quotient.

The upper bound in assertion 1 follows from the extension lemma and the threshold argument of the companion notes. In those proofs the real local classes were recorded individually, and the size bound on a representative of a Witt class is unnecessary here because each variable is already a single squareclass. A symbol is split exactly when all its local bits are zero. For hardness the interpretation of points and finite subsets in this section suffices. More explicitly, choose a finite subset with one point of each Boolean address of a given length, using further finite subsets for the address bits. Two distinct point parameters provide Boolean truth values. Quantification over subsets then realizes arbitrary Boolean function tables on these addresses. This gives the polynomial translation in §4 of *Exact complexity of equations and first-order truth in a nonreal global Witt ring*, using [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050).

## 3. What a single prime predicate supplies

Assume now that $P$ is named. The odd finite places among the interpreted points are exactly those with four local squareclasses. Real places have two, and dyadic completions have at least eight. Let

$$
h=\left|\mathcal O_k^\times/\mathcal O_k^{\times2}\right|.
$$

This is a fixed, effectively known integer. At an odd finite place $v$, consider the partition of $P$ by equality in the local squareclass group. Both unit classes occur infinitely often, since principal primes with generators in any prescribed invertible residue class modulo $v$ exist by the ray class theorem. To spell this out, for a unit residue represented by $a$ choose primes in the ray class of $(a)$. Such a prime is principal with a generator congruent to $a$ modulo $v$. Distinct prime ideals give distinct global squareclasses of their generators.

The only possible remaining members of $P$ at $v$ are classes generating the prime ideal of $v$ itself. If it is nonprincipal there are none. Otherwise there are exactly $h$ global squareclasses of its generators, because a unit square in $k$ is the square of a unit. These occupy a single local class exactly when every global unit is locally square.

Call $v$ good if some local class of $P$ has precisely $h$ elements. By the preceding analysis this says exactly that $v$ is principal and all units are locally square. It is a first-order test with $h$ fixed. The unique such class consists of the prime generators of $v$ modulo squares. This identifies the generators even though the language contains no valuation predicate.

For distinct good points $v,w$ define adjacency by demanding that a generator of $v$ be nonsquare at $w$ and a generator of $w$ be nonsquare at $v$. This is independent of choices of generator and symmetric.

**Extension property.** Given finitely many good vertices $v_1,\dots,v_r$ and arbitrary adjacency bits, there are infinitely many new good vertices realizing them.

Choose generators $\pi_i$. By the ray class theorem choose infinitely many new principal primes with generators $\pi$ that are positive at all real places, locally square at every dyadic place, and have the prescribed quadratic residue bits at $v_i$. Indeed use a modulus containing the real places, sufficiently high dyadic powers, and the $v_i$, first choosing a simultaneous representative by weak approximation. At the prime $v$ of $\pi$, every global unit $u$ is locally square. Hilbert reciprocity for $(u,\pi)$ gives this since all other symbols are trivial. Thus $v$ is good. For $(\pi_i,\pi)$ only $v_i$ and $v$ can have nonzero symbol, so the two residue bits agree. Omitting the one anchor $p$ leaves infinitely many choices. This proves the property. Compare the classical construction using rational primes congruent to one modulo four in [Cameron, *The Random Graph Revisited*](https://www.math.uni-bielefeld.de/~rehmann/ECM/cdrom/3ecm/pdfs/pant3/camer.pdf).

## 4. Finite cardinalities interpret arithmetic

Restrict the finite sets of §2 to good vertices. Their cardinalities will be the natural numbers. Equicardinality is definable. For finite $X,Y$, ask for a finite set $B$ disjoint from both such that every $b\in B$ has exactly one neighbor in each of $X,Y$, and every vertex of each of $X,Y$ has exactly one neighbor in $B$. This gives a bijection. Conversely if cardinalities agree, choose a bijection fixing the intersection and use the extension property to give each matched pair a distinct auxiliary vertex with precisely the required neighbors among $X\cup Y$.

Addition is disjoint union after taking equicardinal disjoint copies. For multiplication take disjoint copies $X',Y'$ and a disjoint finite set $B$ each of whose elements has precisely one neighbor in each copy. Require that every pair in $X'\times Y'$ have exactly one common neighbor in $B$. This forces $|B|=|X'||Y'|$ and can always be realized by the extension property. The empty set and singleton give zero and one. Thus the quotient by equicardinality is a copy of standard arithmetic, including all natural numbers.

The interpretation works for every allowed initial triple of edges, so existentially choosing that triple gives a reduction without parameters. Conversely the expanded structure has a computable presentation. To test membership of the squareclass of $a$ in $P$, its principal fractional ideal must have exactly one prime of odd valuation. If that prime is $\mathfrak p$, test whether the fractional ideal with divisor $(\operatorname{div}(a)-\mathfrak p)/2$ is principal, using ideal class group algorithms. This condition is sufficient by division by the square of a generator. Thus first-order truth reduces to true arithmetic as well, proving assertion 2.

## 5. Transfer to the Witt ring

For totally imaginary $k$, the fundamental ideal $I$ of $W(k)$ is defined by $x^3=0$. The quotient $I/I^2$ is the squareclass group via signed discriminant, with the class of the ring element $2$ representing $-1$. The set $I^2$ is definable by single products of elements of $I$ as in §3 of the companion complexity note. The product of representatives in $I$ is zero precisely when their quaternion symbol splits. Thus $\mathcal V_k$ is interpretable. The prime classes are given by the images of $1-\langle\pi\rangle$ in this quotient. Conversely the named predicate on the Witt ring is computable. A candidate of odd dimension has a unique possible one-dimensional representative up to squares, determined by its signed discriminant. Check equality to that form and apply the preceding prime-class test. This proves assertion 3.

## 6. A sparse prime predicate

Fix a finite Galois extension $F/k$. Name only the classes of generators of prime ideals splitting completely in $F$. A local unit class at an odd prime $v$ now occurs either zero or infinitely many times among these generators. Indeed a single occurrence at a prime $w\ne v$ can be repeated by Chebotarev with the same Frobenius data in the compositum of $F$ and the ray class field modulo $v$. Identical ray class gives a generator with the same residue at $v$. Thus the test for exactly $h$ occurrences still identifies precisely the principal split primes at which all global units are locally square.

To establish the extension property on these vertices, let $L$ be the compositum of $F$ with the narrow ray class field for sufficiently high powers of the dyadic primes. All the previously chosen good primes $v_i$ are unramified in $L$. The extensions by $\sqrt{\pi_i}$ are independent over $L$, since every nonempty product of these generators has odd valuation at one of the $v_i$. Choose a new prime splitting completely in $L$ with any prescribed action on the square roots by Chebotarev. It has a totally positive prime generator locally square at every dyadic place. The same reciprocity calculation as in §3 shows that this prime is good and realizes the desired adjacency bits. The predicate remains computable since complete splitting in $F$ is testable.

The underlying prime ideals of this predicate have positive density at most $1/[F:k]$ by Chebotarev. Positivity follows by imposing splitting in the Hilbert class field as well. The density can thus be made arbitrarily small.


---

# Exact complexity of equations and first-order truth in a nonreal global Witt ring

Companion to *The first-order theory of the Witt ring of a number field*. Informal proof pending independent verification and a full priority check.

**Theorem.** Fix a totally imaginary number field $k$, or a global function field of odd characteristic. In the classical Witt ring $W(k)$ of quadratic forms the following classifications hold under polynomial-time many-one reductions.

| Problem | Complexity |
|---|---|
| Solvability of finite systems of ring equations | NP-complete |
| Existential first-order truth, including inequations | NP-complete |
| Arbitrary first-order truth | $\mathrm{AEXP}(\mathrm{poly})$-complete |

Here $\mathrm{AEXP}(\mathrm{poly})$ is alternating exponential time with polynomially many alternations. Use ordinary formulas over the finite ring language, with any fixed finite list of additional constants represented by forms. Equation systems may also be given by arithmetic circuits. We do not count computation of auxiliary constants of the fixed field in these bounds.

For a fixed totally imaginary number field these classifications also hold with **arbitrary input constants** given by diagonal forms with binary coordinates. For a number field with a real place the first-order theory instead has the degree of true arithmetic. See §§5–6.

The distinction between a fixed field and a fixed finite ring matters. The ring here is infinite, and freely chosen finite subsets of an infinite set can be interpreted in it. At the existential level a linear algebra compression removes this source of exponential search.

## 1. The existential upper bound

Flatten the input by naming every intermediate ring operation and requiring its defining equation. The atomic tests are now equalities or inequalities between terms of bounded operation count. Guess a truth assignment to the atoms satisfying the Boolean part. Each ring variable has a representative of dimension at most four. Guess dimensions, and use one squareclass variable per diagonal entry. There are $m=O(N)$ entries for input length $N$, including the permanent constants and $e=[-1]$.

Use the tuple data and extension lemma of the companion note. Guess the global linear relation space, the local tuples at dyadic places, and the local tuples at the fixed finite list of odd places at which the permanent tuple is exceptional. Respect all relations locally and require precisely the actual relations when restricting globally to the permanent tuple. At the fixed places use the actual old local classes. All other odd exceptional types must restrict to available nonexceptional types on the permanent tuple. Each can be described by $O(m)$ bits, using coordinates in one of the two possible local planes. For all places require the reciprocity sums for every pair of entries to vanish.

These tests suffice for realization of the abstract data. Add a basis of new classes modulo the permanent tuple, one entry at a time, using the extension lemma. At each stage restrict the final type list to the shorter tuple, discarding types whose pairings are all zero. Whenever a hitherto discarded type becomes exceptional, there is an infinite supply of its old isotropic type. The reciprocity equations at the current stage are among those already imposed. When a permanent prime is explicitly tracked even though its old tuple was isotropic, simply include it and its prescribed local values at every extension step. Finite exclusions do not affect the infinite supplies. Dependent entries are then forced by the relations.

For each atomic test compare the relevant bounded-length diagonal form with a hyperbolic form of the same dimension. Odd dimension rules out hyperbolicity. For even dimension the signed determinant must be globally square, which is a membership test in the guessed relation space. When this passes, all nonexceptional odd places automatically have the correct Hasse invariant since the local pairings there vanish, including those involving $-1$. Only the dyadic and exceptional places remain to be checked. Thus each required inequation, if it is not automatic or witnessed at a fixed place, needs at most one occurrence of an exceptional type retained as witness.

Reserve one such occurrence for each needed inequation. Every other freely chosen exceptional occurrence contributes a vector of at most $m(m+1)/2$ bits of local pairings to the reciprocity sums. From this multiset retain a subset with the same sum and at most $m(m+1)/2$ members. Indeed repeatedly remove a nonempty zero-sum subset whenever the remaining vectors are dependent over $\mathbb F_2$. Deletion does not affect equations, and reserved witnesses preserve inequations. This gives a polynomial-size certificate verifiable by binary linear algebra. No auxiliary prime needs to be printed.

NP-hardness already holds for equations. The fundamental ideal $I$ satisfies $I^3=0$ and $W(k)/I=\mathbb F_2$ by the local dimension bound and the Pfister form criterion. Consequently the only idempotents are $0,1$. Represent each Boolean variable by $x^2=x$, use $1-x$ for negation and multiplication for conjunction, and force the output to be $1$. This is a polynomial reduction from Boolean circuit satisfiability.

## 2. A finite threshold for first-order formulas

The extension lemma gives Presburger decision, but unbounded intermediate counts would obscure its complexity. For $r$ remaining squareclass quantifiers put

$$
T_0=1,\qquad T_{r+1}=4(T_r+1).
$$

Retain each count exactly when it is below $T_r$. Otherwise retain only that it is at least $T_r$ and its parity. This retains all information needed for truth with $r$ further squareclass quantifiers.

For $r=0$, each atomic test uses only the presence of a type. At one extension step a given old exceptional type has at most four possible exceptional child types, since the new local entry lies in a four-element plane. Each child has exactly one parent by restriction. Suppose two parent counts $c,c'$ are at least $4(T_r+1)$ with the same parity. Given a distribution of $c$ among the children, keep every child below $T_r$ unchanged. Replace each other count by $T_r$ or $T_r+1$ with its original parity. At least one such child exists. Their total is at most $4(T_r+1)$, and the difference from $c'$ is nonnegative and even. Add that difference to one large child. This gives a distribution of $c'$ indistinguishable at the next threshold. The argument is symmetric and preserves all reciprocity sums. If the parent count was small, use the identical distribution. Children of nonexceptional types may have arbitrary finite multiplicities and can be truncated directly. Dependent extensions have only one child per parent. This proves the threshold claim by induction.

For an alternating algorithm, move along the input formula, handling Boolean branching in the usual way and trying representative lengths $0$ through $4$ for each ring quantifier, followed by the corresponding squareclass quantifiers. A bound of four times the remaining number of ring quantifiers suffices in the threshold argument. For a truncated parent use its least representative of the given parity above the threshold. The distribution argument guarantees exactly the same possible truncated successors as for the actual count. Each extension can thus be guessed as a finite table using one existential or universal block, rejecting illegal existential choices and accepting illegal universal choices. Check the finite transition conditions deterministically.

The tuple length is linear in the input size. There are at most exponentially many odd types, obtained from tuples in two four-element planes. Each count has only linearly many bits. Atomic terms can be expanded into diagonal lists of at most exponential length with entries represented by bit vectors of linear length. Hence even direct evaluation of all Hasse tests takes exponential time. Along a branch the number of alternations is polynomial. This proves the $\mathrm{AEXP}(\mathrm{poly})$ upper bound.

## 3. Interpreting finite subsets

Let $\Omega$ be the infinite set of finite places of $k$. We exhibit in $W(k)$ a fixed first-order interpretation, with finitely many parameters chosen inside the reduction, of points of an infinite set and all its finite subsets with membership.

We recall the quadratic-form facts used here. The ideal $I$ is definable by $x^3=0$ since $I^3=0$ and the residue field is $\mathbb F_2$. The signed discriminant gives $I/I^2\simeq k^\times/k^{\times2}$. The Clifford invariant gives

$$
I^2\simeq \operatorname{Br}(k)[2]\simeq
\{A\subset\Omega:A\text{ finite and }|A|\text{ even}\}
$$

with symmetric difference as addition. Under this identification the product of two elements of $I$ is the Hilbert symbol of their discriminant classes. For a direct verification, $I$ is generated additively by binary Pfister forms, whose products are two-fold Pfister forms with quaternion Clifford invariant. The kernel of the Clifford invariant on $I^2$ vanishes by local classification and Hasse–Minkowski. Every finite even set occurs by Brauer–Hasse–Noether and the quaternion classification over global fields. Finally every three-fold Pfister form is isotropic by the dimension bound and hence hyperbolic, giving $I^3=0$. These facts show that $I^2$ is definable by the existence of a **single** product $xy$ with $x,y\in I$.

For $x\in I$ let $a$ be its discriminant class. The elements of $xI$ correspond exactly to finite even sets supported on places where $a$ is locally nonsquare. Indeed every such quaternion class splits over $k(\sqrt a)$ since local invariants are multiplied by two at each ramified place of the algebra. The cyclic algebra theorem realizes it as $(a,b)$ for some $b$. The assertion is immediate for trivial $a$.

For $u,v\in I^2$ define

$$
u\preceq v\quad\Longleftrightarrow\quad
\forall x\in I\ (v\in xI\ \Rightarrow\ u\in xI).
$$

This is precisely inclusion of supports. One implication follows from the preceding paragraph. If a place lies in the support of $u$ but not in that of $v$, weak approximation gives $a$ square at that place and nonsquare throughout the support of $v$. The binary Pfister form of $a$ separates the two elements as required.

The minimal nonzero supports, called edges here, are the two-element subsets of $\Omega$. Distinct edges share a point exactly when their sum is an edge. Choose three pairwise intersecting distinct edges whose sum is nonzero. They have a common point $p$, since three sides of a triangle sum to zero. The edges meeting all three, with equality counted as meeting, are exactly the edges containing $p$. These edges are the interpreted points, identified with $\Omega\setminus\{p\}$ via $\{p,q\}\leftrightarrow q$.

Each $u\in I^2$ now represents its support with $p$ omitted. This parametrizes all finite subsets uniquely by restoring $p$ when needed for even cardinality. Membership of a point edge $e$ in the represented set holds exactly when either $e\preceq u$ or there is an edge $f\preceq u$ outside the point family meeting $e$. If $p$ belongs to the support and the other endpoint does too, the first test applies. If $p$ does not belong but the other endpoint does, evenness supplies a partner for the second test. Conversely each test forces the other endpoint to belong to the support.

## 4. The lower bound

Reduce quantified Boolean second-order formulas, whose truth problem is $\mathrm{AEXP}(\mathrm{poly})$-complete by [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050). The maximum used function arity $m$ is at most the size of the input. Quantify the three edge parameters above and finite sets $D,B_1,\ldots,B_m$. Impose that each Boolean $m$-tuple labels exactly one point of $D$, where the bits of a point are its memberships in $B_i$. This is a polynomial-size first-order condition using universal quantification over $m$ idempotents and unique existence of the point. The condition is satisfiable because the interpreted point set is infinite and all its finite subsets are available.

A Boolean function of arity $j\le m$ is represented by a finite subset of the address set, using the addresses with last $m-j$ bits zero. Ignoring other addresses permits quantification over all of $I^2$ for both existential and universal function variables. Every truth table is represented. Boolean variables are idempotents. To evaluate a function call, quantify the address with the input bits and the required padding and read its membership bit. Nested calls can be handled by naming each intermediate Boolean result and imposing its defining equivalence once in the quantifier-free source matrix. This keeps the translation polynomial. The reduction is correct for every permitted choice of the three initial parameters, so existentially choosing them introduces no extra assumption. This proves hardness in the pure ring language.

## 5. Arbitrary input forms over a fixed number field

Suppose the input also supplies diagonal forms with nonzero entries in $k$, written in a fixed integral basis with binary rational coordinates. Take their coefficient classes as permanent entries of the tuple. Their total number is bounded by the input length. Atomic expressions after flattening may now have polynomial length in diagonal coordinates, since a single multiplication of input forms takes the pairwise products of their entries. Intermediate variables still use representatives of dimension at most four.

Here is a polynomial certificate for the permanent data, including the complete space of global relations. Supply prime ideal factorizations of numerator and denominator ideals for all the entries. The sum of logarithms of their norms is polynomially bounded by the input length since the field degree and multiplication table are fixed. These certificates can be checked by ideal arithmetic in Hermite normal form. To certify that a factor is prime one may supply a quotient map to a finite field of the stated order. Check the field by primality and polynomial irreducibility, check the ring map on basis products, and check surjectivity and the kernel by lattice computations. Local squareclasses at odd primes follow from valuation parity and residue-field square tests after dividing by an appropriate power of a local uniformizer. An element of the prime ideal outside its square can be chosen among basis elements. At the fixed dyadic places use a fixed sufficiently deep unit quotient by Hensel's lemma.

Compute the kernel of the matrix of valuation parities of the permanent entries. For each basis relation of this kernel form its coefficient product $d$. The class of $d$ belongs to the fixed finite group of everywhere even valuation classes, an extension of the $2$-torsion of the ideal class group by units modulo squares. Fix a basis and representatives of this group once for the field. Guess the class of $d$ in this group and a square root of its quotient by the corresponding representative. This witness has polynomial bit length whenever it exists. A common denominator of the quotient clears the denominator of its square root by integrality, and all archimedean absolute values of that root are bounded by the square roots of those of the quotient. Passing back through the fixed embedding matrix bounds the integral-basis coordinates. The verification is exact field arithmetic. Taking the kernel of the resulting linear map gives precisely the global relations, including all relations involving $-1$.

All the permanent exceptional primes lie in the supplied supports and number at most polynomially many. Hence the verification in §1 stays polynomial. In the full first-order upper bound, one can existentially guess and verify this permanent data first, since every valid certificate gives the true data. The remaining algorithm is unchanged.

## 6. Real places and true arithmetic

Let $k$ have $r>0$ real places. The kernel of the total signature $W(k)\to\mathbb Z^r$ is defined by $4x=0$. The forward implication follows because zero signatures force even dimension, so $4x$ lies in $I^3$, vanishes at every finite and complex place, and has zero signatures. Hasse–Minkowski gives $4x=0$. The reverse follows from torsion-freeness of $\mathbb Z^r$.

The image consists of the tuples with all coordinates of the same parity. Indeed rank-one forms realize all sign vectors by weak approximation. Their differences give twice every coordinate vector, and the all-ones vector is present. Thus a definable quotient of the Witt ring is this explicit subring $R$ of $\mathbb Z^r$.

In $R$ choose a nonzero element $e$ with annihilator maximal under inclusion among annihilators of nonzero elements. This condition is first-order. It says exactly that $e$ has support of size one, since each single-coordinate support occurs. Then $R/\operatorname{Ann}(e)$ is isomorphic to $\mathbb Z$ by the corresponding coordinate projection. Every permitted parameter gives the same theory, so existential choice of $e$ interprets true arithmetic, using four squares to define the nonnegative integers. The other reduction follows from the computable presentation by diagonal forms and decidable isometry tests. This proves the claimed degree.


---

# The first-order theory of the Witt ring of a number field

Research note. Informal proof using classical arithmetic of quadratic forms, pending independent audit and a full check of priority. The Witt ring in this note is the ring of quadratic forms modulo hyperbolic forms. Witt vectors play no role.

## The dichotomy

**Theorem.** For a number field $k$, the following statements are equivalent.

1. $k$ has no real embeddings.
2. The first-order theory of the ring $W(k)$ is decidable.
3. Solvability of polynomial equations over $W(k)$ is decidable.

In the affirmative case the decision is uniform in the field and permits named constants given by quadratic forms. In the negative case even a single polynomial equation with integer coefficients gives a computably enumerable complete problem.

The positive direction comes from a more general result valid even in the presence of real places. Write $V_k=k^\times/k^{\times2}$ additively, let $e=[-1]$, and write

$$
b_v(a,b)\in\mathbb F_2
$$

for the Hilbert symbol, with bit $1$ denoting the nonsplit algebra. For each fixed tuple length, any Boolean combination of local symbol bits at a place is a predicate on global squareclasses and that place. We will decide arbitrary first-order quantification over squareclasses, even allowing Presburger conditions on the counts of the finite exceptional local patterns described below.

## 1. Why a real place changes the answer

The signature at a real embedding is a unital ring homomorphism $W(k)\to\mathbb Z$. Its composite with the canonical map $\mathbb Z\to W(k)$ is the identity. An integer polynomial equation therefore has a solution in $W(k)$ exactly when it has one in $\mathbb Z$. The Davis–Putnam–Robinson–Matiyasevich theorem gives hardness. Solvability is computably enumerable by enumerating diagonal forms and testing Witt equivalence by the local classification and Hasse–Minkowski.

For a totally imaginary number field every class in $W(k)$ has a diagonal representative of dimension at most four. Indeed a nonsingular form of dimension at least five is isotropic at every completion and hence globally. Splitting off hyperbolic planes repeatedly gives the bound. Thus ring quantifiers may be replaced by a finite disjunction over lengths $0,\ldots,4$ and quantifiers over the nonzero coefficients modulo squares. Addition concatenates diagonal coefficients, additive inversion negates them, and multiplication takes all pairwise products. Consequently ring terms have diagonal entries that are linear combinations in $V_k$ of the coefficient classes and $e$. The remaining task is to decide arbitrary alternations of squareclass quantifiers.

## 2. Finite data for a tuple

Include $a_0=e$ in every tuple $a=(a_0,a_1,\ldots,a_m)$. Named coefficient constants, if any, occupy permanent positions. Keep the following data.

* The subspace $R\subset\mathbb F_2^{m+1}$ of global linear relations among the entries.
* At each real and dyadic place, the actual tuple of local squareclasses. These are finite spaces with computable symbol tables. Complex places have trivial space.
* At an odd finite place, the isometry type of the local squareclass space with its Hilbert pairing, distinguished $e$, and ordered tuple. Only keep counts for the types where some $b_v(a_i,a_j)$ is nonzero. Call these the exceptional types.

There are finitely many types for a fixed tuple length. At odd finite places the space has dimension two over $\mathbb F_2$. In a basis consisting of a nonsquare unit and a uniformizer the matrix is

$$
\begin{pmatrix}0&1\\1&\eta\end{pmatrix},
\qquad e=(\eta,0),
$$

with $\eta=0$ if $-1$ is locally square and $1$ otherwise. In particular $b_v(x,x)=b_v(x,e)$. The exceptional counts are finite because outside the dyadic places and the support of chosen representatives, all entries are units.

The remaining types require no counts. A totally isotropic tuple has image of dimension at most one. If $e\ne0$ locally, its unique isotropic line is the unit line. If $e=0$ locally, every line is isotropic and the isometry group acts transitively on the lines. Consequently the possible nonexceptional types are precisely the linear forms

$$
\chi\colon\mathbb F_2^{m+1}/R\longrightarrow\mathbb F_2.
$$

The entries are the bits of $\chi$ times the unit generator and the pairing is of type $\eta=\chi(a_0)$, using the images of the standard basis as the formal $a_i$. Each such type occurs infinitely often. Indeed at primes outside a finite set it is the Frobenius pattern in $k(\sqrt{a_0},\ldots,\sqrt{a_m})/k$, and Kummer theory and Chebotarev give every linear form. This also shows why one may forget which particular isotropic line occurred at a prime dividing a representative.

The finite data and counts of any explicit tuple are effective. Test global relations by square testing and factor the finitely many principal ideals to find possible exceptional primes. Local squareclass spaces, including the dyadic ones, are computable by a finite valuation and residue calculation. For background on algorithms for individual quadratic forms see [*Computing with quadratic forms over number fields*](https://arxiv.org/abs/1304.0708).

## 3. The extension lemma

**Lemma.** For an actual tuple $a$, the possible data of $(a,y)$ for one more global squareclass $y$ are given by an effective Presburger relation between the old and new counts, with finitely many choices of the other data. Every extension allowed by this relation is realizable over that very tuple.

**Dependent case.** If $y$ is a linear combination of the old entries, try each combination. Its global relations and all local types are determined. An exceptional type stays exceptional, and no totally isotropic tuple becomes exceptional. The counts are transformed by a finite linear map.

**Independent case.** The new relation subspace is $R\times\{0\}$. At the real and dyadic places choose arbitrary local values for $y$. At odd places perform the following operations.

1. For each old exceptional type, distribute its count among all exceptional extensions allowed by its two-dimensional local space. This uses nonnegative integer variables with prescribed sum.
2. For each old nonexceptional type from §2, allow any finite number of each exceptional extension possible in that local space. There is no upper bound because each old type occurs infinitely often.
3. Compute the new exceptional counts by adding these contributions. Require the reciprocity equations

$$
\sum_v b_v(a_i,y)=0\quad(0\le i\le m).
\tag{1}
$$

The sums are computed from the finite choices and the counts modulo two. The equation for $a_0=e$ includes self-pairing since $b_v(y,y)=b_v(e,y)$.

Every condition is a linear equality, inequality or congruence on the counts, after the finite choices are made. Necessity is immediate. Sufficiency is the key point.

**Proof of sufficiency.** At the actual old exceptional primes choose the indicated distribution and realize each local extension by transporting it through a local isometry. At finitely many further primes realize the required new exceptional types using the infinite supplies in §2. Take a finite set $S$ containing all these places, all archimedean and dyadic places, and all primes where some chosen old coefficient is not a unit. At any added odd prime not already assigned a value, take $y_v=0$ in the local squareclass space. This introduces no exceptional pairing. We now have prescribed local classes $y_v$ at $S$ satisfying (1) over $S$.

Write $J_k$ for the idèle group and

$$
C_S=J_k\big/\left(k^\times J_k^2\prod_{v\notin S}\mathcal O_v^\times\right).
$$

This is a finite elementary abelian group by finiteness of the ideal class group and of local squareclass groups. Under Artin reciprocity it is the Galois group of the maximal elementary abelian two-extension unramified outside $S$. In particular the field $L=k(\sqrt{a_0},\ldots,\sqrt{a_m})$ is a subextension. Let $c$ be the idèle given by representatives of $y_v$ at $S$ and $1$ elsewhere. The restriction of its Artin class to $L$ is trivial by (1), since the characters for the generating square roots evaluate by the products of local Hilbert symbols.

Chebotarev gives a prime $w\notin S$ whose uniformizer idèle has the class of $c$ in $C_S$. It splits completely in $L$. Since this quotient has exponent two, the product of $c$ and that uniformizer idèle is trivial in $C_S$. The quotient definition gives a global $y\in k^\times$ realizing the prescribed classes at $S$, with odd valuation at $w$ and even valuations at all other places outside $S$. It is independent of the old squareclasses since they are all units at $w$.

At $w$ every old entry is square, including $-1$, so no new pairing occurs there. At all other places outside $S$ every entry is a unit modulo squares and all pairings vanish. Thus the exceptional counts are exactly those prescribed, and the nonexceptional types for the extended tuple automatically have the infinite supplies required by §2. This proves the lemma. $\square$

## 4. Quantifier elimination into Presburger arithmetic

An equality of two Witt terms asks whether their difference is hyperbolic. For its diagonal representative test the dimension, determinant and Hasse invariant against those of a hyperbolic form of the same dimension at every finite place, and signature at every real place. For complex places dimension and parity suffice. The local determinant test is a linear relation among the local squareclasses. The Hasse invariant is a sum of the recorded pairing bits. At each odd exceptional type a failing test forces its count to be zero. At a nonexceptional type a failing test makes the assertion false because the type occurs infinitely often. By Hasse–Minkowski these tests decide precisely the atomic equality.

More generally, an assertion for a bounded tuple of squareclasses that is a Presburger condition on the recorded counts, with arbitrary tests on the finite data, remains of this form under negation, conjunction and existential quantification over a squareclass. For the last operation, enumerate the finitely many possible new discrete data and existentially quantify the new counts and the transition variables in §3, conjoining the extension relation with the assertion for the longer tuple. The lemma guarantees exactness even under further alternations. Presburger arithmetic is decidable, so the reduction terminates.

For totally imaginary $k$, the bounded representative argument in §1 now gives the entire first-order ring theory. The proof also decides arbitrary first-order squareclass quantification in problems comparing fixed-length diagonal forms over **any** number field, including those with real places. Unbounded signature is where the full ring theory changes.

## 5. Related arithmetic structures

The same proof works for a global function field of odd characteristic, using effective arithmetic in the input function field. There are no real or dyadic places. The local squareclass spaces have the odd-place description in §2, the local dimension bound is four, and quadratic forms satisfy Hasse–Minkowski. Chebotarev gives infinitely many places in every specified Frobenius class when degrees are allowed to vary, including for extensions with larger constants. In forming $C_S$ one may include an extra place in $S$ if necessary. The divisor class group modulo two is finite by finiteness of the degree-zero class group and the degree map. This yields decidability of the first-order Witt ring theory in this case as well.

The method distinguishes squareclass and Hilbert symbol data from valuation parity predicates on named primes of variable support. The latter distinguish the unit line from other isotropic lines, so the extension lemma makes no assertion for such an expansion.


---

# First-order complexity of Milnor K-rings without a full set of roots of unity

*Written proof pending independent review and a priority check.*

## 1. Result

Fix a number field $k$ and an integer $n>1$. Use the unital ring language for the entire Milnor ring $A(k,n)=K^M_*(k)/n$, forgetting the grading. The ring need not be commutative. Finite lists of fixed ring constants are allowed.

**Theorem.** Suppose $4\nmid n$ or $k$ contains a square root of $-1$.

* If $n$ is odd or $k$ has no real place, equation systems and existential truth are NP-complete. Full first-order truth is $\mathrm{AEXP}(\mathrm{poly})$-complete, alternating exponential time with polynomially many alternations.
* For even $n$ and a real place, first-order truth has the Turing degree of true arithmetic.

Complexity reductions are polynomial-time many-one. Formulas are given explicitly. Equation systems can use arithmetic circuits. These are fixed-structure bounds. In particular **every odd modulus is covered over every number field**. This argument leaves open here the general case of higher powers of two without a square root of $-1$.

Different places can see different exponents of the local symbol. When only some roots are present a spare prime in a reciprocity construction can introduce a new detectable local type. We retain one extra cyclotomic map to prevent that.

## 2. Localizing degree two

First take $n=m=p^r$, with $p$ odd or $i\in k$ or $m=2$ and $k$ totally imaginary. Put $R=\mathbf Z/m$. Degrees above two vanish by norm residue and cohomological dimension, first modulo $p$ and then by repeated divisibility. For background see [Positselski](https://arxiv.org/abs/1008.0095).

Write $b\le r$ for the largest exponent up to $r$ with $\mu_{p^b}\subset k$. For each finite place write $j_v$ for its local analogue. With $V=k^\times/k^{\times m}$ and $B=K_2^M(k)/m$ we have
$$
 A=R\oplus V\oplus B,\qquad
 B\simeq \ker\left(\bigoplus_v B_v\longrightarrow \mathbf Z/p^b\right),
 \qquad B_v=K_2^M(k_v)/m\simeq\mathbf Z/p^{j_v}.
$$
A group at exponent zero is trivial. The arrow sums reductions using compatible local generators agreeing on $\mu_{p^b}$. Products in $V$ are the local symbols in these groups, and $B(V+B)=(V+B)B=0$.

Indeed Merkurjev–Suslin identifies degree two with $H^2(k,\mu_m^{\otimes 2})$. The Tate dual of the coefficient module is $M=\mathbf Z/m(-1)$ with inverse cyclotomic action. Local duality gives the order $p^{j_v}$. Reduction to exponent $p^{j_v}$ is surjective by definition with target of that same order. At this exponent use the usual Hilbert symbol. By Poitou–Tate duality, the cokernel of localization is the dual of $M^{G_k}$ via the sum of local evaluations, and its kernel is dual to the everywhere locally trivial part of $H^1(k,M)$. See [Česnavičius](https://arxiv.org/abs/1410.2621). The latter part vanishes. A locally trivial cocycle on passing to $k(\mu_m)$ becomes a locally trivial character, zero by Chebotarev. The inflated class on the cyclotomic group restricts trivially on every cyclic subgroup, again by Chebotarev at unramified places. The cyclotomic group is itself cyclic under our hypotheses. Archimedean modified contributions vanish in the cases under consideration. The invariant groups are the subgroups of orders $p^b$ and $p^{j_v}$ respectively in the coefficient line, giving the stated reductions.

## 3. Local records

Write $V=T\oplus F$, where $T$ is the image of roots of unity, cyclic of order $p^b$, and $F$ is countably free over $R$. Split the map to the free group of principal fractional ideals and use the unit theorem. Keep a generator $\xi$ of $T$ when $b>0$, and a list $a_1,\ldots,a_s$ giving part of a free basis modulo $T$. Include enough entries to express all fixed degree-one constants. Every additional element is a linear combination of the existing generators and one new free generator $z$. In finitely many complementary coordinates extract the largest common power of $p$, leaving a primitive vector, extendible to a basis. Use coefficient zero and a fresh generator if all coordinates vanish.

Store local data individually at primes over $p$. Elsewhere with $j=j_v>0$ use the models
$$
 V_v=(\mathbf Z/p^j)\oplus R,\qquad B_v=\mathbf Z/p^j.
$$
The first coordinate records units, the second valuation. For residue cardinality $q_v$ normalize the unit coordinate by the exponent of the residue raised to $(q_v-1)/p^j$ in a chosen primitive $p^j$-th root, compatible with the fixed root of order $p^b$ when present. In the tame Hilbert pairing a uniformizer paired with a unit gives the unit coordinate, and paired with itself gives the coordinate of $-1$. Units pair trivially together. Places with $j=0$ may be ignored.

For $0<b<r$ also record at every finite place the map
$$
 \lambda_v:V_v\longrightarrow \Gamma=\operatorname{Gal}(k(\mu_{p^{b+r}})/k)
$$
given by local reciprocity. Here $b\ge2$ if $p=2$. The cyclotomic image is the full group congruent to one modulo $p^b$ at this level, cyclic of order $p^r$. Its image contains an element of exact congruence depth $b$, which generates by the binomial theorem. Thus $\lambda_v$ factors through power classes. Away from $p$ it sends a uniformizer to the action of $q_v$ and units to the identity. At $b=0$ or $b=r$ omit this map.

Away from $p$, keep types up to isomorphism preserving the local pairing (allow isomorphisms of its cyclic target commuting with reduction to the common level), the cyclotomic map where used, the ordered entries including $\xi$ if present, and all degree-two entries, including fixed constants. Call a type ordinary if it has a model from the following list.

* For $0<b<r$ use any permitted cyclotomic Frobenius at level $p^{b+r}$. This determines $j=\min(r,v_p(q_v-1))$ and the coordinate of $\xi$ chosen as a primitive $p^b$-th root, namely $(q_v-1)/p^b$ modulo $p^j$. For $b=0$ use the cyclotomic image at level $m$ to get $j$, retaining only $j>0$. For $b=r$ take $j=r$ and allow any unit coordinate for the generator of the global torsion summand as in the appended note, respecting the expression for $-1$ in the diagonal correction.
* Place all free basis entries in the unit subgroup with arbitrary unit coordinates and all degree-two entries at zero.

Every actual tuple has finitely many exceptional occurrences. Every ordinary type occurs infinitely often. For $b=r$ this follows by Kummer theory on the whole basis as in the appendix. For $b<r$ put $L=k(\mu_{p^{r+b}})$. The free entries are independent modulo $p$th powers over $L$. Indeed, if a nontrivial product modulo $p$ acquired a $p$th root, this would define a degree $p$ subextension of $L/k$ by irreducibility of the binomial. For $b=0$ this is impossible since normality would give $\mu_p$ in that degree $p$ extension. For $b>0$ the only degree $p$ subextension is obtained by extracting a $p$th root of $\xi$, so Kummer theory puts the product in the torsion line, again impossible.

Consequently the free entries generate a free $R$-summand of $L^\times/L^{\times m}$, by independence modulo $p$ and freeness over $R$. Thus adjoining their $m$th roots over $L$ has group $R^s$. Lift the specified cyclotomic Frobenius arbitrarily to this extension. It fixes $\mu_{p^j}$ and its actions on the $p^j$-th roots of the free entries can be adjusted independently to prescribe all the unit coordinates. Chebotarev realizes the lift infinitely often, choosing primes above the base primes to identify the local roots. Changing a compatible local root changes the target coordinate by a unit acting trivially at the common level, as permitted in the definition of type. This proves the supply assertion.

## 4. Exact extension rule

Store only counts of exceptional types. For a new degree-two variable refine every exceptional count by distributing it among its possible children and allow any finite number of exceptional children of ordinary types. Choose values at individually tracked places. Require the sum of reductions in Section 2 to vanish. This is exact by that section and the infinite supplies. Ordinary types always restrict to ordinary types.

Use the same rule for a new free degree-one generator $z$ with the following constraints.
$$
 \sum_v [a_i,z]_v=0 \pmod {p^b},\qquad
 \sum_v [\xi,z]_v=0 \pmod {p^b}\quad(b>0).
$$
The brackets denote local symbols reduced to the common level. For $0<b<r$ impose also $\prod_v\lambda_v(z)=1$. These requirements are necessary by reciprocity. Ordinary children contribute zero to all these tests.

To prove sufficiency, transport the local choices to all actual exceptional primes and choose distinct ordinary primes for the finitely many specified exceptional children. Put these primes in a finite set $S$ with the primes over $p$, the infinite places and all primes where an old representative fails to be a unit. Use the zero class at any extra unassigned places. Write $d$ for the idèle supported at $S$ with the prescribed local entries. Consider the finite class field quotient
$$
 C=J_k/(k^\times J_k^m\prod_{v\notin S}\mathcal O_v^\times)
$$
and its field $U$. We choose a prime $w$ outside $S$ with Frobenius $[d]^{-1}$ in $C$, subject to these additional requirements.

* For $b=0$ choose $w$ with $j_w=0$. This is possible since $U/k$ has $p$-power degree and $k(\mu_p)/k$ is nontrivial of degree prime to $p$.
* For $b=r$ require complete splitting in the Kummer field of all old entries including $\xi$. This field lies in $U$, and the displayed tests ensure trivial restriction there.
* For $0<b<r$ require complete splitting in $D=L(\sqrt[m]{a_1},\ldots,\sqrt[m]{a_s})$. This includes splitting the $m$th root of $\xi$. To verify compatibility, the commutator subgroup of $\operatorname{Gal}(D/k)$ is $p^bR^s$ inside $\operatorname{Gal}(D/L)=R^s$. Indeed the quotient $\Gamma$ is cyclic, and its generator acts on this abelian kernel by multiplication by its cyclotomic value. Commutators with a lift therefore generate precisely this subgroup, and the resulting quotient is abelian. Hence the maximal abelian subextension is $L(\sqrt[p^b]{a_1},\ldots,\sqrt[p^b]{a_s})$. It lies in $U$ by its exponent and ramification, and $d$ acts trivially there by the cyclotomic test and the common-level symbol tests. Thus the two required actions agree on $D\cap U$.

Chebotarev on the compositum gives $w$ in each case. By definition of $C$ there is a global $z$ with the prescribed classes at $S$, valuation one modulo $m$ at $w$, and valuation zero modulo $m$ everywhere else outside $S$. Valuation at $w$ kills the old span and splits off the new coordinate, also modulo $T$. At $w$ either the place is ignored or all old entries vanish locally, the pairing is alternating, and the cyclotomic map if used is trivial. In the latter case the primitive local vector of $z$ is isometric to a unit generator by a determinant-one basis change over $R$. Thus $w$ contributes no exceptional type. All remaining outside primes have unit entries. This proves exactness over every actual old tuple.

## 5. Upper bounds

Each ring quantifier uses a scalar choice, a free extension with coefficients and a degree-two extension. Quantification over redundant representations is harmless for either quantifier. Atomic equalities test scalars, global degree-one coefficients and the degree-two expression at every recorded place using the pairing. Ordinary types automatically pass the degree-two test. All finite local models are fixed independently of input length.

For an existential formula name intermediate operations by variables and guess the truth values of atomic comparisons consistently with the Boolean formula. With $s$ new free entries and $t$ new degree-two entries, guess their final local tables. At the fixed exceptional primes of the initial tuple and the primes over $p$ use its actual old data. Other exceptional rows must restrict to ordinary old types. Check the extension congruences for each column in order, as well as each atomic comparison. These checks suffice. Restrict the final table to successive prefixes, omitting ordinary rows, and apply the extension rule each time. An ordinary row becoming exceptional can always be drawn from the required infinite supply. Isomorphic rows are interchangeable.

Retain one freely chosen witness row for each inequality that needs one. The remaining freely chosen rows contribute to all congruences in an abelian group of exponent dividing $m$ with $O((s+t+1)^2)$ cyclic factors of bounded order, including the cyclotomic factors. Select a generating sublist for the subgroup of their contributions by adding a row whenever the subgroup grows. Each addition at least doubles its order, so polynomially many suffice. Express the old sum using these generators with multiplicities from zero to $m-1$. Repetitions are permitted by the infinite supplies. This replacement preserves all congruences, all equations and the reserved witnesses. Thus a polynomial certificate exists. Each row has polynomial length and local isomorphisms are tests on fixed finite modules. This proves membership in NP.

For unrestricted truth let $c$ be a fixed upper bound on the number of possible children of any one type in a single extension. Such a bound is given by the maximum size of the local modules. Set
$$
 T_0=1,\qquad T_{u+1}=c(T_u+m).
$$
With $u$ remaining extensions keep counts below $T_u$ exactly and larger counts only by residue modulo $m$ and the fact of reaching threshold. At zero extensions only presence matters. For a parent at or above $T_{u+1}$, replace each large child count by its least representative at or above $T_u$ of the same residue, leaving small children untouched. At least one large child exists and the resulting sum is at most $T_{u+1}$. To reach any equivalent parent count add the required nonnegative multiple of $m$ to a large child. All congruences persist. Children from ordinary supplies can be truncated directly. This gives identical truncated successors in both directions, proving the assertion inductively.

There are exponentially many types on linearly many entries and each count uses linearly many bits. Choose the least representative of each truncated parent and guess a distribution in a single block of the appropriate quantifier polarity. Illegal choices lose for the choosing player. Congruences, types and term evaluations take at most exponential deterministic time. Formula traversal makes only polynomially many alternations. This proves the claimed upper bound.

## 6. Lower bounds

In a prime-power factor the ideal $V+B$ is nilpotent and the quotient $R$ is local. Thus the only idempotents are zero and one. Boolean circuit satisfiability reduces to equations using idempotent inputs, multiplication and $1-x$.

For the first-order lower bound interpret the quotient by $pA$, namely $A(k,p)$. This is a fixed first-order quotient since $pA$ is definable. In this quotient $I=V+B$ is defined by $x^3=0$. Let $\Omega$ consist of the finite places with $\mu_p\subset k_v$. It is infinite by Chebotarev. Here $B$ consists of all finite-support vectors on $\Omega$ over $\mathbf F_p$, with the single zero-sum constraint if $\mu_p\subset k$ and no constraint otherwise.

For $x\in I$ with degree-one part $a$, the set $xI$ consists of exactly those vectors in $B$ supported where $a$ is locally nonzero. Necessity is immediate. Locally prescribe the desired pairings by nondegeneracy at the finite support, taking the second argument zero at other places in $S$ including those over $p$ and those supporting a representative of $a$. The idèle argument in Section 4 with just $a$ gives a global second argument. In the full roots case the auxiliary prime splits in $k(\sqrt[p]{a})$ by the zero-sum test. Otherwise it is outside $\Omega$. This use needs no independence of $a$. Weak approximation gives an $a$ locally nonzero on any specified finite support. In particular $B$ is definable as the set of single products of elements in $I$.

For $u,v\in B$ define $u\preceq v$ by requiring $v\in xI$ to imply $u\in xI$ for every $x\in I$. This is exactly inclusion of supports. A place in the first support outside the second can be separated by choosing $a$ locally zero there and locally nonzero throughout the second support by weak approximation. Work up to equal supports. Without a zero-sum constraint, the minimal nonempty supports give points and arbitrary supports give all finite sets with membership.

With a zero-sum constraint minimal nonempty supports are precisely pairs, called edges. Two distinct edges meet if representatives of them can be added to give a third edge. Indeed one can cancel the common coordinate, and disjoint supports cannot cancel. Choose four distinct pairwise meeting edges. They have a common point $o$ since a triangle admits no fourth such edge. Edges meeting or equaling all four are precisely those containing $o$. They represent the points of $\Omega\setminus\{o\}$. For $u\in B$ use its support minus $o$ as the represented set. Every finite set occurs by assigning ones on it and balancing the sum at $o$. A point edge belongs to this set exactly when it is contained in the support or meets a non-point edge contained in the support. Indeed a nonzero zero-sum vector has at least two coordinates in its support. Use extensional equality on these interpreted sets.

We thus interpret points and all their finite subsets with membership. Reduce quantified Boolean second-order truth, complete by [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050). For maximum arity $d$ existentially choose finite sets $D,C_1,\ldots,C_d$ such that every Boolean $d$-tuple occurs as the membership pattern in the $C_i$ of exactly one point in $D$. This has polynomial length by universally quantifying $d$ idempotents and requiring unique existence of a point up to interpreted equality. Such sets exist. Functions are finite sets of addresses with trailing input bits padded by zero. Reading a function value uses membership on the unique appropriate address. Every truth table occurs, so both quantifier polarities are preserved. Name intermediate Boolean results in the source matrix using existential variables constrained by their defining equivalences, avoiding duplication at nested calls. All interpretations have fixed overhead per atomic test and the address formulas have polynomial length. The four parameters when needed can be existentially chosen since every valid choice works.

## 7. Reassembly

For general $n$ use the Chinese remainder product of the prime-power rings. Each factor is a definable quotient by the corresponding prime power times the ring. The upper bounds operate on the fixed number of coordinates in parallel, with equality the conjunction of coordinate equalities. For existential hardness the same circuit equations work in every factor, and solvability implies a satisfying assignment by projecting to any factor. Full truth hardness follows from any interpreted factor.

For even $n$ with a real place the factor modulo two interprets arithmetic by Section 6 of the appended proof. Conversely the whole ring has an arithmetical presentation by finite expressions in symbols with computably enumerable equality using the defining relations. Translating formulas to arithmetic on these codes gives the reverse Turing reduction.




---

# First-order theories of Milnor K-rings modulo an integer

**Research note.** Written proof pending independent review. No claim of priority is made.

## 1. Statement and strategy

Let $k$ be a number field and $n\ge2$ with $\mu_n\subset k$ of order $n$. Write
$$
 A(k,n)=\bigoplus_{j\ge0} K_j^M(k)/n
$$
with its ordinary addition and multiplication. The language below is the unital ring language, with no grading predicates. Noncommutativity is allowed.

**Theorem.** The first-order theory of $A(k,n)$ is decidable if and only if $k$ is totally imaginary. In the decidable case the procedure is uniform and also permits constants specified by finite sums of symbols. In particular this answers the mod-two question for every number field. The hypothesis on roots of unity is retained throughout.

The positive argument uses the local Hilbert pairing. The key point for composite $n$ is to keep a free direct summand containing the parameters, and count local types that cannot be modeled by units. Merely recording where some pairing is nonzero would lose information. For example, over $\mathbb Z/p^2$ the multiples by $p$ of two independent local basis vectors pair trivially but need not fit in a cyclic summand.

## 2. Quantifiers on power classes

Set $R=\mathbb Z/n$ and $V=k^\times/k^{\times n}$, written additively. This is free of countably infinite rank over $R$. Indeed the principal fractional ideals are a free abelian subgroup of the fractional ideals, the map onto them splits, and the unit group is a finite cyclic group times a free abelian group. The finite cyclic factor contributes one free $R$-coordinate by the roots of unity hypothesis. Include a generator of this coordinate in every working basis, so the class $e$ of $-1$ is always recorded.

For given constants a finite free direct summand containing them and this coordinate can be computed. Restrict the principal ideals to support on the union of their prime supports. The resulting lattice is the kernel of the map from the free group on these primes to the class group. It is a direct summand in the group of principal ideals because the quotient embeds into the free group on the other primes. Use ideal class and unit algorithms to lift a basis and express the constants there.

Maintain an ordered basis $a_1,\ldots,a_m$ of a finite free direct summand and the expressions of all variables in it. One additional quantified element can be written
$$
 y=\sum_i c_i a_i+c z,\qquad c_i,c\in R ,
$$
where adjoining $z$ still gives a basis of a free direct summand. To see this, take a free complement and use finitely many of its coordinates. Over each prime-power factor of $R$ extract the largest common prime power from these coordinates, leaving a primitive vector. For zero coordinates throughout a factor take scalar zero and any primitive vector. Combine by the Chinese remainder theorem. Each primitive vector extends to a basis by an invertible coordinate operation locally, hence also over $R$. A free complement exists since a finite direct summand lies in a finite free coordinate block and the complementary projective module has the same rank on every prime-power factor. Conversely every such choice gives an element. Thus existential quantification uses only finite coefficient choices and extension by one free generator.

## 3. Local data

Choose a primitive $n$th root of unity to identify the local norm residue symbol with an additive pairing $[x,y]_v$ valued in $R$. Use the convention that a uniformizer in the first slot acts by arithmetic Frobenius on unramified extensions. The pairing is skew-symmetric and $[x,x]_v=[x,e]_v$. Store the full local tuple at archimedean places and primes over $n$. These are effective finite data by Hensel lifting and ordinary real signs. Symbols at a prime over $n$ can be computed by approximating both arguments globally, making the first argument a local power at the other primes over $n$, then using reciprocity and the tame formula.

At any other place the local module is $R^2$ in the basis of a unit generator and a uniformizer. Normalize the unit generator by its pairing with the uniformizer in the first slot being one. Units pair trivially with units. Thus the matrix and distinguished element are
$$
 \begin{pmatrix}0&-1\\1&\eta\end{pmatrix},
 \qquad e=(\eta,0),\qquad 2\eta=0.
$$
Record types up to $R$-linear isometry of this marked space carrying the ordered tuple to the ordered tuple. There are finitely many types, effectively enumerable by finite tables.

Call a type ordinary if isometric to a model with all entries $(\chi(a_i),0)$ and $\eta=\chi(e)$ for some $R$-linear $\chi:R^m\to R$. Use the matrix just displayed. All other types are exceptional. Store **only the counts of exceptional types**. These counts are finite since away from the prime divisors of representatives all entries are units. They are computable on explicit parameters.

Every ordinary type occurs infinitely often for every actual basis. Indeed the Kummer extension $L=k(\sqrt[n]{a_1},\ldots,\sqrt[n]{a_m})$ has group $\operatorname{Hom}(R^m,\mu_n)$ by freeness and Kummer theory. At each good unramified place where these entries are units their normalized unit coordinates are exactly the values of the Frobenius character. Chebotarev supplies every such character infinitely often. The marked value on $e$ is then the required $\eta$. In particular the definition does not invoke a test for a specially chosen unit line in a local presentation.

## 4. Extending a basis

**Lemma.** Over an actual basis the possible data after adjoining one free generator are given by an effective Presburger relation on the counts together with finite choices.

Distribute the count of each exceptional type among its possible one-entry extensions in its own marked local space. Such an extension stays exceptional because ordinary types restrict to ordinary types. From each ordinary type allow any finite number of each possible exceptional extension. Add these contributions to obtain the new exceptional counts. Make all choices at the individually stored places. Impose
$$
 \sum_v [a_i,z]_v=0\quad (1\le i\le m).
$$
All sums are finite because ordinary types contribute zero. Since $e$ is included in the span, the self-pairing equation follows as well. These are linear congruences on counts and finite data. Necessity follows from reciprocity.

For sufficiency realize the distributions at the actual exceptional primes, transporting the last entry through a local isometry. Choose distinct additional primes for the prescribed exceptional extensions from the infinite supplies of ordinary types. Include all assigned places, archimedean places, primes over $n$ and all places where an old representative is not a unit in a finite set $S$. At unassigned added primes take the zero local class. This makes the indicated sums vanish over $S$.

Let $J_k$ be the idèle group. In the finite quotient
$$
 C=J_k/(k^\times J_k^n\prod_{v\notin S}\mathcal O_v^\times)
$$
take the class of the idèle with the prescribed entries at $S$ and one elsewhere. By class field theory the field of this quotient contains $L$, since $L$ is abelian of exponent dividing $n$ and unramified off $S$. The class restricts trivially to $L$ by the symbol sums. By Chebotarev choose an outside prime $w$ whose uniformizer class is the **inverse** of that idèle class. In particular $w$ splits completely in $L$.

The definition of the quotient supplies $z\in k^\times$ with the prescribed classes at $S$, valuation one modulo $n$ at $w$, and valuations zero modulo $n$ elsewhere outside $S$. The valuation at $w$ gives a retraction onto its new coordinate that kills the old span. Together with the old retraction, adjusted by subtracting its value on $z$ times that valuation, this proves the direct summand assertion. At $w$ every old entry is a local power, including $-1$. Thus the marked pairing is alternating there. The class of $z$ is primitive in $R^2$ by its valuation, and a determinant-one change of basis takes it to the unit generator. The type is therefore ordinary. At every remaining prime outside $S$ all entries are units modulo powers. This proves exact realizability and the lemma.

Consequently every formula built from finite data tests and Presburger conditions on exceptional counts, using Boolean operations and arbitrary quantification over $V$, is decidable on given constants. At an existential quantifier use Section 2 and quantify the new counts and distribution variables using the lemma. Negation needs no change of data because the description is exact on every actual basis. Presburger decidability completes this procedure.

## 5. Passing to the ring when there are no real places

We use the standard norm-residue theorem for global fields and cohomological dimension two for totally imaginary number fields. For background see [Positselski, §0](https://arxiv.org/abs/1008.0095) and [the survey on central simple algebras](https://arxiv.org/abs/1006.3304). In detail, for each prime $\ell$ dividing $n$ the mod-$\ell$ groups vanish above degree two, hence so do the mod-$n$ groups by iterated divisibility. In degree two the Merkurjev–Suslin theorem identifies $K_2^M(k)/n$ with $\operatorname{Br}(k)[n]$ after choosing the root of unity. Brauer–Hasse–Noether tests equality by the local invariants, equivalently the Hilbert symbols with compatible convention.

Every element of degree two can be represented by one symbol. Indeed given its finite list of nonzero local invariants, choose $x\in k^\times$ by weak approximation with valuation one at those places. By local nondegeneracy one can choose local $y_v$ realizing all of the required pairings against $x$. Include primes over $n$ and the support of $x$ in $S$, using trivial $y_v$ where no value is required. The sum of pairings is zero. The idèle argument of Section 4, now just with the extension $k(\sqrt[n]{x})$, gives a global $y$ with those pairings and no others. At its auxiliary prime $x$ is a local power. The zero element also has a single-symbol representation.

Thus quantification over the ring can be replaced by quantification over a scalar in $R$, one element of $V$ and a pair of elements of $V$ for degree two. No uniqueness of representatives is required. Ring terms expand using bilinearity and the vanishing of higher products. Equality in degree zero is finite, in degree one it is coefficient equality in the free basis, and in degree two it says a sum of pairings vanishes at every place. The latter is a finite table test at the individually recorded places and requires zero count for each failing exceptional type. Ordinary types always pass. This completes the positive direction.

## 6. A real place interprets arithmetic without named parameters

The hypothesis on roots of unity now forces $n=2$. The ring is commutative of characteristic two. For each real embedding send a degree-one symbol $\{x\}$ to $t$ if $x$ is negative and to zero otherwise, in $\mathbb F_2[t]$. These are ring maps by the Steinberg relation, since $x$ and $1-x$ cannot both be negative. The joint image in the product over the real embeddings consists of all polynomial tuples with the same constant term. Indeed weak approximation supplies degree-one generators supported on individual coordinates.

The kernel is the ideal generated by symbols of totally positive elements. To see this, modulo that ideal the degree-one space is precisely the space of sign vectors. Distinct coordinate generators have product zero, since weak approximation gives an $x$ negative at the first embedding, greater than one at the second, and strictly between zero and one at the others. Apply the Steinberg relation to $x,1-x$. The remaining pure powers and the unit are independent in the displayed image.

Every element of that kernel has fourth power zero. For a totally positive $x$, Hasse–Minkowski applied to the sum of four squares representing $x$ gives $x=A+B$ with $A,B$ sums of two squares. Indeed the augmented five-dimensional form is locally isotropic everywhere, and a real place precludes a nonzero rational isotropic vector with last coordinate zero. For a nonzero sum $A$ of two squares, $\{-1,A\}=0$ by the Steinberg relation after division by a nonzero square. If neither summand vanishes, multiply $\{A/x,B/x\}=0$ by $\{-1\}$ to obtain $\{-1,x,x\}=0$. If a summand vanishes the same conclusion is immediate. Since $\{x,x\}=\{-1,x\}$, the cube of $\{x\}$ vanishes. Frobenius additivity now gives the fourth-power assertion on the ideal. Conversely the product of polynomial rings is reduced. Hence the joint kernel is definable by $z^4=0$.

In the definable quotient choose any nonzero element with annihilator maximal among annihilators of nonzero elements. This is a first-order condition by inclusion. Such elements are exactly those supported on a single coordinate, since a coordinate multiple of $t$ exists on each axis. The quotient by its annihilator is $\mathbb F_2[t]$. All these choices give the same theory.

For completeness, this polynomial ring interprets arithmetic. Choose any irreducible $p$. The nonzero elements all of whose irreducible divisors equal $p$ are precisely $p^a$ for $a\ge0$, because the only unit is one. Multiplication represents addition. The test $p^a-1\mid p^b-1$ represents divisibility of exponents by Euclidean division, including $a=0$ with the convention $0\mid b$ only for $b=0$. Least common multiples are definable from divisibility. Since $\operatorname{lcm}(a,a+1)=a^2+a$, squares are definable, and the identity $(a+b)^2=a^2+b^2+2ab$ defines multiplication. Both choices of parameters can be quantified since every allowed choice works. Undecidability of true arithmetic proves the negative direction.
