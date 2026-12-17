"""Combine all twelve methods and test serialization and tamper rejection."""
import json
import unittest
import atlas_engine
from test_methods import cases
from test_atlas import examples

E = atlas_engine.engine
new = [
    dict(kind="girth",moduli=[7],arcs=[[0,0,[1]],[1,1,[1]],[0,1,[0]],[1,0,[1]]]),
    dict(kind="markov",maximum=985),
    dict(kind="line",matching=[[0,5],[1,7],[2,9],[3,6],[4,8]],count=True),
    dict(kind="reed",weights=[3]*7,edges=[[i,(i+1)%7] for i in range(7)])]


class Integration(unittest.TestCase):
    def test_all(self):
        atoms = {x["kind"]:x for x in examples+cases+new}
        self.assertEqual(len(atoms),12)
        question = dict(kind="portfolio",atoms=atoms,goal=["and",*atoms])
        proof = json.loads(json.dumps(E.solve(question,12)))
        self.assertTrue(proof["answer"])
        self.assertTrue(E.verify(question,proof,12))
        self.assertFalse(E.verify(question,proof,11))
        for q in new:
            ev = proof["evidence"][q["kind"]]
            saved = ev["certificate"]
            ev["certificate"] = {}
            self.assertFalse(E.verify(question,proof))
            ev["certificate"] = saved

    def test_unresolved(self):
        q = dict(kind="markov",maximum=1325)
        result = E.solve(q)
        self.assertFalse(result["answer"])
        self.assertTrue(E.verify(q,result))


if __name__ == "__main__":
    unittest.main()
