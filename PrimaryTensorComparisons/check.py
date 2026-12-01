from itertools import product
from math import gcd


def dot(x,y,m):
    return sum(a*b for a,b in zip(x,y)) % m


def image(shape,m):
    i,j,k=shape
    return {((j*p-i*q)%m,(k*q-j*r)%m,(k*p-i*r)%m)
            for p,q,r in product(range(m),repeat=3)}


def plus(x,y,m):
    return tuple((a+b)%m for a,b in zip(x,y))


def binary():
    vectors=list(product(range(2),repeat=3))
    zero=vectors[0]
    kernels=[]
    for k,i,j in vectors[1:]:
        im=image((i,j,k),2)
        assert im=={v for v in vectors if dot((k,i,j),v,2)==0}
        kernels.append(im)
    affine=set()
    for mask in range(256):
        h={v for i,v in enumerate(vectors) if mask>>i&1}
        if zero not in h or any(plus(x,y,2) not in h for x in h for y in h):
            continue
        for t in vectors:
            coset=frozenset(plus(t,x,2) for x in h)
            assert (zero in coset)==all(coset & k for k in kernels)
            affine.add(coset)
    assert len(affine)==51
    failure={v for v in vectors if sum(v)%2}
    assert sum(not bool(failure&k) for k in kernels)==1
    return len(affine)


def composite():
    cases=0
    for m in (3,4,6,8,9,12):
        v=list(product(range(m),repeat=3))
        for h in range(2,m+1):
            if m%h:
                continue
            p={x for x in v if x[2]==0}
            q={x for x in v if (x[2]+h*x[0])%m==0}
            assert {plus(x,y,m) for x in p for y in q}=={x for x in v if x[2]%h==0}
            for shape in ((2,3,4),(1,2,2),(2,4,8)):
                i,j,k=shape
                if gcd(m,gcd(i,gcd(j,k)))==1:
                    assert image(shape,m)=={x for x in v if dot((k,i,-j),x,m)==0}
            cases+=1
    return cases


def balance():
    for m in (2,3,4,6,8):
        step=4*m*m
        for t in product(range(6),repeat=3):
            dims=[8+step*k for k in t]
            count=[(d-min(dims))//step for d in dims]
            final=[d+2*step*sum(count)-step*c for d,c in zip(dims,count)]
            assert final[0]==final[1]==final[2] and final[0]%2==0


if __name__=="__main__":
    print("Binary affine cosets:",binary())
    print("Composite-modulus and prime-modulus plane tests:",composite())
    balance()
    print("Cubic balancing checks passed")
