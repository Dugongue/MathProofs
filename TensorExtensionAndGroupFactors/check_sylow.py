"""Compare the elementary-kernel lift formula with direct map enumeration."""

from collections import Counter
from itertools import product
from math import prod


class AbelianGroup:
    def __init__(self, moduli):
        self.elements = tuple(product(*(range(modulus) for modulus in moduli)))
        indices = {element: i for i, element in enumerate(self.elements)}
        self.size = len(self.elements)
        self.add = [
            [
                indices[tuple((a + b) % modulus
                              for a, b, modulus in zip(x, y, moduli))]
                for y in self.elements
            ]
            for x in self.elements
        ]
        self.powers = [[self.scale(n, x) for x in range(self.size)]
                       for n in range(1 + max((3, *moduli)))]
        self.orders = [next(n for n in range(1, len(self.powers))
                            if self.powers[n][x] == 0)
                       for x in range(self.size)]
        self.basis = [indices[tuple(int(i == j) for i in range(len(moduli)))]
                      for j in range(len(moduli))]

    def scale(self, coefficient, element):
        value = 0
        for _ in range(coefficient):
            value = self.add[value][element]
        return value

    def extend(self, subgroup, element):
        return frozenset(self.add[x][self.powers[n][element]]
                         for x in subgroup for n in range(self.orders[element]))

    def subgroups(self):
        subgroups = [frozenset({0})]
        seen = set(subgroups)
        for subgroup in subgroups:
            for element in set(range(self.size)) - subgroup:
                larger = self.extend(subgroup, element)
                if larger not in seen:
                    seen.add(larger)
                    subgroups.append(larger)
        return subgroups

    def relative_generators(self, start, target):
        subgroup = start
        generators = []
        while subgroup != target:
            element = max(target - subgroup, key=lambda x: (self.orders[x], x))
            generators.append(element)
            subgroup = self.extend(subgroup, element)
        return generators

    def evaluate(self, coefficients, images):
        value = 0
        for coefficient, image in zip(coefficients, images):
            value = self.add[value][self.powers[coefficient % self.orders[image]][image]]
        return value


def marked_isomorphisms(source, mark, target, other_mark):
    generators = source.relative_generators(frozenset({0}), mark)
    coefficients = {}
    for c in product(*(range(source.orders[g]) for g in generators)):
        x = source.evaluate(c, generators)
        coefficients.setdefault(x, c)
    for images in product(other_mark, repeat=len(generators)):
        mapping = {x: target.evaluate(coefficients[x], images) for x in mark}
        if len(set(mapping.values())) != len(mark):
            continue
        if all(mapping[source.add[x][y]] == target.add[mapping[x]][mapping[y]]
               for x in mark for y in mark):
            yield mapping


def direct_injections(domain, codomain):
    image_choices = [[y for y in range(codomain.size)
                      if codomain.scale(domain.orders[x], y) == 0]
                     for x in domain.basis]
    maps = []
    for images in product(*image_choices):
        mapping = tuple(codomain.evaluate(c, images) for c in domain.elements)
        if len(set(mapping)) == domain.size:
            maps.append(mapping)
    return maps


def test(q):
    types = [(), (q,), (q, q), (q*q,), (q*q, q)]
    if q == 2:
        types.append((4, 4))
    groups = [AbelianGroup(moduli) for moduli in types]
    subgroups = {group: group.subgroups() for group in groups}
    comparisons = passing = 0
    for domain, codomain in product(groups, repeat=2):
        all_injections = direct_injections(domain, codomain)
        domain_multiples = set(domain.powers[q])
        codomain_multiples = set(codomain.powers[q])
        codomain_torsion = {y for y in range(codomain.size)
                            if codomain.powers[q][y] == 0}
        for mark in subgroups[domain]:
            if not domain_multiples <= mark:
                continue
            lifts = domain.relative_generators(mark, frozenset(range(domain.size)))
            doubled = [domain.powers[q][x] for x in lifts]
            m = len(lifts)
            mark_order = tuple(sorted(mark))
            by_restriction = Counter(tuple(mapping[x] for x in mark_order)
                                     for mapping in all_injections)
            relation_subgroup = frozenset(domain.powers[q][x] for x in mark)
            for multiple in doubled:
                relation_subgroup = domain.extend(relation_subgroup, multiple)
            k = 0
            relation_index = len(relation_subgroup) // len({domain.powers[q][x] for x in mark})
            while relation_index > 1:
                assert relation_index % q == 0
                relation_index //= q
                k += 1
            for other_mark in subgroups[codomain]:
                if len(other_mark) != len(mark):
                    continue
                torsion_overlap = len(codomain_torsion & other_mark)
                j_size = len(codomain_torsion) // torsion_overlap
                for embedding in marked_isomorphisms(domain, mark, codomain, other_mark):
                    formula = 0
                    if all(embedding[multiple] in codomain_multiples for multiple in doubled):
                        if j_size >= q ** (m-k):
                            formula = torsion_overlap ** m * j_size ** k * prod(
                                j_size - q ** i for i in range(m-k))
                    restriction = tuple(embedding[x] for x in mark_order)
                    assert formula == by_restriction[restriction], (
                        q, domain.elements, codomain.elements, mark, other_mark, embedding)
                    comparisons += 1
                    passing += formula > 0
    return comparisons, passing


if __name__ == "__main__":
    for prime in (2, 3):
        tests, nonzero = test(prime)
        print(f"q={prime}: verified {tests} marked comparisons ({nonzero} nonzero)")
