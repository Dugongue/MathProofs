from collections import defaultdict
from itertools import combinations, permutations, product
from random import Random


def cycle_count(successor):
    unseen = set(successor)
    result = 0
    while unseen:
        result += 1
        current = min(unseen)
        while current in unseen:
            unseen.remove(current)
            current = successor[current]
    return result


def extract_paths(successor):
    paths = {}
    seen = set()
    for start in successor.keys() - set(successor.values()):
        current = start
        while current in successor:
            assert current not in seen
            seen.add(current)
            current = successor[current]
        paths[start] = current
    return paths if len(seen) == len(successor) else None


def check_run_contraction(random):
    checked = 0
    for size in range(3, 13):
        for _ in range(80):
            labels = [random.randrange(3) for _ in range(size)]
            if len(set(labels)) < 2:
                continue
            successor = [(i + 1) % size for i in range(size)]
            blocks = {label: [i for i in range(size) if labels[i] == label]
                      for label in set(labels)}
            q = {}
            for block in blocks.values():
                images = block[:]
                random.shuffle(images)
                q.update(zip(block, images))
            original = {i: successor[q[i]] for i in range(size)}
            transitions = {}
            discarded = False
            for label, block in blocks.items():
                inside = {}
                for i in block:
                    image = original[i]
                    inside[i] = image if labels[image] == label else -(q[i] + 1)
                    previous = (i - 1) % size
                    if labels[previous] != label:
                        inside[-(previous + 1)] = i
                pairing = extract_paths(inside)
                if pairing is None:
                    discarded = True
                    break
                transitions.update(pairing)
            if discarded:
                assert cycle_count(original) != 1
            else:
                assert cycle_count(transitions) == cycle_count(original)
            checked += 1
    return checked


def layer_word(m):
    word = [1, 2, 1]
    for j in range(3, m + 1):
        word.extend((j, j - 1))
    word.append(m)
    return word


def chain_pairings(word, p, random):
    local = []
    size = len(word)
    for i in range(1, max(word) + 1):
        x, y = (j for j, label in enumerate(word) if i == label)
        weights = [random.randrange(p) for _ in range(4)]
        local.append((
            ({(x - 1) % size: x, (y - 1) % size: y}, weights[0] + weights[3]),
            ({(x - 1) % size: y, (y - 1) % size: x}, weights[1] + weights[2]),
        ))
    return local


def check_crossing_chain(random):
    checks = 0
    for m in range(2, 9):
        word = layer_word(m)
        links = list(zip(word, word[1:] + word[:1]))
        for mask in range(1, (1 << m) - 1):
            selected = {i + 1 for i in range(m) if mask & (1 << i)}
            leaving = sum(u in selected and v not in selected for u, v in links)
            assert leaving >= 2
            if selected == set(range(1, len(selected) + 1)):
                assert leaving == 2
        for p in (2, 3, 5, 101):
            for _ in range(4):
                local = chain_pairings(word, p, random)
                brute = 0
                for selection in product(*local):
                    circuit, weight = {}, 1
                    for pairing, value in selection:
                        circuit.update(pairing)
                        weight = weight * value % p
                    if cycle_count(circuit) == 1:
                        brute = (brute + weight) % p
                states = {(): 1}
                result = 0
                for i, choices in enumerate(local):
                    next_states = defaultdict(int)
                    for state, left_weight in states.items():
                        for pairing, right_weight in choices:
                            joined = dict(state) | pairing
                            weight = left_weight * right_weight
                            if i + 1 == m:
                                if cycle_count(joined) == 1:
                                    result = (result + weight) % p
                            else:
                                remaining = extract_paths(joined)
                                if remaining is not None:
                                    key = tuple(sorted(remaining.items()))
                                    next_states[key] = (next_states[key] + weight) % p
                    states = next_states
                assert result == brute
                checks += 1
    return checks


def permutation_minor(sigma, a, b):
    images = tuple(sigma[i] for i in a)
    if set(images) != set(b):
        return 0
    inversions = sum(x > y for x, y in combinations(images, 2))
    return (-1) ** inversions


def feature_pairs(w):
    return [(a, b) for k in range(w)
            for a in combinations(range(1, w), k)
            for b in combinations(range(w), k)]


def compress_weights(features, weights, prime):
    echelon = []
    representatives = {}
    for i, (row, weight) in enumerate(zip(features, weights)):
        remaining = [entry % prime for entry in row]
        coordinates = defaultdict(int)
        for pivot, pivot_row, original in echelon:
            factor = remaining[pivot]
            if not factor:
                continue
            remaining = [(x - factor * y) % prime for x, y in zip(remaining, pivot_row)]
            for j, coefficient in original.items():
                coordinates[j] = (coordinates[j] + factor * coefficient) % prime
        pivot = next((j for j, value in enumerate(remaining) if value), None)
        if pivot is None:
            for j, coefficient in coordinates.items():
                representatives[j] = (representatives[j] + coefficient * weight) % prime
        else:
            representatives[i] = weight
            scale = pow(remaining[pivot], -1, prime)
            original = {j: -value * scale % prime for j, value in coordinates.items()}
            original[i] = scale
            pivot_row = [scale * value % prime for value in remaining]
            echelon.append((pivot, pivot_row, original))
    return representatives


def check_features(random):
    entries = 0
    weighted = 0
    reductions = 0
    for w in range(1, 6):
        indices = feature_pairs(w)
        matchings = list(permutations(range(w)))
        features = [[permutation_minor(mu, a, b) for a, b in indices] for mu in matchings]
        suffixes = [[(-1)**len(a) * permutation_minor(nu, b, a) for a, b in indices]
                    for nu in matchings]
        compatibility = []
        for nu, col in zip(matchings, suffixes):
            compatible = []
            for mu, row in zip(matchings, features):
                value = cycle_count({i: nu[mu[i]] for i in range(w)}) == 1
                assert sum(x * y for x, y in zip(row, col)) == value
                compatible.append(value)
                entries += 1
            compatibility.append(compatible)
        for p in (2, 3, 5, 101):
            weights = [random.randrange(p) for _ in matchings]
            reps = compress_weights(features, weights, p)
            reductions += len(matchings) - len(reps)
            for col in compatibility:
                original = sum(x * y for x, y in zip(weights, col)) % p
                compressed = sum(weight * col[i] for i, weight in reps.items()) % p
                assert original == compressed
                weighted += 1
    assert reductions > 0
    return entries, weighted, reductions


if __name__ == "__main__":
    random = Random(2718)
    print(f"{check_run_contraction(random)} run contractions passed.")
    print(f"{check_crossing_chain(random)} weighted splice checks passed across four fields.")
    entries, weighted, reductions = check_features(random)
    print(f"{entries} exact cofactor feature entries and {weighted} weighted "
          f"completion checks passed, eliminating {reductions} redundant rows.")
