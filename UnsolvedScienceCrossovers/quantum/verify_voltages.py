"""Independent flat voltage and short cycle computations on the pinned {5,5} surface."""
from collections import Counter, defaultdict, deque
from itertools import combinations
from pathlib import Path
import json
from verify_bb72 import echelon, reduce


def graph(rows, n):
    ends = [[] for _ in range(n)]
    for vertex, row in enumerate(rows):
        for edge in row:
            ends[edge].append(vertex)
    adj = [dict() for _ in rows]
    for edge,(u,v) in enumerate(ends):
        assert u!=v and v not in adj[u]
        adj[u][v] = adj[v][u] = edge
    return ends, adj


def connected(adj):
    seen = {0}
    active = deque([0])
    while active:
        for v in adj[active.popleft()]:
            if v not in seen:
                seen.add(v)
                active.append(v)
    return len(seen) == len(adj)


def cycles(adj, cutoff):
    def walk(vertices, edges):
        root, end = vertices[0], vertices[-1]
        for target, edge in adj[end].items():
            if target == root and len(edges) > 1 and vertices[1] < end:
                yield sum(1<<i for i in edges+[edge])
            if len(edges)+1 < cutoff and target > root and target not in vertices:
                yield from walk(vertices+[target], edges+[edge])
    for root in range(len(adj)):
        yield from walk([root],[])


def face_offsets(face, ends, alpha):
    edges = defaultdict(list)
    for e in face:
        for v in ends[e]:
            edges[v].append(e)
    at = origin = min(edges)
    e = min(edges[at])
    sheet = 0
    offsets = {}
    for _ in face:
        u, v = ends[e]
        next_at = u if at == v else v
        offsets[e] = sheet ^ (alpha[e] if at == v else 0)
        sheet ^= alpha[e]
        at = next_at
        e, = [other for other in edges[at] if other != e]
    assert at == origin and sheet == 0 and len(offsets) == len(face)
    return offsets


def dual_voltage(faces, ends, alpha):
    beta = [0]*len(alpha)
    for row in faces:
        for e,v in face_offsets(row, ends, alpha).items():
            beta[e] ^= v
    return beta


def voltage(word, alpha):
    out=0
    while word:
        bit=word & -word
        out ^= alpha[bit.bit_length()-1]
        word ^= bit
    return out


def cycle_spectrum(checks, n, bound):
    data=[]
    for key,other in (('X','Z'),('Z','X')):
        ends, adj = graph(checks[key], n)
        assert connected(adj)
        boundaries = {sum(1<<e for e in row) for row in checks[other]}
        pair_disks = {u^v for u,v in combinations(boundaries,2) if (u&v).bit_count()==1}
        span=echelon(boundaries)
        short = []
        stats = Counter()
        for word in cycles(adj,bound):
            label=reduce(word,span)
            tag='nontrivial' if label else 'one-face' if word in boundaries else 'two-face' if word in pair_disks else 'unclassified'
            stats[word.bit_count(),tag]+=1
            if label: short.append((word,label))
        data.append(short)
        print(key, dict(sorted(stats.items())))
        assert not any(tag == 'unclassified' for _,tag in stats)
    return data


def main():
    root=Path(__file__).parent
    base=json.loads((root/'base.json').read_text())['checks']
    n=330
    ends,_=graph(base['X'],n)
    params=json.loads((root/'voltages.json').read_text())
    spectra=cycle_spectrum(base,n,9)
    for key,value in params.items():
        alpha=value['edge_voltages']
        beta=dual_voltage(base['Z'],ends,alpha)
        seen=defaultdict(Counter)
        for short, labels in zip(spectra,(alpha,beta)):
            for word,_ in short:
                seen[word.bit_count()][voltage(word,labels)]+=1
        print('degree',key)
        for d, counts in sorted(seen.items()):
            print(d,counts)
        for d in (7,8,9,10):
            print('target',d,'bad',sum(seen[w][0] for w in seen if w<d),'nonzero labels used',len(set().union(*[set(c) for w,c in seen.items() if w<d])-{0}))

if __name__=='__main__': main()
