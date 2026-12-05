# A lower bound of thirty-one for the six-row permanent

Let \(P_6=\sum_{\sigma\in S_6} e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(6)}\). Segre border rank is the minimum length of a Zariski-limit decomposition into products of six single-slot vectors.

**Theorem.** In characteristics zero, two, and \(101\), the geometric Segre border rank satisfies \(31\le\underline R(P_6)\le32\). The lower bound improves the \(29\) from the recursive Koszul flattening in characteristic zero. The upper bound below works in every characteristic. [Han, Ju and Kim, Theorem 5.6](https://arxiv.org/html/2503.12032v1#Thmtheorem6)

## Border substitution and the four-coordinate projection

For a concise tensor in a fixed mode, a length-\(r\) border decomposition provides a two-dimensional subspace \(W\) in that mode such that the quotient tensor has border rank at most \(r-2\). To see this, use a curve with a generic decomposition and choose two independent first-mode factors over its function field. They exist because concision is open. Extend their plane across the special point by properness of the Grassmannian and trivialize the quotient bundle over the local discrete valuation ring. The generic quotient kills two summands and the special quotient is in the same bounded border rank locus. [Landsberg and Michałek, border substitution](https://arxiv.org/abs/1601.08229)

For \(P_6\), the minimum over these planes is attained on a coordinate plane. Apply a common diagonal one-parameter subgroup to all six slots. It acts on \(P_6\) by a scalar since each column index occurs once. Every two-dimensional plane degenerates to a coordinate plane by choosing the weights so all two-element sums are distinct and taking its lowest nonzero Plücker coordinate. The quotient tensors along the orbit thus have the same border rank. Projectivity and local trivialization of the quotient give its lower semicontinuity in the limit, so the coordinate quotient has border rank at most that of the starting quotient. Column permutations identify all coordinate planes.

## Grouped exterior powers and a simple summand

Keep coordinates \(1,2,3,4\) in slot one, and let \(V=K^6\) with the column basis. Put \(D=\operatorname{diag}(1,2,3,5,7,11)\). Group the first two slots by \(a\otimes b\mapsto a\wedge Db\). A simple product is thereby sent to a decomposable two-vector and four ordinary vectors. On the grouped tensor use exterior multiplication in the five groups at source degrees \((2,0,1,4,5)\). The first multiplication raises degree by two, and the other four raise degree by one. The domain and codomain both have dimension \(8100\). The map on a simple product has rank at most
\[
 \binom42\binom50\binom51\binom54\binom55=150.
\]

If the projected tensor had border rank at most \(28\), take a generic decomposition on a curve. The sum of the simple-image spaces has dimension at most \(4200\). At least one simple image is nonzero, and each nonzero simple image has dimension \(150\). Specializing the sum and one such image in Grassmannians gives spaces \(S,E\) with \(\dim S\le4200\), \(\mathcal I\subseteq S\) and \(E\subseteq S\). Here \(\mathcal I\) is the image of the map on the projected permanent. The form of \(E\) persists by projectivity of the product parametrizing its plane and its lines. It is the tensor product of the four-vector space obtained by wedging with a fixed two-plane, the degree-one line, the degree-two wedge space for a line, the degree-five wedge space for a line, and the top exterior power.

The simultaneous column torus preserves \(\mathcal I\), since the diagonal \(D\) commutes with it and the projected permanent scales by a character. A common one-parameter subgroup puts the plane and the three lines of \(E\) into coordinate position in the limit. The inequality \(\dim(\mathcal I+E)\le4200\) is closed and therefore holds for that coordinate limit. Thus \(\mathcal I\) must have rank at most \(4050\) after quotienting by at least one of the \(15\cdot6^3=3240\) coordinate spaces \(E\).

The integer grouped matrix has rank \(4198\) modulo \(101\). Each coordinate \(E\) has a coordinate vector outside its image in at least \(32\) distinct letter-weight blocks. Those vectors are independent modulo the image because the blocks are disjoint. Hence, for every coordinate \(E\), deleting its \(150\) rows gives rank at least \(4198+32-150=4080\) modulo \(101\), and at least that much in characteristic zero by lifting a nonzero minor. The projected border rank is at least \(29\). Adding two by substitution gives \(31\).

## Characteristic two and the upper bound

Over the algebraic closure in characteristic two use \(D=\operatorname{diag}(1,2,3,4,5,6)\) in the polynomial basis for \(\mathbb F_8=\mathbb F_2[\xi]/(\xi^3+\xi+1)\). The entries denote the corresponding binary masks in this basis. The grouped calculation over \(\mathbb F_8\) gives the same rank \(4198\) and minimum block count \(32\), so the argument also gives \(31\) in characteristic two.

For the upper bound, consider the following combination of \(32\) products:
\[
 t^{-5}\sum_{S\subseteq[5]}(-1)^{5-|S|}
 \prod_{i=1}^6\Bigl(x_{i6}+t\sum_{j\in S}x_{ij}\Bigr).
\]
Inclusion–exclusion keeps precisely the monomials in which each of the first five column labels occurs at least once. Their \(t\)-degrees before division are at least five. At degree five exactly one row uses column six and each of the other columns is used once, so the value at \(t=0\) is \(P_6\). This is a \(32\)-term Segre degeneration over every field. [Liu, five-row interpolation degeneration](https://hexagonmath.org/2611.01116v1)

## Replaying the certificate modulo 101

The basis subsets are masks on the six columns. The coefficient for an initial pair $i<j$ before wedging is $1_{i\le 4}D_{jj}-1_{j\le 4}D_{ii}$. Each order of the other four columns contributes once. The common letter weight shifts by the all-ones vector, so modular elimination and image-membership checks split into independent blocks. The following exact calculation includes all coordinate choices of the plane and three lines.

~~~python
"""Verify the six-row permanent exterior-map quotient-rank certificate."""

from collections import defaultdict
from itertools import product

PRIME = 101
DIAGONAL = (1, 2, 3, 5, 7, 11)
DEGREES = (2, 0, 1, 4, 5)
ADDED = (2, 1, 1, 1, 1)
ALL = 63
ALLOWED_FIRST = 15
SUBSETS = tuple(tuple(m for m in range(64) if m.bit_count() == size)
                for size in range(7))


def weight(masks):
    return tuple(sum((m >> index) & 1 for m in masks) for index in range(6))


def wedge_sign(added, existing):
    inversions = sum((existing & ((1 << index) - 1)).bit_count()
                     for index in range(6) if added >> index & 1)
    return (-1) ** (inversions % 2)


def first_pair_weights(allowed_first):
    weights = []
    for pair in SUBSETS[2]:
        a = pair & -pair
        b = pair ^ a
        coefficient = bool(allowed_first & a) * DIAGONAL[b.bit_length()-1]
        coefficient -= bool(allowed_first & b) * DIAGONAL[a.bit_length()-1]
        if coefficient:
            weights.append((pair, coefficient))
    return tuple(weights)


class Echelon:
    def __init__(self):
        self.pivots = {}

    def reduce(self, vector):
        for j in sorted(self.pivots):
            if vector[j]:
                row = self.pivots[j]
                factor = vector[j]
                for k in range(j, len(vector)):
                    vector[k] = (vector[k] - factor * row[k]) % PRIME

    def insert(self, vector):
        self.reduce(vector)
        for j, value in enumerate(vector):
            if value:
                inverse = pow(value, -1, PRIME)
                self.pivots[j] = [(x * inverse) % PRIME for x in vector]
                return


def build_blocks(allowed_first):
    target_blocks = defaultdict(dict)
    target_degrees = (p+k for p, k in zip(DEGREES, ADDED))
    for target in product(*(SUBSETS[p] for p in target_degrees)):
        indices = target_blocks[weight(target)]
        indices[target] = len(indices)

    echelon = defaultdict(Echelon)
    singleton_weights = tuple((mask, 1) for mask in SUBSETS[1])
    actions = (first_pair_weights(allowed_first),) + (singleton_weights,) * 4

    for source in product(*(SUBSETS[p] for p in DEGREES)):
        shifted = tuple(x+1 for x in weight(source))
        if shifted not in target_blocks:
            continue
        indices = target_blocks[shifted]
        vector = [0] * len(indices)

        def fill(j, used, target, coefficient):
            if j == len(source):
                row = indices[target]
                vector[row] = (vector[row] + coefficient) % PRIME
                return
            for added, scalar in actions[j]:
                if added & (used | source[j]):
                    continue
                scalar *= wedge_sign(added, source[j])
                fill(j+1, used | added, target + (source[j] | added,),
                     coefficient * scalar)

        fill(0, 0, (), 1)
        echelon[shifted].insert(vector)

    return target_blocks, echelon


def run():
    target_blocks, echelon = build_blocks(ALLOWED_FIRST)
    rank = sum(len(space.pivots) for space in echelon.values())
    outside = {}
    for block_weight, positions in target_blocks.items():
        for masks, index in positions.items():
            unit = [0] * len(positions)
            unit[index] = 1
            echelon[block_weight].reduce(unit)
            if any(unit):
                outside[masks] = block_weight

    minimum = 8100
    products = 0
    for plane, line, middle, last in product(SUBSETS[2], SUBSETS[1],
                                               SUBSETS[1], SUBSETS[1]):
        target_rows = product(
            (m for m in SUBSETS[4] if m & plane == plane), (line,),
            (m for m in SUBSETS[2] if m & middle == middle),
            (m for m in SUBSETS[5] if m & last == last), (ALL,))
        independent_blocks = {outside[row] for row in target_rows if row in outside}
        minimum = min(minimum, len(independent_blocks))
        products += 1

    result = rank, len(outside), products, minimum
    print(result)
    assert result == (4198, 7716, 3240, 32), result
    print("Every coordinate quotient has rank at least", rank - 150 + minimum)


if __name__ == "__main__":
    run()
~~~

## Replaying the certificate over the eight-element field

~~~python
"""Verify the six-row permanent exterior-map quotient-rank certificate."""

from collections import defaultdict
from itertools import product

ORDER = 8
DIAGONAL = (1, 2, 3, 4, 5, 6)

def field_mul(left, right):
    result = 0
    for _ in range(3):
        if right & 1:
            result ^= left
        right >>= 1
        left <<= 1
        if left & 8:
            left ^= 0b1011
    return result

PRODUCT = tuple(tuple(field_mul(a,b) for b in range(ORDER)) for a in range(ORDER))
INVERSE = {a: next(b for b in range(ORDER) if PRODUCT[a][b] == 1)
           for a in range(1, ORDER)}
DEGREES = (2, 0, 1, 4, 5)
ADDED = (2, 1, 1, 1, 1)
ALL = 63
ALLOWED_FIRST = 15
SUBSETS = tuple(tuple(m for m in range(64) if m.bit_count() == size)
                for size in range(7))


def weight(masks):
    return tuple(sum((m >> index) & 1 for m in masks) for index in range(6))


def wedge_sign(added, existing):
    return 1


def first_pair_weights(allowed_first):
    weights = []
    for pair in SUBSETS[2]:
        a = pair & -pair
        b = pair ^ a
        coefficient = bool(allowed_first & a) * DIAGONAL[b.bit_length()-1]
        coefficient ^= bool(allowed_first & b) * DIAGONAL[a.bit_length()-1]
        if coefficient:
            weights.append((pair, coefficient))
    return tuple(weights)


class Echelon:
    def __init__(self):
        self.pivots = {}

    def reduce(self, vector):
        for j in sorted(self.pivots):
            if vector[j]:
                row = self.pivots[j]
                factor = vector[j]
                for k in range(j, len(vector)):
                    vector[k] ^= PRODUCT[factor][row[k]]

    def insert(self, vector):
        self.reduce(vector)
        for j, value in enumerate(vector):
            if value:
                inverse = INVERSE[value]
                self.pivots[j] = [PRODUCT[x][inverse] for x in vector]
                return


def build_blocks(allowed_first):
    target_blocks = defaultdict(dict)
    target_degrees = (p+k for p, k in zip(DEGREES, ADDED))
    for target in product(*(SUBSETS[p] for p in target_degrees)):
        indices = target_blocks[weight(target)]
        indices[target] = len(indices)

    echelon = defaultdict(Echelon)
    singleton_weights = tuple((mask, 1) for mask in SUBSETS[1])
    actions = (first_pair_weights(allowed_first),) + (singleton_weights,) * 4

    for source in product(*(SUBSETS[p] for p in DEGREES)):
        shifted = tuple(x+1 for x in weight(source))
        if shifted not in target_blocks:
            continue
        indices = target_blocks[shifted]
        vector = [0] * len(indices)

        def fill(j, used, target, coefficient):
            if j == len(source):
                row = indices[target]
                vector[row] ^= coefficient
                return
            for added, scalar in actions[j]:
                if added & (used | source[j]):
                    continue
                scalar = PRODUCT[scalar][wedge_sign(added, source[j])]
                fill(j+1, used | added, target + (source[j] | added,),
                     PRODUCT[coefficient][scalar])

        fill(0, 0, (), 1)
        echelon[shifted].insert(vector)

    return target_blocks, echelon


def run():
    target_blocks, echelon = build_blocks(ALLOWED_FIRST)
    rank = sum(len(space.pivots) for space in echelon.values())
    outside = {}
    for block_weight, positions in target_blocks.items():
        for masks, index in positions.items():
            unit = [0] * len(positions)
            unit[index] = 1
            echelon[block_weight].reduce(unit)
            if any(unit):
                outside[masks] = block_weight

    minimum = 8100
    products = 0
    for plane, line, middle, last in product(SUBSETS[2], SUBSETS[1],
                                               SUBSETS[1], SUBSETS[1]):
        target_rows = product(
            (m for m in SUBSETS[4] if m & plane == plane), (line,),
            (m for m in SUBSETS[2] if m & middle == middle),
            (m for m in SUBSETS[5] if m & last == last), (ALL,))
        independent_blocks = {outside[row] for row in target_rows if row in outside}
        minimum = min(minimum, len(independent_blocks))
        products += 1

    result = rank, len(outside), products, minimum
    print(result)
    assert result == (4198, 7716, 3240, 32), result
    print("Every coordinate quotient has rank at least", rank - 150 + minimum)


if __name__ == "__main__":
    run()
~~~
