"""Independent exact GF(2) checker for a CSS extension of BB72."""
import argparse
from collections import defaultdict
from itertools import combinations
import json
from pathlib import Path


def bits(row):
    return sum(x << i for i, x in enumerate(row))


def dot(a, b):
    return (a & b).bit_count() & 1


def echelon(rows):
    basis = {}
    for row in rows:
        row = reduce(row, basis)
        if row:
            basis[row.bit_length() - 1] = row
    return basis


def reduce(word, basis):
    for pivot in sorted(basis, reverse=True):
        if word >> pivot & 1:
            word ^= basis[pivot]
    return word


def low_kernel(checks, n, cutoff):
    """Generate each nonzero kernel word of weight <= cutoff exactly once."""
    columns = [sum(((row >> i) & 1) << j for j, row in enumerate(checks)) for i in range(n)]
    buckets = [defaultdict(list) for _ in range(cutoff // 2 + 1)]
    for size, table in enumerate(buckets):
        for idx in combinations(range(n), size):
            syndrome = word = 0
            for i in idx:
                syndrome ^= columns[i]
                word |= 1 << i
            table[syndrome].append((idx[-1] if idx else -1, word))
    for size in range(1, (cutoff + 1) // 2 + 1):
        for idx in combinations(range(n), size):
            syndrome = word = 0
            for i in idx:
                syndrome ^= columns[i]
                word |= 1 << i
            for left_size in (size - 1, size):
                if left_size >= len(buckets) or left_size + size > cutoff:
                    continue
                for last, left_word in buckets[left_size].get(syndrome, []):
                    if last < idx[0]:
                        yield left_word | word


def sector(opposite_checks, same_checks, n, cutoff):
    same_span = echelon(same_checks)
    labels = {}
    by_weight = defaultdict(int)
    for word in low_kernel(opposite_checks, n, cutoff):
        label = reduce(word, same_span)
        if label:
            by_weight[word.bit_count()] += 1
            if label not in labels or word.bit_count() < labels[label].bit_count():
                labels[label] = word
    return labels, dict(by_weight)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('input', type=Path)
    parser.add_argument('--cutoff', type=int, default=6)
    parser.add_argument('--extension', type=Path)
    parser.add_argument('--shell-output', type=Path)
    args = parser.parse_args()
    record = json.loads(args.input.read_text())
    n = len(record['H_X'][0])
    hx = [bits(row) for row in record['H_X']]
    hz = [bits(row) for row in record['H_Z']]
    if args.extension:
        ext = json.loads(args.extension.read_text())
        hx.extend(int(w, 16) for w in ext['X'])
        hz.extend(int(w, 16) for w in ext['Z'])
    assert all(not dot(x, z) for x in hx for z in hz)
    xs, xweights = sector(hz, hx, n, args.cutoff)
    zs, zweights = sector(hx, hz, n, args.cutoff)
    ranks = [len(echelon(rows)) for rows in (hx, hz)]
    column_weights = [max(sum((row >> i) & 1 for row in rows) for i in range(n))
                      for rows in (hx, hz)]
    result = {'n': n, 'k': n-sum(ranks), 'rank_X': ranks[0], 'rank_Z': ranks[1],
              'max_generator_weight': max(w.bit_count() for w in hx + hz),
              'max_X_column_weight': column_weights[0], 'max_Z_column_weight': column_weights[1],
              'X_shell_classes': len(xs), 'Z_shell_classes': len(zs),
              'X_nontrivial_words_by_weight': xweights, 'Z_nontrivial_words_by_weight': zweights,
              'X_minimal_witness': hex(min(xs.values(), key=int.bit_count)) if xs else None,
              'Z_minimal_witness': hex(min(zs.values(), key=int.bit_count)) if zs else None,
              'tested_through_weight': args.cutoff}
    print(json.dumps(result, indent=2))
    if args.shell_output:
        args.shell_output.write_text(json.dumps({'X': {hex(k): hex(v) for k,v in xs.items()},
            'Z': {hex(k): hex(v) for k,v in zs.items()}},sort_keys=True,indent=2)+'\n')


if __name__ == '__main__':
    main()
