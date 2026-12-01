"""Finite-field verification of matching evaluation. Python standard library."""
from itertools import product
from random import Random


from linear3 import combine, det, elimination, eye, flatten, inverse, multiply, null, square


def random_matrix(n, sign, rng):
    while True:
        matrix = [[rng.randrange(3) for _ in range(n)] for _ in range(n)]
        if det(matrix) == sign:
            return matrix


def matching_space(slices, alternating=False):
    n, y = len(slices[0][0]), len(slices[0])
    rows = []
    for matrix in slices:
        for i in range(n):
            for j in range(i if alternating else i+1, n):
                row = [0]*(n*y)
                for t in range(y):
                    row[t*n+i] = (row[t*n+i]+matrix[t][j]) % 3
                    row[t*n+j] = (row[t*n+j]+(1 if alternating else -1)*matrix[t][i]) % 3
                rows.append(row)
    return [[v[i*n:(i+1)*n] for i in range(y)] for v in null(rows, y*n)]


def ordered_dimension(slices):
    n, y = len(slices[0][0]), len(slices[0])
    rows = []
    for matrix in slices:
        for i, j in product(range(y), range(n)):
            row = [0]*(n*n+y*y)
            for t in range(n):
                row[t*n+j] = matrix[i][t]
            for t in range(y):
                row[n*n+i*y+t] = -matrix[t][j] % 3
            rows.append(row)
    return n*n+y*y-len(elimination(rows, n*n+y*y)[1])


def symmetric_slots(n, d, full):
    out = []
    for a in range(d):
        for i in range(n):
            for j in range(i, n):
                if not full and j > i+1:
                    continue
                block = [[0]*n for _ in range(n*d)]
                block[a*n+i][j] = block[a*n+j][i] = 1
                out.append(block)
    return out


def measure(slices):
    n, y = len(slices[0][0]), len(slices[0])
    matches = matching_space(slices)
    columns = [col for m in matches for col in zip(*m)]
    assert len(columns) == y
    e = det(columns)
    assert e
    form_cols = []
    for block in slices:
        col = []
        for m in matches:
            form = multiply(list(zip(*m)), block)
            assert all(form[i][j] == form[j][i] for i,j in product(range(n),repeat=2))
            col.extend(form[i][j] for i in range(n) for j in range(i,n))
        form_cols.append(col)
    p = det(form_cols) if len(form_cols) == len(form_cols[0]) else None
    return e, p


def twist(slices, f, g, h):
    y, n = len(h), len(g)
    gi = inverse(g)
    matrices = [flatten(multiply(multiply(h, s), gi)) for s in slices]
    mixed = [combine(c, matrices) for c in zip(*inverse(f))]
    return [[v[t*n:(t+1)*n] for t in range(y)] for v in mixed]


def checks(full):
    rng = Random(406)
    src = symmetric_slots(4, 2, full)
    dims = (len(src), 4, 8)
    src = twist(src, *(random_matrix(n, s, rng) for n,s in zip(dims,(2,1,2))))
    assert ordered_dimension(src) == 1
    e, p = measure(src)
    for signs in product((1,2),repeat=3):
        target = twist(src, *(random_matrix(n,s,rng) for n,s in zip(dims,signs)))
        ee, pp = measure(target)
        assert e*ee % 3 == signs[2]
        if full:
            assert p*pp % 3 == signs[0]
        else:
            assert pp is None
    print(f"shape {dims}, scalar ordered algebra, eight mixed-basis sign twists passed")


def permuted(cube, order):
    n = len(cube)
    def entry(i,j,k):
        v = [0,0,0]
        for t,r in zip(order,(i,j,k)):
            v[t] = r
        return cube[v[0]][v[1]][v[2]]
    return [[[entry(i,j,k) for k in range(n)] for j in range(n)] for i in range(n)]


def projective_test(cube):
    # Rank colors of rational projective points, refined by their incident lines.
    n = len(cube)
    points = [p for p in product(range(3), repeat=n) if next((x for x in p if x),0)==1]
    def normalize(v):
        a = next(x for x in v if x)
        return tuple(a*x % 3 for x in v)
    point_id = {p:i for i,p in enumerate(points)}
    lines = set()
    for i,p in enumerate(points):
        for j in range(i):
            q = points[j]
            pair = [point_id[normalize([(x+t*y)%3 for x,y in zip(p,q)])] for t in (1,2)]
            lines.add(tuple(sorted([i,j]+pair)))
    lines = sorted(lines)
    incident = [[j for j,line in enumerate(lines) if i in line] for i in range(len(points))]
    colors = [len(elimination(square(combine(p,[flatten(s) for s in cube]), n),n)[1]) for p in points]
    for _ in range(len(points)):
        line_colors = [tuple(sorted(colors[i] for i in line)) for line in lines]
        keys = [(c,tuple(sorted(line_colors[j] for j in incident[i]))) for i,c in enumerate(colors)]
        lookup = {key:i for i,key in enumerate(sorted(set(keys)))}
        fresh = [lookup[key] for key in keys]
        if len(set(fresh)) == len(set(colors)):
            break
        colors = fresh
    return len(set(colors)),len(points)


def dense_control():
    from itertools import permutations
    for seed in range(32):
        rng = Random(seed)
        cube = [[[rng.randrange(3) for _ in range(4)] for _ in range(4)] for _ in range(4)]
        for order in permutations(range(3)):
            s = permuted(cube, order)
            if ordered_dimension(s) != 1 or matching_space(s) or matching_space(s,True):
                break
        else:
            distinct,total = projective_test(cube)
            if distinct == total:
                print(f"dense seed {seed}: all six matching tests of each symmetry type vanish; all {total} projective points distinguished")
                return
    raise AssertionError("missing reproducible dense control")




def cycle_control():
    s = 4
    edges = [(i,j) for i in range(s) for j in (i,(i+1)%s)]
    slices = []
    for i,j in edges:
        block = [[0]*s for _ in range(s)]
        block[i][j] = 1
        slices.append(block)
    rng = Random(15)
    slices = twist(slices,random_matrix(len(edges),2,rng),random_matrix(s,2,rng),random_matrix(s,1,rng))
    flats = [flatten(a) for a in slices]
    points = []
    for v in product(range(3), repeat=len(edges)):
        matrix = square(combine(v,flats),s)
        if len(elimination(matrix,s)[1]) <= 1:
            points.append(v)
    assert len(points) == 49 and len(elimination(points,len(edges))[1]) == len(edges)
    assert ordered_dimension(slices) == 1 and not matching_space(slices) and not matching_space(slices,True)
    print("mixed-basis eight-cycle: all 6561 vectors checked; 49 low-rank vectors span all eight labels")




def locus_control():
    from locus import recovered_points
    rng = Random(524)
    diagonal = [[[int(i == j == t) for j in range(4)] for i in range(4)] for t in range(4)]
    diagonal = twist(diagonal,*(random_matrix(4, s, rng) for s in (1,2,1)))
    points = recovered_points(diagonal,1,3)
    flat = [flatten(a) for a in diagonal]
    direct = [v for v in product(range(3),repeat=4)
              if len(elimination(square(combine(v,flat),4),4)[1]) <= 1]
    assert set(points) == set(direct) and len(points) == 9
    assert recovered_points(diagonal,2,3) is None
    s = 3
    small_cycle = []
    for i in range(s):
        for j in (i,(i+1)%s):
            matrix = [[0]*s for _ in range(s)]
            matrix[i][j] = 1
            small_cycle.append(matrix)
    small_cycle = twist(small_cycle,*(random_matrix(n,t,rng) for n,t in ((6,2),(3,1),(3,2))))
    points = recovered_points(small_cycle,1,5)
    flat = [flatten(a) for a in small_cycle]
    direct = [v for v in product(range(3),repeat=6)
              if len(elimination(square(combine(v,flat),3),3)[1]) <= 1]
    assert set(points) == set(direct) and len(points) == 37
    print("degree-certified extraction agrees with exhaustive mixed-basis controls (9 and 37 points); failed certificate correctly returned")



def field_control():
    # F27 = F3[t]/(t^3-t+1). Coefficients use the power basis.
    one = (1,0,0)
    z = (0,0,0)
    basis = list(map(tuple,eye(3)))

    def mul(a,b):
        c = [0]*5
        for i,j in product(range(3),repeat=2):
            c[i+j] += a[i]*b[j]
        for k in (4,3):
            c[k-2] += c[k]
            c[k-3] -= c[k]
        return tuple(x%3 for x in c[:3])

    def power(a,exponent):
        if exponent < 0:
            exponent %= 26
        value = one
        while exponent:
            if exponent % 2:
                value = mul(value,a)
            a = mul(a,a)
            exponent //= 2
        return value

    def linear(a,i,x):
        return mul(a,power(x,3**i))

    def sign(a,i):
        return det([linear(a,i,e) for e in basis])

    elems = [e for e in product(range(3),repeat=3) if e != z]
    assert all(power(a,26)==one for a in elems)
    root_sign = sign(one,1)
    trials = 0
    for i,j in product(range(3),repeat=2):
        source = (0,1)
        moved = [(e+j-i)%3 for e in source]
        target = sorted(moved)
        permutation = 1 if moved==target else 2
        for a,b in product(elems[:4],elems[::8]):
            cols = []
            for e in source:
                t = (e+j-i)%3
                scale = mul(b,power(a,-(3**t)))
                for x in basis:
                    vector = [z,z]
                    vector[target.index(t)] = linear(scale,j,x)
                    cols.append(list(vector[0]+vector[1]))
            na,nb = power(a,13)[0],power(b,13)[0]
            assert sign(a,i)==na*root_sign**i%3 and sign(b,j)==nb*root_sign**j%3
            assert det(cols)==permutation**3*(na*nb*root_sign**j)**2%3
            trials += 1
    print(f"field-coordinate block permutations and all three determinant formulas checked in {trials} comparisons")




def proper_field_control():
    n = 4
    vectors = [tuple((a // 3**j) % 3 for j in range(n)) for a in range(81)]
    def code(v):
        return sum((x%3)*3**j for j,x in enumerate(v))
    def product_code(a,b):
        coeff = [0]*7
        for i,j in product(range(n),repeat=2):
            coeff[i+j] += vectors[a][i]*vectors[b][j]
        # t^4 + t + 2
        for j in (6,5,4):
            coeff[j-3] -= coeff[j]
            coeff[j-4] -= 2*coeff[j]
        return code(coeff[:n])
    table = [[product_code(a,b) for b in range(81)] for a in range(81)]
    def powk(a,t):
        result = 1
        while t:
            if t%2:
                result = table[result][a]
            a = table[a][a]
            t //= 2
        return result
    assert all(powk(a,80) == 1 for a in range(1,81))
    units = [3**i for i in range(n)]
    maps = {(a,i):[list(vectors[table[a][powk(v,3**i)]]) for v in units]
            for a in range(1,81) for i in range(4)}
    signs = {key:det(matrix) for key,matrix in maps.items()}
    def coords(basis):
        return {code(combine(c,[vectors[a] for a in basis])):c
                for c in product(range(3),repeat=len(basis))}
    subfield = next(a for a in range(3,81) if powk(a,9)==a)
    rng = Random(39)
    for basis in ([1],[1,3],[1,subfield]):
        slices = [[list(col) for col in zip(*maps[key])] for key in
                  [(a,0) for a in units]+[(t,1) for t in basis]]
        m = len(slices)
        f,g,h = [random_matrix(k,s,rng) for k,s in ((m,2),(n,2),(n,1))]
        raw = twist(slices,f,g,h)
        assert ordered_dimension(raw)==1
        reversed_slices = [[[raw[u][v][x] for v in range(n)] for u in range(m)] for x in range(n)]
        matches = matching_space(reversed_slices)
        columns = [col for w in matches for col in zip(*w)]
        expected = list(zip(*f))[:n]
        assert len(matches)==n
        assert len(elimination(columns,m)[1])==len(elimination(columns+expected,m)[1])==n
        tb = [table[3][powk(t,3)] for t in basis]
        target = coords(tb)
        scalar_field = [a for a in range(81) if all(table[a][t] in target for t in tb)]
        e = {3:1,9:2,27:3,81:4}[len(scalar_field)]
        corrections = {(1,1,1),(1,2,2)}
        z = (pow(2,n//e+len(basis)//e,3),1,pow(2,n//e,3))
        corrections.update({tuple(a*b%3 for a,b in zip(c,z)) for c in list(corrections)})
        predicted, actual = set(),set()
        for i in range(n):
            base = [powk(t,3**i) for t in basis]
            good = [l for l in range(1,81) if all(table[l][t] in target for t in base)]
            for l in good:
                coef_sign = det([list(target[table[l][t]]) for t in base])
                for a in range(1,81):
                    b = table[l][powk(a,3)]
                    fsign = signs[table[l][powk(a,2)],i]*coef_sign%3
                    triple = (fsign,signs[a,i],signs[b,i])
                    actual.add(triple)
                    if a==1 and l==good[0]:
                        predicted.update(tuple(x*y%3 for x,y in zip(triple,c)) for c in corrections)
        assert actual==predicted
        # Left multiplication by the raw frame signs shifts all coset entries together.
        translated = {tuple(x*y%3 for x,y in zip(t,map(det,(f,g,h)))) for t in actual}
        assert len(translated)==len(predicted)
        print(f"F81: raw anchor recovered; coefficient dimension {len(basis)}, stabilizing field degree {e}, exact coset size {len(actual)}")


if __name__ == "__main__":
    checks(full=True)
    checks(full=False)
    dense_control()
    cycle_control()
    locus_control()
    field_control()
    proper_field_control()
