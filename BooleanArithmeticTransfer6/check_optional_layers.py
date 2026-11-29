from collections import defaultdict
from functools import lru_cache
from itertools import permutations, product
from random import Random


def expand(layers, edges, period):
    mandatory = [[] for _ in range(period)]
    optional = [[] for _ in range(period)]
    for vertex, layer in enumerate(layers):
        mandatory[layer].append(vertex)
    expanded = {}
    new_vertex = len(layers)
    for (source, target), weight in sorted(edges.items()):
        a, b = layers[source], layers[target]
        distance = (b - a) % period or period
        path = [source]
        for step in range(1, distance):
            optional[(a + step) % period].append(new_vertex)
            path.append(new_vertex)
            new_vertex += 1
        path.append(target)
        for step, arc in enumerate(zip(path, path[1:])):
            expanded[arc] = weight if step == 0 else 1
    return mandatory, optional, expanded


def states(required, optional):
    for flags in product((0, 1), repeat=len(required)):
        mandatory_marked = tuple(v for v, f in zip(required, flags) if f)
        mandatory_unmarked = tuple(v for v, f in zip(required, flags) if not f)
        for choices in product((0, 1, 2), repeat=len(optional)):
            marked = mandatory_marked + tuple(v for v, c in zip(optional, choices) if c == 2)
            unmarked = mandatory_unmarked + tuple(v for v, c in zip(optional, choices) if c == 1)
            yield marked, unmarked


def transfer_value(layers, edges, period, p):
    mandatory, optional, weights = expand(layers, edges, period)
    state_layers = [list(states(req, opt)) for req, opt in zip(mandatory, optional)]

    @lru_cache(maxsize=None)
    def minor(rows, columns, signed):
        if not rows:
            return 1
        value = 0
        for i, column in enumerate(columns):
            entry = weights.get((rows[0], column), 0)
            if entry:
                cofactor = minor(rows[1:], columns[:i] + columns[i + 1:], signed)
                value += (-1 if signed and i % 2 else 1) * entry * cofactor
        return value % p

    transfers = []
    for left, right in zip(state_layers, state_layers[1:] + state_layers[:1]):
        target_sizes = defaultdict(list)
        for flagged, unflagged in right:
            target_sizes[len(flagged), len(unflagged)].append((flagged, unflagged))
        transfer = {}
        for marked, unmarked in left:
            outgoing = {}
            for flagged, unflagged in target_sizes[len(marked), len(unmarked)]:
                determinant = minor(marked, flagged, True)
                if determinant:
                    value = determinant * minor(unmarked, unflagged, False) % p
                    if value:
                        outgoing[flagged, unflagged] = value
            transfer[marked, unmarked] = outgoing
        transfers.append(transfer)

    root = mandatory[0][0]
    result = 0
    for start in state_layers[0]:
        marked, _ = start
        if root in marked:
            continue
        row = {start: 1}
        for transfer in transfers:
            updated = defaultdict(int)
            for state, value in row.items():
                for target, weight in transfer[state].items():
                    updated[target] = (updated[target] + value * weight) % p
            row = updated
        result += (-1) ** len(marked) * row.get(start, 0)
    return result % p


def brute_cycle_value(size, edges, p):
    adjacency = defaultdict(list)
    for (u, v), weight in edges.items():
        if weight:
            adjacency[u].append((v, weight))

    def extend(vertex, used):
        if len(used) == size:
            return edges.get((vertex, 0), 0)
        return sum(weight * extend(target, used | {target})
                   for target, weight in adjacency[vertex] if target not in used) % p

    return extend(0, {0})


def aperiodic_example(k):
    layers = [0] * (3 * k)
    arcs = set()
    for i in range(k):
        pair = (3 * i, 3 * i + 1)
        intermediate = 3 * i + 2
        next_pair = ((3 * i + 3) % (3 * k), (3 * i + 4) % (3 * k))
        for vertex in pair:
            layers[vertex] = 2 * i
            arcs.add((vertex, intermediate))
        layers[intermediate] = 2 * i + 1
        arcs.update((intermediate, v) for v in next_pair)
        arcs.update(product(pair, next_pair))
    return layers, arcs


def main():
    random = Random(137)
    checks = 0
    for n in range(2, 8):
        found = 0
        while found < 12:
            period = random.randrange(2, min(4, n) + 1)
            layers = [0] + [random.randrange(period) for _ in range(n - 1)]
            arcs = [(u, v) for u, v in permutations(range(n), 2) if random.randrange(4) == 0]
            mandatory, optional, _ = expand(layers, dict.fromkeys(arcs, 1), period)
            if max(len(req) + len(opt) for req, opt in zip(mandatory, optional)) > 5:
                continue
            for p in (2, 3, 5, 101):
                edges = {arc: random.randrange(p) for arc in arcs}
                assert transfer_value(layers, edges, period, p) == brute_cycle_value(n, edges, p)
                checks += 1
            found += 1

    for k in range(2, 7):
        layers, arcs = aperiodic_example(k)
        expected = 2 ** (2 * k - 1)
        for p in (2, 3, 5, 101):
            all_ones = dict.fromkeys(arcs, 1)
            assert transfer_value(layers, all_ones, 2 * k, p) == expected % p
            weights = {arc: random.randrange(p) for arc in arcs}
            assert transfer_value(layers, weights, 2 * k, p) == brute_cycle_value(3 * k, weights, p)
            checks += 2
    print(f"{checks} optional-layer and direct Hamiltonian evaluations agreed across four fields.")


if __name__ == "__main__":
    main()
