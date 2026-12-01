"""Finite controls for counting independent rows in nested affine spaces."""
from itertools import product
from random import Random


def rank(rows, p):
    if not rows:
        return 0
    rows = [list(v) for v in rows]
    r = 0
    for col in range(len(rows[0])):
        i = next((j for j in range(r,len(rows)) if rows[j][col] % p), None)
        if i is None:
            continue
        rows[r],rows[i] = rows[i],rows[r]
        inv = pow(rows[r][col] % p,-1,p)
        for j in range(r+1,len(rows)):
            a = rows[j][col]*inv % p
            rows[j] = [(x-a*y) % p for x,y in zip(rows[j],rows[r])]
        r += 1
    return r


def flag_formula(p, widths, offsets):
    count = 1
    for i,(dim,row) in enumerate(zip(widths,offsets)):
        preceding = [x[dim:] for x in offsets[:i]]
        r = rank(preceding,p)
        removed = p**(i-r) if rank(preceding+[row[dim:]],p)==r else 0
        count *= p**dim-removed
        if not count:
            break
    return count


def exact_count(p,widths,offsets):
    choices = []
    for d,row in zip(widths,offsets):
        choices.append([v+row[d:] for v in product(range(p),repeat=d)])
    return sum(rank(list(mat),p)==len(widths) for mat in product(*choices))


def cyclic_row(p, source_exp, e, fixed_element, fixed_value):
    modulus = p**e
    return [row for row in product(range(modulus),repeat=len(source_exp))
            if all((a*p**s) % modulus == 0 for a,s in zip(row,source_exp))
            and (sum(a*b for a,b in zip(row,fixed_element))-fixed_value) % modulus == 0]


def abelian_control():
    # Source C_8 x C_4 x C_2, target C_4 x C_2. A cyclic source subgroup
    # is pinned to a specified image in the target.
    p = 2
    cases = 0
    for fixed_element in product(range(8),range(4),range(2)):
        for image in product(range(4),range(2)):
            first = cyclic_row(p,(3,2,1),2,fixed_element,image[0])
            second = cyclic_row(p,(3,2,1),1,fixed_element,image[1])
            a,b = ({tuple(x % p for x in row) for row in rows} for rows in (first,second))
            actual = sum(rank([s,t],p)==2 for s,t in product(first,second))
            if not a or not b:
                assert actual == 0
            else:
                old = next(iter(a))
                base = next(iter(b))
                w = [tuple((x-y) % p for x,y in zip(row,base)) for row in b]
                direction_rank = rank(w,p)
                r = rank(w+[old],p)-direction_rank
                in_projected_span = rank(w+[old,base],p) == direction_rank+r
                allowed = len(b) - int(in_projected_span)*p**(1-r)
                # The first row must be nonzero. If its projection modulo
                # the second direction is zero, all valid first choices
                # still have rank zero in that quotient.
                predicted = (len(a)-int((0,0,0) in a))*allowed
                predicted *= len(first)//len(a)* (len(second)//len(b))
                assert actual == predicted
            cases += 1
    return cases


if __name__ == "__main__":
    rng = Random(211)
    for p in (2,3):
        for _ in range(220):
            widths = sorted(rng.randrange(4) for _ in range(rng.randrange(1,4)))
            offsets = [tuple(rng.randrange(p) for _ in range(3)) for _ in widths]
            assert flag_formula(p,widths,offsets)==exact_count(p,widths,offsets)
    print("440 nested affine row counts matched direct enumeration.")
    print(f"{abelian_control()} pinned abelian epimorphism counts matched direct enumeration.")
