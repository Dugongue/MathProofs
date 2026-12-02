from itertools import combinations, product
from random import Random


def quadratic(x, d, minus):
    standard = sum((x >> i & 3) == 3 for i in range(0, d, 2))
    anisotropic_pair = (x & 3).bit_count() if minus else 0
    return (standard + anisotropic_pair) % 2


def polar(x, y, d, minus):
    return quadratic(x ^ y, d, minus) ^ quadratic(x, d, minus) ^ quadratic(y, d, minus)


def binary_words(d, minus, vertices):
    return [
        sum(polar(x, y, d, minus) << j for j, y in enumerate(vertices))
        for x in range(1 << d)
    ]


def span(words):
    basis = {}
    for source_word in words:
        word = source_word
        while word:
            leading = word.bit_length()
            if leading not in basis:
                basis[leading] = word
                break
            word ^= basis[leading]
    result = {0}
    for word in basis.values():
        result |= {value ^ word for value in result}
    return result


def decode_pair_words(rows, min_distance):
    clusters = {0: [0]}
    for x, z in combinations(rows, 2):
        observed_sum = x ^ z
        for representative, values in clusters.items():
            if 2 * (representative ^ observed_sum).bit_count() <= min_distance:
                values.append(observed_sum)
                break
        else:
            clusters[observed_sum] = [observed_sum]
    exact = set()
    for values in clusters.values():
        assert all(
            2 * sum(value >> j & 1 for value in values) != len(values)
            for j in range(len(rows))
        )
        exact.add(sum(
            (2 * sum(value >> j & 1 for value in values) > len(values)) << j
            for j in range(len(rows))
        ))
    return exact


def binary_control():
    rng = Random(92831)
    count = 0
    for d, minus in product((6, 8), (False, True)):
        c = 1 << (d - 2)
        s = 1 << (d // 2 - 1)
        vertices = [x for x in range(1 << d) if quadratic(x, d, minus)]
        assert len(vertices) == 2 * c + (s if minus else -s)
        vertex_set = set(vertices)
        for v in range(1, 1 << d):
            assert sum((x ^ v) in vertex_set for x in vertices) == c + (s if minus else -s)
        for r in (0, min(7, (2 * len(vertices) - 3 * c - s - 1) // 3)):
            survivors = rng.sample(vertices, len(vertices) - r)
            n = len(survivors)
            min_distance = n - c - s
            e = min((min_distance - 1) // 8, (2 * n - 3 * c - s - 1) // 4)
            true_words = binary_words(d, minus, survivors)
            rows = [true_words[x] for x in survivors]
            corrupted = rows.copy()
            used = set()
            for _ in range(e):
                indices = rng.sample(range(n), n)
                for i, j in zip(indices[::2], indices[1::2]):
                    edge = tuple(sorted((i, j)))
                    if edge not in used:
                        used.add(edge)
                        corrupted[i] ^= 1 << j
                        corrupted[j] ^= 1 << i
            assert all((a ^ b).bit_count() <= e for a, b in zip(rows, corrupted))
            code = decode_pair_words(corrupted, min_distance)
            assert code == set(true_words)
            decoded = [min(code, key=lambda w: (w ^ row).bit_count()) for row in corrupted]
            assert decoded == rows
            count += 1
        survivors = rng.sample(vertices, c + s + 1)
        true_words = binary_words(d, minus, survivors)
        assert span(true_words[x] for x in survivors) == set(true_words)
        if minus:
            singular = next(v for v in range(1, 1 << d) if not quadratic(v, d, minus))
            section = [x for x in vertices if not polar(x, singular, d, minus)]
            assert len(section) == c + s
            x = section[0]
            other = x ^ singular
            section_words = binary_words(d, minus, section)
            assert other in section and section_words[x] == section_words[other]
            assert len(span(z for z in section if z not in (x, other))) == 1 << (d - 1)
    print(f"binary code: {count} error and erasure instances, 4 erasure-boundary instances, 2 sharpness examples")


def parity_lift_cycle(repeats, twist):
    base_labels = {
        (i, other): [(a, b) for a, b in product((0, 1), repeat=2) if a ^ b == other]
        for i, other in product(range(3), (0, 1))
    }
    labels = [
        dict(zip(sorted(set(range(3)) - {x % 3}), bits))
        for x in range(3 * repeats)
        for bits in base_labels[x % 3, int(twist and x % 3 == 0)]
    ]
    edges = []
    for g in range(3 * repeats):
        h = (g + 1) % (3 * repeats)
        for a, b in product((0, 1), repeat=2):
            i, j = 2 * g + a, 2 * h + b
            if labels[i][h % 3] == labels[j][g % 3]:
                edges.append((i, j))
    return 6 * repeats, edges


def subdivision(graph, length):
    n, edges = graph
    adjacency = [[] for _ in range(n + (length - 1) * len(edges))]
    current = n
    for x, y in edges:
        path = [x, *range(current, current + length - 1), y]
        current += length - 1
        for a, b in zip(path, path[1:]):
            adjacency[a].append(b)
            adjacency[b].append(a)
    return adjacency


def hom_cycle(length, adjacency):
    count = 0
    for start in range(len(adjacency)):
        walks = [0] * len(adjacency)
        walks[start] = 1
        for _ in range(length):
            walks = [sum(walks[w] for w in neighbors) for neighbors in adjacency]
        count += walks[start]
    return count


def subdivision_control():
    count = 0
    for length, repeats in product(range(1, 5), (1, 3)):
        x0 = subdivision(parity_lift_cycle(repeats, False), length)
        x1 = subdivision(parity_lift_cycle(repeats, True), length)
        assert len(x0) == len(x1)
        for probe in range(3, 3 * length + 1):
            diff = hom_cycle(probe, x0) - hom_cycle(probe, x1)
            expected = 12 * length if repeats == 1 and probe == 3 * length else 0
            assert diff == expected
            count += 1
    print(f"subdivision threshold: {count} exact closed-walk probes through threshold")


if __name__ == "__main__":
    binary_control()
    subdivision_control()
