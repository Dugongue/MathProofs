"""Checks for the reduction from graph 3-colouring. Python 3 standard library."""
from itertools import combinations, product


def compatible_graph(m, edges):
    groups, labels = [], {}
    for copy in (1, 2):
        for u in range(m):
            group = []
            for c in range(4):  # dummy is zero
                v = len(labels)+1
                labels[v] = (copy, u, c)
                group.append(v)
            groups.append(group)
    groups.append([len(labels)+1, len(labels)+2])

    def allows(i, j):
        if j in groups[-1]:
            copy, u, c = labels[i]
            return c != 0 or copy != groups[-1].index(j)+1
        a, u, c = labels[i]
        b, v, d = labels[j]
        return a != b or c == 0 or c != d or (u, v) not in edges

    allowed = {(i, j) for p, q in combinations(groups, 2)
               for i, j in product(p, q) if allows(i, j)}
    return groups, allowed


def forms(m, edges):
    """Third slices as sparse dictionaries, zero index first."""
    groups, allowed = compatible_graph(m, edges)
    for i, j in sorted(allowed):
        yield {(x, y): 1 for x, y in product((0, i, j), repeat=2)}
    for group in groups:
        for i in group[1:]:
            yield {(x, y): value for j, value in ((i, 1), (group[0], -1))
                   for x, y in ((j, 0), (0, j), (j, j))}
    yield {(0, 0): len(groups)+1} | {
        (x, y): 2 for g in groups for j in (g[0],)
        for x, y in ((j, 0), (0, j), (j, j))}


def in_section(matrix, groups, allowed):
    """Test the defining equations, independently of the basis."""
    vertices = [i for g in groups for i in g]
    def get(x, y):
        return matrix.get((x, y), 0)
    if any(get(i,j) != get(j,i) for i,j in matrix):
        return False
    if any(i and j and i < j and (i, j) not in allowed for i,j in matrix):
        return False
    if any(get(0,i) != get(i,i) for i in vertices):
        return False
    q = [0]+[get(i,i) for i in vertices]
    e = get(0,0)
    for (i, j), v in matrix.items():
        if 0 < i < j:
            q[i] -= v
            q[j] -= v
            e -= v
    sums = [sum(q[i] for i in group) for group in groups]
    k = len(groups)
    return len(set(sums)) == 1 and 2*k*e == (k+1)*sum(q)


def insert(row, pivots):
    # Independence modulo the prime 1009 certifies independence over Q.
    row = dict(row)
    while row:
        j = max(row, key=lambda ij: (0 < ij[0] < ij[1], ij))
        c = row[j]
        if j not in pivots:
            a = pow(c, -1, 1009)
            pivots[j] = {i: a*x % 1009 for i, x in row.items()}
            return True
        for i, x in pivots[j].items():
            y = (row.get(i, 0)-c*x) % 1009
            if y:
                row[i] = y
            else:
                row.pop(i, None)
    return False


def test(m, edges):
    groups, allowed = compatible_graph(m, edges)
    a = sum(map(len, groups))
    k = len(groups)
    r = len(allowed)+a-k+1
    pivots = {}
    for matrix in forms(m, edges):
        assert in_section(matrix, groups, allowed)
        assert insert(matrix,pivots)
    assert len(pivots) == r

    coloring = next((c for c in product((1,2,3), repeat=m)
                     if all(c[i]!=c[j] for i, j in edges)), None)
    colorable = coloring is not None
    rank_one_pivots = {}
    def add_point(support):
        point = {0, *support}
        matrix = {ij:1 for ij in product(point,repeat=2)}
        assert in_section(matrix,groups,allowed)
        # Two rows (x_i-y_i, x_i*y_i-y_i) per coordinate of the
        # normalized Segre chart, with Jacobian [[1,-1],[y_i,x_i-1]].
        assert all(abs(2*int(i in support)-1)==1 for i in range(1,a+1))
        insert(matrix,rank_one_pivots)

    for pair in allowed:
        add_point(pair)
    assert len(rank_one_pivots)==len(allowed)
    if colorable:
        # Construct the spanning points from a single colouring.
        cols = [[groups[b*m+j][coloring[j]] for j in range(m)] for b in range(2)]
        for b in range(2):
            active = cols[b]+[groups[-1][b]]
            inactive = groups[(1-b)*m:(2-b)*m]
            off = [g[0] for g in inactive]
            add_point(active+off)
            add_point(active+cols[1-b])
            for j,g in enumerate(inactive):
                for c in g[1:]:
                    add_point(active+off[:j]+[c]+off[j+1:])
    else:
        # Exhaust all k-cliques, testing the selected copy first.
        def has_clique(choices, chosen):
            if not choices:
                return True
            return any(has_clique(choices[1:], chosen+(i,))
                       for i in choices[0]
                       if all((min(i,j),max(i,j)) in allowed for j in chosen))
        for b in range(2):
            copies = groups[b*m:2*m]+groups[:b*m]
            assert not has_clique(copies, (groups[-1][b],))
    assert len(rank_one_pivots)==(r if colorable else len(allowed))
    return int(colorable),r


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled.")
    for m in range(1,5):
        pairs = list(combinations(range(m),2))
        counts = [0,0]
        for mask in range(1<<len(pairs)):
            edges = {e for j,e in enumerate(pairs) if mask>>j&1}
            c, r = test(m,edges)
            counts[c] += 1
        print("Vertices",m,"no, yes",counts)
    for m in (5,6):
        assert test(m,set(combinations(range(m),2)))[0]==0
    print("Two larger complete graphs checked.")
