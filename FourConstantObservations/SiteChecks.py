"""Independent checks of site masks and two-stage counting."""
from random import Random


def G(b, m):
    return (b**m-1)//(b-1)


def J(b, m):
    return ((m-1)*b**(m+1)-m*b**m+b)//(b-1)**2


def records(M, samples, rng):
    N, w = M*M, 2*M
    F = w**N
    A = F**N
    P = M*M*F*A
    B = (64*M*M*P)**4
    Z = B//2
    U,D,Y = G(w,N), G(w**M,M), G(w,M)
    W,V = w**(M-1)*D, w**(N-M)*Y
    C = G(F,N-1)
    data = []
    for _ in range(samples):
        k,m,a,b = [rng.randrange(M) for _ in range(4)]
        labels = [rng.randrange(M) for _ in range(N)]
        occupied = {i for i,x in enumerate(labels) if x<k and max(divmod(i,M))<=m}
        reached = {i for i in occupied if i%M==0}
        h = 0
        for j in range(N):
            h += F**j*sum(w**i for i in reached)
            reached |= {i for i in occupied if any(abs(i//M-l//M)+abs(i%M-l%M)==1 for l in reached)}
        crossing = any(i%M==m for i in reached)
        valid = m>0 and a<=m and b<=m and crossing
        u = sum(w**i*x for i,x in enumerate(labels))
        raw = (((k*M+m)*M+a)*M+b)*F*A
        data.extend([(raw+u*A+h,valid), (raw+u*A+(h^(1<<rng.randrange(A.bit_length()-1))),False),
                     (raw+(u+M*w**rng.randrange(N))*A+h,False)])
    R=G(B,len(data))
    X=sum(x*B**i for i,(x,_) in enumerate(data))

    def E(s,r):
        return (X//s)&((r-1)*R)
    h,u,b,a,m,k = [E(*p) for p in [(1,A),(A,F),(F*A,M),(M*F*A,M),(P,M),(M*P,M)]]
    I,J0=J(w**M,M)*Y*R,J(w,M)*D*R

    def L(S,x,y):
        return ((y+(M-1)*S*R-x)&(M*S*R))//M
    c=u&((M-1)*U*R)
    e0=u&(M*U*R)
    o=L(U,c,k*U)&(U*R-L(U,m*U,I))&(U*R-L(U,m*U,J0))
    q=U*R-L(U,m*U,J0)-L(U,J0,m*U)
    r=h&(U*C*R)
    s=r|w*(r&((U-W)*C*R))|((r&((U-D)*C*R))//w)
    s|=w**M*(r&((U-V)*C*R))|((r&((U-Y)*C*R))//w**M)
    hp=(o&(D*R))+F*(s&(o*C))
    e=e0|(h^hp)|L(1,m,a)|L(1,m,b)|(R-L(1,0,m))
    y=(h//F**(N-1))&q

    def flag(x):
        return ((x+(Z-1)*R)&(Z*R))//Z
    v=flag(y)&(R-flag(e))
    assert v==sum(B**i for i,(_,valid) in enumerate(data) if valid)
    return len(data), sum(ok for _,ok in data)


def groups(M,P,rng):
    B = (64*M*M*P)**4
    Z = B//2
    v = [rng.randrange(2) for _ in range(M*M*P)]
    packed = sum(B**i*x for i,x in enumerate(v))
    S=G(B**P,M*M)
    S1=G(B**(M*P),M)
    C0=(packed*G(B,P)//B**(P-1))&((B-1)*S)
    for r in range(1,P+2):
        f=(S-(((C0+(Z-r)*S)&(Z*S))//Z))&(S-S1)
        C1=((f*G(B**P,M))//B**(P*(M-1)))&((B-1)*S1)
        K=(((C1+(Z-1)*S1)&(Z*S1))//Z)%(B-1)
        expected=sum(any(sum(v[i:i+P])<r for i in range((k*M+1)*P,(k+1)*M*P,P)) for k in range(M))
        assert K==expected
        u=(4*K+4*M)//(5*M+4)
        assert 3*M*(1-u)+(16*K-16-M)*u == max(4*M,16*K-16)-M


if __name__ == "__main__":
    rng=Random(284)
    n=ok=0
    for _ in range(24):
        i,j=records(4,8,rng)
        n+=i
        ok+=j
        groups(4,8,rng)
    assert ok>0
    print(n, "records,",ok,"accepted, 216 threshold tests")
