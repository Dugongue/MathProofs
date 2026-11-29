"""Find a tetrahedral sphere inside a target, together with a simplicial retraction."""

from itertools import combinations, product


def sphere_retract(facets):
    faces = [set(face) for face in facets]
    triangles = {triangle for face in facets for triangle in combinations(sorted(face), 3)}
    vertices = sorted(set().union(*faces))
    for a, b, c in sorted(triangles):
        for d in vertices:
            if d <= c or (a, b, d) not in triangles or (a, c, d) not in triangles or (b, c, d) not in triangles:
                continue
            patch = (a, b, c, d)
            if any(set(patch) <= face for face in faces):
                continue
            fixed = {v: i for i, v in enumerate(patch)}
            rest = [v for v in vertices if v not in fixed]
            for other in product(range(4), repeat=len(rest)):
                colors = dict(fixed)
                colors.update(zip(rest, other))
                if all(len({colors[v] for v in face}) < 4 for face in faces):
                    return {"inclusion": list(patch), "retraction": [colors[v] for v in vertices]}
    return None
