"""Seven-symbol test for rational periodic points, using standard Python 3."""
if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

def data(r):
    r %= 128
    if r % 32 == 0:
        return None
    e = (r & -r).bit_length() - 1
    u = r >> e
    return e, (u-1)//2, (u*u-1)//8

def allowed(x, y):
    a, b = data(x), data(y)
    if a is None or b is None:
        return True
    e, h, k = a
    f, j, l = b
    return (h*j+e*l+f*k) % 2 == 0

def windows():
    result = set()
    for k in range(3, 1024, 8):
        for a in range(1, 512, 2):
            u = [a]
            for i in range(6):
                t = u[-1]*u[-1]+k
                assert t % 4 == 0
                u.append((t//4) % (1 << (8-i)))
            if allowed(4+u[1]-u[0], -u[1]-u[2]):
                result.add(''.join(str((x//2) % 2) for x in u))
    return result

def prune(S):
    while True:
        print(len(S), end=' ')
        prefixes = {w[:-1] for w in S}
        suffixes = {w[1:] for w in S}
        T = {w for w in S if w[1:] in prefixes and w[:-1] in suffixes}
        if T == S:
            print()
            return T
        S = T

if __name__ == '__main__':
    S = windows()
    assert len(S) == 76
    T = prune(S)
    assert len(T) == 10
    for w in sorted(T):
        out = [v for v in T if w[1:] == v[:-1]]
        assert len(out) == 1
        print(w, out[0])
        v = w
        for _ in range(3):
            v, = (z for z in T if v[1:] == z[:-1])
            if v == w:
                break
        assert v == w
