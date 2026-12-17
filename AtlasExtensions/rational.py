"""Rational unit equations and single-base power sums. See Rational.md."""
from math import gcd
import arithmetic


def _require(ok):
    if not ok:
        raise ValueError("invalid rational sentence")


def _affine(e, names):
    if type(e) is int:
        return e, {}
    _require(type(e) is list and len(e) == 2)
    k, a = e
    _require(type(k) is int and type(a) is dict)
    for x, c in a.items():
        _require(type(x) is str and x and type(c) is int)
        _require(names is None or x in names)
    return k, a


# Primitive positive triples represented by their pairs of valuations.
_ONE, _TWO, _THREE = (0, 0), (1, 0), (0, 1)
_TABLE = ((_ONE, _ONE, _TWO),
          (_ONE, _TWO, _THREE),
          (_ONE, _THREE, (2, 0)),
          (_ONE, (3, 0), (0, 2)))


def _eq(left, right, delta):
    # left - right = delta
    a0, a = left
    b0, b = right
    coeff = a.copy()
    for x, c in b.items():
        coeff[x] = coeff.get(x, 0) - c
    coeff = {x: c for x, c in coeff.items() if c}
    rhs = delta - a0 + b0
    d = gcd(*coeff.values())
    if not d:
        return rhs == 0
    if rhs % d:
        return False
    return ["=", coeff, rhs]


def _compile(node, names):
    _require(type(node) is list and len(node) == 4 and node[0] == "unit_sum")
    positive, negative = [], []
    for i, term in enumerate(node[1:]):
        _require(type(term) is list and len(term) == 3)
        s, a, b = term
        _require(type(s) is int and s in (-1, 1))
        side = positive if s * (-1 if i == 2 else 1) > 0 else negative
        side.append((_affine(a, names), _affine(b, names)))
    if not positive or not negative:
        return False
    pair, single = (positive, negative) if len(positive) == 2 else (negative, positive)
    branches = []
    for a, b, c in _TABLE:
        for order in (((a, b),) if a == b else ((a, b), (b, a))):
            rows = [_eq(pair[i][j], single[0][j], order[i][j] - c[j])
                    for i in range(2) for j in range(2)]
            if False in rows:
                continue
            if all(row is True for row in rows):
                return True
            branches.append(["and", *(row for row in rows if row is not True)])
    return ["or", *branches] if branches else False


def compile_atom(node):
    """Compile a single unit_sum to arithmetic, retaining free variables."""
    return _compile(node, None)


def compile_power_sum(a, b, terms):
    """Zero test for sum c_i (a/b)^e_i as an arithmetic formula with free names."""
    _require(type(a) is int and type(b) is int and a > b > 0 and gcd(a, b) == 1)
    _require(type(terms) is list)
    parsed = []
    for t in terms:
        _require(type(t) is list and len(t) == 2 and type(t[0]) is int)
        parsed.append((t[0], _affine(t[1], None)))

    def reduce_sum(items):
        items = [(c, e) for c, e in items if c]
        if not items:
            return True
        if all(c > 0 for c, _ in items) or all(c < 0 for c, _ in items):
            return False
        factor = gcd(*(c for c, _ in items))
        items = [(c // factor, e) for c, e in items]
        size = sum(abs(c) for c, _ in items)
        gap = 0
        while size >= a:
            gap += 1
            size //= a
        c, e = items[0]
        branches = []
        for i in range(1, len(items)):
            h, f = items[i]
            for d in range(-gap, gap + 1):
                guard = _eq(f, e, d)
                if guard is False:
                    continue
                u, v = (a, b) if d >= 0 else (b, a)
                num, den = u**abs(d), v**abs(d)
                rest = [(c * den + h * num, e)]
                rest.extend((q * den, x) for q, x in items[1:i] + items[i+1:])
                tail = reduce_sum(rest)
                if tail is False:
                    continue
                if guard is True and tail is True:
                    return True
                branches.append(tail if guard is True else guard if tail is True
                                else ["and", guard, tail])
        return ["or", *branches] if branches else False

    return reduce_sum(parsed)


def _translate(p):
    _require(type(p) is dict and set(p) == {"kind", "prefix", "formula"})
    _require(p["kind"] == "rational")
    out = dict(kind="arithmetic", prefix=p["prefix"], formula=True)
    _require(arithmetic.recognizes(out))
    names = {x for _, x in p["prefix"]}
    stack = [(p["formula"], False)]
    result, opened, count = [], set(), 0
    while stack:
        node, close = stack.pop()
        if type(node) is bool:
            result.append(node)
            continue
        _require(type(node) is list and node and type(node[0]) is str)
        op = node[0]
        if close:
            opened.remove(id(node))
            start = len(result) - (len(node) - 1)
            result[start:] = [[op, *result[start:]]]
        elif op in ("and", "or", "not"):
            _require(id(node) not in opened)
            opened.add(id(node))
            stack.append((node, True))
            stack.extend((u, False) for u in reversed(node[1:]))
        elif op == "unit_sum":
            result.append(_compile(node, names))
            count += 1
        else:
            result.append(node)
    out["formula"], = result
    _require(arithmetic.recognizes(out))
    return out, count


def compile_problem(problem):
    """Translate every unit_sum, preserving the original integer prefix."""
    return _translate(problem)[0]


def recognizes(problem):
    try:
        compile_problem(problem)
        return True
    except (ValueError, TypeError, RecursionError):
        return False


def bounds(problem):
    out, count = _translate(problem)
    return {"law": "signed rational unit equations over 2 and 3",
            "variables": len(out["prefix"]), "unit_sums": count,
            "primitive_rows_per_atom": 7, "linear_tests_upper_bound": 28 * count}


def solve(problem):
    if not recognizes(problem):
        return None
    return arithmetic.solve(compile_problem(problem))


def verify(problem, result):
    return recognizes(problem) and arithmetic.verify(compile_problem(problem), result)


def move(problem, history):
    return arithmetic.move(compile_problem(problem), history)


def examples():
    return [(dict(kind="rational",prefix=[["exists","x"]],
                  formula=["unit_sum",[1,[0,{"x":1}],0],[1,0,0],[1,0,2]]),True)]
