"""Fast exact checks of the diagonal-source compiler and rank-one pencil."""
from pathlib import Path
import sys
import sympy as sp

from TensorCompiler import TensorCompiler

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "GeometricConstraintSolvers"))
from engine import Problem


def rejects(call):
    try:
        call()
    except ValueError:
        return
    raise AssertionError("invalid witness accepted")


def line(m):
    a, b, c = m.direction()
    assert len(c) == 1
    assert 1 in a.values() and 1 in b.values() and 1 in c.values()
    seen = []
    for l, (M, N) in enumerate(zip(m.slices(), m.slices(t=-3), strict=True)):
        if M != N:
            seen.append(l)
            model = dict(M)
            for i, x in a.items():
                for j, y in b.items():
                    model[i, j] = model.get((i, j), 0)-3*x*y*c[l]
            assert N == {entry: v for entry, v in model.items() if v}
    assert seen == [m.metadata()["direction_slice"]]
    assert l+1 == m.r


def solution(m, xs, mod=None):
    terms = m.factor(xs, mod)
    assert len(terms) == m.r
    assert m.verify(terms, mod=mod)
    assert m.decode(*terms[0][:2], mod=mod) == tuple(xs)
    assert not m.verify(terms[1:], mod=mod)
    row, col, _ = terms[0]
    assert m.decode({i: -v for i, v in row.items()}, col, mod) == tuple(xs)
    rejects(lambda: m.decode(row, {**col, 2: 1}, mod))


def check():
    x, y, p = sp.symbols("x y p")
    square = TensorCompiler(Problem([x], [x*x-2]))
    line(square)
    print("Square root of two", square.metadata())
    for mod in (2, 3, 4, 7):
        for a in range(mod):
            if (a*a-2) % mod:
                rejects(lambda: square.factor([a], mod))
            else:
                solution(square, [a], mod)
    assert square.verify(square.deform(t=2, mod=7), t=2, mod=7)
    rejects(lambda: square.deform(t=2, mod=4))
    empty = TensorCompiler(Problem([], [1]))
    line(empty)
    rejects(lambda: empty.factor([]))
    for t, mod in [(-1, None), (1, None), (1, 2), (3, 4), (5, 8)]:
        assert empty.verify(empty.deform(t, mod), t, mod)
    solution(TensorCompiler(Problem([], [])), [])
    solution(TensorCompiler(Problem([x], [x*x])), [2], 4)
    mixed = TensorCompiler(Problem([x, y], [x+y+p-x*y], parameters={p: 3}))
    line(mixed)
    solution(mixed, [2, 5])
    rejects(lambda: mixed.factor([2, 4]))
    print("Sparse tensors, directions, factor maps, rejects and decoded points passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check()
