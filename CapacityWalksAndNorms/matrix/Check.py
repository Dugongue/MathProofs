"""Small arithmetic tests, independent of large asymptotic choices."""
from fractions import Fraction as F
from itertools import product

sign = [(-1,F(1,2)),(1,F(1,2))]
sparse = [(-2,F(1,8)),(0,F(3,4)),(2,F(1,8))]
mu = []
for prob,law in [(F(1,3),sign),(F(2,3),sparse)]:
    for ((x,a),(y,b),(z,c)) in product(law,repeat=3):
        mu.append(((x,y,z),prob*a*b*c))
eta = F(1,16)
for v in product(range(-2,3),repeat=3):
    a,b,c = v
    u = sum(t*t for t in v)
    moments = [sum(w*(1+eta*x*y*z)*(a*x+b*y+c*z)**k
                   for (x,y,z),w in mu) for k in range(5)]
    assert moments == [1,0,u,6*eta*a*b*c,3*u*u]
print("Tilted vector moments through degree four: 125 directions")

for q in (F(201,100), F(5,2), F(3), F(4), F(17,3), F(12)):
    raw = q*(q-1)*(q-2)*(q-3)/24
    assert q*(q-2)/8-3*raw/(q-1)**2 == q*(q-2)/(4*(q-1))
    b2 = q*q*(q-2)**2/(q-1)
    dq = q*(q-2)/(4*(q-1))
    for k in range(2,30):
        h2 = lambda j: F(2,27)*(1-F(1,j))
        threshold = b2*(h2(k)+h2(k-1))/(8*dq)
        assert b2*h2(k-1)/(4*dq) < threshold < b2*h2(k)/(4*dq)
print("Quartic slack and clique thresholds: 168 cases")

for p,h in [(2,1),(2,3),(3,2),(5,1)]:
    indices = list(product(range(p),repeat=h+1))
    m = [[int((a[-1]+b[-1]-sum(i*j for i,j in zip(a[:-1],b[:-1])))%p==0)
          for b in indices] for a in indices]
    for i,x in enumerate(indices):
        assert sum(m[i]) == p**h
        for j,y in enumerate(indices):
            assert m[i][j] == m[j][i]
            dot = sum(a*b for a,b in zip(m[i],m[j]))
            assert dot-p**(h-1) == (p**h*(i==j)-p**(h-1))*(x[:-1]==y[:-1])
print("Exact centered Gram matrices: 4 finite incidence models")

for p in (3,4,5):
    delta = F(1,2**(p-1))
    for d,z in product(range(-4,5),repeat=2):
        w = abs(d)**(p-2)*d
        t = F(z,2)
        correction = 2**p*(abs(d-t)**p-abs(d)**p+p*w*t-abs(t)**p)
        for mask in [0,1]:
            actual = 2**p*(abs(mask*d-t)**p-abs(mask*d)**p)
            assert actual == abs(z)**p-p*mask*w*z/delta+mask*correction
print("Scalar loss decompositions: 486 cases")
