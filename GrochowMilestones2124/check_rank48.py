#!/usr/bin/env python3
"""Check the integral repair and compare two exact mod-4 lifts of a residual seed."""
from argparse import ArgumentParser
from hashlib import sha256
from itertools import product
from operator import xor
from pathlib import Path
from functools import reduce
import json


SOURCE_PINS = {
    'integral-repair49.json': '81258788e039f1693161bc58b91539b8d03b9dbcdd572381180315ab81e87f86',
    'residual_8x8x8.json': '49899fbaca3771bcfcf826ca2a42373fb8bed6eafa23a8ecc3d2a0fde93cdeed',
}


def require(holds, message):
    if not holds:
        raise ValueError(message)


def read_pinned(directory, name):
    raw = (directory / name).read_bytes()
    require(sha256(raw).hexdigest() == SOURCE_PINS[name], f'Unexpected bytes in {name}')
    return json.loads(raw)


def positions(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def parity_mask(vector):
    return sum((entry % 2) << index for index, entry in enumerate(vector))


def bits(mask, size):
    return [(mask >> index) & 1 for index in range(size)]


def outer(term, size):
    u, v, w = term
    return sum(w << (size * (size * i + j)) for i in positions(u) for j in positions(v))


def coefficient_tensor(terms, size):
    return [sum(u[i] * v[j] * w[k] for u, v, w in terms)
            for i, j, k in product(range(size), repeat=3)]


def defect(target, terms, size):
    values = coefficient_tensor(terms, size)
    require(all((a - b) % 2 == 0 for a, b in zip(target, values, strict=True)),
            'Candidate fails coefficient equations modulo 2')
    return parity_mask([(a - b) // 2 for a, b in zip(target, values, strict=True)])


def jacobian(scheme, size):
    for term in scheme:
        for mode in range(3):
            for index in range(size):
                varied = list(term)
                varied[mode] = 1 << index
                yield outer(varied, size)


class Span:
    def __init__(self, columns=()):
        self.pivots = {}
        for index, column in enumerate(columns):
            self.add(column, 1 << index)

    def reduce(self, value, trace=0):
        while value:
            pivot = value.bit_length() - 1
            if pivot not in self.pivots:
                break
            column, origin = self.pivots[pivot]
            value ^= column
            trace ^= origin
        return value, trace

    def add(self, value, trace):
        value, trace = self.reduce(value, trace)
        if value:
            self.pivots[value.bit_length() - 1] = value, trace
            return None
        return trace

    def solve(self, value):
        remainder, trace = self.reduce(value)
        return trace if remainder == 0 else None

    def __len__(self):
        return len(self.pivots)


def dot(row, vector):
    return sum(a * b for a, b in zip(row, vector, strict=True))


def apply(matrix, vector):
    return [dot(row, vector) for row in matrix]


def check_repair(repair, residual):
    vectors = [[sum(matrix, []) for matrix in repair[mode]] for mode in 'UVW']
    terms = list(zip(*vectors, strict=True))
    require(len(terms) == 49, 'Expected the 49-term integral repair')
    target = [int(i // 4 == k // 4 and i % 4 == j // 4 and j % 4 == k % 4)
              for i, j, k in product(range(16), repeat=3)]
    require(coefficient_tensor(terms, 16) == target, 'Integral repair check failed')
    embeddings = residual['embeddings']
    projections = residual['projections']
    for e, p in zip(embeddings, projections, strict=True):
        require(all(dot(p[i], [row[j] for row in e]) == (i == j)
                    for i, j in product(range(8), repeat=2)), 'P E differs from identity')
    sparse = residual['core_entries']
    core = [0] * 512
    for i, j, k, value in sparse:
        require(core[(8 * i + j) * 8 + k] == 0, 'Repeated nonzero core entry')
        core[(8 * i + j) * 8 + k] = value
    retained = terms[:32]
    calculated = coefficient_tensor(retained, 16)
    for (i, j, k), actual, expected in zip(product(range(16), repeat=3), calculated, target, strict=True):
        delta = sum(embeddings[0][i][a] * embeddings[1][j][b] * embeddings[2][k][c] * entry
                    for a, b, c, entry in sparse)
        require(actual + delta == expected, f'Residual chart fails at {(i, j, k)}')
    return target, core, embeddings, projections, retained, terms[32:]


def coordinates(embedding, projection):
    """Return binary rows of an isomorphism sending E(x) to (x, 0)."""
    rows = [parity_mask(row) for row in projection]
    row_span = Span(rows)
    for index, row in enumerate(embedding):
        complement = 1 << index
        for j in positions(parity_mask(row)):
            complement ^= rows[j]
        if row_span.add(complement, 0) is None:
            rows.append(complement)
    require(len(rows) == 16, 'Expected full-rank change of coordinates')
    return rows


def transform(rows, vector):
    return sum(((row & vector).bit_count() % 2) << i for i, row in enumerate(rows))


DIAGONAL_INDICES = tuple((i * 16 + j) * 16 + k for i, j, k in product(range(8), repeat=3))
CORE_MASK = sum(1 << index for index in DIAGONAL_INDICES)
MULTIPLE_OUTSIDE_MASK = sum(1 << ((i * 16 + j) * 16 + k)
                            for i, j, k in product(range(16), repeat=3)
                            if (i >= 8) + (j >= 8) + (k >= 8) >= 2)


def read_core(value):
    return sum(((value >> index) & 1) << i for i, index in enumerate(DIAGONAL_INDICES))


def kernel_image(columns, mask, source):
    """Find combinations vanishing on mask, carrying their source column indices."""
    projected = Span()
    kernel = Span()
    for column, trace in columns:
        relation = projected.add(column & mask, trace)
        if relation is None:
            continue
        combined = reduce(xor, (source[i] for i in positions(relation)), 0)
        require(combined & mask == 0, 'Projection cancellation failed')
        kernel.add(combined, relation)
    return projected, kernel


def corrected_lift(seed, target, retained, embeddings, projections, core):
    require(len(seed) <= 17 and all(len(term) == 3 and all(0 < x < 256 for x in term)
                                   for term in seed), 'Expected at most 17 nonzero binary triples')
    digit_terms = [tuple(bits(vector, 8) for vector in term) for term in seed]
    goal = defect(core, digit_terms, 8)
    embedded = [tuple(apply(e, v) for e, v in zip(embeddings, term, strict=True)) for term in digit_terms]
    retained_binary = [tuple(map(parity_mask, term)) for term in retained]
    embedded_binary = [tuple(map(parity_mask, term)) for term in embedded]
    rows = [coordinates(e, p) for e, p in zip(embeddings, projections, strict=True)]
    coords_retained = [tuple(transform(r, v) for r, v in zip(rows, term, strict=True))
                       for term in retained_binary]
    require(all(tuple(transform(r, v) for r, v in zip(rows, e, strict=True)) == tuple(term)
                for e, term in zip(embedded_binary, seed, strict=True)), 'Embedding coordinate error')

    core_jac = list(jacobian(seed, 8))
    js = list(jacobian(coords_retained + seed, 16))
    base_count = 48 * len(retained)
    base_columns = [(column, 1 << i) for i, column in enumerate(js[:base_count])]
    high_space, reusable = kernel_image(base_columns, MULTIPLE_OUTSIDE_MASK, js)
    correction_capacity = Span(read_core(column) for column, _ in reusable.pivots.values())
    candidate_columns = [(column, 1 << i) for i, column in enumerate(js[base_count:], base_count)]
    require(all(column & MULTIPLE_OUTSIDE_MASK == 0 for column, _ in candidate_columns),
            'A residual derivative changes multiple outside modes')
    outside_space, normal_columns = kernel_image([*reusable.pivots.values(), *candidate_columns],
                                                ~CORE_MASK, js)
    full_core_space = Span()
    for column, relation in normal_columns.pivots.values():
        full_core_space.add(read_core(column), relation)
    inner_space = Span(core_jac)
    direct = inner_space.solve(goal)
    expanded = full_core_space.solve(goal)
    print(f'base Jacobian rank={len(high_space) + len(reusable)}, '
          f'high outside rank={len(high_space)}, reusable rank={len(reusable)}, '
          f'potential core correction rank={len(correction_capacity)}')
    print(f'core Jacobian rank={len(inner_space)}, outside rank={len(high_space) + len(outside_space)}, '
          f'ambient-adjusted core rank={len(full_core_space)}')
    print(f'{len(seed)} residual terms: independent core lift={direct is not None}, '
          f'full parity-preserving lift={expanded is not None}')
    original = retained + embedded
    original_defect = defect(target, original, 16)
    if expanded is not None:
        by_factor = [[0] * 16 for _ in range(3 * len(original))]
        inverse_spans = [Span(transform(r, 1 << i) for i in range(16)) for r in rows]
        for var in positions(expanded):
            factor, coordinate = divmod(var, 16)
            mode = factor % 3
            delta = inverse_spans[mode].solve(1 << coordinate)
            for i in positions(delta):
                by_factor[factor][i] ^= 1
        lifted = [tuple([(a + 2 * b) % 4 for a, b in zip(vec, by_factor[3 * t + mode], strict=True)]
                        for mode, vec in enumerate(term)) for t, term in enumerate(original)]
        require(all((a - b) % 4 == 0 for a, b in zip(coefficient_tensor(lifted, 16), target, strict=True)),
                'Lifted full scheme failed direct coefficient verification')
    else:
        lifted = None
    direct_ambient = Span(jacobian(retained_binary + embedded_binary, 16)).solve(original_defect)
    require((direct_ambient is None) == (lifted is None), 'Full and compressed decisions disagree')
    return lifted


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('data', type=Path, help='Directory with the two pinned input JSON files')
    parser.add_argument('--seed', type=Path, help='Optional binary residual seed as triples of masks')
    parser.add_argument('--export', type=Path, help='Optional output for a directly verified mod-4 witness')
    args = parser.parse_args()
    repair = read_pinned(args.data, 'integral-repair49.json')
    residual = read_pinned(args.data, 'residual_8x8x8.json')
    target, core, embeddings, projections, retained, corrected = check_repair(repair, residual)
    seed = [tuple(parity_mask(apply(p, v)) for p, v in zip(projections, term, strict=True))
            for term in corrected] if args.seed is None else json.loads(args.seed.read_text())
    lifted = corrected_lift(seed, target, retained, embeddings, projections, core)
    if args.export and lifted is not None:
        args.export.write_text(json.dumps(lifted) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
