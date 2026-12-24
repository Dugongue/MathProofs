import numpy as np, itertools, sys
def mats(l,k,W=None):
    W = W or k+2
    A=[]
    for e in range(l):
        M=np.zeros((W,W),dtype=object)
        for t in range(W):
            f=(e-t)%l; q=(t-e+f)//l
            for i in range((k-f)//l+1):
                c=q+i; assert c<W, (l,k,e,t)
                if c>=0: M[t,c]+=1
        A.append(M)
    return A
def rho(M): return max(abs(np.linalg.eigvals(M.astype(float))))
if __name__=="__main__":
    l,k,L=map(int,sys.argv[1:4])
    A=mats(l,k)
    best=[]
    for n in range(1,L+1):
        for w in itertools.product(range(l),repeat=n):
            # primitive words only, lyndon-ish
            P=np.eye(len(A[0]),dtype=object)
            for e in w: P=A[e].dot(P)
            r=rho(P)**(1/n); best.append((r,w))
    best.sort(reverse=True)
    for r,w in best[:6]: print(f"{r:.9f} {''.join(map(str,w))}")
