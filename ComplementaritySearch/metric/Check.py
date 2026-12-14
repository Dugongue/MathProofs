"""Small exact checks for rewards, interruptions, cyclic scaling and interpolation."""
from fractions import Fraction as F
from itertools import combinations, product


def signs():
    for n in range(1, 5):
        edges = list(combinations(range(n), 2))
        for present in product((0, 1), repeat=len(edges)):
            E = [e for e, on in zip(edges, present) if on]
            sets = list(product((0, 1), repeat=n))
            alpha = max(sum(s) for s in sets if not any(s[i]*s[j] for i, j in E))
            maxreward = max(sum(s)-2*sum(s[i]*s[j] for i, j in E) for s in sets)
            assert maxreward == alpha
    # Triangle with every possible subset of sending and receiving chain vertices.
    # A surviving prefix of the sending taps and a suffix of the incoming taps
    # characterize every interruption. The diagonal uses the entire chain.
    n = 3
    neighbors = [[j for j in range(n) if i != j] for i in range(n)]
    maximum = 0
    for widths in product(range(n+1), repeat=2*n):
        send, receive = widths[:n], widths[n:]
        reward = sum(send[i] == receive[i] == n for i in range(n))
        for j in range(n):
            for i in neighbors[j][:send[j]]:
                reward -= neighbors[i].index(j) >= n-1-receive[i]
        maximum = max(maximum, reward)
        assert reward <= 1
    assert maximum == 1
    print('75 graphs and 4096 paired chain configurations passed.')


def halves():
    for n in (3, 5, 7, 9):
        for flags in product((0, 1), repeat=n):
            # Odd feedback loop, homogeneous input one.
            last = -F(1, 2) if all(flags) else F(0)
            y = -(1+last) * flags[0]
            for on in flags[1:]:
                y = -y * on
            assert y == last
    for m in range(1, 9):
        for choices in product(range(4), repeat=m):
            s = F(0)
            for bits in choices:
                s = (s*(bits & 1)+(bits >> 1))/2
            assert 0 <= s <= 1-F(1, 2**m)
    print('680 odd-cycle restrictions and 87380 attenuation patterns passed.')


def cycle():
    for m in (5, 37, 90):
        delta = F(1, 2**m)
        for weights in product([F(1, 31), F(1), F(13), F(2**m)], repeat=3):
            ratios = [weights[(i+1) % 3]/(4*delta*weights[i]) for i in range(3)]
            assert max(ratios) >= F(1, 4)/delta
        for diagonal in product([delta, F(1), F(3)], repeat=3):
            for edges in product([0, 1], repeat=3):
                a, b, c = diagonal
                x, y, z = edges
                assert a*b*c+x*y*z > 0
    print('Cyclic scaling and root determinants passed.')


def interpolation():
    for i, j in product(range(-3, 4), repeat=2):
        if i*j >= 1:
            continue
        for r, s in product([F(0), F(1, 3), F(1, 2), F(1)], repeat=2):
            d = 1-r*s*i*j
            for a, b in product([-1, 0, 1], repeat=2):
                numer = sum((r if u else 1-r)*(s if v else 1-s)*(a-u*i*b)
                            for u, v in product((0, 1), repeat=2))
                denom = sum((r if u else 1-r)*(s if v else 1-s)*(1-u*v*i*j)
                            for u, v in product((0, 1), repeat=2))
                assert denom == d > 0 and numer/denom == (a-r*i*b)/d
    print('Row interpolation checks passed.')


if __name__ == '__main__':
    signs()
    halves()
    cycle()
    interpolation()


def cut_products():
    edges = list(combinations(range(4), 2))
    masks = 0
    for keep in product((0, 1), repeat=len(edges)):
        E = [uv for uv, k in zip(edges, keep) if k]
        arcs = E+[(j, i) for i, j in E]
        max_cut = best = 0
        for side in product((0, 1), repeat=4):
            crossing = sum(side[i] != side[j] for i, j in E)
            max_cut = max(max_cut, crossing)
            z = [side[i]-side[j] for i, j in arcs]
            for active in product((0, 1), repeat=len(z)):
                gain = sum(a*b for a, b in zip(z, active))
                assert abs(gain) <= crossing
                best = max(best, gain)
                masks += 1
        assert best == max_cut
        for a in range(1, len(E)):
            last = F(best, a)**6
            if max_cut <= a:
                assert last <= 1
            else:
                assert last >= (1+F(1, a))**6
                assert (last/2)*(last/2-last) == -last**2/4
    print(masks, 'triangular cut masks and six-stage products passed.')


if __name__ == '__main__':
    cut_products()
