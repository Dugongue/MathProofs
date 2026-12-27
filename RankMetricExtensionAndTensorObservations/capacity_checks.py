"""Small finite-field checks for the matrix pencil statements. Requires NumPy."""
from itertools import product
from math import comb
from collections import Counter
import numpy as np


def rank(M, p):
    M = np.array(M, dtype=int).copy() % p
    h = 0
    for i in range(M.shape[1]):
        candidates = np.flatnonzero(M[h:, i])
        if not candidates.size:
            continue
        j = h + candidates[0]
        M[[j, h]] = M[[h, j]]
        M[h] = M[h] * pow(int(M[h, i]), -1, p) % p
        for l in range(M.shape[0]):
            if l != h:
                M[l] = (M[l] - M[l, i]*M[h]) % p
        h += 1
    return h


def pencil(indices):
    m, n = sum(indices), sum(indices) + len(indices)
    A, B = np.zeros((2,m,n),dtype=int)
    i = j = 0
    for b in indices:
        for h in range(b):
            A[i+h,j+h] = 1
            B[i+h,j+h+1] = -1
        i += b
        j += b+1
    return A,B


def signature(indices, p):
    A,B = pencil(indices)
    m,n = A.shape
    X = np.array(list(product(range(p),repeat=n)),dtype=int)
    u, v = X@A.T % p, X@B.T % p
    flags = np.all(u==0,axis=1)
    for c in range(p):
        flags |= np.all((v-c*u)%p == 0, axis=1)
    S = X[flags][1:]
    # Compute the graph spectrum directly from additive characters.
    # Nonzero phases occur equally often because S is a union of lines.
    phases = (X@S.T)%p
    vals = (phases==0).sum(1)-(phases==1).sum(1)
    h = indices.count(0)
    spec = Counter(map(int,vals))
    spec[-1] -= p**n-p**(n-h)
    for j in range(1,p+2):
        D = sum(min(j,b+1) for b in indices)
        moment = 0
        for eig,count in spec.items():
            if not count:
                continue
            adjusted = (eig+1)//p**h-1
            z = (adjusted+p+1)//p**(len(indices)-h)
            moment += count*comb(z,j)
        assert moment == comb(p+1,j)*p**(n-D)
    assert rank(S,p)==sum(min(b+1,p+1) for b in indices)
    return Counter(map(int,vals))


def sylvester(indices, a, p):
    A,B = pencil(indices)
    m,n = A.shape
    M = np.zeros(((a+1)*m,a*n),dtype=int)
    for i in range(a):
        M[m*i:m*(i+1),n*i:n*(i+1)] = A
        M[m*(i+1):m*(i+2),n*i:n*(i+1)] = B
    return rank(M,p)==a*n


def square(dims,p):
    n = sum(dims)
    A = np.eye(n,dtype=int)
    B = np.zeros_like(A)
    st=0
    for l,b in enumerate(dims):
        for i in range(st,st+b):
            B[i,i]=min(1,l)
            A[i,i]=int(l<2)
            if i+1<st+b:
                B[i,i+1]=1
        st+=b
    # Put all right kernel lines on the same initial coordinates
    # and all left kernel lines on the same final coordinates.
    starts = [sum(dims[:j]) for j in range(len(dims))]
    ends = [x+b-1 for x,b in zip(starts,dims)]
    def perm(xs):
        return xs+[i for i in range(n) if i not in xs]
    A,B = (M[perm(ends)][:,perm(starts)] for M in (A,B))
    ranks = [rank(s*A+t*B,p) for s,t in product(range(p),repeat=2)]
    for C,D in ((A,B),(A.T,B.T)):
        for v in product(range(p),repeat=n):
            ranks.append(rank(np.stack([C@v,D@v]),p))
    return ranks


if __name__ == "__main__":
    for p in [2,3]:
        assert (signature([3,3],p)==signature([2,4],p)) == (p==2)
        assert sylvester([3,3],3,p) and not sylvester([2,4],3,p)
        signature([0,1,2],p)
        signature([0,0],p)
        assert square([2,2],p)==square([3,1],p)
        assert square([2,2,1],p)==square([3,1,1],p)
    print("Verified rectangular transition, quotient spectrum and square tables over F2 and F3.")
