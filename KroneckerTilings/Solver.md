# Finding the starting tables

Save the block below as roots.py and run it with Python 3.11 or later. It uses only the standard library. The function solve takes a triple of partitions written as tuples of positive parts. It returns starting tables for the specified shape in one complete tiling of the restricted universe in [Section 1](Tilings.md). The number returned by taking the length of this list is the coefficient.

The program orders decreasing contents lexicographically from largest to smallest, retaining those dominating the target. At each step, match the places required by previously chosen roots to distinct allowed outputs. All remaining outputs of that content are forced to start new tiles. This gives an alternative deterministic order of search. It can select different roots from a search in cell-count order.

If a later content cannot be filled, the program tries other sets of matched outputs. These are obtained by exchanges along alternating paths. To see completeness, compare the current matching of all places to any desired one. Their symmetric difference consists of cycles and paths whose ends are outputs, since every place is matched by both. The cycles leave the output set unchanged. Each path exchanges a used output for a fresh one. A breadth-first search from the fresh end finds a path to the used end. Any such path suffices since future steps depend only on the selected set. Each exchange towards the desired set reduces their disagreement, so the traversal reaches every attainable set.

For the example the two roots, displayed with letters starting at one, are

~~~text
111 123 132 211 211
113 122 131 211 211
~~~

The counts agreed with character calculations on all 225 ordered triples of positive sizes through five with at most three rows per partition. This is an illustration for small inputs. The enumeration of permutations and the search across contents can both be expensive.

~~~python
"""Positive rule for partitions given as tuples, for small examples."""
from itertools import product, permutations
from functools import lru_cache

def shapes(t):
    # Partitions dominating t, in descending order.
    def visit(prefix, remaining):
        k = len(prefix)
        if not remaining:
            yield prefix
            return
        if k == len(t):
            return
        for j in range(min(prefix[-1], remaining) if prefix else remaining, 0, -1):
            if sum(prefix) + j < sum(t[:k+1]):
                break
            yield from visit(prefix + (j,), remaining-j)
    yield from visit((), sum(t))

@lru_cache(None)
def tables(t):
    rem = list(map(list,t))
    def gen(v):
        if len(v) == sum(t[0]):
            yield v
            return
        for cell in product(*(range(len(s)) for s in t)):
            if v and cell < v[-1]:
                continue
            if any(not a[i] for a,i in zip(rem,cell)):
                continue
            for a,i in zip(rem,cell):
                a[i] -= 1
            yield from gen(v+(cell,))
            for a,i in zip(rem,cell):
                a[i] += 1
    return tuple(gen(()))

@lru_cache(None)
def ssyt(s,t):
    out = []
    def visit(rows, counts):
        if len(rows)==len(s):
            out.append(rows)
            return
        def row(r):
            if len(r)==s[len(rows)]:
                visit(rows+(r,),counts)
                return
            for i,c in enumerate(counts):
                if not c or (r and r[-1]>i) or (rows and rows[-1][len(r)]>=i):
                    continue
                counts[i] -= 1
                row(r+(i,))
                counts[i] += 1
        row(())
    visit((),list(t))
    return out

def changes(table,axis,rows):
    for r in product(*(set(permutations(row)) for row in rows)):
        v = list(map(iter,r))
        yield tuple(next(v[cell[axis]]) for cell in table)

def options(table,slot):
    return {tuple(sorted(zip(*z))) for z in product(*(
        changes(table,i,rows) for i,rows in enumerate(slot)))}

def solve(target):
    assert len(target)==3 and len(set(map(sum,target)))==1
    assert all(tuple(sorted(t,reverse=True))==t and all(i>0 for i in t) for t in target)
    if not sum(target[0]):
        return [()]
    weights = list(product(*(shapes(t) for t in target)))
    roots = {}
    def choices(t):
        tasks = []
        for s in roots:
            for slot in product(*(ssyt(u,v) for u,v in zip(s,t))):
                tasks.extend(sorted(options(x,slot)) for x in roots[s])
        tasks.sort(key=len)
        # Match each earlier place to an output by an alternating path.
        match = {}
        for start in range(len(tasks)):
            queue = [start]
            prev = {start:None}
            end = None
            for i in queue:
                for y in tasks[i]:
                    if y not in match:
                        end = (i,y)
                        break
                    j = match[y]
                    if j not in prev:
                        prev[j] = (i,y)
                        queue.append(j)
                if end is not None:
                    break
            if end is None:
                return
            while end is not None:
                i,y = end
                match[y] = i
                end = prev[i]
        # Exchange a used and an unused output along an alternating path.
        adj = {}
        for i,row in enumerate(tasks):
            for y in row:
                adj.setdefault(y,[]).append(i)
        stack = [match]
        seen = {frozenset(match)}
        while stack:
            m = stack.pop()
            out = [y for y in tables(t) if y not in m]
            yield out
            partner = {i:y for y,i in m.items()}
            for v in out:
                queue = [v]
                parent = {v:None}
                for z in queue:
                    for i in adj.get(z,()):
                        u = partner[i]
                        if u in parent:
                            continue
                        parent[u] = z
                        queue.append(u)
                        key = frozenset(m).difference([u]).union([v])
                        if key in seen:
                            continue
                        seen.add(key)
                        new = m.copy()
                        del new[u]
                        while parent[u] is not None:
                            new[parent[u]] = m[u]
                            u = parent[u]
                        assert set(new)==key and set(new.values())==set(range(len(tasks)))
                        stack.append(new)

    stack = [choices(weights[0])]
    while stack:
        t = weights[len(stack)-1]
        out = next(stack[-1],None)
        if out is None:
            stack.pop()
            if stack:
                del roots[weights[len(stack)-1]]
        elif t==target:
            return out
        else:
            roots[t] = out
            stack.append(choices(weights[len(stack)]))
    raise AssertionError('No complete tiling found')

if __name__=='__main__':
    roots = solve(((3,2),(3,1,1),(3,1,1)))
    print(len(roots))
    for x in roots:
        print(' '.join(''.join(str(i+1) for i in v) for v in x))

~~~
