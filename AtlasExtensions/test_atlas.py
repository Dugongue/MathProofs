"""Replay every adapter through the core and reject modified records."""
import json
import atlas_engine

E = atlas_engine.engine
examples = [
    dict(kind="covers", cycles=[[0,1,2,3,4],[0,2,4,1,3]]),
    dict(kind="trees", width=3, shape=[[0,1],[0,2],[1,0],[2,0]]),
    dict(kind="planes", g=1,u=2,s=3,r=1,v=1,lo=0,hi=70,primes=[3,5,7,13]),
    dict(kind="decks", vertices=7, edges=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3],
                                       [0,4],[1,4],[0,5],[1,5],[0,6],[1,6]])]


def test():
    for q in examples + [dict(kind="covers",edges=[[0,1]]*3), dict(kind="covers",cycles=[[0,1,2],[0,1,2]])]:
        result = json.loads(json.dumps(E.solve(q)))
        assert E.verify(q, result)
        print(q["kind"], result["answer"])
        result["evidence"]["test"]["certificate"] = {}
        assert not E.verify(q, result)
    q = {"kind":"portfolio", "atoms":dict(zip("abcd",examples)),
         "goal":["and","a","b","c","d"]}
    result = E.solve(q,4)
    assert E.verify(q,result,4)
    assert not E.verify(q,result,0)
    print("Integrated replay passed")


if __name__ == "__main__":
    test()
