from collections import Counter
from functools import reduce
from itertools import combinations, product
from math import gcd, prod


def valuation(value, prime, cap):
    if value == 0:
        return cap
    v = 0
    while v < cap and value % prime == 0:
        value //= prime
        v += 1
    return v


def path_forms(bits):
    dim = len(bits) + 1
    standard = [tuple(int(i == j) for i in range(dim)) for j in range(dim)]
    forms = standard + [standard[0], standard[-1], standard[-1]]
    for j, bit in enumerate(bits, 1):
        D = 2 if bit == 0 else 6
        for coefficient in (-D, 5 - D):
            forms.append(tuple(int(i == j) + coefficient * int(i == j-1) for i in range(dim)))
    return forms


def diagonal_profile(forms, p, h):
    m = p**h
    dimension = len(forms[0])
    counter = Counter()
    for x in product(range(m), repeat=dimension):
        values = [sum(a*b for a, b in zip(form, x)) % m for form in forms]
        counter[tuple(sorted(valuation(z, p, h) for z in values))] += 1
    return counter


def smith_mod(matrix, p, h):
    m = p**h
    row_count = len(matrix)
    col_count = len(matrix[0])
    limit = min(row_count, col_count)
    matrix = [[value % m for value in row] for row in matrix]
    answer = []
    for s in range(limit):
        pivot = (h, s, s)
        for i in range(s, row_count):
            for j in range(s, col_count):
                v = valuation(matrix[i][j], p, h)
                if v < pivot[0]:
                    pivot = v, i, j
                if v == 0:
                    break
            if pivot[0] == 0:
                break
        v, i, j = pivot
        if v == h:
            answer.extend([h] * (limit-s))
            break
        matrix[s], matrix[i] = matrix[i], matrix[s]
        for row in matrix:
            row[s], row[j] = row[j], row[s]
        scale = p**v
        inverse = pow(matrix[s][s]//scale, -1, m)
        matrix[s] = [(value * inverse) % m for value in matrix[s]]
        for i in range(s+1, row_count):
            factor = matrix[i][s] // scale
            for j in range(s+1, col_count):
                matrix[i][j] = (matrix[i][j] - factor * matrix[s][j]) % m
            matrix[i][s] = 0
        answer.append(v)
    return tuple(answer)


def weighted_profile(forms, p, h):
    powers = [p**i for i in range(h+1)]
    multiplicities = [p**(h-i) - p**(h-i-1) for i in range(h)] + [1]
    counter = Counter()
    for weights in product(range(h+1), repeat=len(forms)):
        coefficient_matrix = [[x*powers[w] for x in row] for w, row in zip(weights, forms)]
        counter[smith_mod(coefficient_matrix, p, h)] += prod(multiplicities[w] for w in weights)
    return counter


def check_paths():
    local_controls = 0
    diagonal_controls = [(1, p, h) for p in (2,3,5,7) for h in (1,2)]
    diagonal_controls += [(2,p,h) for p,h in [(2,2),(3,2),(5,1),(7,1)]] + [(3,5,1)]
    for k, p, h in diagonal_controls:
        cases = list(product((0,1), repeat=k))
        base = diagonal_profile(path_forms(cases[0]), p, h)
        assert sum(base.values()) == (p**h)**(k+1)
        for bits in cases[1:]:
            assert diagonal_profile(path_forms(bits), p, h) == base, (bits,p,h)
            local_controls += 1

    weighted_controls = [(1,p,h) for p in (2,3,5,7) for h in (1,2)]
    weighted_controls += [(2,2,1),(2,3,1),(3,2,1)]
    for k,p,h in weighted_controls:
        cases = list(product((0,1), repeat=k))
        base = weighted_profile(path_forms(cases[0]), p, h)
        assert sum(base.values()) == (p**h)**(3*k+4)
        for bits in cases[1:]:
            assert weighted_profile(path_forms(bits), p, h) == base, (bits,p,h)
            local_controls += 1
    return local_controls


def check_quartets():
    for t in range(1, 501):
        a,b,c = t+1,t*(2*t+1),2*t*t+2*t+1
        d,e,f = t,c,(t+1)*(2*t+1)
        assert (a+b,d+e) == (c,f)
        assert (gcd(a,b),gcd(d,e)) == (1,1)
        assert a*b*c == d*e*f
        assert c < f
        if t <= 4:
            for p,h in product((2,3,5,7), (1,2)):
                forms1 = [(0,1),(1,0),(1,-1),(a,-c)]
                forms2 = [(0,1),(1,0),(1,-1),(d,-f)]
                prof1 = diagonal_profile(forms1,p,h)
                prof2 = diagonal_profile(forms2,p,h)
                assert prof1 == prof2
                depth = max(out[-2]-out[0] for out in prof1)
                assert depth == valuation(abs(a*b*c),p,h)


if __name__ == '__main__':
    count = check_paths()
    check_quartets()
    print(f'{count} exact path profile comparisons with finite Smith pivots.')
    print('500 primitive product-collision checks and 32 exact quartet profile checks.')
