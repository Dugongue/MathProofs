"""Register finite Atlas predicates in the Universal Engine."""
import json
import sys
import engine
import covers
import decks
import planes
import trees
import evasion
import total
import packing
import lee
import girth
import line
import reed
import markov


class Adapter:
    def __init__(self, module):
        self.module = module

    def solve(self, atom):
        q = dict(atom)
        if q.pop("kind") != self.module.__name__:
            raise ValueError("wrong adapter")
        if self.module is covers and "edges" in q:
            record = covers.cubic(q)
            return dict(answer=record["answer"], certificate=record)
        if self.module is covers and (set(q) != {"cycles"} or not q["cycles"]):
            raise ValueError("supply nonempty cycles")
        record = self.module.solve(q)
        if self.module is planes:
            answer = bool(record["survivors"])
        elif self.module is trees:
            if "shape" in q or "pattern" in q and q.get("count"):
                answer = record["count"] > 0
            elif "pattern" in q:
                answer = record["universal"]
            else:
                answer = record["completable"]
        else:
            answer = record["answer"]
        return json.loads(engine.canonical(dict(answer=answer, certificate=record)))

    def recognizes(self, atom):
        try:
            self.solve(atom)
            return True
        except (KeyError, ValueError, IndexError, TypeError, ArithmeticError, AttributeError):
            return False

    def verify(self, atom, evidence):
        try:
            return engine.canonical(evidence) == engine.canonical(self.solve(atom))
        except (KeyError, ValueError, IndexError, TypeError, ArithmeticError, AttributeError):
            return False

    def bounds(self, atom):
        return {"law":"exact finite replay", "method":self.module.__name__}


for module in (covers, decks, planes, trees, evasion, total, packing, lee, girth, line, reed, markov):
    engine.MODULES[module.__name__] = Adapter(module)


if __name__ == "__main__":
    sys.exit(engine.main())
