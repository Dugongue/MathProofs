"""Price observations over a shared tuple of unbounded integers."""
from functools import lru_cache
import json
import arithmetic
import sequences
import strategies


def need(ok):
    if not ok:
        raise ValueError("invalid hidden observation problem or proof")


def layout(p):
    need(type(p) is dict and set(p)=={"kind","variables","legal","questions","accept","budget"}
         and p["kind"]=="hidden" and type(p["budget"]) is int and p["budget"]>=0)
    need(type(p["variables"]) is list)
    prefix = [["exists", x] for x in p["variables"]]
    need(arithmetic.recognizes(dict(kind="arithmetic",prefix=prefix,formula=True)))
    def convert(x):
        return sequences.compile_formula(x, prefix)
    q, a = p["questions"], p["accept"]
    need(type(q) is dict and len(q)<=12 and type(a) is dict and a
         and all(type(k) is str and k for k in list(q)+list(a)))
    for row in q.values():
        need(type(row) is dict and set(row)=={"cost","test"} and
             (row["cost"] is None or type(row["cost"]) is int and row["cost"]>=0))
    return (prefix, convert(p["legal"]), [convert(q[k]["test"]) for k in sorted(q)],
            [q[k]["cost"] for k in sorted(q)], {k:convert(a[k]) for k in sorted(a)})


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError, ValueError, KeyError, IndexError, RecursionError):
        return False


def bounds(p):
    _, _, tests, _, a = layout(p)
    return dict(law="reachable observation fibers", questions=len(tests),
                max_integer_queries=(1+len(a))*2**len(tests))


def reduce_game(p, supplied=None):
    from engine import Profile
    prefix, legal, tests, costs, accept = layout(p)
    game = Profile.from_tests(sorted(p["questions"]), costs, accept)
    log = []
    if supplied is not None:
        need(type(supplied) is list)
    def exists(f):
        ask = dict(kind="arithmetic",prefix=prefix,formula=f)
        ev = arithmetic.solve(ask) if supplied is None else supplied[len(log)]
        need(arithmetic.verify(ask, ev))
        log.append(ev)
        return ev["answer"]
    for w in range(1<<game.n):
        parts = [f if w>>i & 1 else ["not",f] for i,f in enumerate(tests)]
        cell = ["and", legal, *parts]
        if not exists(cell):
            continue
        game.worlds |= 1<<w
        for i in range(game.n):
            if w>>i & 1:
                game.bits[i] |= 1<<w
        for a, f in accept.items():
            if not exists(["and",cell,["not",f]]):
                game.ok[a] |= 1<<w
    need(supplied is None or len(log)==len(supplied))
    return game, log


def solve(p):
    if not recognizes(p):
        return None
    game, log = reduce_game(p)
    conflict = game.cell_failure(game.available)
    out = dict(answer=False, certificate=log, reachable=game.worlds.bit_count())
    if conflict is not None:
        out.update(conflict=conflict, additions=game.minimal_extensions())
    else:
        price, tree = game.optimize()
        out.update(answer=price<=p["budget"], price=price, tree=tree)
    return out


def verify(p, result):
    try:
        need(type(result) is dict and type(result["answer"]) is bool)
        need(type(result["certificate"]) is list)
        g, _ = reduce_game(p, result["certificate"])
        fields = {"answer","certificate","reachable"}
        need(type(result["reachable"]) is int and result["reachable"]==g.worlds.bit_count())
        if "tree" not in result:
            need(set(result)==fields|{"conflict","additions"} and not result["answer"])
            block = g.cell_failure(g.available)
            need(block is not None and json.dumps(block,sort_keys=True)==
                 json.dumps(result["conflict"],sort_keys=True))
            return result["additions"]==g.minimal_extensions()
        need(set(result)==fields|{"tree","price"} and type(result["price"]) is int)
        price = g.check_plan(result["tree"],g.worlds)
        need(price==result["price"] and result["answer"]==(price<=p["budget"]))
        @lru_cache(None)
        def loses(s,b):
            if b<0:
                return True
            if g.common(s) is not None:
                return False
            for i in g.available:
                t = s & g.bits[i]
                f = s ^ t
                if f and t and not loses(f,b-g.costs[i]) and not loses(t,b-g.costs[i]):
                    return False
            return True
        return loses(g.worlds,price-1)
    except (ValueError, KeyError, IndexError, TypeError, RecursionError, ArithmeticError):
        return False


def play(tree, read):
    while "ask" in tree:
        bit = read(tree["ask"])
        need(type(bit) is bool)
        tree = tree["true" if bit else "false"]
    return tree["return"]


def compile_strategy(p):
    """Allow the same nonlinear tests in the original finite response games."""
    prefix = [["exists", x] for x in p["variables"]]
    def convert(x):
        return sequences.compile_formula(x, prefix)
    q = dict(p,legal=convert(p["legal"]),signals=list(map(convert,p["signals"])),
             rules=[dict(r,payoffs=list(map(convert,r["payoffs"]))) for r in p["rules"]])
    need(strategies.recognizes(q))
    return q


def examples():
    bit = ["sign",[0,{"n":1}],[[-1,[1]]],[1]]
    p = dict(kind="hidden",variables=["n"],legal=[">=",{"n":1},0],
             questions={"even":dict(test=bit,cost=2)},
             accept={"left":bit,"right":["not",bit]},budget=2)
    return [(p,True),(dict(p,budget=1),False)]
