# Counting in a signed cube on a smooth quartic

**Theorem.** Assume the natural-box theorem of D. Ganz, [NP = D with polynomial witnesses, Theorem 3.6](https://hexagonmath.org/pdf/2612.01309v1#page=14). For each polynomial-time nondeterministic machine on the ordinary binary expansion of a natural number $x$, there are a fixed polynomial $G\in\mathbb Z[x,z_1,\ldots,z_h]$ of total degree four and a polynomial $q$ such that, writing $n=\ell(x)$ with $\ell(0)=1$,

$$
\#\mathrm{acc}(x)=
\#\{z\in\mathbb Z^h:G(x,z)=0,\ \max_i|z_i|<2^{q(n)}\}.
$$

The morphism to the $x$-line over $\mathbb Z$ is smooth with geometrically integral fibers. The input is unchanged. In particular the bounded signed version of the single-fold question in [Remark 3.18](https://hexagonmath.org/pdf/2612.01309v1#page=27) has an affirmative answer under that theorem. Conversely such bounded counts belong to $\#\mathrm P$ by guessing unique shifted encodings of the coordinates and checking the equation.

The challenge is to impose a one-sided bound inside a centered cube when the equation has no input for the radius. We first give a unique way to select length certificates. Then a pair of consecutive Pell coordinates places an affine test within less than one step of the negative face of the cube.

## 1. Choosing the length certificate

There is a fixed rule selecting a nonnegative four-square representation of each natural number, with an unambiguous polynomial-time verification procedure. Use the trivial choices for zero and one. Otherwise guess the unique sorted prime factorization in a prescribed encoding, verify product and primality deterministically, and apply a fixed deterministic polynomial-time four-square procedure for primes followed by quaternion multiplication in order and absolute values. See R. T. Bumby, *Sums of four squares*, Number Theory (New York, 1991–1995), 1–8, and [Pollack and Treviño, §5, p. 14](https://math.colgate.edu/~integers/sjs15/sjs15.pdf#page=14). The four-square identity preserves the norm and intermediate bit lengths are polynomial. Guessing strings of a fixed polynomial length with required zero padding eliminates encoding multiplicities. This argument needs only uniqueness of the accepted factor list.

Use variables $\delta,m,Y$ and three four-tuples $a,b,c$. Write $S(a)=\sum a_i^2$. Require

$$
\delta^2=\delta,\quad x\delta=0,\quad X=x+\delta,\quad
m=1+S(a),\quad Y=2^m,\quad
2(X-S(b))=Y,\quad X+1+S(c)=Y.
$$

The power notation stands for equations proved below. These conditions force $2^{m-1}\le X<2^m$, hence $X=\max(x,1)$ and $m=n$. Once the tuple entries are constrained to be nonnegative, each is less than $Y$. Form $z$ by starting at 1 and appending the thirteen digits $x,a_1,\ldots,a_4,b_1,\ldots,b_4,c_1,\ldots,c_4$ in base $Y$ by multiplication and addition. Its bit length is $d=1+13n$.

Fix a machine on $z$ that checks the parsing, length, and the three selected representations for $n-1,X-2^{n-1},2^n-1-X$, respectively, then runs the original machine on $x$. Use a one-tape simulation with deterministic bookkeeping and a single corresponding choice for each original transition. Exactly one packed input per $x$ can pass the preliminary checks, and it has one successful preliminary branch. Apply Ganz's theorem to this fixed machine, obtaining an equation $F(z,w)=0$ with $0\le w_i\le H=2^{p(d)}-1$. We take the nonnegative integer bit bound $p$ from the construction. Fixed rational denominators in integer-valued expressions may be cleared. The machine and $p$ are fixed before the following scales are chosen.

## 2. Powers inside a signed bound

Choose fixed large positive integers $b_0,A$, in that order. The actual external cube has radius $R=2^q-1$, where

$$
s=(n+A)^{b_0},\quad J=s^2,\quad q=s^3.
$$

In the equations use $m$ in place of $n$. Take $b_0$ larger than the degrees needed to dominate $p(1+13n)$ and the bit lengths of the ordinary fixed arithmetic expressions in §1. Increase $A$ so that $p(1+13n)+2,n+2<s$ for all $n$. Put $K=(A+2)^{10b_0}$. We may ensure $x^2+K>10(q+2)$ uniformly. Indeed for $n\le A$ the constant suffices and for $n>A$ the exponential lower bound on $x^2$ eventually dominates $10((2n)^{3b_0}+2)$.

For $C\ge4$ put $U_0=0,U_1=1,U_{i+2}=CU_{i+1}-U_i$, extending to negative indices. The signed solutions of

$$
r^2-Crt+t^2=1
$$

are exactly $\pm(U_i,U_{i+1})$. Opposite nonzero signs are impossible. For $0<r<t$ the predecessor $Cr-t=(r^2-1)/t$ lies in $[0,r)$, giving descent to $(0,1)$. Equal nonzero coordinates are impossible, and reversal uses $U_{-i}=-U_i$. The recurrence gives $U_i\equiv i\bmod(C-2)$ and $(C-1)^i\le U_{i+1}\le C^i$ for $i\ge0$. Thus any pair inside the cube has $|i|\le q+1$. For $e\ge0$ and $C-2>q+1+e$ with $C-2>2$, the conditions

$$
t-r\equiv1,\qquad r\equiv e\pmod{C-2}
$$

force the positive orientation and $i=e$. Each congruence uses one uniquely determined signed quotient.

For each requested power $Y_e=2^e$, with $e=m,s,p(1+13m)$, take the selected pair at $C=x^2+K+e^2+10$ and a second such pair $(h,k)$ at $D=C+t+Y_e^2+10$. First apply the argument to $m\ge1$, so the later indices are nonnegative. Impose

$$
Y_e\equiv k+(2-D)h\pmod{2D-5}.
$$

The right side is $2^e$ modulo $2D-5$ by the recurrence, since $4-2D+1$ vanishes there and the first two values are 1 and 2. As $t\ge(C-1)^e$, the modulus exceeds $2^e+|Y_e|$, proving exact equality. This is a signed version of the power device in [Ganz, §3.1](https://hexagonmath.org/pdf/2612.01309v1#page=14).

On the intended solution $e\le s$, $\log_2 C=O(n+\log K+\log s)$ and $\log_2 D=O(s\log C)$. The second pair and all fixed products and quotients in these tests have bit length $O(s^2(n+\log K+\log s))$, strictly below $s^3$ uniformly by taking $b_0>2$ and $A$ large. The ordinary fixed expressions, including the evaluation of $F$, fit by the same choice since fixed polynomial expressions cost at most a constant times the maximal operand bit length plus a constant. Each ordinary gate uses one uniquely determined coordinate. No new inequalities are needed.

## 3. A one-sided test at the wall

Put $L=2^s$ using §2, so $R=L^J-1$. At $C=L$ select $(V,T)=(U_J,U_{J+1})$ by the same two congruences, valid since $L-2>q+1+J$. Store only

$$
W=LV-T,\qquad V^2-WT=1
$$

for the Pell equation, along with the two congruences written directly as quadratic equations with their quotient variables. Thus $LV$ never needs a coordinate of its own. Here $W=U_{J-1}$. For $j\ge2$ the difference $e_j=L^j-U_{j+1}$ satisfies $e_1=0$ and $e_j=L e_{j-1}+U_{j-1}$, hence $1\le e_j\le(j-1)L^{j-2}$. Therefore

$$
0\le R-T<V,\qquad
V\ge(L-1)^{J-1}\ge L^{J-1}/2,
$$

using $J/L<1/2$. Both coordinates, $W$, and the two quotients fit in the cube.

For each entry $v$ of $a,b,c$, and for each $w_i$ and $H-w_i$, introduce a coordinate

$$
u_v=Vv-T.
$$

A negative $v$ puts $u_v$ below $-R$. Every $0\le v\le L/2$ is allowed, since $V\le L^{J-1}$ and $0<T\le R$. All required values lie in this interval on an honest solution. Write these equations directly, including $V(H-w_i)-T$, without intermediate product coordinates.

This completes a fixed quadratic system. In any bounded solution the length is forced first, then the scales, signs and original witness bounds, then the unique packed certificate on every accepting branch. Conversely each original accepting path has exactly one lift by the natural-box theorem and uniqueness of all added coordinates. The map back to a path is polynomial time given the bounded tuple. We make no deterministic polynomial-time claim for finding the selected factorizations in the forward direction.

## 4. Smoothing without a second sign

For the quadrics $f_i(x,w)$ just obtained, rename all unknowns collectively as $w$. Replace $x$ by a copy $y$ and homogenize to degree two in $(u,y,w)$, writing $f_i^h$. Adapt the weighted construction of [Ganz, Smooth Quartics with Arbitrary Integral Images, §3](https://hexagonmath.org/pdf/2612.06331v1#page=12) by taking $u=1+4t$. Use the single equation

$$
G=\frac{u^4-1}{16}+\sum_i(f_i^h)^2+(B-u^2)^2+(uy-xB)^2+\sum_{j=1}^6 v_j^2=0.
$$

The first term is $t+6t^2+16t^3+16t^4$. Over the integers all summands are nonnegative and only $u=1$ can occur, since $-1$ is excluded modulo four. Thus $t=0,B=1,y=x,v=0$ and the same cube works. More generally over any totally real ring of integers every embedding gives $|u|\le1$. The nonzero norm forces equality everywhere and $u=-1$ is again impossible.

In characteristic two the derivative in $t$ is 1. In every other characteristic use weights one on $u,y,w$ and two on $B,v$, holding $x$ fixed. Weighted Euler applied to $G+1/16$ gives $4/16$ at a zero. This proves relative smoothness by the hypersurface criterion. In odd or zero characteristic the leading quadratic in the six $v$ variables has rank six and cannot split as a product of linear forms even over the function field of the other variables. Monicity excludes a factor independent of $v$. In characteristic two replace $v_1$ by the sum of all six $v_j$ and the following residuals added linearly, $f_i^h,B-u^2,uy-xB$. The equation becomes $v_1'^2+t=0$ in these coordinates. Thus every geometric fiber is integral.

The single-fold assertion concerns the stated cube only. The argument gives no uniqueness statement outside it.
