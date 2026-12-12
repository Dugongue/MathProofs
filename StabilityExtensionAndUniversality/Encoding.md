# Reproducing the thirteen marks

The decimal inputs and hashes below accompany the [rank-three completion proof](Completion.md). Save the two Python listings under their indicated filenames in one directory. Run `python marks.py --online` with Python 3.10 or newer. It reads only the thirteen text tables from the pinned Cryptids revision, checks the enumeration counts and the round trips, and prints the tab-separated rows. Compare the digests and integers with the first listing. Running `python count_bounds.py` gives the size bounds independently.

### marks.tsv

~~~text
machine	states	mark_bits	mark_decimal	sha256
brocard_22	22	212	4774114907013622824265415820482993475985679105006194169330671146	3c6e97cb1d1a63d2876f2f5de8b63f33dafcb41be3224fa7048d84e5fe1b323c
brocard_23	23	223	10888481191884864135530408619398385274042437091723943588697117615386	e63613e8dd50d034305ce5c3f6b755a5565dabcfa8f1bd4f9c0838c0e33e466b
brocard_26	26	257	123866014612543219162526685340451085962148766173994547545101842181136702483318	c8dcbf0f5cb26036357b671d970df1712e0972fa0dd47f616fee6253512a03ec
catalan_mersenne_16	16	147	101277130224632197398090144042448802433416188	43242b1fb60ec6f0c7b5238e065f8f47e35d855472a61fc1232a29187c0875ee
catalan_mersenne_18	18	168	306791680837566641960658779804293308775436101595842	0b47aae8523036f40aec5708d6291436a3095ba06a262953bac58fdcd7015d7a
kurepa_18	18	167	132615462910786010727582033801151429712786525191294	2b1b405805694f258e0d50feca35df7a11d568197fa3025c6bbaaf25d4344161
legendre_20	20	190	1151890514007439079339844018204679721762821815329718503976	bf47c312d1ac0d9daa3aef834f930fafe8065ebfecf057c31a354d38c81073eb
lemoine_24	24	235	28387412197439816142826488221315703352444659897535664125636997010338902	7f20d739ecaf2aa9b054488c0725a070a56762dd8902c2953ffd989eb5d394dd
lemoine_25	25	246	70376129851040665116487046221287691479897972872085601065629148567802462590	01f7c013d697e0294628970e349fbbf8f863939f0926dbabf780e865290dcce9
odd_perfect_24	24	234	18515274454303003390443480211288078197712142955407734175074105503709054	db44aeea24e1204ee0b7556e9f890d3aeaef470c319aa7ce6eba4dba5d8a78e5
oppermann_21	21	201	2141890185630517040639691215617274929667066728081310758123186	56230397c502df9f5e671e0719f8da39341ace859c806362df54300593a1898f
riemann_80	80	922	19209447810637324056233681112266779330698076719012269048557035847635260026650100274706406940866674984370904062807026478451363660535417082940352499027722281265922965580335141721768628796105629594450600802395704809175456228549261135355726845217135678178912283404440600936541715396	0a5b3edd9f54f15bbc6002c528eaeb1449a256f8e204e7cdfdcbc10771ae3b02
zf_157	157	1961	105856869757545953574460013062777515129361779882391789482550167357400755074837058105855382325012283324722634859094627388249925469761960813409212923327117624481862458898011457905642802508460306420059834965652530160413072046666918464000422886096722880773807935465716990627424772197020288333679363367775378577179529221105210859644504058008636278883761097743301484540167500361886645752460962874966718078349948912118303336239458647178275446028764483015224995178487939107291906646211962073644119655247355675778656681076654145773114774141483230796696529475413728228171483332820747390962626263124010	6019f156e33302e039816cec67b4a14d9257bb4e00567097454953a4d45a575e
~~~

### count_bounds.py

~~~python
"""Reproduce the integer bounds in Completion.md using only the standard library."""
from math import comb, factorial


def accessible(m, extra, prev):
    # First move writes a bit, goes right, and targets a noninitial state.
    alphabet = 4 * m + extra
    total = 2 * (m - 1) * alphabet ** (2 * m - 1)
    for j in range(1, m):
        total -= comb(m - 1, j - 1) * prev[j] * alphabet ** (2 * (m - j))
    return total


def sizes(limit):
    counts = [[0], [0]]
    size = 1  # Machine that halts on its first step.
    for m in range(1, limit + 1):
        for h, prev in enumerate(counts):
            prev.append(accessible(m, h, prev))
        new, rem = divmod(counts[1][m] - counts[0][m], factorial(m - 1))
        assert rem == 0 and new >= 0
        size += new
        yield m, size, (2 * (size - 1)).bit_length()


if __name__ == "__main__":
    for m, size, bits in sizes(157):
        if m in (1, 2, 3, 6, 16, 18, 20, 21, 22, 23, 24, 25, 26, 80, 157):
            print(m, size if m <= 3 else "-", bits)
~~~

### marks.py

~~~python
"""Compute the even integer marks used in Completion.md. Python 3.10+, standard library.

By default read NAME.txt next to the script. Use --online to read public
text tables from the pinned Cryptids revision without writing any files.
"""
from functools import cache
from hashlib import sha256
from pathlib import Path
import sys
import urllib.request

from count_bounds import sizes

BASE = "https://raw.githubusercontent.com/google-deepmind/cryptids/917f801ad99c37e146af0f4d6d81f07a64c0d04e/"
NAMES = ("brocard_22", "brocard_23", "brocard_26", "catalan_mersenne_16",
         "catalan_mersenne_18", "kurepa_18", "legendre_20", "lemoine_24",
         "lemoine_25", "odd_perfect_24", "oppermann_21", "riemann_80", "zf_157")
SIZES = {m: size for m, size, _ in sizes(157)}


def source(name):
    if "--online" in sys.argv:
        prefix = "third_party/jamesyc_busybeaver/" if name == "zf_157" else "artifacts/"
        with urllib.request.urlopen(BASE + prefix + name + "/machine.txt", timeout=20) as r:
            return r.read()
    return Path(__file__).with_name(name + ".txt").read_bytes()


def canonical(data):
    rows = [line.split() for line in data.decode("ascii").splitlines() if line.strip()]
    assert all(len(r) == 2 for r in rows)
    order = [0]
    mirror = rows[0][0][1] == "L"
    tokens = []
    for i in order:  # breadth first, including states appended during iteration
        for t in rows[i]:
            if t == "---":
                tokens.append(None)
                continue
            q = int(t[2:])
            assert 0 <= q < len(rows) and t[0] in "01" and t[1] in "LR"
            if q not in order:
                order.append(q)
            tokens.append((int(t[0]), int((t[1] == "R") != mirror), order.index(q)))
    assert tokens[0] in [(0, 1, 1), (1, 1, 1)] and None in tokens
    return tokens


def encode(tokens):
    m = len(tokens) // 2

    @cache
    def count(i, d, halted):
        if i == 2 * m:
            return int(d == m and halted)
        if i >= 2 * d or d + 2 * m - i < m:
            return 0
        return (count(i + 1, d, True) + 4 * d * count(i + 1, d, halted)
                + (4 * count(i + 1, d + 1, halted) if d < m else 0))

    assert 2 * count(1, 2, False) == SIZES[m] - SIZES[m - 1]

    def alternatives(i, d, halted):
        if i == 0:
            for a in (0, 1):
                yield (a, 1, 1), 2, False
            return
        yield None, d, True
        for a in (0, 1):
            for r in (0, 1):
                for q in range(min(d + 1, m)):
                    yield (a, r, q), max(d, q + 1), halted

    rank, d, halted = 0, 1, False
    for i, token in enumerate(tokens):
        for t, new, h in alternatives(i, d, halted):
            if token == t:
                d, halted = new, h
                break
            rank += count(i + 1, new, h)
        else:
            raise ValueError(token)
    assert d == m and halted
    mark = 2 * (SIZES[m - 1] + rank)
    assert 2 * SIZES[m - 1] <= mark < 2 * SIZES[m]

    # Decode the mark and compare every normalized transition.
    decoded, d, halted = [], 1, False
    residue = mark // 2 - SIZES[m - 1]
    for i in range(2 * m):
        for t, new, h in alternatives(i, d, halted):
            weight = count(i + 1, new, h)
            if residue < weight:
                decoded.append(t)
                d, halted = new, h
                break
            residue -= weight
        else:
            raise ValueError(residue)
    assert residue == 0 and decoded == tokens
    count.cache_clear()
    return mark


if __name__ == "__main__":
    print("machine\tstates\tmark_bits\tmark_decimal\tsha256")
    for name in NAMES:
        data = source(name)
        tokens = canonical(data)
        m = len(tokens) // 2
        assert m == int(name.rsplit("_", 1)[1])
        code = encode(tokens)
        print(name, m, code.bit_length(), code, sha256(data).hexdigest(), sep="\t")
~~~
