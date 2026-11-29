from itertools import combinations, permutations, product


def partitions(size):
    if size == 0:
        yield ()
        return
    for previous in partitions(size - 1):
        for i in range(len(previous)):
            yield previous[:i] + (previous[i] + (size - 1,),) + previous[i + 1:]
        yield previous + ((size - 1,),)


def cycle_count(mapping):
    unseen = set(mapping)
    cycles = 0
    while unseen:
        current = min(unseen)
        cycles += 1
        while current in unseen:
            unseen.remove(current)
            current = mapping[current]
    return cycles


def cyclic_successors(order):
    return dict(zip(order, order[1:] + order[:1]))


def check_noncrossing_contraction():
    cases = 0
    partitions_checked = 0
    nested = 0
    for size in range(1, 8):
        p = cyclic_successors(tuple(range(size)))
        for blocks in partitions(size):
            labels = {i: block for block in blocks for i in block}
            if any(labels[a] == labels[c] != labels[b] == labels[d]
                   for a, b, c, d in combinations(range(size), 4)):
                continue
            partitions_checked += 1
            nested += any(block[-1] - block[0] + 1 > len(block) for block in blocks)
            local_cycles = [cyclic_successors(block) for block in blocks]
            for images in product(*(permutations(block) for block in blocks)):
                predicted = 1
                combined = {}
                for block, image, local_p in zip(blocks, images, local_cycles):
                    combined.update((x, p[y]) for x, y in zip(block, image))
                    predicted += cycle_count({x: local_p[y] for x, y in zip(block, image)}) - 1
                assert cycle_count(combined) == predicted
                cases += 1
    return cases, partitions_checked, nested


def check_switch_family():
    cover_pairs = 0
    monomials = 0
    for m in range(2, 8):
        size = 3 * m
        p = cyclic_successors(tuple(range(size)))
        switches = []
        for mask in range(1 << m):
            permutation = list(range(size))
            for i in range(m):
                if mask & (1 << i):
                    permutation[3 * i], permutation[3 * i + 2] = 3 * i + 2, 3 * i
            switches.append(permutation)

        brute = set()
        for mask, first in enumerate(switches):
            for other_mask, second in enumerate(switches):
                combined = {i: p[second[first[i]]] for i in range(size)}
                is_hamiltonian = cycle_count(combined) == 1
                assert is_hamiltonian == (mask == other_mask)
                if is_hamiltonian:
                    all_edges = {(i, size + first[i]) for i in range(size)}
                    all_edges.update((size + i, p[second[i]]) for i in range(size))
                    brute.add(frozenset(all_edges))
                cover_pairs += 1

        local = []
        for i in range(m):
            block = range(3 * i, 3 * i + 3)
            local.append([
                {(j, size + switch[j]) for j in block}
                | {(size + j, p[switch[j]]) for j in block}
                for switch in (switches[0], switches[1 << i])
            ])
        factored = {frozenset().union(*choices) for choices in product(*local)}
        assert factored == brute and len(brute) == 1 << m
        monomials += len(brute)
    return cover_pairs, monomials


if __name__ == "__main__":
    cases, partitions_checked, nested = check_noncrossing_contraction()
    print(f"{cases} exact orbit counts across {partitions_checked} noncrossing partitions, "
          f"including {nested} with a noninterval block.")
    cover_pairs, monomials = check_switch_family()
    print(f"{cover_pairs} exact cover-pair tests and {monomials} formal monomials matched.")
