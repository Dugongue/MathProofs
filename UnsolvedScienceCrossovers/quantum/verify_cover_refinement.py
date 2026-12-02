"""Check exact distance and sheet degree of a binary cellular cover."""
import argparse
from collections import Counter, deque
import hashlib
from pathlib import Path
import json
from verify_bb72 import echelon
from verify_voltages import graph, cycle_spectrum, dual_voltage, voltage


def oriented_surface(ends, primal, faces, dual):
    corners = [[] for _ in primal]
    appearances = [[] for _ in ends]
    for face_id, edges in enumerate(faces):
        at_vertex = {}
        for e in edges:
            for v in ends[e]:
                at_vertex.setdefault(v, []).append(e)
        assert len(at_vertex) == len(edges)
        assert all(len(point) == 2 for point in at_vertex.values())
        for v, pair in at_vertex.items():
            corners[v].append(pair)
        start = min(at_vertex)
        at, e = start, min(at_vertex[start])
        used = set()
        for _ in edges:
            used.add(e)
            u, v = ends[e]
            appearances[e].append((face_id, at == u))
            at = v if at == u else u
            e, = (other for other in at_vertex[at] if other != e)
        assert at == start and len(used) == len(edges)

    for vertex, faces_at_vertex in enumerate(corners):
        edge_link = {e: [] for e in primal[vertex].values()}
        for first, second in faces_at_vertex:
            edge_link[first].append(second)
            edge_link[second].append(first)
        assert all(len(neighbors) == 2 for neighbors in edge_link.values())
        start = min(edge_link)
        reached, active = {start}, [start]
        while active:
            for e in edge_link[active.pop()]:
                if e not in reached:
                    reached.add(e)
                    active.append(e)
        assert reached == edge_link.keys()

    opposite = {}
    for e, ((f, direction_f), (g, direction_g)) in enumerate(appearances):
        assert dual[f][g] == e
        opposite[e] = direction_f == direction_g
    reversed_face = {0: False}
    active = [0]
    while active:
        f = active.pop()
        for g, e in dual[f].items():
            orientation = reversed_face[f] ^ opposite[e]
            if g in reversed_face:
                assert reversed_face[g] == orientation
            else:
                reversed_face[g] = orientation
                active.append(g)
    assert len(reversed_face) == len(faces)


def deck_rank(adj, labels):
    tree_offset = {0: 0}
    active = deque([0])
    while active:
        a = active.popleft()
        for b,e in adj[a].items():
            if b not in tree_offset:
                tree_offset[b] = tree_offset[a] ^ labels[e]
                active.append(b)
    assert len(tree_offset)==len(adj)
    return len(echelon(tree_offset[a]^tree_offset[b]^labels[e]
                       for a, neighbors in enumerate(adj) for b,e in neighbors.items() if a < b))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('witness', type=Path)
    args = parser.parse_args()
    root = Path(__file__).parent
    base = json.loads((root/'base.json').read_bytes())['checks']
    original = json.loads((root/'voltages.json').read_bytes())['16']['edge_voltages']
    record = json.loads(args.witness.read_bytes())
    alpha = record['edge_voltages']
    degree, target, n = record['degree'], record['target'], len(alpha)
    assert n == 330 and target in (9,10)
    assert degree > 0 and degree & (degree-1) == 0
    assert all(0<=x<degree for x in alpha)
    assert [x&15 for x in alpha] == original
    assert all(len(row)==5 for row in base['X']+base['Z'])
    ends, primal = graph(base['X'], n)
    _, dual = graph(base['Z'], n)
    oriented_surface(ends, primal, base['Z'], dual)
    beta = dual_voltage(base['Z'], ends, alpha)
    assert deck_rank(primal,alpha) == deck_rank(dual,beta) == degree.bit_length()-1
    records = {}
    for name, short, labels in zip(('primal','dual'),cycle_spectrum(base,n,target),(alpha,beta)):
        surviving = Counter()
        witness = None
        for word, label in short:
            if voltage(word, labels): continue
            surviving[word.bit_count()] += 1
            if word.bit_count()==target and witness is None:
                witness = {'edge_indices': [e for e in range(n) if word>>e&1],
                           'nonzero_homology_remainder': hex(label)}
        assert witness is not None
        assert set(surviving.keys()) == {target}
        records[name] = {'closed_base_logicals_through_target': dict(surviving), 'witness': witness}
    print(json.dumps({'n': n*degree, 'k': degree*(n-len(base['X'])-len(base['Z']))+2,
                      'd':target, 'degree':degree,'max_check_weight':5,'column_weight_per_sector':2,
                      'base_is_orientable_surface':True,
                      'witness_sha256':hashlib.sha256(args.witness.read_bytes()).hexdigest(),
                      **records}, indent=2))


if __name__=='__main__':main()
