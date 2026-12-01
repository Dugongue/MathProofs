"""Exhaustive finite controls for the boundary map and determinant merge over F_3."""
from itertools import product
from functools import lru_cache

p = 3
zero = (0, 0)
u, v = (1, 0), (0, 1)
def add(a,b):
    return tuple((x+y)%p for x,y in zip(a,b))
def scale(t,a):
    return tuple(t*x%p for x in a)
def linear(cols, coeff):
    result=zero
    for col,c in zip(cols,coeff):
        result=add(result,scale(c,col))
    return result
@lru_cache(None)
def coordinates(cols):
    return {linear(cols,x):x for x in product(range(p),repeat=len(cols))}
def basis(points):
    cols=()
    for a in sorted(points):
        if a not in coordinates(cols):
            cols+=(a,)
    return cols
def span(cols):
    return set(coordinates(tuple(cols)))
def det(rows):
    if len(rows)==0:
        return 1
    if len(rows)==1:
        return rows[0][0]
    if len(rows)==2:
        return (rows[0][0]*rows[1][1]-rows[0][1]*rows[1][0])%p
    return sum((-1)**j*a*det([r[:j]+r[j+1:] for r in rows[1:]])
               for j,a in enumerate(rows[0]))%p
def local_maps(src,dst):
    if len(src)!=len(dst):
        return
    for images in product(span(dst),repeat=len(src)):
        if len(span(images))==p**len(src):
            yield images
def evaluate(src,images,x):
    return linear(images,coordinates(src)[x])
def determinant(dst,images):
    return det([coordinates(dst)[z] for z in images])
def measure(i,d):
    # Exact decorated local model: scalar choices z, and z*d^(i+1) on the second line.
    return {(z,z*pow(d,i+1,p)%p) for z in (1,2)}
def test(src,tgt):
    universe=tuple(range(len(src)))
    def layout(parts,ids):
        inside=basis(x for i in ids for x in parts[i])
        outside=basis(x for i in universe if i not in ids for x in parts[i])
        return inside,basis(span(inside)&span(outside))
    def calibration(left,right,joint,parent):
        cols=[coordinates(left)[x]+coordinates(right)[scale(-1,x)] for x in joint]
        for x in parent:
            a,b=next((a,b) for a in span(left) for b in span(right) if add(a,b)==x)
            cols.append(coordinates(left)[a]+coordinates(right)[b])
        return det(cols)
    def solve(ids):
        A,ba=layout(src,ids)
        B,bb=layout(tgt,ids)
        result=set()
        if len(A)!=len(B) or len(ba)!=len(bb):
            return result
        if len(ids)==1:
            i=ids[0]
            for imgs in local_maps(A,B):
                restricted=tuple(evaluate(A,imgs,x) for x in ba)
                if span(restricted)!=span(bb):
                    continue
                delta=determinant(B,imgs)
                for h,k in measure(i,delta):
                    result.add((restricted,delta,h,k))
            return result
        left,right=ids[:-1],ids[-1:]
        l,bl=layout(src,left); r,br=layout(src,right)
        L,bL=layout(tgt,left); R,bR=layout(tgt,right)
        j=basis(span(l)&span(r)); J=basis(span(L)&span(R))
        if len(j)!=len(J):
            return result
        ratio=calibration(l,r,j,A)*pow(calibration(L,R,J,B),-1,p)%p
        decomps=[next((a,b) for a in span(bl) for b in span(br) if add(a,b)==x) for x in ba]
        for (il,dl,hl,kl),(ir,dr,hr,kr) in product(solve(left),solve(right)):
            js=tuple(evaluate(bl,il,x) for x in j)
            if span(js)!=span(J) or js!=tuple(evaluate(br,ir,x) for x in j):
                continue
            out=tuple(add(evaluate(bl,il,a),evaluate(br,ir,b)) for a,b in decomps)
            if span(out)==span(bb):
                result.add((out,ratio*dl*dr*pow(determinant(J,js),-1,p)%p,hl*hr%p,kl*kr%p))
        return result
    A,_=layout(src,universe); B,_=layout(tgt,universe)
    actual=set()
    for images in local_maps(A,B):
        labels={(1,1)}
        for i,(sub,tar) in enumerate(zip(src,tgt)):
            sub=basis(sub); tar=basis(tar)
            subimgs=tuple(evaluate(A,images,x) for x in sub)
            if span(subimgs)!=span(tar):
                labels=set()
                break
            local=measure(i,determinant(tar,subimgs))
            labels={(h*j%p,k*l%p) for h,k in labels for j,l in local}
        actual.update(((),determinant(B,images),h,k) for h,k in labels)
    assert actual==solve(universe)
    return actual

lines=((u,),(v,),(add(u,v),),(add(u,scale(2,v)),))
src=lines[:3]+((u,v),)
cases=0
for choices in product(lines,repeat=3):
    test(src,choices+((u,v),))
    cases+=1
assert test(src,src)
assert not test(src,(lines[0],lines[0],lines[1],(u,v)))
print("PASS:",cases,"arrangement comparisons, checked against full ambient enumeration")

# Verify the output determinant obstruction using actual symmetric-power matrices.
from math import comb
def det_mod(rows):
    mat=[list(row) for row in rows]
    value=1
    for i in range(len(mat)):
        j=next((j for j in range(i,len(mat)) if mat[j][i]%p),None)
        if j is None:
            return 0
        if j!=i:
            mat[i],mat[j]=mat[j],mat[i]
            value=-value
        pivot=mat[i][i]%p
        value=value*pivot%p
        for j in range(i+1,len(mat)):
            t=mat[j][i]*pow(pivot,-1,p)%p
            mat[j]=[(a-t*b)%p for a,b in zip(mat[j],mat[i])]
    return value

count=0
for a,b,c,d in product(range(p),repeat=4):
    if (a*d-b*c)%p==0:
        continue
    for n in (3,7):
        columns=[]
        for j in range(n+1):
            col=[0]*(n+1)
            for r in range(n-j+1):
                for s in range(j+1):
                    col[r+s]+=comb(n-j,r)*a**(n-j-r)*b**r*comb(j,s)*c**(j-s)*d**s
            columns.append(col)
        assert det_mod(columns)==1
        count+=1
print("PASS:",count,"symmetric-power determinant computations over F_3")
