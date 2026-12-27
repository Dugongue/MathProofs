"""Exhaustive shell checks for the square-window surgery. Python 3.10+."""
from itertools import combinations


def rotate(z,i):
    x,y=z
    return ((x,y),(y,-x),(-x,-y),(-y,x))[i%4]


def point(radius,i):
    side,index=divmod(i%(8*radius),2*radius)
    return rotate((index-radius,radius),side)


def neighbors(z):
    x,y=z
    return {(x+1,y),(x-1,y),(x,y+1),(x,y-1)}


def masks(R,m):
    # For each rotation, precheck contacts inside the turn with every
    # possible arc on the ring. Only the two designated entries may touch.
    ring={point(R,i) for i in range(8*R)}
    for side in range(4):
        corner=(0,0)
        block={rotate((x,-y),side) for x in range(m+1) for y in range(m+1)}
        left=[rotate((-2,y),side) for y in range(R-1,-1,-1)]+[rotate((-1,0),side)]
        right=[rotate((0,y),side) for y in range(R-1,0,-1)]
        for line,anchor in ((left,R-2),(right,R)):
            assert not set(line)&(block|ring)
            assert all(b in neighbors(a) for a,b in zip(line,line[1:]))
            near=set.union(*(neighbors(v) for v in line))
            assert near&block=={corner}
            assert near&ring=={point(R,side*2*R+anchor)}
        assert not set(left)&(set(right)|set.union(*(neighbors(v) for v in right)))


def entry(a,x,R):
    # Return outer port plus occupied-center contacts on the two perimeters.
    d=tuple(abs(i-j) for i,j in zip(a,x))
    assert max(d)==1
    touched=neighbors(a)|{a}
    if sum(d)==2:
        touched.update({a,x,(a[0],x[1]),(x[0],a[1])})
    assert x in touched
    inner={z for z in touched if max(map(abs,z))==R}
    assert inner<={x}|neighbors(x)
    return touched


def check(R,m):
    assert R>=m+4
    r=R+1
    N=8*R
    masks(R,m)
    for i in range(N):
        z=point(R,i)
        assert neighbors(z)&{point(R,j) for j in range(N)}=={point(R,i-1),point(R,i+1)}
    count=0
    for i,j in combinations(range(8*r),2):
        if min(j-i,8*r-j+i)<2:
            continue
        s,a=divmod(i,2*r)
        t,b=divmod(j,2*r)
        if s==t or t-s==1:
            a,b=a-2,b
        elif t-s==3:
            a,b=a,b-2
        else:
            a,b=a-1,b-1
        x=(s*2*R+min(2*R,max(0,a)))%N
        y=(t*2*R+min(2*R,max(0,b)))%N
        assert min((y-x)%N,(x-y)%N)>=2
        port1,port2=point(r,i),point(r,j)
        contact1=entry(port1,point(R,x),R)
        contact2=entry(port2,point(R,y),R)
        assert port1 not in contact2 and port2 not in contact1
        # Orient the longer arc and find a complete side inside it.
        if (y-x)%N<N//2:
            x,y=y,x
        y=x+(y-x)%N
        start=((x+2*R-1)//(2*R))*2*R
        assert x<=start and start+2*R<=y
        u,v=start+R-2,start+R
        assert x<=u<v<=y and v-u>=2 and N+x-y>=2
        # The inner ring is induced. Each entry can only touch its own
        # port or an immediate neighbor, all separated from the other arc.
        assert v-x>=2 and y-u>=2
        count+=1
    assert count==8*r*(8*r-3)//2
    print("R",R,"m",m,"port pairs",count)


if __name__=="__main__":
    check(40,1)
    check(60,2)
    check(80,3)
