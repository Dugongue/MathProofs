"""Replay weighted and compatible parents for real affine-net measurements."""
from fractions import Fraction
from itertools import product
from json import dumps


def field_mul(a, b, q):
    out = 0
    reduction = {2: 0b11, 4: 0b111}[q]
    while b:
        if b & 1:
            out ^= a
        b >>= 1
        a <<= 1
        if a & q:
            a ^= reduction
    return out


def affine_bases(q, k):
    bases = []
    for slope in range(k):
        lines = [tuple((coordinate * q + (field_mul(slope, coordinate, q) ^ offset)
                        if slope < q else offset * q + coordinate)
                       for coordinate in range(q)) for offset in range(q)]
        opts = []
        at_point = [None] * (q * q)
        for index, line in enumerate(lines):
            for p in line:
                at_point[p] = index
            columns = []
            for label in range(q):
                vector = [0] * (q * q)
                for coord, p in enumerate(line):
                    vector[p] = (-1) ** ((coord & label).bit_count() & 1)
                columns.append(tuple(vector))
            opts.append(tuple(columns))
        bases.append((tuple(lines), tuple(opts), tuple(at_point)))
    return bases


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def outer(x):
    return tuple(a * b for a in x for b in x)


def add(sum_vec, inc):
    for j, val in enumerate(inc):
        sum_vec[j] += val


def certify_parents(q, c, include_noise):
    k, d = len(c), q * q
    bases = affine_bases(q, k)
    all_outcomes = [columns for _, opts, _ in bases for line in opts for columns in line]
    for s in range(k):
        for a, v in enumerate(all_outcomes[s*d:(s+1)*d]):
            for t in range(k):
                for b, w in enumerate(all_outcomes[t*d:(t+1)*d]):
                    mult = dot(v, w)
                    assert (mult == (q if a == b else 0)) if s == t else (abs(mult) == 1)

    zeros = lambda: [0] * (d * d)
    top_rows = {(s, L, a): zeros() for s in range(k)
                for L in range(q) for a in range(q)}
    kernel_rows = {key: zeros() for key in top_rows} if include_noise else None
    topsum = zeros()
    kernelsum = zeros()
    H = (q - 1) * sum(x*x for x in c) + sum(c)**2
    h = (q + k - 1) * (q - 1)
    r = k - 1
    lam = 1 + Fraction(r, q)
    # Choose exact support weights making the prescribed coefficients an
    # eigenvector with eigenvalue 1 on every concurrent tuple.
    y = [(q - 1) * coefficient + sum(c) for coefficient in c]
    weights = [Fraction(q * coefficient, g) for coefficient, g in zip(c, y)]
    assert sum(w * Fraction(g*g, q*H) for w, g in zip(weights, y)) == 1

    count = 0
    for p in range(d):
        Ls = [item[2][p] for item in bases]
        for labels in product(range(q), repeat=k):
            selected = [item[1][L][a] for item, L, a in zip(bases, Ls, labels)]
            gauged = [tuple(vec[p]*value for value in vec) for vec in selected]
            wv = tuple(sum(coefficient * v[j] for coefficient, v in zip(c, gauged))
                       for j in range(d))
            assert dot(wv, wv) == H
            assert [dot(v, wv) for v in gauged] == y
            assert all(weights[s] * dot(v, wv) == q*c[s] for s, v in enumerate(gauged))
            proj = outer(wv)
            add(topsum, proj)
            for s, (L, a) in enumerate(zip(Ls, labels)):
                add(top_rows[s, L, a], proj)
            if include_noise:
                assert all(coefficient == 1 for coefficient in c)
                zv = tuple((q+r)*(j == p)-wv[j] for j in range(d))
                assert dot(zv, zv) == h and all(dot(v, zv) == 0 for v in gauged)
                ker = outer(zv)
                add(kernelsum, ker)
                for s, (L, a) in enumerate(zip(Ls, labels)):
                    add(kernel_rows[s, L, a], ker)
            count += 1

    for i in range(d):
        for j in range(d):
            assert topsum[i*d+j] == (i == j)*H*q**k
            if include_noise:
                assert kernelsum[i*d+j] == (i == j)*h*q**k
    for (s, L, a), entries in top_rows.items():
        line = set(bases[s][0][L])
        vector = bases[s][1][L][a]
        B = sum(c)-c[s]
        Q = sum(x*x for j, x in enumerate(c) if j != s)
        for i in range(d):
            for j in range(d):
                unit = int(i == j)
                diag = int(i == j and i in line)
                P = Fraction(vector[i]*vector[j],q)
                expected = ((c[s]**2+Fraction(2*c[s]*B,q))*P
                            +Fraction(Q,q*q)*unit+Fraction(B*B-Q,q*q)*diag)
                assert Fraction(entries[i*d+j], q**k*H) == expected*q/H
                if include_noise:
                    K = (diag-P)/(lam*(q-1)) + r*(unit-diag)/(q*q*lam*(q-1))
                    O = Fraction(unit-diag,q*(q-1))
                    N = Fraction(r,q)*K+(1-Fraction(r,q))*O
                    assert Fraction(kernel_rows[s,L,a][i*d+j],q**k*h) == K
                    assert Fraction(entries[i*d+j], q**k*H) == lam/k*P+(1-lam/k)*N
                    mix = lam/(q+1)
                    complement = (unit-P)/(d-1)
                    assert mix*K+(1-mix)*O == complement
                    small = Fraction(1,2*d)
                    keep_noise = (d-1)*small/(1-small)
                    processed = keep_noise*complement+(1-keep_noise)*Fraction(unit,d)
                    assert small*P+(1-small)*processed == Fraction(unit,d)
    return count


def certify_tomography(q):
    basis = affine_bases(q, 2)
    first, second = [[vec for line in B[1] for vec in line] for B in basis]
    d = q * q
    U_signed = [[dot(x, y) for y in second] for x in first]
    assert all(abs(x) == 1 for row in U_signed for x in row)
    assert all(dot(x, y) == d*(i == j) for i,x in enumerate(U_signed)
               for j,y in enumerate(U_signed))
    masks = list(range(d))  # Identity plus simplex-code coordinates.
    distances = [sum(((i^j)&mask).bit_count() & 1 for mask in masks)
                 for i in range(d) for j in range(i)]
    assert all(d//4 <= dist <= 3*d//4 for dist in distances)
    cases = 0
    for pattern in range(6):
        real = [[(3*min(i,j)+7*max(i,j)+pattern)%11-5
                 for j in range(d)] for i in range(d)]
        imag = [[((i<j)-(i>j))*((2*min(i,j)+5*max(i,j)+pattern)%9-4)
                 for j in range(d)] for i in range(d)]
        energy = sum(x*x+y*y for row, sec in zip(real, imag) for x,y in zip(row, sec))
        measured = 0
        for mask in masks:
            bit = [(i&mask).bit_count() & 1 for i in range(d)]
            phased = [[(real[i][j] if bit[i] == bit[j] else
                        (1-2*bit[i])*imag[i][j]) for j in range(d)] for i in range(d)]
            values = [[U_signed[a][b]*sum(U_signed[j][b]*phased[a][j] for j in range(d))
                       for b in range(d)] for a in range(d)]
            sq = sum(x*x for row in values for x in row)
            assert sq == d*sum(x*x for row in phased for x in row)
            measured += sq
            cases += 1
        assert d*d*energy <= 8*measured <= 8*d*d*energy
    return cases


def different_selected_spectra():
    basis = affine_bases(2, 3)
    lines = [B[1][L] for B, L in zip(basis, (0,0,1))]
    p = [dot(lines[i][0],lines[j][0]) for i,j in ((0,1),(1,2),(2,0))]
    n = [dot(lines[i][int(i==2)],lines[j][int(j==2)]) for i,j in ((0,1),(1,2),(2,0))]
    assert p[0]*p[1]*p[2] == 1 and n[0]*n[1]*n[2] == -1


def phase(u, v, c, x, y, q):
    t = field_mul(u,x,q)^field_mul(v,y,q)^field_mul(c,field_mul(x,y,q),q)
    trace = t if q == 2 else t^field_mul(t,t,q)
    assert trace in (0,1)
    return 1-2*trace


def certify_white(q, coefficients):
    d, k = q*q, len(coefficients)
    # Keep the vertical class and the first k-1 finite slopes.
    slopes = [*range(k-1),q]
    full = affine_bases(q,q+1)
    bases = [full[s] for s in slopes]
    marginal_rows = {(s,L,a):[0]*(d*d) for s in range(k)
                     for L in range(q) for a in range(q)}
    parent_sum = [0]*(d*d)
    counts = dict.fromkeys(marginal_rows,0)
    H = (q-1)*sum(c*c for c in coefficients)+sum(coefficients)**2
    repeats = q**3*(q-1)
    for dilation,a,b in product(range(1,q),range(q),range(q)):
        Ls = [field_mul(dilation,field_mul(s,s,q),q)^field_mul(s,a,q)^b
              for s in slopes[:-1]]+[a]
        selected_lines = [set(B[0][L]) for B,L in zip(bases,Ls)]
        through = [sum(p in line for line in selected_lines) for p in range(d)]
        assert max(through) <= 2
        intensities = [sum(w for w,line in zip(coefficients,selected_lines) if p in line)
                       for p in range(d)]
        assert sum(x*x for x in intensities) == H
        for u,v,c in product(range(q),repeat=3):
            phase_row = [phase(u,v,c,*divmod(p,q),q) for p in range(d)]
            w = [sgn*n for sgn,n in zip(phase_row,intensities)]
            state = outer(w)
            add(parent_sum,state)
            for s,L in enumerate(Ls):
                line = bases[s][0][L]
                column = tuple(phase_row[p]*phase_row[line[0]] if p in line else 0
                               for p in range(d))
                label = bases[s][1][L].index(column)
                counts[s,L,label] += 1
                add(marginal_rows[s,L,label],state)

    for i,j in product(range(d),repeat=2):
        assert parent_sum[i*d+j] == (i==j)*repeats*H
    visibilities = {}
    for (s,L,a), row in marginal_rows.items():
        assert counts[s,L,a] == repeats
        column = bases[s][1][L][a]
        line = bases[s][0][L]
        coeff = coefficients[s]
        B = sum(coefficients) - coeff
        Q = sum(c*c for t,c in enumerate(coefficients) if t != s)
        b = Fraction((q*coeff+B)**2,q*H)
        alpha = Fraction(q*Q-B*B,q*(q-1)*H)
        beta = (1-b-(q-1)*alpha)/(q*(q-1))
        vis = (b-Fraction(1,d))/(1-Fraction(1,d))
        assert 0 <= vis <= 1
        visibilities[s] = str(vis)
        for i,j in product(range(d),repeat=2):
            Id = int(i==j)
            PiL = int(i==j and i in line)
            P = Fraction(column[i]*column[j],q)
            new = b*P+alpha*(PiL-P)+beta*(Id-PiL)
            assert Fraction(row[i*d+j],repeats*H) == new
            concurrent = (b*P+Fraction(B*B,q*H)*(PiL-P)
                          +Fraction(Q,q*H)*(Id-PiL))
            mixed = Fraction(2,q+1)*concurrent+(1-Fraction(2,q+1))*new
            assert mixed == vis*P+(1-vis)*Fraction(Id,d)
    return {'hidden_outcomes':q**5*(q-1),'white_visibility':list(visibilities.values())}


def main():
    report = {}
    for q, k, weights in ((2,2,(1,1)),(2,3,(1,1,1)),(2,3,(1,0,3)),
                          (4,3,(1,1,1)),(4,5,(1,1,1,1,1)),(4,5,(1,2,3,4,5))):
        report[f'q={q}, k={k}, c={weights}'] = certify_parents(q, weights, len(set(weights)) == 1)
    different_selected_spectra()
    report['distinct_selected_Gram_determinants'] = True
    report['tomography_exact_mask_cases'] = sum(certify_tomography(q) for q in (2,4))
    white_cases = ((2,(1,1)),(2,(1,1,1)),(2,(1,0,3)),
                   (4,(1,1)),(4,(1,2,1)),(4,(1,1,1,1)),
                   (4,(1,1,1,1,1)),(4,(1,2,3,4,5)))
    report['white_noise'] = {
        f'q={q}, c={coefficients}':certify_white(q,coefficients)
        for q,coefficients in white_cases}
    print(dumps(report, indent=2))


if __name__ == '__main__':
    main()
