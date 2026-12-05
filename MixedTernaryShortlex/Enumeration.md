# Independent enumeration of the ternary catalogue

This standalone Python program checks the profile census, minimal obstructions, library counts and the equivalences used for the pair list. Run it with the optional argument --pair-reps to print the normalized pairs.

```python
"""Enumerate minimal mixed ternary libraries failing both tractability tests."""

from collections import Counter
from itertools import combinations, permutations, product
from math import comb, prod
import sys


ROWS = range(8)
COORDINATES = (1, 2, 4)
AND, OR, MAJORITY, XOR = (1, 2, 4, 8)
ALL_OPERATIONS = AND | OR | MAJORITY | XOR
OPERATIONS = (
    (AND, lambda x, y, z: x & y),
    (OR, lambda x, y, z: x | y),
    (MAJORITY, lambda x, y, z: (x & y) | (x & z) | (y & z)),
    (XOR, lambda x, y, z: x ^ y ^ z),
)


def is_delta(relation):
    for start, end in product(relation, repeat=2):
        difference = tuple(bit for bit in COORDINATES if (start ^ end) & bit)
        for bit in difference:
            if start ^ bit in relation:
                continue
            if not any(start ^ bit ^ other in relation
                       for other in difference if other != bit):
                return False
    return True


def profile(mask):
    fibers = tuple(frozenset(row for row in ROWS if ((mask >> row) & 1) == label)
                   for label in (0, 1))
    preserved = 0
    for name, operation in OPERATIONS:
        if all(operation(*rows) in relation
               for relation in fibers for rows in product(relation, repeat=3)):
            preserved |= name
    return preserved, all(is_delta(relation) for relation in fibers)


def fails_both(profiles):
    common = ALL_OPERATIONS
    has_non_delta = False
    for preserved, delta in profiles:
        common &= preserved
        has_non_delta |= not delta
    return not common and has_non_delta


def minimal_profile_patterns(counts):
    patterns = {}
    for size in range(1, len(counts) + 1):
        for pattern in combinations(sorted(counts), size):
            if fails_both(pattern) and all(not fails_both(proper)
                                           for proper in combinations(pattern, size - 1)):
                patterns[pattern] = prod(counts[entry] for entry in pattern)
    return patterns


def check_raw_obstructions(profiles):
    """Scan literal table tuples independently of the profile-pattern enumeration."""
    singles = {table for table, (operations, delta) in enumerate(profiles)
               if operations == 0 and not delta}
    remaining = [table for table in range(256) if table not in singles]
    pairs = set()
    for first, second in combinations(remaining, 2):
        first_ops, first_delta = profiles[first]
        second_ops, second_delta = profiles[second]
        if (first_ops & second_ops) == 0 and not (first_delta and second_delta):
            pairs.add((first, second))

    result = Counter()
    result.update((profiles[table],) for table in singles)
    result.update(tuple(sorted((profiles[first], profiles[second])))
                  for first, second in pairs)

    for first, second, third in combinations(remaining, 3):
        first_ops, first_delta = profiles[first]
        second_ops, second_delta = profiles[second]
        third_ops, third_delta = profiles[third]
        if (first_ops & second_ops & third_ops) or (first_delta and second_delta and third_delta):
            continue
        if (first, second) in pairs or (first, third) in pairs or (second, third) in pairs:
            continue
        result[tuple(sorted((profiles[first], profiles[second], profiles[third])))] += 1
    return result, pairs


def orbit(mask, signs=(0,)):
    masks = set()
    for order in permutations(range(3)):
        for sign in signs:
            transformed = 0
            for row in ROWS:
                source = sum(((row >> order[axis]) & 1) << axis for axis in range(3))
                transformed |= ((mask >> (source ^ sign)) & 1) << row
            masks.update((transformed, 255 ^ transformed))
    return masks


def flip_all_inputs(table):
    return sum(((table >> (row ^ 7)) & 1) << row for row in ROWS)


def counts_by_size(patterns):
    counts = Counter()
    for pattern, count in patterns.items():
        counts[len(pattern)] += count
    return dict(sorted(counts.items()))


def easy_library_count(profiles, size=None):
    """Count the union of the five easy power sets, optionally at fixed size."""
    def subsets(number):
        return 1 << number if size is None else comb(number, size)

    delta_count = sum(delta for _, delta in profiles)
    easy = subsets(delta_count)
    for nonempty_set in range(1, 16):
        preserving = [(ops, delta) for ops, delta in profiles
                      if ops & nonempty_set == nonempty_set]
        preserving_delta = sum(delta for _, delta in preserving)
        contribution = subsets(len(preserving)) - subsets(preserving_delta)
        easy += contribution if nonempty_set.bit_count() % 2 else -contribution
    return easy


def direct_union_count(profiles):
    tractable_sets = [{index for index, (_, delta) in enumerate(profiles) if delta}]
    tractable_sets.extend({index for index, (ops, _) in enumerate(profiles) if ops & operation}
                          for operation, _ in OPERATIONS)
    return sum((-1) ** (size + 1) * (1 << len(set.intersection(*selection)))
               for size in range(1, 6) for selection in combinations(tractable_sets, size))


def monotone(table):
    return all((first & second) != first or not ((table >> first) & 1) or (table >> second) & 1
               for first, second in product(ROWS, repeat=2))


def smaller_fiber_size(table):
    return min(table.bit_count(), 8 - table.bit_count())


def essential_arity(table):
    return sum(any(((table >> first) ^ (table >> (first ^ bit))) & 1 for first in ROWS)
               for bit in COORDINATES)


def format_profile(entry):
    operations, delta = entry
    names = "".join(letter for bit, letter in zip((AND, OR, MAJORITY, XOR), "AOMX")
                    if operations & bit)
    return f"{names or 'empty'}{'+' if delta else '-'}"


def main():
    profiles = tuple(map(profile, range(256)))
    counts = Counter(profiles)
    patterns = minimal_profile_patterns(counts)
    raw_patterns, raw_pairs = check_raw_obstructions(profiles)
    assert patterns == raw_patterns
    assert counts_by_size(patterns) == {1: 80, 2: 3888, 3: 5760}
    assert all(ops in (0, MAJORITY, AND | MAJORITY, OR | MAJORITY)
               for ops, delta in profiles if not delta)
    assert fails_both(tuple(profiles[table] for table in (0x08, 0x17, 0x2A)))
    assert all(not fails_both(tuple(profiles[table] for table in pair))
               for pair in combinations((0x08, 0x17, 0x2A), 2))

    print("Profiles (operation-set, + means both delta, - means otherwise):")
    for entry, count in sorted(counts.items()):
        print(f"  {format_profile(entry)}: {count}")
    print("Minimal profile patterns:")
    for pattern in sorted(patterns, key=lambda item: (len(item), item)):
        print(f"  {', '.join(map(format_profile, pattern))}: {patterns[pattern]}")
    print("Minimal failures by size:", counts_by_size(patterns))
    print("All failures by size (first three):",
          {size: comb(256, size) - easy_library_count(profiles, size) for size in range(1, 4)})
    individually_easy = [entry for entry in profiles if not fails_both((entry,))]
    assert len(individually_easy) == 176
    easy = easy_library_count(profiles)
    assert easy == direct_union_count(profiles) == easy_library_count(individually_easy)
    assert easy == 332327281355832619905277324234326016
    print("Easy libraries in either universe (including empty):", easy)
    print("Failures among all 256 tables:", (1 << 256) - easy)
    print("Failures among the 176 individually easy tables:", (1 << 176) - easy)

    increasing_tables = {table for table in range(256) if monotone(table)}
    increasing_patterns = minimal_profile_patterns(Counter(profiles[t] for t in increasing_tables))
    assert len(increasing_tables) == 20 and counts_by_size(increasing_patterns) == {2: 12}
    monotone_pairs = sorted(pair for pair in raw_pairs if all(t in increasing_tables for t in pair))
    assert {t for pair in monotone_pairs for t in pair} == {0x80, 0xFE, 0xA8, 0xC8, 0xE0, 0xEA, 0xEC, 0xF8}
    print("Monotone minimal pairs:", [tuple(f"0x{t:02x}" for t in pair) for pair in monotone_pairs])

    sizes = Counter(sum(map(smaller_fiber_size, pair)) for pair in raw_pairs)
    assert sizes == {4: 480, 5: 1536, 6: 1344, 7: 480, 8: 48}
    assert (0x80, 0xA8) in raw_pairs and smaller_fiber_size(0x80) + smaller_fiber_size(0xA8) == 4
    assert all(essential_arity(table) == 3 for pair in raw_pairs for table in pair)
    print("Minimal pairs by total size of their smaller fibers:", dict(sorted(sizes.items())))

    complement_representatives = [entry for table, entry in enumerate(profiles)
                                  if table < (table ^ 255)]
    complement_counts = counts_by_size(minimal_profile_patterns(Counter(complement_representatives)))
    assert complement_counts == {1: 40, 2: 972, 3: 720}
    print("After identifying output complements:", complement_counts)

    normalized = {table: min(orbit(table)) for table in range(256)}
    representatives = [table for table in range(256) if table == normalized[table]]
    assert len(representatives) == 40
    for table in representatives:
        assert all(profiles[other] == profiles[table] for other in orbit(table))
    quotient_counts = counts_by_size(minimal_profile_patterns(Counter(profiles[t] for t in representatives)))
    assert quotient_counts == {1: 11, 2: 96, 3: 32}
    print("After identifying output complements and input permutations:", quotient_counts)
    pair_representatives = {tuple(sorted((normalized[first], normalized[second])))
                            for first, second in raw_pairs}
    assert len(pair_representatives) == 96
    global_flip = set()
    for pair in pair_representatives:
        flipped = tuple(sorted(normalized[flip_all_inputs(table)] for table in pair))
        assert flipped in pair_representatives
        global_flip.add(min(pair, flipped))
    assert len(global_flip) == 49
    print("Pair classes also identifying simultaneous global input complement:", len(global_flip))
    if "--pair-reps" in sys.argv[1:]:
        for pair in sorted(pair_representatives):
            first, second = pair
            print(f"  0x{first:02x} 0x{second:02x}  "
                  f"{format_profile(profiles[first])}, {format_profile(profiles[second])}")

    print("Non-delta orbits under signed permutations and output complement:")
    for table in range(256):
        if profiles[table][1]:
            continue
        equivalent = orbit(table, ROWS)
        if table == min(equivalent):
            distribution = Counter(format_profile(profiles[t]) for t in equivalent)
            print(f"  0x{table:02x}: {dict(sorted(distribution.items()))}")


if __name__ == "__main__":
    main()
```
