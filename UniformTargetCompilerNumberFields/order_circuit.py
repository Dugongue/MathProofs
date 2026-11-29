"""Lower arithmetic in a presented extension order to its coefficient order."""

from dio_circuit import Builder


def _sum(builder, entries):
    value = builder.const(0)
    for entry in entries:
        value = builder.add(value, entry)
    return value


def _polynomial(builder, coefficients, at):
    value = builder.const(0)
    for coefficient in reversed(coefficients):
        value = builder.add(builder.mul(value, at), builder.const(coefficient))
    return value


def compile_order_circuit(circuit, presentation):
    """Interpret an extension-order circuit over a presented coefficient order.

    The extension has an integral basis with multiplication constants
    multiplication[i][j][k]. Its constants are integer vectors in that basis.
    The coefficient order has a primitive element theta satisfying the monic
    irreducible field_polynomial. Each order_basis entry is (numerator
    polynomial in theta, integer denominator) for an actual basis member.
    Kernel rows use the same representation for their entries. They give a
    Z-basis of the kernel of the map from coefficient-order tuples to the
    extension, via the supplied extension basis. The caller computes these
    data by exact lattice arithmetic.
    """
    structure = presentation["multiplication"]
    rank = len(structure)
    if rank == 0 or any(len(row) != rank or any(len(part) != rank for part in row)
                        for row in structure):
        raise ValueError("expected multiplication in a finite integral basis")
    if any(len(row) != rank for row in presentation["kernel"]):
        raise ValueError("each kernel vector needs the extension basis dimension")
    builder = Builder()
    zero = builder.const(0)
    theta = builder.integer()
    builder.eq(_polynomial(builder, presentation["field_polynomial"], theta), zero)
    coefficients = {}

    def coefficient(entry):
        numerator, denominator = entry
        if type(denominator) is not int or denominator == 0:
            raise ValueError("a coefficient denominator must be a nonzero integer")
        key = tuple(numerator), denominator
        if key not in coefficients:
            wire = builder.integer()
            builder.eq(builder.mul(builder.const(denominator), wire),
                       _polynomial(builder, numerator, theta))
            coefficients[key] = wire
        return coefficients[key]

    for element in presentation["order_basis"]:
        coefficient(element)
    kernel = [[coefficient(entry) for entry in row] for row in presentation["kernel"]]

    def multiplication(left, right):
        outputs = [[] for _ in range(rank)]
        for i, a in enumerate(left):
            for j, b in enumerate(right):
                product = builder.mul(a, b)
                for k, n in enumerate(structure[i][j]):
                    if n:
                        outputs[k].append(product if n == 1 else builder.mul(builder.const(n), product))
        return [_sum(builder, entries) for entries in outputs]

    wires = {name: [builder.integer() for _ in range(rank)] for name in circuit["variables"]}
    for gate in circuit["gates"]:
        operation = gate["op"]
        if operation == "const":
            if len(gate["value"]) != rank:
                raise ValueError("constant needs integral extension-basis coordinates")
            entry = [builder.const(n) for n in gate["value"]]
        else:
            a, b = (wires[gate[key]] for key in ("left", "right"))
            if operation == "add":
                entry = [builder.add(x, y) for x, y in zip(a, b, strict=True)]
            elif operation == "mul":
                entry = multiplication(a, b)
            else:
                raise ValueError("gate operation must be const, add, or mul")
        wires[gate["out"]] = entry

    for name in circuit["zero"]:
        witnesses = [builder.integer() for _ in kernel]
        for i, value in enumerate(wires[name]):
            expected = _sum(builder, (builder.mul(factor, row[i])
                                       for factor, row in zip(witnesses, kernel, strict=True)))
            builder.eq(value, expected)
    return builder.circuit()
