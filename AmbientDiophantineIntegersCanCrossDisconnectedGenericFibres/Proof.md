# Diophantine integers across a disconnected generic fiber

In a ring of characteristic zero, a Diophantine definition of the ordinary integers may use witnesses in the ambient ring. Requiring the same equation to define them in **all** unital subrings additionally requires integer witnesses at integer inputs. These two requirements diverge even for reduced torsion-free finitely generated $\mathbb Z$-algebras. Throughout, a Diophantine system is a finite system of polynomial equations with existentially quantified witnesses.

## 1. A complete criterion for a family of rings

Set
$$
B=\mathbb Z[t,t^{-1},(1-t)^{-1}].
$$
Let $G$ be a nonempty finite undirected graph with vertex set $V$ and edge ideals $I_e\subseteq B$. Form
$$
A=\{(f_v)\in B^V : \ f_v-f_w\in I_e\ \text{for every edge}\ e=vw\}.
$$
This is a reduced torsion-free finite type $\mathbb Z$-algebra. Indeed it is a submodule of the finite module $B^V$ over the Noetherian diagonal copy of $B$, hence is module-finite over it.

**Theorem 1.** Form two spanning subgraphs. In $G_\infty$ retain precisely the edges for which $B/I_e$ is an infinite ring. In $G_0$ retain precisely the edges for which $B/I_e$ has characteristic zero.

1. A single polynomial with integer coefficients defines the diagonal $\mathbb Z$ in $A$ with witnesses in $A$ if and only if $G_\infty$ is connected. If it is disconnected, even a finite Diophantine system with parameters from $A$ cannot do so.
2. A single polynomial with integer coefficients defines $\mathbb Z$ simultaneously in every unital subring of $A$ if and only if $G_0$ is connected.

Both positive assertions use only the rational case of [M. Jaswal and J. Ryan, *Hilbert's tenth problem over every number field*, Theorem C](https://hexagonmath.org/pdf/2612.01489v1) and classical results. The obstructions are elementary.

**Example.** Glue two copies of $B$ modulo $pB$ for any rational prime $p$. The quotient $\mathbb F_p[t,t^{-1},(1-t)^{-1}]$ is infinite. Hence the ordinary integers are Diophantine in $A$, yet no single equation works in every subring. The ring $A$ is connected since an idempotent is a pair of zeros or ones agreeing modulo $p$. Its generic fiber is the product of two copies of $B\otimes\mathbb Q$ since the congruence disappears after inverting $p$.

## 2. The two obstructions

Suppose a finite Diophantine system, even with parameters, holds at every diagonal integer. For each positive integer choose an entire solution tuple, including that input. If $G_\infty$ is disconnected, split the vertices into two nonempty parts with only finite quotient rings along crossing edges. There are only finitely many possible joint reductions of the solution tuples on these edges. Choose two distinct inputs giving the same reductions. Use the first solution on one part and the second solution on the other part. All entries still belong to $A$ by the crossing congruences. All equations hold componentwise with the same parameters, but the input is no longer diagonal.

Now suppose integer witnesses are available at every integer. If $G_0$ is disconnected, split along a cut where every crossing quotient has positive characteristic. A common positive multiple of these characteristics annihilates every crossing quotient. Take two distinct integers whose integer solution tuples, including the inputs, agree modulo that common multiple. The same construction gives a contradiction. Integer witnesses are required for any simultaneous definition since $\mathbb Z$ is itself a subring.

## 3. Integer witnesses in the base ring

From the rational case of Jaswal–Ryan Theorem C take an integer polynomial $F(x,\mathbf y)$ defining $\mathbb Z$ over $\mathbb Q$. There is a polynomial $P$ defining $\mathbb Z$ in $B$ with integer witnesses. We give details to ensure the required control over witnesses.

Let
$$
\Gamma(s)=(s^2-17)(s^2-137)(s^2-17\cdot137).
$$
It has no rational zero and has a root modulo every positive integer. At odd primes away from $17,137$ one of the three units is a square modulo the prime. At $17$ use $137\equiv1\bmod17$, and at $137$ use $17$ by quadratic reciprocity. Lift by Hensel's lemma. At $2$ use $17\equiv1\bmod8$. The Chinese remainder theorem gives the assertion. With $e=\deg_{\mathbf y}F$ use
$$
P(x,\mathbf a,s)=\Gamma(s)^e F(x,\mathbf a/\Gamma(s)).
$$
This defines the same set over $\mathbb Q$ with integer witnesses, using a multiple $\Gamma(s)$ of any common denominator. Over $B$ specialize a solution to rational values of $t$ different from $0,1$. The first coordinate is integer-valued there. Along a sequence converging to $2$ the values converge and are therefore eventually constant, forcing the rational function itself to be a constant integer.

Requiring $P$ in $A$ forces each input coordinate to be an integer. Across an edge of $G_0$ those integers agree, so connectivity proves the sufficiency in part 2, using diagonal integer witnesses. This argument applies inside every unital subring.

## 4. Recording an integer in a unit

We next give a parameter-free system over $B$ that permits the integer at a vertex to be read from a residue of positive characteristic. In this section $t$ is used to analyze the solutions. It does not occur as a coefficient of the system.

**Lemma 2.** If $u,1-u\in B^\times$, then $u$ is a fractional linear transformation of $t$ permuting $0,1,\infty$. In particular its reduction modulo every prime is transcendental over the prime field. The units of $B$ are exactly $\pm u^a(1-u)^b$ for $a,b\in\mathbb Z$.

**Proof.** Factorization in $\mathbb Z[t]$ gives the unit description for $t$. A constant unit is $\pm1$, neither of which has unit complement. Thus $u \colon \mathbb P^1_{\mathbb Q}\to\mathbb P^1_{\mathbb Q}$ is nonconstant. All preimages of $0,1,\infty$ lie in those same three points, so each fiber consists of one point. For degree $d$ these fibers contribute $3(d-1)$ to ramification, at most $2d-2$ by Riemann–Hurwitz. Hence $d=1$. The six resulting transformations are generated by $t\mapsto1-t$ and $t\mapsto1/t$. Each is invertible over $\mathbb Z$ on this open curve and remains so over every prime field. This proves both assertions. $\square$

Use the injective code $m(n)=2n$ for $n\ge0$ and $m(n)=-2n-1$ for $n<0$. By the Davis–Putnam–Robinson–Matiyasevich theorem the relation on integers
$$
(n,r,s)=(n,2^{m(n)},3^{m(n)})
$$
has an existential polynomial definition over the integers. Apply $P$ from §3 to all its variables, including its auxiliaries. This expresses that relation over $B$ and still allows integer witnesses. Append equations asking that $u,1-u,z$ be units and that
$$
z-r=(u-2)v,\qquad z-s=(u-3)w.
$$
All of these are polynomial conditions with integer coefficients.

By Lemma 2, $z=\pm u^a(1-u)^b$. Specialization at $u=2$ and $u=3$ is legitimate in $\mathbb Q$ because $B=\mathbb Z[u,u^{-1},(1-u)^{-1}]$. Taking absolute values yields $2^a=2^{m(n)}$ and $3^a2^b=3^{m(n)}$. Hence $a=m(n)$ and $b=0$. Positivity at $2$ fixes the sign, so
$$
z=u^{m(n)}.
$$
Conversely, for each integer $n$ the choices $u=t$ and $z=t^{m(n)}$ work. The two divisibilities hold by the difference of powers identity, also for $m(n)=0$.

## 5. Synchronization across the graph

Apply the entire system of §4 over $A$ to an input $x$. Each vertex has an integer input $n_v$ and units satisfying $z_v=u_v^{m(n_v)}$. On edges in $G_0$ the integers already agree.

Suppose $B/I_e$ is infinite of positive characteristic $h$. There is a prime $p\mid h$ with $I_e\subseteq pB$. Indeed if this failed at every $p\mid h$, each quotient $B/(I_e+pB)$ would be finite because every nonzero ideal in the localization of $\mathbb F_p[t]$ has finite quotient. Decomposing $B/I_e$ into its prime-power components by the Chinese remainder theorem would give finite rings in every component. For a component killed by $p^a$, each successive quotient of the filtration by powers of $p$ is a quotient of the finite additive group modulo $p$. This contradicts infinitude.

Reduce the edge congruences at that prime. The two reductions of $u$ agree and are transcendental over $\mathbb F_p$. Equality of the two reductions of $z$ therefore forces $m(n_v)=m(n_w)$ and hence $n_v=n_w$. Thus connectivity of $G_\infty$ gives a single diagonal integer. Every diagonal integer has witnesses by copying the solution from §4 identically at every vertex. Finally a sum of squares combines all equations because $B$ is contained in the formally real field $\mathbb Q(t)$ and the ring $A$ embeds into a product of copies of $B$. This proves part 1.

## 6. A general obstruction from nilpotents

**Theorem 3.** Let $A$ be any commutative Noetherian ring of characteristic zero. If $A\otimes_{\mathbb Z}\mathbb Q$ is nonreduced, then no finite Diophantine system, even with parameters from $A$ and witnesses in $A$, defines the ordinary integers in $A$.

**Proof.** In the rationalization choose a nonzero square-zero element. Among its nonzero multiples take one with maximal annihilator, which is prime by maximality. Clearing denominators and multiplying by an integer gives an element $a\in A$ with $a^2=0$ and nonzero rational image. Its annihilator in $A$ may initially be smaller than the contraction $\mathfrak p$ of the chosen prime. For each generator of $\mathfrak p$ the product with $a$ is integer torsion. Multiply $a$ by a common nonzero annihilating integer to get $\operatorname{Ann}_A(a)=\mathfrak p$. In particular $\mathfrak p\cap\mathbb Z=0$.

Put $L=\operatorname{Frac}(A/\mathfrak p)$. Suppose the polynomials $F_i(x,\mathbf y)$ define the integers in $A$. Choose witnesses at all integers and reduce the tuples to $L$. In their Zariski closure over $L$ some irreducible component has nonconstant first coordinate, since the integer inputs remain distinct. The selected points are dense on that component after removing the other components.

At its generic point there is an $L$-derivation of the function field sending $x$ to $1$. Extend $x$ to a transcendence basis and use separability in characteristic zero. Applying the derivation to the reduced equations gives
$$
F_{i,x}+\sum_j F_{i,y_j}v_j=0
$$
with $v_j$ rational functions on the component. Choose one selected point in the nonempty open where these identities specialize. Clear the denominators in $L$ of the resulting vector $(1,\mathbf v)$, obtaining lifts $(c,\mathbf d)$ in $A$ with $c\notin\mathfrak p$ and $cF_{i,x}+\sum_j d_j F_{i,y_j}\in\mathfrak p$ at the original solution $(n,\mathbf y)$.

Taylor expansion is exact to first order along $a$ because $a^2=0$. Thus $(n+ac,\mathbf y+a\mathbf d)$ is another solution in $A$. But $ac$ is nonzero and square-zero and cannot be an ordinary integer. This contradiction proves the theorem. $\square$
