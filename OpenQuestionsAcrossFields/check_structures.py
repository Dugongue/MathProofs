"""Exact finite checks of the local relations used in the origami proofs."""

from itertools import product


def check_degree_gadgets():
    # Two private triangle vertices each have required selected degree one.
    terminal_counts = {
        a + b for a, b, c in product((0, 1), repeat=3) if a + c == b + c == 1
    }
    assert terminal_counts == {0, 2}
    # A degree-one subdivision complements the selected wire bit.
    complements = {(a, b) for a, b in product((0, 1), repeat=2) if a + b == 1}
    assert complements == {(0, 1), (1, 0)}
    for k in range(1, 13):
        allowed = {i for i in range(2 * k + 1) if k + 1 - i in terminal_counts}
        assert allowed == {k - 1, k + 1}
        wire_states = {
            (i, y)
            for i in range(2 * k + 2)
            for output, y in complements
            if i + output == k + 1
        }
        assert wire_states == {(k, 0), (k + 1, 1)}


def check_strip_blocks():
    # Each of the three positions stores two face bits, hence four colors.
    colors = range(4)
    boundary_colors = [None, *colors]
    largest_diameter = 0
    largest_block = 0
    for left, right in product(boundary_colors, repeat=2):
        private_left = [None] if left is None else colors
        private_right = [None] if right is None else colors
        states = {
            state
            for state in product(colors, private_left, private_right)
            if not (left == state[0] == state[1] or right == state[0] == state[2])
        }
        edges = {}
        for state in states:
            neighbors = set()
            for i, color in enumerate(state):
                if color is not None:
                    for bit in (1, 2):
                        changed = state[:i] + (color ^ bit,) + state[i + 1 :]
                        if changed in states:
                            neighbors.add(changed)
            edges[state] = neighbors
        largest_block = max(largest_block, len(states))
        for start in states:
            distances = {start: 0}
            layer = [start]
            for state in layer:
                for neighbor in edges[state]:
                    if neighbor not in distances:
                        distances[neighbor] = distances[state] + 1
                        layer.append(neighbor)
            assert len(distances) == len(states)
            largest_diameter = max(largest_diameter, max(distances.values()))
    return largest_block, largest_diameter


if __name__ == "__main__":
    check_degree_gadgets()
    block, diameter = check_strip_blocks()
    print("PASS: terminal and complemented-wire degrees")
    print(f"PASS: all conditioned strip blocks connected, max size {block}, diameter {diameter}")
