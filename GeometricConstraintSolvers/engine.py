"""Gram compilation and solution recovery. Python 3.10+ and SymPy."""
import json
from itertools import product
from collections import Counter
import sympy as sp


def projective(n, equations=(), opens=(), prefix='e'):
    """n coordinates, homogeneous equations, optional union of basic opens.
    Forms are callables on one column. Use a distinct prefix per point."""
    if n < 1:
        raise ValueError("at least one coordinate required")
    r = range(n)
    variables = [sp.Symbol(f'{prefix}_entry_{i}') for i in range(n*n)]
    E = sp.Matrix(n,n,variables)
    tests = [E.trace()-1]
    tests += [E[i,a]*E[j,b]-E[i,b]*E[j,a]
              for i in r for j in range(i) for a in r for b in range(a)]
    tests += [f(E[:,j]) for f in equations for j in r]
    if opens:
        u = [sp.Symbol(f'{prefix}_open_{i}') for i in range(len(opens)*n)]
        variables.extend(u)
        tests.append(sum(u[i*n+j]*f(E[:,j]) for i,f in enumerate(opens) for j in r)-1)
    return variables, tests, E


def projector(x):
    """Lift primitive integers to a row-major integral projector."""
    g, coeff = 0, []
    for t in x:
        a,b,u,v = g,int(t),1,0
        while b:
            q = a//b
            a,b,u,v = b,a-q*b,v,u-q*v
        if a < 0:
            a,u = -a,-u
        coeff = [u*c for c in coeff]+[(a-u*g)//t if t else 0]
        g = a
    if g != 1:
        raise ValueError("primitive integer coordinates required")
    return tuple(a*b for a in x for b in coeff)


class Problem:
    def __init__(self, variables, tests, parameters=None):
        self.variables = tuple(variables)
        self.params = dict(parameters or {})
        self.tests = tuple(map(sp.sympify,tests))
        if any(not sp.sympify(v).is_Integer for v in self.params.values()):
            raise ValueError('integer pins required')
        self.params = {p:int(v) for p,v in self.params.items()}
        syms = self.variables+tuple(self.params)
        if len(set(syms)) != len(syms) or not all(isinstance(x,sp.Symbol) for x in syms):
            raise ValueError("use distinct symbols")
        self.ops = []
        self.memo = {x:self.new('var',i) for i,x in enumerate(self.variables)}
        for p,c in self.params.items():
            self.memo[p] = self.new('pin',c)
        self.zero = self.wire(sp.Integer(0))
        self.switch = self.new('switch',1)
        self.outputs = [self.wire(x) for x in self.tests]
        self.build()

    def new(self, *op):
        self.ops.append(op)
        return len(self.ops)-1

    def wire(self,x):
        if x in self.memo:
            return self.memo[x]
        if x.is_Integer:
            if x in (0,1):
                w = self.new('pin',int(x))
            elif x < 0:
                w = self.new('neg',self.wire(-x))
            else:
                one = w = self.wire(sp.Integer(1))
                for bit in bin(int(x))[3:]:
                    w = self.new('+',w,w)
                    if bit == '1':
                        w = self.new('+',w,one)
        elif x.is_Add or x.is_Mul:
            w = self.wire(x.args[0])
            for y in x.args[1:]:
                w = self.new('+' if x.is_Add else '*',w,self.wire(y))
        elif x.is_Pow and x.exp.is_Integer and x.exp >= 0:
            w = self.wire(sp.Integer(1))
            b,n = self.wire(x.base),int(x.exp)
            while n:
                if n%2:
                    w = self.new('*',w,b)
                n //= 2
                if n:
                    b = self.new('*',b,b)
        else:
            raise ValueError("unbound symbol or unsupported polynomial expression: "+str(x))
        self.memo[x] = w
        return w

    def evaluate(self, xs, mod=None, fallback=False):
        if len(xs) != len(self.variables):
            raise ValueError("wrong number of inputs")
        a = []
        for op,i,*rest in self.ops:
            if op == 'var':
                v = xs[i]
            elif op == 'pin':
                v = i
            elif op == 'switch':
                v = int(not fallback)
            elif op == 'neg':
                v = -a[i]
            elif op == '+':
                v = a[i]+a[rest[0]]
            else:
                v = a[i]*a[rest[0]]
            a.append(v if mod is None else v % mod)
        return a

    def solutions(self, modulus):
        """All solutions over Z/modulus by search over original coordinates."""
        if modulus < 2:
            raise ValueError("modulus must be >= 2")
        for x in product(range(modulus), repeat=len(self.variables)):
            a = self.evaluate(x, modulus)
            if all(a[i] == 0 for i in self.outputs):
                yield x

    def algebraic(self):
        """Existence over algebraic closure of Q, plus lex basis."""
        G = sp.groebner([f.subs(self.params) for f in self.tests],
                        *(self.variables or (sp.Dummy(),)), order="lex", domain=sp.QQ)
        return G.reduce(sp.Integer(1))[1] != 0, list(G)


    def build(self):
        self.edges, self.recipes, self.read, self.pins, last = {}, {}, {}, {}, {}
        self.size = 9
        def edge(i,j,c=0):
            key = min(i,j),max(i,j)
            assert i != j and key not in self.edges
            self.edges[key] = c
            return key
        for a,b in ((0,3),(0,6),(3,6)):
            for i,j in product(range(3),repeat=2):
                edge(a+i,b+j,int(i==j))
        def vector(recipe, fixed=()):
            f = self.size
            v = f+3
            self.size += 4
            for i,j in product(range(3),repeat=2):
                edge(f+i,3*i+j if f==9 else f-4+j,int(i==j))
            self.recipes[v] = recipe
            for j,c in fixed:
                edge(v,f+j,c)
            return v
        def difference():
            v = vector((1,-1,0), ((0,1),(2,0)))
            edge(v,vector((1,1,0),enumerate((1,1,0))))
            return v
        def occurrence(i, pin=None):
            x,neg = (i,1),(i,-1)
            v = vector((x,x,1), ((2,1),))
            edge(v,difference())
            u = vector((1,0,neg), ((0,1),(1,0)))
            w = vector((0,1,neg), ((0,0),(1,1)))
            edge(v,u)
            edge(v,w)
            if i in last:
                edge(last[i],u)
            last[i] = v
            self.read.setdefault(i,v)
            if pin is not None:
                self.pins[i] = edge(v,v-3,pin)
            return u,w
        def gate(op,i,j,k):
            a,_ = occurrence(i)
            _,b = occurrence(j)
            c,d = occurrence(k)
            R = vector(((i,1),(j if op=="+" else k,1),1), ((2,1),))
            edge(R,a)
            if op == "+":
                edge(R,b)
                t = vector(((k,1),0,1), ((1,0),(2,1)))
                edge(t,c)
                L = vector((1,1,(k,-1)), ((0,1),(1,1)))
                edge(L,t)
            else:
                edge(R,d)
                t = vector((1,(j,1),1), ((0,1),(2,1)))
                edge(t,b)
                L = vector(((j,1),-1,0), ((2,0),))
                F = vector((0,-1,0), ((0,0),(2,0)))
                edge(F,difference(),1)
                edge(L,F,1)
                edge(L,t)
            edge(R,L)
        for k,(op,i,*more) in enumerate(self.ops):
            if op == "var":
                occurrence(k)
            elif op in ("pin","switch"):
                occurrence(k,i)
            elif op == "neg":
                gate("+",i,k,self.zero)
            else:
                gate(op,i,more[0],k)
        for i in self.outputs:
            gate("*",self.switch,i,self.zero)
        self.hinge = self.pins[self.switch]
        assert max(Counter(v for ij in self.edges for v in ij).values()) <= 7

    def export(self):
        return json.dumps(dict(size=self.size, switch=self.hinge,
            observations=[[i,j,int(x)] for (i,j),x in self.edges.items()],
            decode_rows=[self.read[i] for i in range(len(self.variables))],
            decode_column=6))

    def verify(self, rows, mod=None):
        if len(rows) != self.size or any(len(v)!=len(rows[0]) for v in rows):
            return False
        for (i,j),c in self.edges.items():
            r = sum(x*y for x,y in zip(rows[i],rows[j]))-c
            if (r if mod is None else r % mod) != 0:
                return False
        return True

    def encode(self, xs, mod=None, fallback=False):
        """Gram factors. Set fallback=True to complete in rank four."""
        a = self.evaluate(xs, mod, fallback)
        if not fallback and any(a[i] != 0 for i in self.outputs):
            raise ValueError("inputs do not solve the equations")
        unit = [[int(i==j) for j in range(3)] for i in range(3)]
        rows = [r[:] for r in unit]*3
        for v,rec in self.recipes.items():
            rows.extend([r[:] for r in unit])
            assert v == len(rows)
            rows.append([x if type(x) is int else x[1]*a[x[0]] for x in rec])
        if fallback:
            rows = [r+[int(i in self.hinge)] for i,r in enumerate(rows)]
        if mod is not None:
            rows = [[t % mod for t in row] for row in rows]
        if not self.verify(rows,mod):
            raise ArithmeticError("observation mismatch")
        return rows

    def decode(self, entry):
        """entry(i,j) reads a completed symmetric matrix of minor rank <= 3."""
        return tuple(entry(self.read[i],6) for i in range(len(self.variables)))
