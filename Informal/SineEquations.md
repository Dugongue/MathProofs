# Encoding arbitrary integer sequences by loops on the real plane

## 1. Results

Let $x,y$ be the standard coordinate functions on $\mathbb R^2$, and put
$$
 s=\sin(\pi x),\qquad t=\sin(\pi y),\qquad d=x-y.
$$
For a ring of real-valued functions, Hilbert's tenth problem in a given language asks which finite systems of polynomial equations with integer coefficients and the indicated named functions have solutions in the ring. There is no composition operation on unknown functions.

**Theorem.**

1. In the ring $C^\omega(\mathbb R^2,\mathbb R)$ of real analytic functions this problem is $\Sigma^1_1$-complete with just $s,t$ named.
2. In the ring $C(\mathbb R^2,\mathbb R)$ of continuous functions the problem is $\Sigma^1_1$-complete with $s,t,d$ named.
3. In particular, in both rings it is $\Sigma^1_1$-complete with $x,y,s,t$ named. This holds even for single equations.

Here $\Sigma^1_1$ is the lightface analytic class and completeness is under computable many-one reductions. The same lower bound with $x,y,s,t$ applies to any intermediate ring containing all the real analytic functions, since our yes instances have real analytic witnesses and our no instances exclude even continuous ones.

This gives a real analogue of Theorem 1.1 in [David Ganz, *Polynomial equations at the top of the analytical hierarchy*](https://hexagonmath.org/pdf/2612.00734v1#page=4), as asked in [Question 10.7](https://hexagonmath.org/pdf/2612.00734v1#page=128). The [preprint](https://hexagonmath.org/2612.00734v1) describes its text as primarily AI-generated. Its complex argument uses discrete values on lines. We encode an integer by a homotopy class of paths. Concatenating paths will implement products in the integral Heisenberg group, and adjacent vertical lines will implement the shift. We distinguish the version with both coordinates named, as in the cited Theorem 1.1, from the smaller language with literally only the two sine functions. The continuous problem in that smaller language is discussed at the end.

## 2. The discrete problem to be encoded

Consider systems on bi-infinite sequences of integers. Allowed equations are pointwise polynomial equations and successor equations
$$
 V_n=U_{n+1}\quad(n\in\mathbb Z).
$$
Solvability is $\Sigma^1_1$-complete, as in [Ganz, §8.1](https://hexagonmath.org/pdf/2612.00734v1#page=83). Here is the reduction. Use a uniformly computable family of trees on $\mathbb N$ for which the existence of an infinite branch is $\Sigma^1_1$-complete by [Kleene's theorem](https://ceur-ws.org/Vol-3835/paper1.pdf#page=5). Code finite strings by natural numbers, with the empty string coded by zero. Require an integer sequence $h$ to satisfy $h_{n+1}=h_n+1$. At every time impose the following computable relation on $(h_n,u_n,u_{n+1})$.

* At negative clock values both codes are zero.
* At nonnegative clock values the second string extends the first by exactly one digit and belongs to the given tree.

This is a relation defined uniformly in the index of the tree. By the Davis–Putnam–Robinson–Matiyasevich theorem it is given by an existential polynomial system over the integers. One can use differences of naturals for signed inputs and sums of four squares for nonnegative witnesses. The auxiliary variables are sequences chosen independently at each time. The clock visits zero exactly once, so a solution gives an infinite branch and any branch gives a solution. The upper bound follows by coding integer sequences by a function on the natural numbers.

Write $\mathcal H$ for the integral Heisenberg group with multiplication
$$
 (u,v,w)(u',v',w')=(u+u',v+v',w+w'+uv').
$$
Write $a=(1,0,0)$, $b=(0,1,0)$, $c=(0,0,1)$, and use $[A,B]=ABA^{-1}B^{-1}$. Then $[a,b]=c$ and $c$ is central. The presentation on $a,b,c$ with just these commutator and centrality relations is exact, since one may collect every word into $b^v a^u c^w$, which evaluates to $(u,v,w)$.

We recall the elementary interpretation behind undecidability for systems in nilpotent groups, cf. [Duchin, Liang and Shapiro](https://arxiv.org/abs/1401.2471). For each integer variable $u$ introduce group variables $A_u,B_u,C_u$ and require
$$
 [A_u,a]=[B_u,b]=1,\qquad [A_u,b]=[a,B_u]=C_u.
$$
Indeed $A_u=(r,0,w)$ and $B_u=(0,r',w')$, and the last tests give $r=r'$ and $C_u=c^r$. Every integer $r$ is possible. Addition and multiplication are given respectively by
$$
 C_u C_v=C_w,\qquad [A_u,B_v]=C_w.
$$
The integer $1$ is represented by $c$ and zero by the identity. Named integers are handled by powers of $c$. By naming intermediate values, the discrete problem has now been reduced to finitely many group word equations at each time and finitely many requirements
$$
 B_n=A_{n+1}                                                       \tag{1}
$$
on pairs of group sequences. The letters $A,B$ in (1) denote arbitrary sequences of group elements.

## 3. Enforcing homotopy conditions by equations

We record two facts that allow us to use continuous paths in producing both kinds of witnesses.

**Localization.** Suppose that a strict polynomial inequality $g>0$ is required only on the closed set
$$
 f_1=\cdots=f_r=0,\qquad k_1\ge0,\ldots,k_m\ge0,
$$
where the data are continuous functions expressed by polynomial terms. Use fresh unknown functions $H,L_1,\ldots,L_m$ and impose everywhere
$$
 H>0,\qquad L_j>0,\qquad
 g+H\sum_i f_i^2-\sum_j L_j k_j>0.                                 \tag{2}
$$
This implies the desired condition. Conversely, if the desired condition holds, there are positive choices at every point. When an equality fails take $H$ sufficiently large. When a $k_j$ is negative take $L_j$ sufficiently large. On the specified set take all $L_j$ sufficiently small. Strictness makes a constant choice work locally, and a continuous partition of unity gives a global choice by convexity in the fresh unknowns.

All the geometric tests below, after applying (2), are finite conjunctions of strict polynomial inequalities. Fixed analytic data may include a function chosen to be $\cos(\pi x)$ in the forward construction. For any continuous solution of these strict tests there is a real analytic solution keeping those data fixed. Indeed the permitted values form an open subset of the product of the base plane and a Euclidean space. The graph of the continuous solution lies in that open set. A positive continuous error tolerance is obtained from half the distance to its complement, capped at one, taking one if the complement is empty. Apply [Whitney's fine approximation theorem for continuous maps, as in Johanis](https://www.karlin.mff.cuni.cz/~johanis/papers/10b-whitney.pdf) to all the unknowns together. Finally each strict test $g>0$ becomes the equation $gL^2=1$ with a new unknown, since the positive reciprocal square root is real analytic on the positive axis. Rational coefficients in the resulting equations may be cleared.

**A finite target.** Choose a connected finite simplicial complex $K$ with a vertex $o$ and based polygonal loops representing $a,b$ such that $\pi_1(K,o)=\mathcal H$. For instance use the finite presentation above, attach the relator discs to the generator circles by subdivided edge paths and triangulate using mapping cylinders. This is the [usual realization of a finitely presented group by a finite complex](https://www.maths.ox.ac.uk/system/files/attachments/tg11o17%5B1%5D.pdf#page=55). Use the convention that products traverse the first loop and then the second.

Realize $K$ in $\mathbb R^D$ by taking its $D$ vertices to the coordinate vectors. Put $\tau=1/(2D)$. In the open $\tau/2$-neighborhood of $K$ define a continuous map $P$ into $K$ by normalizing the nonnegative entries $\max(v_i-\tau,0)$ to sum to one. A point of $K$ within distance $\tau/2$ has some coordinate at least $1/D$, and the positive entries after truncation are supported on its face. Thus the map is defined there. On $K$ it is homotopic to the identity by straight interpolation within faces, fixing $o$.

Choose a small positive rational $\epsilon$ with $10\epsilon<\tau/2$. Choose finitely many rational open balls of radius $\epsilon$ centred on $K$ and covering $K$, for example using a sufficiently fine barycentric grid in each simplex. Every map variable below is a tuple $F$ with image in their union. For centres $q_i$ we impose the strict polynomial test with auxiliary functions $h_i$
$$
 \sum_i h_i^2\big(\epsilon^2-\|F-q_i\|^2\big)>0 .
$$
For a continuous map into the union one can take each $h_i$ equal to the positive part of the expression in parentheses.

A path of $F$ whose endpoints are within $\epsilon$ of $o$ determines a based loop class in $\mathcal H$. Join $o$ to the starting point and the ending point to $o$ by straight segments and apply $P$ to this concatenation. The following observations also hold with endpoint distances up to $3\epsilon$.

* Pointwise distances less than $3\epsilon$ between two paths give the same class by straight interpolation including the joining segments.
* A path staying within $3\epsilon$ of $o$ has trivial class.
* Classes multiply under concatenation at a common endpoint close to $o$, since the inserted joining paths cancel.
* A map on a rectangle whose horizontal sides stay within $\epsilon$ of $o$ gives equal classes on its two vertical sides oriented upwards. This follows by varying the vertical path continuously, with the joining segments at its endpoints.

All interpolations lie inside the domain of $P$. Thus close comparisons implement equality in the group with a fixed tolerance independent of the number of turns in a loop.

## 4. Reading and multiplying the entries at each integer

For each integer $n$ we read paths upwards on
$$
 \{x=n,\ -1/2\le y\le1/2\}.
$$
Here $t=\sin(\pi y)$ traverses $[-1,1]$ increasingly. We describe conditions using $s=0$ and intervals for $t$. They are imposed wherever these conditions hold on the whole plane. In the forward direction we will construct all maps first on the auxiliary plane strip with coordinates $(x,t)\in\mathbb R\times[-1,1]$ and then substitute $t=\sin(\pi y)$. This ensures compatibility on every repeated traversal. The reverse direction needs only the displayed vertical segments.

Divide $[-1,1]$ into a fixed finite number of consecutive nondegenerate closed intervals with rational endpoints. Use labels $0,1,\ldots,k,k+1$, with $k$ at least the longest word length in the given system. An occurrence of a path variable on an interval means an independent map variable as in §3, read only on that interval on the vertical lines $s=0$. Require its values at both endpoints there to be within $\epsilon$ of $o$. Thus at each $n$ it determines one group element. Each group sequence has a primary path variable on interval $0$.

The constants $a,b$ can also be primary paths. Approximate their chosen polygonal loops on interval $0$ by fixed rational polynomial paths within $\epsilon/3$, and require the corresponding primary paths to be within $\epsilon$ of those polynomials on the interval at $s=0$. Such approximations are effective by rational polynomial approximation of fixed piecewise linear functions, or search and real quantifier elimination. The classes are exactly $a,b$ by §3, and the actual polygonal loops satisfy the forward constraints. The symbol $c$ can be replaced by $[a,b]$ in every word.

**Testing a product.** For any list of path variables in distinct intervals, taken in interval order, one can impose that their product at every $n$ is the identity. Use a fresh map $F$. At $s=0$ require $F$ to be within $\epsilon$ of the respective variable on each selected interval and within $\epsilon$ of $o$ on every unused interval. Also require $F$ within $\epsilon$ of $o$ at all division points on those lines, including the two outer endpoints. Finally require it within $\epsilon$ of $o$ on $t=\pm1$ everywhere and on $s^2=1$ everywhere. Each comparison is a strict squared distance inequality localized by (2). The vertical segment at $x=n$ then represents the product by §3. On the rectangle $n\le x\le n+1/2$, $-1/2\le y\le1/2$, its class agrees with the class at $x=n+1/2$, which is trivial.

Conversely prescribe actual based paths in $K$ for the variables, independently at all integers. For any such product that is the identity, on $x=n$ set $F$ equal to their concatenation with constant paths in unused intervals. This loop is based null-homotopic in $K$. On each half of the strip $[n-1/2,n+1/2]\times[-1,1]$ use a based null-homotopy to the constant loop at its outer end. These choices glue along the half-integer lines and give a continuous map on the auxiliary strip. All comparisons hold with zero error.

**Arbitrary words.** For a word of length $j$ introduce independent occurrences on intervals $1,\ldots,j$. For a negative letter require that the product of its primary variable on interval $0$ and this occurrence be trivial. For a positive letter take a fresh occurrence on interval $k+1$, require its product with the primary variable to be trivial and its product with the indicated occurrence to be trivial, always testing in interval order. This makes the indicated occurrence equal in class to the primary variable. Finally test the product of the word occurrences. The auxiliary maps for different tests are independent, so even repeated letters pose no restriction on the chosen paths. Empty words require nothing.

In realizing these requirements from group data, every independent occurrence can be given an arbitrary representative of its specified class on its interval at each $n$. Make it constant on the rest of that vertical segment and extend the map to neighboring half-integer lines by contracting its domain toward the bottom endpoint. Such a contraction need not fix the top endpoint away from the integer lines, where no endpoint condition has been imposed on these occurrence variables. Thus even nontrivial paths give global continuous map variables.

## 5. The shift

Use one extra unknown $C$ with the exact equation
$$
 C^2+s^2=1.                                                       \tag{3}
$$

For the continuous reduction with $d$ named, require additionally
$$
 |C-t|<1/2\quad\text{on}\quad 2d+1=0,
$$
using (2). At $x=n$, equation (3) gives $C=\pm1$ along the entire line. Continuity makes the sign independent of $y$. The extra test at $y=n+1/2$ forces $C(n,y)=(-1)^n$. We can take $C=\cos(\pi x)$ for the forward construction.

For real analytic functions omit the extra test and the symbol $d$. Equation (3) factors as
$$
 (C-\cos(\pi x))(C+\cos(\pi x))=0.
$$
On a connected domain real analytic functions form a domain by the identity theorem. Hence $C$ equals either $\cos(\pi x)$ everywhere or its negative everywhere. In the latter case precompose every witness with $(x,y)\mapsto(1-x,y)$. This leaves $s,t$ unchanged and gives the first choice of $C$. Thus we may always read the parity of $n$ along $x=n$.

Now implement $B_n=A_{n+1}$ from (1), with both sequences represented on interval $0$. Introduce two independent maps $F_+,F_-$. We describe the tests for $F_+$.

* At $s=0,C\ge0$ compare $F_+$ to the primary path of $B$ on interval $0$. At $s=0,-C\ge0$ compare it to the primary path of $A$ there.
* At $s=0$ compare it to $o$ throughout the other intervals and at both endpoints of interval $0$.
* At $t=\pm1$ require closeness to $o$ wherever $s\ge0$.

Every comparison uses distance less than $\epsilon$. For $F_-$ interchange $A,B$ in the first test and replace $s\ge0$ by $-s\ge0$ in the last test. All are instances of (2).

For even $n$, $\sin(\pi x)\ge0$ between $n$ and $n+1$. The rectangle property of §3 applied to $F_+$ gives $B_n=A_{n+1}$. For odd $n$ the same follows from $F_-$. Conversely, on the integer lines assign the required based loops, constant outside interval $0$, to these maps. On each interval of $x$ for which both horizontal sides must stay at $o$, equality of the group elements supplies a based homotopy of the two vertical paths. On each remaining interval of $x$ there is no horizontal boundary requirement in its interior. First contract the left path to its initial point by reparametrizing its domain and then expand to the right path. This gives a continuous extension into $K$. The selected and unselected rectangles match on their vertical edges. Local finiteness gives continuity on the whole auxiliary strip.

## 6. From the geometric tests to a single equation

All constructions use finitely many maps and comparisons depending effectively on the input system. For any sequence solution we have constructed continuous maps into $K$ on the auxiliary strip. Substitution of $t=\sin(\pi y)$ gives global continuous witnesses on $\mathbb R^2$ for the localized comparisons, with the analytic choice $C=\cos(\pi x)$. Introduce the continuous auxiliary functions in §3. Keep $C$ fixed, so (3) is preserved, and approximate all remaining unknowns simultaneously by real analytic functions preserving the finite list of strict inequalities. This supplies real analytic solutions of the resulting equations. In the other direction any solution yields the loop classes and all the word and shift constraints by §§3–5, subject to the stated parity condition in each language. This proves the lower bounds. A finite system of real-valued equations is equivalent to vanishing of the sum of their squared residuals.

For the upper bounds, continuous functions on $\mathbb R^2$ can be coded by sequences of rational polynomials converging with prescribed uniform error bounds on the growing compact squares. For example impose consecutive differences at most $2^{-j}$ on $[-j,j]^2$ at step $j\ge1$. Polynomial approximation on squares gives codes for every continuous function, and the bounds are arithmetical by real quantifier elimination. Equality of terms is checked on the countable dense rational points, where the named functions have computable real values.

For real analytic functions also supply a countable cover by open squares with rational centres and radii. For each such square supply its power series with real coefficients coded by rational approximations, together with a positive rational bound $M$ and a rational $r$ larger than the square radius such that $|a_\alpha|\le M r^{-|\alpha|}$ for every coefficient at that centre. Require agreement with the continuous code on the rational points of that square. These are arithmetical checks, since the bounds give convergent geometric majorants on every smaller closed square. Coverage is arithmetical by requiring a finite subcover on each compact square $[-j,j]^2$. Local power series of real analytic functions admit such smaller squares with rational centres by recentering inside a polydisc of convergence. Conversely agreement on a dense set gives agreement everywhere on each square. Existence of the codes is thus a lightface analytic condition. This finishes the proof.

**The smaller continuous language.** With only $s,t$ named, continuous solvability is equivalent to continuous solvability on $[-1,1]^2$ with the two coordinates named. One direction pulls back by $(x,y)\mapsto(s,t)$, and the other by the continuous section $(u,v)\mapsto(\arcsin(u)/\pi,\arcsin(v)/\pi)$. Thus the parity condition used for continuous witnesses is substantive. We do not assign an exact complexity to this compact-square problem here.
