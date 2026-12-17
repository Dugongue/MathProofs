"""Structural solvability and minimum worst-case observation cost."""
import argparse
import hashlib
import json
import sys
from functools import lru_cache
from itertools import combinations
from pathlib import Path

import arithmetic
import geometry
import graphs
import strategies
import jets
import polynomial
import rational
import sequences
import hidden

MODULES = dict(arithmetic=arithmetic, geometry=geometry, graphs=graphs,
               strategies=strategies, jets=jets, polynomial=polynomial,
               rational=rational, sequences=sequences, hidden=hidden)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def canonical(x):
    return json.dumps(x, sort_keys=True, separators=(",", ":"), allow_nan=False)


def identity(p):
    return hashlib.sha256(canonical(p).encode()).hexdigest()


def truth(expr, lookup):
    if type(expr) is bool:
        return expr
    if type(expr) is str:
        return lookup[expr]
    require(type(expr) is list and expr, "invalid formula")
    op, *args = expr
    values = [truth(x, lookup) for x in args]
    if op == "and":
        return all(values)
    if op == "or":
        return any(values)
    if op == "not" and len(values) == 1:
        return not values[0]
    if op == "if" and len(values) == 3:
        return values[1] if values[0] else values[2]
    if op == "xor" and len(values) == 2:
        return values[0] != values[1]
    raise ValueError("unknown operator or arity")


def single(p):
    return {"kind": "portfolio", "atoms": {"test": p}, "goal": "test"}


def attributes(atom, mod):
    if mod is arithmetic:
        prefix, code = arithmetic._parse(atom)
        return {"law": "integer elimination", "variables": len(prefix),
                "alternations": sum(a[0] != b[0] for a,b in zip(prefix, prefix[1:])),
                "linear_atoms": sum(len(row) == 4 for row in code),
                "modular_atoms": sum(row[0] in ("mod", "nmod") for row in code)}
    if mod is graphs:
        task, dom, _, rules, _, _, borders, work = graphs._plan(atom)
        return {"law": "separator elimination", "task": task,
                "variables": len(dom), "relations": len(rules),
                "induced_width": max(map(len, borders), default=0),
                "bag_assignments": work}
    if mod is geometry:
        n, r, _, field = geometry._parse(atom)
        info = geometry._run(atom, True)
        return {"law": "symmetric pencil" if info is True else info["certificate"]["route"],
                "field": field, "matrix_side": n, "single_copy_threshold": r, "power": atom.get("power", 1),
                "uniform_over_positive_powers": True}
    if mod is not strategies:
        return mod.bounds(atom)
    return {"law": "finite views over integer plays", **strategies.bounds(atom)}


class Profile:
    """Finite outcome worlds. Equal normalized JSON means one shared question."""

    @classmethod
    def from_tests(cls, names, costs, answers):
        game = cls.__new__(cls)
        game.names = names
        game.alias = {q:i for i,q in enumerate(names)}
        game.n = len(names)
        game.costs = costs
        game.available = [i for i,c in enumerate(costs) if c is not None]
        game.worlds = 0
        game.ok = {a:0 for a in answers}
        game.bits = [0]*game.n
        game.diagnostics = {}
        return game

    def __init__(self, problem):
        p = problem if problem.get("kind") == "portfolio" else single(problem)
        require(set(p) <= {"kind", "atoms", "costs", "goal", "accept"},
                "unexpected field")
        require(("goal" in p) != ("accept" in p), "choose goal or accept")
        self.decision = "goal" in p
        accept = ({"yes": p["goal"], "no": ["not", p["goal"]]}
                  if self.decision else p["accept"])
        require(isinstance(accept, dict) and accept and all(
            type(a) is str and a for a in accept), "need named answers")
        costs = p.get("costs", {})
        require(isinstance(p["atoms"], dict) and isinstance(costs, dict)
                and costs.keys() <= p["atoms"].keys(), "invalid names or costs")
        self.names, self.atoms, self.costs, self.alias = [], [], [], {}
        known = {}
        for name, atom in sorted(p["atoms"].items()):
            require(type(name) is str and name and type(atom) is dict
                    and type(atom.get("kind")) is str, "invalid atom")
            require(atom["kind"] != "portfolio", "flatten portfolio formulas")
            c = costs.get(name, 1)
            require(type(c) is int and c > 0, "expected positive question price")
            key = canonical(atom)
            if key not in known:
                known[key] = len(self.names)
                self.names.append(name)
                self.atoms.append(atom)
                self.costs.append(c)
            i = known[key]
            require(c == self.costs[i], "shared question has multiple prices")
            self.alias[name] = i
        self.n = len(self.names)
        require(self.n <= 12, "explicit planner supports up to 12 distinct questions")
        self.available, self.diagnostics = [], {}
        for i, atom in enumerate(self.atoms):
            mod = MODULES.get(atom["kind"])
            covered = bool(mod and mod.recognizes(atom))
            if covered:
                self.available.append(i)
            info = {"kind": atom["kind"], "covered": covered,
                    "price": self.costs[i]}
            if covered:
                info.update(attributes(atom, mod))
            self.diagnostics[self.names[i]] = info

        self.worlds = (1 << (1 << self.n)) - 1
        self.bits = [0] * self.n
        self.ok = {a: 0 for a in sorted(accept)}
        for w in range(1 << self.n):
            mask = 1 << w
            for i in range(self.n):
                if (w >> i) & 1:
                    self.bits[i] |= mask
            env = {a: bool((w >> i) & 1) for a, i in self.alias.items()}
            for a, f in accept.items():
                if truth(f, env):
                    self.ok[a] |= mask

    def common(self, worlds):
        return next((a for a, good in self.ok.items() if not worlds & ~good), None)

    def cell_failure(self, indices):
        """An empty intersection needs at most one rejecting world per output."""
        cells = [self.worlds]
        for i in indices:
            cells = [half for s in cells
                     for half in (s & ~self.bits[i], s & self.bits[i]) if half]
        for s in cells:
            if self.common(s) is None:
                block = {}
                for a, good in self.ok.items():
                    bad = s & ~good
                    w = (bad & -bad).bit_length() - 1
                    block[a] = {key: bool((w >> i) & 1)
                                for i, key in enumerate(self.names)}
                return block
        return None

    def minimal_extensions(self):
        hidden = sorted(set(range(self.n)) - set(self.available))
        found = []
        for k in range(1, len(hidden) + 1):
            for extra in combinations(hidden, k):
                if any(old.issubset(extra) for old in found):
                    continue
                if self.cell_failure(self.available + list(extra)) is None:
                    found.append(set(extra))
        return [[self.names[i] for i in sorted(S)] for S in found]

    def optimize(self):
        @lru_cache(None)
        def visit(s):
            answer = self.common(s)
            if answer is not None:
                return 0, {"return": answer}
            best, tree = None, None
            for i in self.available:
                t = s & self.bits[i]
                f = s ^ t
                if not f or not t:
                    continue
                left, l = visit(f)
                right, r = visit(t)
                price = self.costs[i] + max(left, right)
                if best is None or price < best:
                    best, tree = price, {"ask": self.names[i], "false": l, "true": r}
            require(best is not None, "coverage invariant failed")
            return best, tree
        return visit(self.worlds)

    def check_plan(self, tree, worlds):
        if set(tree) == {"return"}:
            require(not worlds & ~self.ok[tree["return"]], "invalid answer")
            return 0
        require(set(tree) == {"ask", "true", "false"}, "invalid node")
        i = self.alias[tree["ask"]]
        hi = worlds & self.bits[i]
        lo = worlds ^ hi
        require(i in self.available and hi and lo, "unavailable or redundant query")
        return self.costs[i] + max(self.check_plan(tree["false"], lo),
                                   self.check_plan(tree["true"], hi))

    def report(self, budget=None):
        require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
        report = {"attributes": self.diagnostics,
                  "aliases": {k: self.names[i] for k, i in self.alias.items()}}
        block = self.cell_failure(self.available)
        if block is not None:
            fixes = self.minimal_extensions()
            return dict(report, rating="needs_coverage" if fixes else "incomplete_contract",
                        conflict=block, minimal_extensions=fixes)
        price, tree = self.optimize()
        require(self.check_plan(tree, self.worlds) == price, "plan replay failed")
        status = "guaranteed" if budget is None or price <= budget else "over_budget"
        return dict(report, rating=status, minimum_worst_cost=price, plan=tree)


def rate(problem, budget=None):
    return Profile(problem).report(budget)


def solve(problem, budget=None):
    p = Profile(problem)
    report = p.report(budget)
    if report["rating"] != "guaranteed":
        return report
    tree, path, paid = report["plan"], {}, 0
    while "ask" in tree:
        name = tree["ask"]
        i = p.alias[name]
        atom = p.atoms[i]
        mod = MODULES[atom["kind"]]
        result = mod.solve(atom)
        require(result is not None and type(result["answer"]) is bool and
                mod.verify(atom, result), "adapter did not deliver checked evidence")
        path[name] = result
        paid += p.costs[i]
        tree = tree["true" if result["answer"] else "false"]
    a = tree["return"]
    return {"rating": "checked", "problem_sha256": identity(problem),
            "answer": (a == "yes") if p.decision else a,
            "paid": paid, "evidence": path}


def verify(problem, result, budget=None):
    """Check the answer from the actual transcript without calling the optimizer."""
    try:
        p = Profile(problem)
        if set(result) != {"rating", "problem_sha256", "answer", "paid", "evidence"}:
            return False
        if result["rating"] != "checked" or result["problem_sha256"] != identity(problem):
            return False
        worlds, paid = p.worlds, 0
        for name, ev in result["evidence"].items():
            i = p.alias[name]
            if p.names[i] != name or type(ev["answer"]) is not bool:
                return False
            atom = p.atoms[i]
            if not MODULES[atom["kind"]].verify(atom, ev):
                return False
            worlds &= p.bits[i] if ev["answer"] else ~p.bits[i]
            paid += p.costs[i]
        a = result["answer"]
        if p.decision:
            if type(a) is not bool:
                return False
            a = "yes" if a else "no"
        return (type(result["paid"]) is int and paid == result["paid"] and
                (budget is None or type(budget) is int and paid <= budget) and
                worlds != 0 and not worlds & ~p.ok[a])
    except (KeyError, TypeError, ValueError, IndexError, AttributeError, ArithmeticError):
        return False



def probe(problem, budget=None):
    """Try to close a specific instance even without a uniform plan."""
    p = Profile(problem)
    require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
    remaining, spent, path = p.worlds, 0, {}
    for i in sorted(range(p.n), key=lambda i: (p.costs[i], i)):
        if p.common(remaining) is not None:
            break
        if budget is not None and spent + p.costs[i] > budget:
            continue
        atom = p.atoms[i]
        mod = MODULES.get(atom["kind"])
        if mod is None:
            continue
        spent += p.costs[i]
        result = mod.solve(atom)
        if result is None:
            continue
        require(type(result["answer"]) is bool and mod.verify(atom, result),
                "invalid certificate")
        path[p.names[i]] = result
        remaining &= p.bits[i] if result["answer"] else ~p.bits[i]
    a = p.common(remaining)
    if a is None:
        return {"rating": "unresolved", "attempt_cost": spent}
    paid = sum(p.costs[p.alias[k]] for k in path)
    proof = {"rating": "checked", "problem_sha256": identity(problem),
             "answer": (a == "yes") if p.decision else a, "paid": paid, "evidence": path}
    return {"rating": "resolved", "attempt_cost": spent, "proof": proof}


def _unique(pairs):
    d = dict(pairs)
    require(len(pairs) == len(d), "duplicate JSON key")
    return d


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["rate", "solve", "verify", "probe", "frontier"])
    parser.add_argument("problem", type=Path)
    parser.add_argument("proof", nargs="?", type=Path)
    parser.add_argument("--budget", type=int)
    args = parser.parse_args()
    def load(path):
        return json.loads(path.read_bytes(), object_pairs_hook=_unique)
    try:
        task = load(args.problem)
        if args.action == "verify":
            require(args.proof is not None, "supply a result file")
            data = load(args.proof)
            ok = verify(task, data.get("proof", data) if isinstance(data, dict) else data,
                        args.budget)
            print(json.dumps({"verified": ok}))
            return 0 if ok else 1
        require(args.proof is None, "unexpected result file")
        if args.action == "frontier":
            require(args.budget is None, "frontier is unbudgeted")
            result = strategies.information_frontier(task)
        else:
            action = {"rate": rate, "solve": solve, "probe": probe}[args.action]
            result = action(task, args.budget)
        print(json.dumps(result, indent=2, allow_nan=False))
        return 0
    except (OSError, ValueError, TypeError, KeyError, AttributeError, IndexError,
            ArithmeticError, RecursionError, MemoryError) as exc:
        print(json.dumps({"rating": "unassessed", "reason": str(exc)}))
        return 2


if __name__ == "__main__":
    sys.exit(main())
