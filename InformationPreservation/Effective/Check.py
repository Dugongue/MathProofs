"""Finite tests for the countdown construction and the two quantifiers.

Python 3.10+. This models finitely many active states. Countdown states
are numbered k >= 0, active states by negative integers. A child witness
has one auxiliary nonnegative certificate index. Sample the first two
children of each remaining-depth label within a finite sample window.
"""
from functools import lru_cache
from itertools import product


def label(state, depth):
    return depth if state < 0 else min(state, depth)


@lru_cache(maxsize=None)
def buckets(graph, state, depth):
    assert depth > 0
    active = len(graph)
    # In this enumeration active children come first within a certificate.
    if state < 0:
        live = [-j-1 for j in range(active) if graph[-state-1] >> j & 1]
        # Going further in the countdown tail only repeats the last label.
        cap = depth + 2
    else:
        live, cap = [], state
    per_label = {}
    for cert in range(2):
        for child in live + list(range(cap)):
            entry = per_label.setdefault(label(child, depth-1), [])
            if len(entry) < 2:
                entry.append((child, cert))
    assert sorted(per_label) == list(range(label(state, depth)))
    assert all(len(set(b)) == 2 for b in per_label.values())
    return per_label


def read_branch(graph, depth, word):
    state, history = -1, []
    for lab, rank in word:
        step = buckets(graph, state, depth)[lab][rank]
        history.append(step)
        state = step[0]
        depth -= 1
    return tuple(history)


def encode_branch(graph, depth, history):
    state, word = -1, []
    for step in history:
        lab = label(step[0], depth-1)
        bucket = buckets(graph, state, depth)[lab]
        word.append((lab, bucket.index(step)))
        state, depth = step[0], depth-1
    return tuple(word)


def sampled_words(depth, cap, prefix=()):
    yield prefix
    if depth:
        for step in product(range(cap), range(2)):
            yield from sampled_words(depth-1, step[0], prefix+(step,))


def check():
    for graph in product(range(8), repeat=3):
        for state, depth in product(range(-3, 9), range(1, 8)):
            buckets(graph, state, depth)
    print("Label tests passed", buckets.cache_info().currsize)
    # Dead root, infinite ray, and two branching systems.
    examples = [(0, 0, 0), (1, 0, 0), (6, 7, 1), (3, 2, 4)]
    depth = 5
    words = list(sampled_words(depth, depth))
    for graph in examples:
        images = {word: read_branch(graph, depth, word) for word in words}
        assert len(set(images.values())) == len(words)
        for word, steps in images.items():
            assert encode_branch(graph, depth, steps) == word
            if steps:
                assert images[word[:-1]] == steps[:-1]
    print("Distinct sample prefixes per tower", len(words))
    # At depth 1 the first child of a looping root can match countdown 0.
    # At depth 2 that same child must match a positive countdown instead.
    matches = []
    for n in (1, 2):
        code = encode_branch(examples[1], n, ((-1, 0),))
        matches.append(read_branch(examples[0], n, code)[0][0])
    assert matches == [0, 1]
    print("Inconsistent horizon choices detected", matches)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    check()
