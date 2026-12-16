# Constructing and checking the pair

Save the three Python blocks using the filenames indicated. With Python 3.10 or later and assertions enabled, run the following in the same directory. Only the first program requires SymPy, tested with version 1.14.

~~~sh
python make_pair.py pair.json
python check_rigidity.py
python verify_pair.py pair.json
~~~

The first program generates the two tensors and the length-109 integral decomposition. The [data](PairData.md) are also provided directly. The second program checks the combinatorial and modular requirements used in the [proof](Counterexample.md). The third reads the certificate independently using standard-library integer arithmetic and checks every slice including the zero blocks, as well as flattening ranks at selected primes. These checks complement the argument excluding arbitrary shorter lists.

## Choices of lattice bases

The programs use the first 42 primes at least 17 passing the deletion test with the first seven positions and each color pair. The second program verifies the separate one-position deletions for the actual assignments. The first table starts at 37 and ends at 139, the second starts at 149 and ends at 257.

In the code X is the matrix called U in the proof. Solve its weighted kernel equations for the first ten coordinates in terms of the last sixteen. The denominators divide the squarefree product L. At each prime p dividing L, the last sixteen entries must satisfy the rows of the weighted power matrix corresponding to the first ten multipliers divisible by p. These conditions suffice by squarefreeness. The columns of G generate the allowed lattice by the Chinese remainder theorem. They include L times each coordinate unit and lifts of a kernel basis at each p multiplied by L/p. Column Hermite normal form gives a basis. Append the value of w to each full kernel vector and take column Hermite normal form again. The first fifteen columns give the kernel of w, and the last achieves the positive generator of its image. Transposing produces the rows in the proof.

## Construction and all direct-sum identities

make_pair.py

~~~python
"""Exact construction and verification. Python 3.10+ and SymPy 1.14."""
from itertools import combinations, count
from math import gcd, prod
from sympy import Matrix, zeros, eye, isprime, GF
from sympy.matrices.normalforms import hermite_normal_form as hnf

E = (0,1,6,10,23,26,34,41,53,55)
A = Matrix([[j**i for j in range(1,17)] for i in E])
X = eye(10).row_join(A)
w = Matrix([[1]*7+[0]*19])
pairs = list(combinations(range(7),2))


def mod(B,p):
    return B.to_DM().convert_to(GF(p))


def primes():
    table = []
    for p in count(17):
        if not isprime(p):
            continue
        for pair in pairs:
            cols = [j for j in range(7,26) if j%7 not in pair]
            if mod(X[:,cols],p).rank()!=10:
                break
        else:
            table.append(p)
            if len(table)==42:
                return table


def circuit(ps):
    lam = [prod(p for pair,p in zip(pairs,ps) if i%7 in pair) for i in range(26)]
    L = prod(ps)
    G = L*eye(16)
    for p in ps:
        rows = [i for i in range(10) if lam[i]%p==0]
        W = A[rows,:]*Matrix.diag(*lam[10:])
        G = G.row_join((L//p)*Matrix(mod(W,p).nullspace().to_Matrix().T.tolist()).applyfunc(int))
    B = hnf(Matrix(G.tolist()))
    U = Matrix(10,16,lambda i,j:-A[i,j]*lam[j+10]/lam[i])
    V = (U*B).col_join(B)
    assert all(v.is_Integer for v in V)
    assert X*Matrix.diag(*lam)*V == zeros(10,16)
    H = hnf(Matrix(V.col_join(w*V).tolist()))
    assert H.shape==(27,16) and H[-1,:15]==zeros(1,15)
    g = int(H[-1,15])
    Y,z = H[:26,:15].T,H[:26,15].T
    assert g>0 and (w*z.T)[0]==g and w*Y.T==zeros(1,15)
    assert all(gcd(*map(int,H[i,:]))==1 for i in range(26))
    return lam,L,Y,z,L*g


def embed(v,offset,n):
    return zeros(offset,1).col_join(v).col_join(zeros(n-offset-v.rows,1))


def build(data,b):
    lam,L,Y,z,M = data
    u,v = eye(27)[:,0],eye(27)[:,1]
    pure = []
    for other,t in enumerate((1,b)):
        for j in range(26):
            x = embed(X[:,j],2,27) + (L//lam[j])*w[j]*u
            y = embed(Y[:,j],12,27) + z[j]*(v+t*u)
            assert gcd(*map(int,x))==gcd(*map(int,y))==1
            pure.append((y,x) if other else (x,y))
    P = [x*y.T for x,y in pure]
    for r,target in enumerate((u*(v+u).T,(v+b*u)*u.T)):
        assert sum((lam[j]*P[26*r+j] for j in range(26)),zeros(27))==M*target
    return pure,P


def verify_pair():
    allp = primes()
    print('Primes',allp)
    ps = (allp[:21],allp[21:])
    data = [circuit(p) for p in ps]
    M = [d[-1] for d in data]
    b = [M[1]-2,M[0]-2]
    blocks = [build(data[i],b[i]) for i in range(2)]
    a,c = eye(27)[:,0],eye(27)[:,1]
    U = [embed(a,27*i,54) for i in range(2)]
    V = [embed(c,27*i,54) for i in range(2)]
    products = []
    for i in range(2):
        products.extend((embed(x,27*i,54),embed(y,27*i,54)) for x,y in blocks[i][0])
    for i in range(2):
        products.extend([(U[i],V[i]+U[1-i]),(V[i]+U[1-i],U[i])])
    products.append((U[0]+U[1],U[0]+U[1]))
    matrices = [x*y.T for x,y in products]
    assert len(products)==109
    coefficients, tensors = [], []
    for i in range(2):
        other = 1-i
        block = list(blocks[i][1])
        for j in range(52):
            coefficients.append([int(s==52*i+j) for s in range(109)])
        for r in range(2):
            x,y = (M[other],0) if not r else (0,M[other])
            t = x+b[other]*y
            values = [(0,0),(0,0)]
            values[other] = x,y
            values[i] = -y-t,-x-t
            h,k = values[i]
            block.append(h*a*c.T+k*c*a.T+t*a*a.T)
            coeff = [0]*104
            offset = 52*other+26*r
            coeff[offset:offset+26] = [-v for v in data[other][0]]
            coefficients.append(coeff+list(values[0])+list(values[1])+[t])
        tensors.append(block)
        for j,S in enumerate(block):
            target = zeros(54)
            target[27*i:27*i+27,27*i:27*i+27] = S
            assert sum((d*P for d,P in zip(coefficients[54*i+j],matrices) if d),
                       zeros(54)) == target
        for pair,p in zip(pairs,ps[i]):
            assert M[i]%p==0 and M[other]%p and b[other]%p==p-2
            indices = [j for j in range(26) if j%7 in pair]
            assert all(data[i][0][j]%p==0 for j in indices)
            assert mod(data[i][2][:,indices],p).rank()==len(indices)
            assert all(mod(X[:,list(J)],p).rank()==2 for J in combinations(indices,2))
            h,k = block[-2:]
            assert all((Z[1,0]-2*Z[0,1])%p==0 for Z in (h,k))
            assert (h[0,0]*k[0,1]-k[0,0]*h[0,1])%p
    print('Verified 108 slices, 109 products. Bits of M', [v.bit_length() for v in M])
    return tensors,products,coefficients


def export(path):
    """Use zero-based indices. Third coordinates run first through A, then B."""
    import json
    from hashlib import sha256
    from pathlib import Path
    tensors,products,coefficients = verify_pair()
    obj = dict(
        shape=[27,27,54],
        blocks=[[[[r,c,int(t)] for (r,c),t in sorted(S.todok().items())]
                 for S in block] for block in tensors],
        terms=[[list(map(int,x)),list(map(int,y)),[row[j] for row in coefficients]]
               for j,(x,y) in enumerate(products)])
    raw = (json.dumps(obj,separators=(',',':'))+'\n').encode('ascii')
    Path(path).write_bytes(raw)
    print('Pair data SHA256',sha256(raw).hexdigest())


if __name__=='__main__':
    import sys
    if len(sys.argv)==2:
        export(sys.argv[1])
    else:
        verify_pair()
~~~

## Independent checks of exponents, color pairs and reduction ranks

check_rigidity.py

~~~python
"""Independent rigidity checks for the seven-color construction.
Python 3.10+ with assertions enabled. Uses only the standard library.
"""
from itertools import combinations, count
from math import isqrt, gcd, prod


E = (0, 1, 6, 10, 23, 26, 34, 41, 53, 55)
X = [[int(i == j) for j in range(10)] + [j**e for j in range(1, 17)]
     for i, e in enumerate(E)]
W = [int(j < 7) for j in range(26)]


def rank(rows, p):
    pivots = {}
    for raw in rows:
        row = [v % p for v in raw]
        for j in range(len(row)):
            a = row[j]
            if not a:
                continue
            if j not in pivots:
                inverse = pow(a, -1, p)
                pivots[j] = [v*inverse % p for v in row]
                break
            row = [(v - a*b) % p for v, b in zip(row, pivots[j])]
    return len(pivots)


def partitions(n, limit):
    if n == 0:
        yield ()
    else:
        for k in range(1, min(n, limit)+1):
            for rest in partitions(n-k, k):
                yield (k,) + rest


def check_exponents():
    assert len({j-i for i, j in combinations(E, 2)}) == 45
    quadruples = 0
    for eight in combinations(E, 8):
        for I in combinations(eight, 4):
            K = set(eight) - set(I)
            assert len({i+k for i in I for k in K}) == 16
            quadruples += 1
    patterns = list(partitions(10, 10))
    for pattern in patterns:
        if max(pattern) < 7:
            assert any(4 <= sum(sub) <= 6 for r in range(1, len(pattern))
                       for sub in combinations(pattern, r))
    print("Ordered disjoint quadruples", quadruples, "multiplicity patterns", len(patterns))



PAIRS = list(combinations(range(7), 2))


def primes():
    for p in count(17, 2):
        if any(p % j == 0 for j in range(3, isqrt(p)+1, 2)):
            continue
        for pair in PAIRS:
            free = [j for j in range(7, 26) if j % 7 not in pair]
            if rank([[row[j] for j in free] for row in X], p) != 10:
                break
        else:
            yield p


def verify():
    check_exponents()
    stream = primes()
    tables = [[next(stream) for _ in PAIRS] for _ in range(2)]
    tests = 0
    deletions = 0
    for side in (0, 1):
        coeffs = [prod(p for pair, p in zip(PAIRS, tables[side]) if j % 7 in pair)
                  for j in range(26)]
        assert min(coeffs) > 1
        for omitted in combinations(range(26), 3):
            assert gcd(*(c for j, c in enumerate(coeffs) if j not in omitted)) == 1
            deletions += 1
        for owner in (0, 1):
            for pair, p in zip(PAIRS, tables[owner]):
                target = [j for j in range(26) if j % 7 in pair and side == owner]
                assert [j for j, c in enumerate(coeffs) if c % p == 0] == target
                rows = [[x*c % p for x, c in zip(row, coeffs)] for row in X]
                # All coordinates can be prescribed singly in the kernel.
                for removed in range(26):
                    assert rank([row[:removed]+row[removed+1:] for row in rows], p) == 10
                # The full kernel has a nonzero w functional. In its w=0
                # subspace, all target coordinates can be prescribed together.
                units = [[int(i == j) for i in range(26)] for j in target]
                assert rank(rows+[W]+units, p) == 11+len(target)
                assert rank([[row[j] for row in X] for j in target], p) == len(target)
                # Normalize the other side's invertible multiplier to one.
                # This test uses the owner side's two corner slices.
                hook = [[-1, -2, 1], [1, 2, -2]]
                assert rank(hook, p) == 2
                assert all((y-2*x) % p == 0 for x, y, z in hook)
                tests += 1
    print("Prime tables", tables)
    print("Kernel and support tests", tests, "three-index deletions", deletions)


if __name__ == "__main__":
    verify()
~~~

## Independent verification of the exported certificate

verify_pair.py

~~~python
"""Verify the exported sparse tensors and dense integral decomposition."""
import json
import sys
from pathlib import Path
from hashlib import sha256


def dimension(columns, p):
    pivots = {}
    for column in columns:
        row = {k:x%p for k,x in column.items() if x%p}
        while row:
            key = min(row)
            if key not in pivots:
                f = pow(row[key],-1,p)
                pivots[key] = {k:(x*f)%p for k,x in row.items()}
                break
            f = row[key]
            for k,v in pivots[key].items():
                a = (row.get(k,0)-f*v)%p
                if a:
                    row[k] = a
                else:
                    row.pop(k,None)
    return len(pivots)


def check(path):
    raw = Path(path).read_bytes()
    assert sha256(raw).hexdigest()=='2d1cda575fb00f5a176269e9cf931bbddefde92a68f5a9d029d0d1914d9f5ce3'
    data = json.loads(raw)
    blocks,terms = data['blocks'],data['terms']
    assert data['shape']==[27,27,54] and len(terms)==109 and len(blocks)==2
    assert all([len(x),len(y),len(z)]==[54,54,108] for x,y,z in terms)
    for i,block in enumerate(blocks):
        assert len(block)==54
        columns = []
        for j,entries in enumerate(block):
            target = {(a+i*27,b+i*27):v for a,b,v in entries}
            assert len(target)==len(entries)
            columns.append(target)
            actual = {}
            for x,y,z in terms:
                v = z[i*54+j]
                if not v:
                    continue
                for a,t in enumerate(x):
                    if t:
                        for b,u in enumerate(y):
                            if u:
                                actual[a,b] = actual.get((a,b),0)+t*u*v
            assert target=={k:v for k,v in actual.items() if v}
        assert dimension(columns,65537)==53
        bad = 37 if i==0 else 149
        assert dimension(columns,bad)<=52
        print('Block',i,'rank modulo 65537:',53,'rank modulo',bad,dimension(columns,bad))
    print('All 108 integer identities verified')


if __name__=='__main__':
    check(sys.argv[1])
~~~
