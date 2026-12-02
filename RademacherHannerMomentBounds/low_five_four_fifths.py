"""Verify the additional five-sign pair-merge numerator using residual signs."""
from collections import defaultdict
from itertools import product

# Coordinates m,w,q,r,v,t. Write delta=q+r, gap z=q+5r.
m, w, q, r, v, t = (tuple(int(i == j) for i in range(6)) for j in range(6))
def plus(*forms):
    return tuple(map(sum, zip(*forms)))

def scaled(form, scalar):
    return tuple(scalar*x for x in form)

u = plus(m,w,q,r)
e = m
d = plus(e,q,r,r,r,r,r)
c = plus(d,w)
b = plus(c,v)
a = plus(b,u)
upper = plus(a,b)
lower = u

def multiply(poly, lin):
    result = defaultdict(int)
    for p, value in poly.items():
        for i, coeff in enumerate(lin):
            if coeff:
                target = p[:i] + (p[i]+1,) + p[i+1:]
                result[target] += value * coeff
    return result

# The two groups list all eight atoms of K_t(a+b), K_t(a-b).
forms = [plus(size, *(scaled(amp,s) for amp,s in zip((c,d,e),signs)))
         for size in (upper,lower) for signs in product((-1,1),repeat=3)]
denoms = []
for form in forms:
    if all(c >= 0 for c in form):
        denoms.append(plus(form,t))
    elif all(c <= 0 for c in form):
        denoms.append(plus(scaled(form,-1),t))
    else:
        raise AssertionError(f"Sign orientation not fixed: {form}")

numerator = defaultdict(int)
for i, form in enumerate(forms):
    term = {(0,)*6: 1}
    for j, denom in enumerate(denoms):
        if i != j:
            term = multiply(term, denom)
    term = multiply(term, form)
    term = multiply(term, lower if i < 8 else upper)
    for powers,value in term.items():
        numerator[powers] += -value if i < 8 else value
checked = {power: value for power, value in numerator.items() if value}
assert len(checked) == 24_708 and all(sum(p) == 17 for p in checked)
groups = [
    ((13,0,0,2,1,1), (13,0,0,1,1,2), (13,0,0,0,1,3)),
    ((0,13,0,3,0,1), (0,13,0,2,0,2), (0,13,0,1,0,3)),
]
for left, middle, right in groups:
    assert all(a+c == 2*b for a,b,c in zip(left,middle,right))
    a, b, c = (checked.pop(p) for p in (left,middle,right))
    assert a > 0 and b < 0 and c > 0 and 4*a*c >= b*b
assert len(checked) == 24_702 and min(checked.values()) > 0
print("Independently verified 24,702 positive coefficients and two nonnegative groups.")
