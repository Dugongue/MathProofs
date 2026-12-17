"""Uniform strategies under partial observations of an unbounded integer play."""
from itertools import product
from math import prod
import arithmetic
import graphs


def _need(ok):
    if not ok:
        raise ValueError("Invalid strategy problem or transcript")


def _sentence(p, formula):
    return {"kind": "arithmetic", "prefix": [["exists", v] for v in p["variables"]],
            "formula": formula}


def _layout(p):
    _need(type(p) is dict and set(p) == {
        "kind", "variables", "legal", "signals", "players", "rules"})
    _need(p["kind"] == "strategies" and all(type(p[k]) is list for k in
          ["variables", "signals", "players", "rules"]))
    _need(arithmetic.recognizes(_sentence(p, p["legal"])))
    for signal in p["signals"]:
        _need(arithmetic.recognizes(_sentence(p, signal)))
    dom, offset = [], []
    players = p["players"]
    for player in players:
        _need(type(player) is dict and set(player) == {"sees", "actions"})
        d, sees = player["actions"], player["sees"]
        _need(type(d) is int and d > 0 and type(sees) is list)
        _need(all(type(i) is int and 0 <= i < len(p["signals"]) for i in sees))
        _need(len(set(sees)) == len(sees))
        offset.append(len(dom))
        dom.extend([d] * (1 << len(sees)))
    tests, scopes = 0, []
    for rule in p["rules"]:
        _need(type(rule) is dict and set(rule) == {"players", "payoffs"})
        P, F = rule["players"], rule["payoffs"]
        _need(type(P) is list and type(F) is list)
        _need(all(type(i) is int and 0 <= i < len(players) for i in P)
              and len(set(P)) == len(P))
        _need(len(F) == prod(players[i]["actions"] for i in P))
        for f in F:
            _need(arithmetic.recognizes(_sentence(p, f)))
        seen = sorted({i for j in P for i in players[j]["sees"]})
        for bits in product((0, 1), repeat=len(seen)):
            vals = dict(zip(seen, bits))
            cond = ["and", p["legal"]]
            for i in seen:
                s = p["signals"][i]
                cond.append(s if vals[i] else ["not", s])
            scope = []
            for j in P:
                code = 0
                for i in players[j]["sees"]:
                    code = 2 * code + vals[i]
                scope.append(offset[j] + code)
            scopes.append((scope, cond, F))
            tests += len(F)
    return dom, scopes, tests


def _graph(dom, scopes):
    return {"kind": "graphs", "domains": dom, "constraints": [
        {"scope": scope, "allowed": []} for scope, _, _ in scopes]}


def bounds(p):
    dom, scopes, tests = _layout(p)
    return {"strategy_entries": len(dom), "integer_queries": tests,
            "bag_assignments": graphs.bound(_graph(dom, scopes))}


def recognizes(p):
    try:
        _layout(p)
        return True
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError):
        return False


def _compile(p, supplied=None):
    dom, scopes, tests = _layout(p)
    graph = _graph(dom, scopes)
    if supplied is not None:
        _need(type(supplied) is list and len(supplied) == tests)
    evidence = []
    for constraint, (scope, cond, F) in zip(graph["constraints"], scopes):
        actions = product(*(range(dom[i]) for i in scope))
        for moves, f in zip(actions, F, strict=True):
            query = _sentence(p, ["and", cond, ["not", f]])
            result = arithmetic.solve(query) if supplied is None else supplied[len(evidence)]
            _need(arithmetic.verify(query, result))
            if not result["answer"]:
                constraint["allowed"].append(list(moves))
            evidence.append(result)
    return graph, evidence


def solve(p):
    if not recognizes(p):
        return None
    graph, checks = _compile(p)
    decision = graphs.solve(graph)
    _need(graphs.verify(graph, decision))
    return {"answer": decision["answer"], "work": len(checks) + decision["work"],
            "certificate": {"checks": checks, "decision": decision}}


def verify(p, result):
    try:
        _need(type(result) is dict and set(result) == {"answer", "work", "certificate"})
        c = result["certificate"]
        _need(type(c) is dict and set(c) == {"checks", "decision"}
              and type(c["checks"]) is list)
        graph, checks = _compile(p, c["checks"])
        d = c["decision"]
        return (graphs.verify(graph, d) and result["answer"] is d["answer"]
                and type(result["work"]) is int
                and result["work"] == len(checks) + d["work"])
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError, AttributeError):
        return False


def examples():
    x = ["mod", {"x": 1}, 1, 2]
    y = ["mod", {"y": 1}, 1, 2]
    odd = ["mod", {"x": 1, "y": 1}, 1, 2]
    even = ["not", odd]

    def task(view):
        return {"kind": "strategies", "variables": ["x", "y"],
                "signals": [x, y], "legal": True,
                "players": [{"sees": [0], "actions": 2},
                            {"sees": view, "actions": 2}],
                "rules": [{"players": [0, 1], "payoffs": [even, odd, odd, even]}]}
    return [(task([1]), True), (task([]), False)]



def information_frontier(problem):
    """Every minimal winning information extension and maximal losing one."""
    from itertools import combinations
    _need(recognizes(problem))
    candidates = [(j, i) for j, a in enumerate(problem["players"])
                  for i in range(len(problem["signals"])) if i not in a["sees"]]
    wins, losses = {}, {}
    for k in range(len(candidates) + 1):
        for extra in combinations(candidates, k):
            s = frozenset(extra)
            if any(old <= s for old in wins):
                continue
            p = dict(problem)
            p["players"] = [dict(actions=a["actions"], sees=list(a["sees"]))
                            for a in problem["players"]]
            for j, i in extra:
                p["players"][j]["sees"].append(i)
            r = solve(p)
            _need(verify(p, r))
            if r["answer"]:
                wins[s] = r
            else:
                losses = {old: z for old, z in losses.items() if not old < s}
                losses[s] = r
    def rows(d):
        return [{"add": [list(t) for t in sorted(s)], "proof": z} for s, z in d.items()]
    edges = [[i for i, t in enumerate(candidates) if t not in s] for s in losses]
    result = {"minimal_winning": rows(wins), "maximal_losing": rows(losses),
              "candidate_order": [list(t) for t in candidates], "edges": edges}
    if edges and wins:
        task = {"kind": "graphs", "task": "catalyst", "vertices": len(candidates),
                "edges": edges, "budget": 1 << len(candidates)}
        proof = graphs.solve(task)
        _need(graphs.verify(task, proof))
        _need(proof["certificate"]["optimum"] == 1 << min(map(len, wins)))
        result["cover"] = proof
    return result


def from_edges(n, edges):
    """One integer and one binary action realize an arbitrary access rule."""
    _need(type(n) is int and n >= 0 and type(edges) is list)
    for e in edges:
        _need(type(e) is list and all(type(i) is int and 0 <= i < n for i in e))
    zero = ["=", {"x": 1}, 0]
    signals = [["or"] + [["=", {"x": 1}, j + 1] for j, e in enumerate(edges) if i in e]
               for i in range(n)]
    return {"kind": "strategies", "variables": ["x"],
            "legal": ["and", [">=", {"x": 1}, 0], ["<=", {"x": 1}, len(edges)]],
            "players": [{"sees": [], "actions": 2}], "signals": signals,
            "rules": [{"players": [0], "payoffs": [zero, ["not", zero]]}]}
