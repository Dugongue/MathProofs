# Exact lattice calculations

The following Python 3 code checks the Gram determinant, integral change of basis and height pairing by exact arithmetic. Run with assertions enabled.

```python
"""Exact Gram and height calculations for the four-vertex surface."""
from fractions import Fraction


def determinant(matrix):
    if not matrix:
        return 1
    return sum((-1)**i * pivot * determinant([row[:i]+row[i+1:] for row in matrix[1:]])
               for i,pivot in enumerate(matrix[0]) if pivot)


def main():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    edges = ["AB", "AC", "AD", "BC", "BD", "CD"]
    matching = {"AB", "CD"}
    M = [[1 if vertex not in edge else 2 if edge in matching else 0
          for vertex in "ABCD"] for edge in edges]
    G = [[2*int(i != j) for j in range(6)] + M[i] for i in range(6)]
    G += [[M[j][i] for j in range(6)] + [-2*int(i == j) for j in range(4)]
          for i in range(4)]
    assert determinant(G) == -320
    a,b,c,d,e,f,A,B,C,D = range(10)
    T = [{a:1},{C:1},{b:1,A:-1},{a:1,c:-1,A:1},{d:1,B:-1},{a:1,e:-1,B:1}]
    V = [{A:1},{B:1},{D:1},{f:1}]
    assert abs(determinant([[v.get(i,0) for i in range(10)] for v in T+V])) == 1

    def dot(x,y):
        return sum(v*w*G[i][j] for i,v in x.items() for j,w in y.items())

    trivial = [[dot(x,y) for y in T] for x in T]
    assert trivial[:2] == [[0,1,0,0,0,0],[1,-2,0,0,0,0]]
    assert trivial[2:] == [[-2*int(i == j) for j in range(6)] for i in range(2,6)]

    def correction(x,y):
        u,v = ([dot(z,t) for t in T] for z in (x,y))
        return (2*u[0]*v[0] + u[1]*v[0] + u[0]*v[1]
                - Fraction(sum(u[i]*v[i] for i in range(2,6)),2))

    height = [[correction(x,y)-dot(x,y) for y in V] for x in V]
    assert height == [[7,6,2,9],[6,7,2,9],[2,2,2,2],[9,9,2,14]]
    assert determinant(height) == 20
    print("Verified Gram determinant -320, basis change, and height matrix of determinant 20.")


if __name__ == "__main__":
    main()

```
