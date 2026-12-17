"""Replay real finite problems through all eight extensions."""
import unittest
import json
import atlas_engine
from test_atlas import examples

E = atlas_engine.engine
cases = [
    dict(kind="evasion",parts=[4,1,1,1,1,1],
         forbidden=[[5,1,1,1,1],[4,2,1,1,1],[3,2,2,2]]),
    dict(kind="total",size=6,blocks=3,
         cross=[[6*j+i,6*((j+1)%3)+i] for i in range(6) for j in range(3)]),
    dict(kind="packing",width=2,blocks=3,red=[[0,2],[1,3],[2,4],[3,5]],
         blue=[[0,2],[1,3],[2,4],[3,5]]),
    dict(kind="lee",n=3,radius=5,minimum=5,maximum=5)]


class Replay(unittest.TestCase):
    def test_combined(self):
        atoms = {q['kind']:q for q in examples+cases}
        goal = dict(kind='portfolio',atoms=atoms,goal=['and',*atoms])
        result = json.loads(json.dumps(E.solve(goal,8)))
        self.assertTrue(result['answer'])
        self.assertEqual(result['paid'],8)
        self.assertTrue(E.verify(goal,result,8))
        self.assertFalse(E.verify(goal,result,7))
        for q in cases:
            ev = result['evidence'][q['kind']]
            cert = ev['certificate']
            ev['certificate'] = {}
            self.assertFalse(E.verify(goal,result))
            ev['certificate'] = cert

    def test_outside(self):
        for q in [dict(kind='lee',n=3,radius=4,minimum=3),
                  dict(kind='evasion',parts=[3,2,2],threshold=4)]:
            result = E.solve(q)
            self.assertFalse(result['answer'])
            self.assertTrue(E.verify(q,result))


if __name__ == '__main__':
    unittest.main()
