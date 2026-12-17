"""Cycle enumeration, independent tree tests, and explicit pentagon lifts."""
from itertools import permutations,combinations
import random
import unittest
import line


def family(t):
    links = [[10*i,10*i+5] for i in range(t)]
    for i in range(t):
        x,y = i*10, ((i-1)%t)*10
        links.extend([[x+4,y+2],[y+3,x+6],[x+9,y+7],[y+8,x+1]])
    return dict(matching=links,active=list(range(t,len(links))))


def full(match):
    return match+[[x,5*(x//5)+(x+1)%5] for x in range(2*len(match))]


def enumerate_cycles(match):
    edges = full(match)
    adj = [[] for _ in range(2*len(match))]
    for x,y in edges:
        adj[x].append(y)
        adj[y].append(x)
    stats = {}
    def walk(path):
        for x in adj[path[-1]]:
            if x == path[0] and len(path)>=3 and path[1]<path[-1]:
                if all(a in path or b in path for a,b in edges):
                    used = {frozenset([a,b]) for a,b in zip(path,path[1:]+[path[0]])}
                    ids = tuple(i for i,e in enumerate(match) if frozenset(e) in used)
                    stats.setdefault(ids,[]).append(len(path))
            elif x > path[0] and x not in path:
                walk(path+[x])
    for x in range(len(adj)):
        walk([x])
    return stats


def tree_count(n, edges):
    count = 0
    for terms in combinations(edges,n-1):
        if len({z for x,y,z in terms}) != n-1:
            continue
        seen = {0}
        for _ in range(n):
            for x,y,z in terms:
                if x in seen or y in seen:
                    seen.update((x,y))
        count += len(seen)==n
    return count


class LineTests(unittest.TestCase):
    def line_check(self,match,out):
        result = out["line_cycle"]
        self.assertCountEqual(list(map(frozenset,result)),list(map(frozenset,full(match))))
        self.assertTrue(all(set(a)&set(b) for a,b in zip(result,result[1:]+result[:1])))

    def test_pairs(self):
        for p in permutations(range(5)):
            match = [[i,5+p[i]] for i in range(5)]
            stats = enumerate_cycles(match)
            for size in [2,4]:
                for ids in combinations(range(5),size):
                    out = line.solve(dict(matching=match,active=list(ids),count=True))
                    self.assertEqual(out["answer"],ids in stats)
                    if out["answer"]:
                        self.line_check(match,out)
                        self.assertEqual(len(out["cycle"]),max(stats[ids]))
                        self.assertEqual(out["count"],stats[ids].count(max(stats[ids])))
            out = line.solve(dict(matching=match,count=True))
            sizes = sum(stats.values(),[])
            self.assertEqual(len(out["cycle"]),max(sizes))
            self.assertEqual(out["count"],sizes.count(max(sizes)))

    def test_family(self):
        for t in range(3,10):
            data = family(t)
            out = line.solve(dict(**data,count=True))
            self.line_check(data["matching"],out)
            self.assertEqual(out["count"],t*2**(t-1))
            self.assertEqual(len(out["cycle"]),9*t+1)

    def test_rotations(self):
        rng = random.Random(1478)
        for t in range(4,12):
            for _ in range(12):
                data = family(t)
                perm = [5*i+j for i in range(2*t) for j in rng.sample(range(5),5)]
                match = [[perm[x],perm[y]] for x,y in data["matching"]]
                out = line.solve(dict(matching=match,active=data["active"]))
                self.assertTrue(out["answer"])
                self.line_check(match,out)

    def test_forests(self):
        rng = random.Random(478)
        for n in range(2,7):
            for _ in range(40):
                edges = [(rng.randrange(n),rng.randrange(n),i//2) for i in range(10)]
                count = tree_count(n,edges)
                self.assertEqual(count,line.count_trees(n,edges))
                selected,cut = line.rainbow(n,edges)
                if cut is None:
                    self.assertTrue(count)
                    self.assertEqual(tree_count(n,[edges[i] for i in selected]),1)
                else:
                    self.assertFalse(count)
                    self.assertLess(len({z for x,y,z in edges if cut[x]!=cut[y]}),
                                    len(set(cut))-1)

    def test_invalid(self):
        for data in [dict(matching=[[0,0]]*5), dict(matching=[[i,5+i] for i in range(5)],active=[])]:
            with self.assertRaises(ValueError):
                line.solve(data)


if __name__ == "__main__":
    unittest.main()

