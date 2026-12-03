# Reproducing the finite orbit comparison

The following Python 3 program independently computes both orbit partitions of all 6,561 tensors by generator traversal. The upper and lower transvections generate SL₂ by elementary elimination. Adjoining a reflection generates GL₂ over the ternary field. The two assertions check both directions of the claimed equivalence for every pair without enumerating all pairs individually.

```python
from collections import deque
from itertools import product

tensors = list(product(range(3), repeat=8))
upper = (1, 1, 0, 1)
lower = (1, 0, 1, 1)
reflection = (2, 0, 0, 1)


def act(tensor, mode, matrix):
    bit = 1 << mode
    result = []
    for position in range(8):
        first = position & ~bit
        row = 2 if position & bit else 0
        entry = matrix[row] * tensor[first] + matrix[row + 1] * tensor[first | bit]
        result.append(entry % 3)
    return tuple(result)


def partition(generators):
    labels = {}
    for tensor in tensors:
        if tensor in labels:
            continue
        labels[tensor] = tensor
        queue = deque([tensor])
        while queue:
            current = queue.popleft()
            for mode in range(3):
                for generator in generators:
                    other = act(current, mode, generator)
                    if other not in labels:
                        labels[other] = tensor
                        queue.append(other)
    return labels


def slice_bias(tensor, mode):
    j, k = [leg for leg in range(3) if leg != mode]
    total = 0
    for a, b in product(range(3), repeat=2):
        entries = []
        for u, v in product(range(2), repeat=2):
            index = (u << j) | (v << k)
            entries.append(a * tensor[index] + b * tensor[index | (1 << mode)])
        x, y, z, w = entries
        total += (0, 1, -1)[(x * w - y * z) % 3]
    return total


ordinary = partition([upper, lower, reflection])
special = partition([upper, lower])
by_special = {}
by_observation = {}
for tensor in tensors:
    observation = (ordinary[tensor], *(slice_bias(tensor, i) for i in range(3)))
    assert by_special.setdefault(special[tensor], observation) == observation
    assert by_observation.setdefault(observation, special[tensor]) == special[tensor]
print(len(set(ordinary.values())), len(by_special), len(by_observation))
```
