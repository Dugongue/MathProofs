"""Exact small controls for the triangular reduction over F3 (standard library)."""
from itertools import product


def units(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def multiply(a, b):
    return [[sum(x*y for x, y in zip(row, col)) % 3 for col in zip(*b)] for row in a]


def rank_and_det(rows):
    a = [list(row) for row in rows]
    height, width = len(a), len(a[0])
    i, scale = 0, 1
    for j in range(width):
        k = next((k for k in range(i, height) if a[k][j] % 3), None)
        if k is None:
            continue
        if k != i:
            a[k], a[i] = a[i], a[k]
            scale = -scale
        pivot = a[i][j] % 3
        scale = scale * pivot % 3
        for k in range(i+1, height):
            c = a[k][j] * pivot % 3
            if c:
                a[k] = [(x-c*y) % 3 for x, y in zip(a[k], a[i])]
        i += 1
        if i == height:
            break
    return i, scale if i == height == width else 0


def left_right(a, side):
    vectors = []
    for u in units(4):
        e = [u[:2], u[2:]]
        result = multiply(a, e) if side == "left" else multiply(e, a)
        vectors.append(result[0]+result[1])
    return [list(row) for row in zip(*vectors)]


def zeros(h, w):
    return [[0]*w for _ in range(h)]


def pad(slices):
    y, x = len(slices[0]), len(slices[0][0])
    result = []
    for s in slices:
        result.append([row+[0]*4 for row in s] + zeros(4, x+4))
    for i, j in product(range(y), range(4)):
        block = zeros(y+4, x+4)
        block[i][x+j] = 1
        result.append(block)
    for e in units(4):
        marker = left_right([e[:2], e[2:]], "left")
        result.append(zeros(y, x+4) + [[0]*x+row for row in marker])
    return result


def end_dimension(slices):
    y, x = len(slices[0]), len(slices[0][0])
    n = x*x+y*y
    eqs = []
    for s in slices:
        for i, j in product(range(y), range(x)):
            row = [0]*n
            for k in range(x):
                row[k*x+j] = s[i][k]
            for k in range(y):
                row[x*x+i*y+k] = -s[k][j] % 3
            eqs.append(row)
    return n-rank_and_det(eqs)[0]


def evaluation_rank(slices, v):
    rows = [[sum(a*b for a, b in zip(row, v)) % 3 for row in s] for s in slices]
    return rank_and_det(rows)[0]


def check_input(slices, prior_dim):
    y, x = len(slices[0]), len(slices[0][0])
    padded = pad(slices)
    assert end_dimension(slices) == prior_dim and end_dimension(padded) == 1
    for v in product(range(3), repeat=x+4):
        assert (evaluation_rank(padded, v) <= y) == (not any(v[x:]))
    print(f"ordered dimension {prior_dim} to 1; all {3**(x+4)} evaluation points checked")


def check_reflections():
    source = pad([[[1]]])
    for f, g, h in product((1, 2), repeat=3):
        target = pad([[[h*g*f % 3]]])
        labels = [f] + [h]*4 + [1]*4
        inputs, outputs = [g]+[1]*4, [h]+[1]*4
        assert rank_and_det([[a*e for e in row] for a,row in zip(labels,units(9))])[1] == f
        for k, (a, b) in enumerate(zip(source, target)):
            for i, j in product(range(5), repeat=2):
                assert (outputs[i]*a[i][j] - labels[k]*b[i][j]*inputs[j]) % 3 == 0
    output_reflected = [[[(2 if i == 0 else 1)*v % 3 for v in row]
                          for i, row in enumerate(s)] for s in source]
    assert end_dimension(output_reflected) == 1
    print("all eight scalar transporter sign triples lift; reflected algebra is scalar")


if __name__ == "__main__":
    for e in product(range(3), repeat=4):
        a = [e[:2], e[2:]]
        if rank_and_det(a)[1]:
            assert rank_and_det(left_right(a, "left"))[1] == 1
            assert rank_and_det(left_right(a, "right"))[1] == 1
    check_input([[[1]]], 1)
    check_input([[[1,0],[0,0]], [[0,0],[0,1]]], 2)
    check_input([[[1,0]], [[0,1]]], 1)
    check_reflections()
