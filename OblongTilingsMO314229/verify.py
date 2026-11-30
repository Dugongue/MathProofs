import json
from pathlib import Path


data = json.loads(Path(__file__).with_name("coordinates.json").read_text())
assert data["N"] == 38
assert [square["side"] for square in data["squares"]] == [28, 60]

used = set()
for square in data["squares"]:
    side = square["side"]
    covered = set()
    for k, x, y, width, height in square["tiles"]:
        assert 1 <= k <= data["N"] and k not in used
        assert sorted((width, height)) == [k, k + 1]
        assert 0 <= x <= side - width and 0 <= y <= side - height

        cells = {
            (i, j)
            for i in range(x, x + width)
            for j in range(y, y + height)
        }
        assert covered.isdisjoint(cells)
        covered.update(cells)
        used.add(k)

    assert len(covered) == side**2

unused = sorted(set(range(1, data["N"] + 1)) - used)
assert unused == data["unused"]
assert len(used) == 17 and len(unused) == 21
assert sum(k * (k + 1) for k in unused) == 124**2
print("Verified the two square tilings and the unused area.")


seed = {"side": 34, "tiles": [
    (13, 0, 0, 26, 13),
    (8, 26, 0, 8, 16),
    (10, 0, 13, 20, 10),
    (3, 20, 13, 6, 3),
    (7, 20, 16, 14, 7),
    (11, 0, 23, 22, 11),
    (6, 22, 23, 12, 6),
    (5, 22, 29, 10, 5),
    (2, 32, 29, 2, 4),
    (1, 32, 33, 2, 1),
]}
assert seed["side"] == 34
assert sorted(tile[0] for tile in seed["tiles"]) == [1, 2, 3, 5, 6, 7, 8, 10, 11, 13]
covered = set()
for k, x, y, width, height in seed["tiles"]:
    assert sorted((width, height)) == [k, 2*k]
    assert 0 <= x <= 34 - width and 0 <= y <= 34 - height
    cells = {(i, j) for i in range(x, x + width) for j in range(y, y + height)}
    assert covered.isdisjoint(cells)
    covered.update(cells)

assert len(covered) == 34**2
print("Verified the seed for the scalable construction.")
