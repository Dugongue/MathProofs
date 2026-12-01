from fractions import Fraction
from math import isqrt, lcm


def dot(row, column):
    return sum(a * b for a, b in zip(row, column))


class PartialMatrix:
    def __init__(self):
        self.rows = {}
        self.columns = {}
        self.targets = {}

    def observe(self, row, column, value):
        assert row in self.rows and column in self.columns
        position = row, column
        assert position not in self.targets
        self.targets[position] = value

    def add_row(self, name, vector, pins=()):
        assert name not in self.rows
        self.rows[name] = tuple(map(Fraction, vector))
        for coordinate, value in pins:
            axis = f"e{coordinate}" if value != -1 else f"N{coordinate}"
            target = value if value != -1 else 1
            self.observe(name, axis, target)

    def add_column(self, name, vector, pins=()):
        assert name not in self.columns
        self.columns[name] = tuple(map(Fraction, vector))
        for coordinate, value in pins:
            axis = f"e{coordinate}" if value != -1 else f"L{coordinate}"
            target = value if value != -1 else 1
            self.observe(axis, name, target)

    def add_wire(self, name, value, pin=None):
        row, left_col, right_col, copy_row = (f"{tag}_{name}" for tag in "RCDA")
        pins = [(2, 1)]
        if pin is not None:
            pins.append((1, pin))
        self.add_row(row, (value, 1, value), pins)
        self.observe(row, "K", 0)
        self.add_column(left_col, (1, -value, 0), [(1, 1), (3, 0)])
        self.add_column(right_col, (0, -value, 1), [(1, 0), (3, 1)])
        self.observe(row, left_col, 0)
        self.observe(row, right_col, 0)
        self.add_row(copy_row, (1, 1, value), [(1, 1), (2, 1)])
        self.observe(copy_row, right_col, 0)

    def add_readout_row(self, row, x_name, z_name, x, z):
        self.add_row(row, (x, 1, z), [(2, 1)])
        self.observe(row, f"C_{x_name}", 0)
        self.observe(row, f"D_{z_name}", 0)

    def add_gate(self, name, operation, x_name, y_name, values):
        row = f"gate_row_{name}"
        column = f"gate_col_{name}"
        self.add_readout_row(row, x_name, name, values[x_name], values[name])
        y = values[y_name]
        if operation == "+":
            self.add_column(column, (1, y, -1), [(1, 1), (3, -1)])
            self.observe(f"A_{y_name}", column, 1)
        else:
            assert operation == "*"
            self.add_column(column, (y, 0, -1), [(2, 0), (3, -1)])
            self.observe(f"A_{y_name}", column, 0)
        self.observe(row, column, 0)

    def residuals(self):
        return {
            (row, column): dot(self.rows[row], self.columns[column]) - target
            for (row, column), target in self.targets.items()
        }

    def complete(self, correct_last_entry=False):
        result = [
            [dot(row, column) for column in self.columns.values()]
            for row in self.rows.values()
        ]
        if correct_last_entry:
            result[-1][-1] = self.targets[("left_selector", "final_column")]
        return result


def make_example(k, x, s, u, v):
    problem = PartialMatrix()
    for i in range(1, 4):
        axis = [int(i == j) for j in range(1, 4)]
        problem.add_row(f"e{i}", axis)
        problem.add_column(f"e{i}", axis)
    for i in range(1, 4):
        for j in range(1, 4):
            problem.observe(f"e{i}", f"e{j}", int(i == j))

    for i in (1, 3):
        other = 4 - i
        sign_sum = [int(j in (i, 2)) for j in range(1, 4)]
        problem.add_column(f"Q{i}", sign_sum, list(enumerate(sign_sum, start=1)))
        difference = [int(j == 2) - int(j == i) for j in range(1, 4)]
        problem.add_row(f"H{i}", difference, [(2, 1), (other, 0)])
        problem.observe(f"H{i}", f"Q{i}", 0)
        negative_axis = [-int(j == i) for j in range(1, 4)]
        problem.add_column(f"N{i}", negative_axis, [(2, 0), (other, 0)])
        problem.observe(f"H{i}", f"N{i}", 1)
        problem.add_row(f"L{i}", negative_axis, [(2, 0), (other, 0)])
        problem.observe(f"L{i}", f"N{i}", 1)

    fixed_columns = {
        "K": (1, 0, -1),
        "J": (0, 1, -1),
        "U": (-1, 1, 1),
        "O": (1, 1, 1),
    }
    for name, column in fixed_columns.items():
        problem.add_column(name, column, list(enumerate(column, start=1)))

    values = {"k": k, "x": x, "s": s, "one": 1, "minus_one": -1}
    pins = {"k": k, "one": 1, "minus_one": -1}
    for name, value in values.items():
        problem.add_wire(name, value, pins.get(name))
    gates = [
        ("neg_k", "*", "k", "minus_one"),
        ("sq", "*", "x", "x"),
        ("f", "+", "sq", "neg_k"),
        ("neg_s", "*", "s", "minus_one"),
        ("one_minus_s", "+", "one", "neg_s"),
        ("product", "*", "one_minus_s", "f"),
        ("product_square", "*", "product", "product"),
        ("s_square", "*", "s", "s"),
        ("F", "+", "product_square", "s_square"),
    ]
    for name, operation, x_name, y_name in gates:
        a = values[x_name]
        b = values[y_name]
        values[name] = a + b if operation == "+" else a * b
        problem.add_wire(name, values[name])
        problem.add_gate(name, operation, x_name, y_name, values)

    q = 3 * v + 1
    w = q * values["F"]
    problem.add_wire("w", w)
    problem.add_row("S", (-1, 3, -1), [(1, -1), (3, -1)])
    problem.observe("S", "O", 1)
    problem.add_column("V", (q, v, -1), [(3, -1)])
    problem.observe("S", "V", 0)
    problem.add_column("M", (q, 0, -1), [(2, 0), (3, -1)])
    problem.add_row("bridge", (1, 0, q), [(1, 1), (2, 0)])
    problem.observe("bridge", "V", 0)
    problem.observe("bridge", "M", 0)
    problem.add_readout_row("masked_product", "F", "w", values["F"], w)
    problem.observe("masked_product", "M", 0)

    problem.add_row("left_selector", (2 * u - 1, u, u))
    problem.observe("left_selector", "J", 0)
    problem.observe("left_selector", "U", 1)
    problem.add_column("final_column", (w, 1, -1), [(2, 1), (3, -1)])
    problem.observe("A_w", "final_column", 1)
    problem.observe("left_selector", "final_column", 0)
    return problem


def rank(matrix):
    remaining_rows = [list(row) for row in matrix]
    pivot_count = 0
    for j in range(len(remaining_rows[0])):
        pivot = next(
            (i for i in range(pivot_count, len(remaining_rows)) if remaining_rows[i][j]),
            None,
        )
        if pivot is None:
            continue
        remaining_rows[pivot_count], remaining_rows[pivot] = (
            remaining_rows[pivot],
            remaining_rows[pivot_count],
        )
        pivot_row = remaining_rows[pivot_count]
        for i in range(pivot_count + 1, len(remaining_rows)):
            row = remaining_rows[i]
            if row[j]:
                coefficient = row[j] / pivot_row[j]
                remaining_rows[i] = [a - coefficient * b for a, b in zip(row, pivot_row)]
        pivot_count += 1
    return pivot_count


def largest_power_of_two_that_divides(modulus):
    return modulus & -modulus


def residues_of_factors(factors_two, factors_three, modulus):
    even = largest_power_of_two_that_divides(modulus)
    odd = modulus // even

    def residue(a, b):
        odd_value = a.numerator * pow(a.denominator, -1, odd) % odd
        even_value = b.numerator * pow(b.denominator, -1, even) % even
        adjustment = (even_value - odd_value) * pow(odd, -1, even) % even
        return (odd_value + odd * adjustment) % modulus

    return {
        name: tuple(residue(a, b) for a, b in zip(vector, factors_three[name]))
        for name, vector in factors_two.items()
    }


def mismatches(problem):
    return {position: error for position, error in problem.residuals().items() if error}


def main():
    yes = make_example(k=9, x=3, s=0, u=0, v=0)
    near = make_example(k=2, x=0, s=1, u=0, v=0)
    final = "left_selector", "final_column"
    assert isqrt(2) ** 2 != 2
    assert not mismatches(yes)
    assert rank(yes.complete()) == 3
    assert mismatches(near) == {final: -1}
    assert sum(error * error for error in near.residuals().values()) == 1
    assert rank(near.complete()) == 3
    corrected = near.complete(correct_last_entry=True)
    row_indices = {name: index for index, name in enumerate(near.rows)}
    column_indices = {name: index for index, name in enumerate(near.columns)}
    assert all(
        corrected[row_indices[row]][column_indices[column]] == target
        for (row, column), target in near.targets.items()
    )
    assert rank(corrected) == 4

    assert yes.targets.keys() == near.targets.keys()
    differing = {position for position in yes.targets if yes.targets[position] != near.targets[position]}
    assert differing == {("R_k", "e1")}
    assert all(value in (0, 1) for position, value in near.targets.items() if position not in differing)
    assert (len(near.rows), len(near.columns), len(near.targets)) == (50, 53, 297)

    two = make_example(k=2, x=0, s=1, u=Fraction(1, 2), v=0)
    three = make_example(k=2, x=0, s=1, u=0, v=Fraction(-1, 3))
    for expected_denominator, problem in [(2, two), (3, three)]:
        assert problem.targets == near.targets
        assert not mismatches(problem)
        completed = problem.complete()
        assert rank(completed) == 3
        assert lcm(*(entry.denominator for row in completed for entry in row)) == expected_denominator
    assert all(entry.denominator == 1 for column in two.columns.values() for entry in column)
    assert all(entry.denominator == 1 for row in three.rows.values() for entry in row)

    moduli = (2, 3, 4, 5, 6, 9, 16, 25, 27, 32, 72, 840)
    for modulus in moduli:
        rows = residues_of_factors(two.rows, three.rows, modulus)
        columns = residues_of_factors(two.columns, three.columns, modulus)
        assert all(
            (dot(rows[row], columns[column]) - value) % modulus == 0
            for (row, column), value in near.targets.items()
        )

    print("50 rows, 53 columns, 297 observations, one varying target")
    print("k = 9: integer rank 3 and squared loss 0")
    print("k = 2: integer rank 4 and latent-dimension-three squared loss 1")
    print("k = 2: rational rank 3 with exact denominators 2 and 3")
    print(f"k = 2: CRT factorizations checked for {len(moduli)} moduli")


if __name__ == "__main__":
    main()
