"""Exact controls for chart separation and signed shared quantization."""
from fractions import Fraction as Q
from itertools import permutations, product


def quantize_pair(left, right, h, eta):
    lo, hi = h/4, 3*h/4
    marks = {lo, hi}
    for matrix in (left, right):
        for row in matrix:
            for value in row:
                residue = abs(value) % h
                marks.update(x for x in (residue-4*eta, residue+4*eta) if lo < x < hi)
    marks = sorted(marks)
    theta = next((a+b)/2 for a,b in zip(marks,marks[1:])
                 if all(min((abs(x)-(a+b)/2) % h, ((a+b)/2-abs(x)) % h) > 4*eta
                        for matrix in (left,right) for row in matrix for x in row))

    def bins(matrix):
        return [[(1 if x >= 0 else -1)*max(0, 1+(abs(x)-theta)//h)
                 for x in row] for row in matrix]
    return bins(left), bins(right)


def signed(matrix, pi, flips):
    return [[flips[i]*flips[j]*matrix[pi[i]][pi[j]] for j in range(len(pi))]
            for i in range(len(pi))]


def phase(d, r, c):
    return [[r[i]*c[j]*x for j,x in enumerate(row)] for i,row in enumerate(d)]


def matching_rows(a,b):
    return a[0][0]*a[1][1]*b[0][1]*b[1][0] == a[0][1]*a[1][0]*b[0][0]*b[1][1]


if __name__ == "__main__":
    h = Q(1,1024)
    eta = h/10000
    p = [[Q((i+1)*(j+1),30) for j in range(4)] for i in range(4)]
    assert all(sum(p[i][k]*p[k][j] for k in range(4)) == p[i][j]
               for i,j in product(range(4),repeat=2))
    count = 0
    for pi in permutations(range(4)):
        for flips in product((1,-1),repeat=4):
            changed = signed(p,pi,flips)
            noisy_p = [[x+(-1)**(i+j)*eta for j,x in enumerate(row)] for i,row in enumerate(p)]
            noisy_c = [[x-(-1)**i*eta for x in row] for i,row in enumerate(changed)]
            qp,qc = quantize_pair(noisy_p,noisy_c,h,eta)
            assert signed(qp,pi,flips) == qc
            count += 1

    a = [[Q(1,7),Q(5,11)],[Q(-8,13),Q(2,5)]]
    b = phase(a,[Q(1,19),Q(7,17)],[Q(12,7),Q(4,11)])
    assert matching_rows(a,b)
    b[1][1] += Q(1,2**92)
    assert not matching_rows(a,b)
    print(f"{count} signed-permutation roundings passed with independent rational errors.")
    print("A rational chart gauge and a perturbation by 2^-92 were distinguished exactly.")
