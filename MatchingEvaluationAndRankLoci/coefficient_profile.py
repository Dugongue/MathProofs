"""Exact two-mode transporter signs after recovery of the field frames."""
from itertools import product

from characters import feasible


def basis_coordinates(columns, field):
    """Select independent columns and express all columns in that basis."""
    width = len(columns[0])
    dimension = len(field.one)
    q = 3**dimension

    def subtract(x,y):
        return tuple((a-b)%3 for a,b in zip(x,y))

    rows = [list(row) for row in zip(*columns)]
    basis = []
    determinant = field.one
    for j in range(len(columns)):
        i = len(basis)
        k = next((k for k in range(i,width) if rows[k][j] != field.zero),None)
        if k is None:
            continue
        if k != i:
            rows[k],rows[i] = rows[i],rows[k]
            determinant = subtract(field.zero,determinant)
        pivot = rows[i][j]
        determinant = field.mul(determinant,pivot)
        factor = field.pow(pivot,q-2)
        rows[i] = [field.mul(x,factor) for x in rows[i]]
        for k in range(width):
            if k != i and rows[k][j] != field.zero:
                scale = rows[k][j]
                rows[k] = [subtract(x,field.mul(scale,y)) for x,y in zip(rows[k],rows[i])]
        basis.append(j)
        if len(basis) == width:
            return basis,rows,determinant
    return None


def two_mode_profile(source,target,field,frame_offsets=(1,1),frobenius_sign=None):
    """Arrays in lexicographic exponent order, output in its raw basis.

    Requires the two input maps to be semilinear in the supplied field frames.
    Arithmetic operations are supplied by field.one/zero/mul/pow.
    """
    n = len(field.one)
    order = 3**n-1
    if frobenius_sign is None:
        frobenius_sign = 1 if n%2 else 2  # a normal basis makes Frobenius an n-cycle
    selected = basis_coordinates(source,field)
    if selected is None:
        raise ValueError("source output is not spanned")
    basis, src_rows, src_det = selected
    all_cols = list(range(n*n))
    perm = basis+[t for t in all_cols if t not in basis]
    result = set()
    for i,j in product(range(n),repeat=2):
        slots = [((t//n-i)%n,(t%n-j)%n) for t in all_cols]
        reordered = [target[slots[t][0]*n+slots[t][1]] for t in perm]
        target_info = basis_coordinates(reordered,field)
        if target_info is None or target_info[0] != list(range(len(basis))):
            continue
        _, tg_rows, tg_det = target_info
        powers = [(3**p,3**q) for p,q in slots]
        equations = []
        valid = True
        for k,s in enumerate(basis):
            for index,t in enumerate(perm):
                lhs,rhs = src_rows[k][t],tg_rows[k][index]
                if (lhs==field.zero) != (rhs==field.zero):
                    valid = False
                    break
                if lhs != field.zero:
                    exps = [a-b for a,b in zip(powers[s],powers[t])]
                    equations.append((exps,field.mul(rhs,field.pow(lhs,order-1))))
            if not valid:
                break
        if not valid:
            continue
        total = [sum(powers[s][k] for s in basis) for k in range(2)]
        det_ratio_inv = field.mul(src_det,field.pow(tg_det,order-1))
        for a,b,c in product((1,2),repeat=3):
            def sign(x):
                return (x%3,)+(0,)*(n-1)
            pins = [([order//2,0],sign(a*frame_offsets[0]*frobenius_sign**i)),
                    ([0,order//2],sign(b*frame_offsets[1]*frobenius_sign**j)),
                    (total,field.mul(sign(c),det_ratio_inv))]
            if feasible(equations+pins,2,order,field.one,field.mul,field.pow):
                result.add((a,b,c))
    return result

