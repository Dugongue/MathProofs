"""Compile arithmetic circuits directly over a unital multiplication tensor.

The tensor is B[output][left][right] on one integral basis, with e0 its
unit. The result is a system in the format consumed by generic_facets.
Satisfiability is over the commutative ring presented by the tensor.
"""

from itertools import product

from bilinear import _tensor
from sphere_cw import _parse


def validate_product(B):
    """Return the integral tensor after checking the unital ring identities."""
    tensor = _tensor(B)
    rank = len(tensor)
    if len(tensor[0]) != rank or len(tensor[0][0]) != rank:
        raise ValueError("a multiplication tensor must use one basis on all three axes")
    basis_products = [[tuple(matrix[i][j] for matrix in tensor) for j in range(rank)]
                      for i in range(rank)]
    for i in range(rank):
        basis_vector = tuple(int(i == j) for j in range(rank))
        if basis_products[0][i] != basis_vector or basis_products[i][0] != basis_vector:
            raise ValueError("e0 must be a two-sided unit of the multiplication tensor")
    for i, j in product(range(rank), repeat=2):
        if basis_products[i][j] != basis_products[j][i]:
            raise ValueError("the multiplication tensor must be commutative")
    for i, j, k in product(range(rank), repeat=3):
        ab, bc = basis_products[i][j], basis_products[j][k]
        left = [sum(value * basis_products[a][k][out] for a, value in enumerate(ab))
                for out in range(rank)]
        right = [sum(value * basis_products[i][a][out] for a, value in enumerate(bc))
                 for out in range(rank)]
        if left != right:
            raise ValueError("the multiplication tensor must be associative")
    return tensor


def compile_circuit(B, circuit):
    """Compile one unit row, one alignment row per wire, and the gate rows.

    The unit row makes U0 and V0 inverses. A wire represents r_i = U_i V0
    = U0 V_i, so U_i V_j = r_i r_j. Thus every solution to the rows yields
    a circuit solution. Conversely a circuit solution extends with both
    frame elements equal to the unit and both copies of each wire equal.
    """
    rank = len(validate_product(B))
    variables, gates, zero = _parse(circuit)
    names = variables + [gate["out"] for gate in gates]
    left = [f"u{i}" for i in range(len(names) + 1)]
    right = [f"v{i}" for i in range(len(names) + 1)]
    wire = {name: i for i, name in enumerate(names, 1)}
    equations = []

    def add_row(terms, constant=0):
        equations.append({"terms": [[left[i], right[j], coefficient] for i, j, coefficient in terms],
                          "rhs": [constant] + [0] * (rank - 1),
                          "rhs_basis": [[0, 0, constant]] if constant else []})

    add_row([(0, 0, 1)], 1)
    for i in wire.values():
        add_row([(i, 0, 1), (0, i, -1)])
    for gate in gates:
        i = wire[gate["out"]]
        operation = gate["op"]
        terms = [(i, 0, 1)]
        if operation == "const":
            add_row(terms, gate["value"])
        else:
            a, b = wire[gate["left"]], wire[gate["right"]]
            if operation == "add":
                terms.extend(((a, 0, -1), (b, 0, -1)))
            else:
                terms.append((a, b, -1))
            add_row(terms)
    for name in zero:
        add_row([(wire[name], 0, 1)])

    return {"left_variables": left, "right_variables": right, "equations": equations,
            "frame": ([left[0]], [right[0]]),
            "wires": {name: ([left[i]], [right[i]]) for name, i in wire.items()}}
