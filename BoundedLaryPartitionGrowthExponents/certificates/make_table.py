import json, glob, math, sys, re
import sympy as sp
X=sp.Symbol('x')
rows=[]
for p in glob.glob(sys.argv[1]+'/cert_*.json'):
    C=json.load(open(p)); l,k=C['l'],C['k']
    lo,hi=[float(sp.Rational(s)) for s in C['interval']]; r=(lo+hi)/2
    f=sp.Poly([sp.Rational(c) for c in C['minpoly']],X).as_expr()
    ws=[v[1] for v in C['vertices'] if v[0]=='root']
    rows.append((l,k,ws,r,f,len(C['vertices'])))
rows.sort()
print("| l | k | extremal words | ρ | α⁺ = log_l ρ | log_l((k+1)/l) | vertices | minimal polynomial of ρ |")
print("|---|---|---|---|---|---|---|---|")
for l,k,ws,r,f,nv in rows:
    print(f"| {l} | {k} | {', '.join(ws)} | {r:.12f} | {math.log(r,l):.10f} | {math.log((k+1)/l,l):.10f} | {nv} | `{sp.sstr(f)}` |")
