"""Feasibility of field monomial equations, without discrete logarithms."""


def bezout(a, b):
    old_r, r = a, b
    old_u, u = 1, 0
    old_v, v = 0, 1
    while r:
        quotient = old_r // r
        old_r, r = r, old_r - quotient*r
        old_u, u = u, old_u - quotient*u
        old_v, v = v, old_v - quotient*v
    return old_r, old_u, old_v


def feasible(equations, variables, order, one, multiply, power):
    """Each row is (exponents, rhs). The field units form a cyclic group."""
    rows = [([x % order for x in coeff], rhs) for coeff,rhs in equations]
    for size in range(variables,0,-1):
        # A^order = 1 supplies a pivot dividing the group order.
        pivot = [order]+[0]*(size-1)
        value = one
        residual = []
        for coeff,rhs in rows:
            x = coeff[0]
            if not x:
                residual.append((coeff[1:],rhs))
                continue
            p = pivot[0]
            g, u, v = bezout(p,x)
            tail = [((-x//g)*a+(p//g)*b) % order for a,b in zip(pivot[1:],coeff[1:])]
            rhs0 = multiply(power(value,(-x//g) % order),power(rhs,(p//g) % order))
            residual.append((tail,rhs0))
            pivot = [g]+[(u*a+v*b) % order for a,b in zip(pivot[1:],coeff[1:])]
            value = multiply(power(value,u % order),power(rhs,v % order))
        factor = order//pivot[0]
        residual.append(([(factor*a) % order for a in pivot[1:]],power(value,factor)))
        rows = residual
    return all(rhs == one for _,rhs in rows)

