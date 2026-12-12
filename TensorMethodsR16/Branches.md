# Undecidability at width two over a three-punctured line

Let

$$R=\mathbb Z[T,T^{-1},(1-T)^{-1}].$$

**Theorem.** Over this fixed domain, rank-at-most-two completion of partial matrices with only $0,1$ prescribed is computably enumerable complete. A two-rowed identity block may be prescribed. Equivalently on these instances, solvability of one scalar dot product per prescribed edge with left and right vectors in $R^2$ is computably enumerable complete. In particular **no occurrence of the parameter $T$ is needed in the input**.

The reduction has a precise solution count. Given a finite integer polynomial system, each integer solution gives exactly six completed matrices, and these are all completions. This counts actual matrices, with rank over the fraction field. The six choices are changes of coordinate permuting the three missing points.

## Two unit directions selected by a binary constraint

The [unit construction](../TensorMethodsR15/Branches.md) uses a prescribed identity block. In any completion of rank at most two, the entries in its anchor rows and columns recover every column and row vector, and every entry is their dot product. This follows by eliminating the identity block. Thus the factor coordinates are determined by the matrix.

Recall the operations with binary prescriptions. A row $(x,1)$ paired to one with a column $(x^{-1},0)^\top$ registers an arbitrary unit. The second inverse column $(0,x^{-1})^\top$ is obtained by pairing to one with $(x,x)$, itself forced by the first inverse column and a zero pairing with $(1,-1)^\top$. Force this last column by pinning its first coordinate and pairing to zero with $(1,1)$. These permit assembling rows from units. To impose $xy=z$, a common column with first coordinate one must annihilate $(1,y)$ and $(x,z)$, hence equals $(1,-y^{-1})^\top$. Powers, inverses and equality of units follow. Use fresh copies throughout. Each auxiliary coordinate is unique once the units are fixed.

Choose two registered units $U,V$ and impose $U+V=1$ by pairing $(U,V)$ to one with $(1,1)^\top$. By unique factorization in $\mathbb Z[T]$, units of $R$ are exactly $\pm T^a(1-T)^b$ for integers $a,b$. Two constant units cannot sum to one.

View $U$ as a rational function on the complex projective line. The three nonempty disjoint fibers over $0,1,\infty$ lie in $\{0,1,\infty\}$ because $U$ and $1-U$ are units. Each fiber therefore consists of one point. In the coordinate sending these preimages to $0,1,\infty$ respectively, the function is $cX^d$ with $d\ge1$ and $c=1$. Since $X^d=1$ has $d$ distinct roots, $d=1$. Thus $U$ is one of the six fractional linear transformations permuting the three points. All six work and preserve the ring, since $T\mapsto1-T$ and $T\mapsto1/T$ generate them. We can now work with $U$ as parameter and $V=1-U$.

## A divisibility test and two axes

For registered units $A,B$ write $A\preceq B$ when $A-1$ divides $B-1$ in $R$. To impose this, require $(A/B,1)$ and $(1,B)$ to pair to one with a common column $(a,b)^\top$. Indeed this is equivalent to

$$(A-1)a=B-1,\qquad b=1-(A/B)a.$$

When $A\ne1$ the column is unique. Every use below has $A\ne1$.

For a registered unit $X$, the test $U^4\preceq X$ holds exactly for $X=U^{4x}$ with $x\in\mathbb Z$. To see this, write $X=\sigma U^aV^b$, $\sigma=\pm1$. At $U=-1$ and $U=i$ we must have $X=1$. The first modulus forces $b=0$. The two evaluations then give $(-1)^a=i^a=\sigma$, forcing $4\mid a$ and $\sigma=1$. Conversely use the geometric sum, also valid for negative powers of a unit. Exchanging $U,V$ produces the other axis.

## Forcing parallel exponents

For any integers $j,k,l$ the key equivalence is

$$(U^j V)^4\preceq U^{4k}V^{4l}\quad\Longleftrightarrow\quad k=jl.$$

The reverse follows by taking the $l$-th power. For the forward implication choose a complex point with $U^j V=i$. Such a point exists since this is a nonconstant rational function, and its values at the three punctures belong to $\{0,1,-1,\infty\}$. It is legitimate to evaluate every ring element there.

At that point $U^{4j}V^4=1$, so the divisibility test implies $U^{4k}V^{4l}=1$. If $k\ne jl$ then $U^{4(k-jl)}=1$ and consequently both $U,V$ are roots of unity. But $U+V=1$ and $|U|=|V|=1$ force them to be the conjugate primitive sixth roots. No product of their integer powers is $i$. This contradiction proves the equivalence.

The fourth power has two jobs. It singles out the two integral exponent axes and provides a specialization incompatible with simultaneous torsion. The evaluation is used only for the proof, never as a label.

## The circuit

Store an integer $x$ as two units $X=U^{4x}$ and $\widehat X=V^{4x}$. Impose the two axis tests and $(UV)^4\preceq X\widehat X$. The equivalence at $j=1$ ensures the two exponents agree.

* Zero and one are represented by $(1,1)$ and $(U^4,V^4)$.
* Addition is multiplication of the first units. Negation is inversion.
* To impose $z=xy$ use the single test $XV^4\preceq Z\widehat Y$, where $Z=U^{4z}$ and $\widehat Y=V^{4y}$.

The equivalence proves soundness and completeness even at zero and for negative values. Every left argument of a divisibility test is a nonconstant unit. For each of the six parameter choices the integer values determine all registers, columns and rows uniquely. Conversely the parameter and exponents are recovered from the anchor entries. Binary constants and powers in the source circuit use repeated doubling and squaring in the simulated integer arithmetic. The number of prescriptions is linear in the resulting circuit size.

[Integer Diophantine representation](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf) gives hardness. Enumeration of rational expressions with the allowed denominators and checking identities by clearing them gives membership. The result complements [width three over general rings](https://hexagonmath.org/pdf/2612.00860v1#page=170) and the [integer width-two bound](../TensorMethodsR11/Branches.md). It concerns this localization, and does not show undecidability over $\mathbb Z$ or $\mathbb Q$. 
## What changes over a characteristic-zero constant field

For any field $k$ of characteristic zero the same reduction over $k[T,T^{-1},(1-T)^{-1}]$ is parsimonious if one extra prescription names $U=T$. Then $V=1-T$. Units now have the form $cU^aV^b$ for $c\in k^\times$. For the first axis test, divide the equations at $-1$ and $i$ to eliminate $c$. Taking complex absolute values in the number field $\mathbb Q(i)$ gives $(\sqrt2)^b=1$, so $b=0$. The equations then give $4\mid a$ and $c=1$. The second axis and the specialization proof work unchanged, using algebraic points over $\mathbb Q$ in an algebraic closure of $k$. Hence exactly one completion corresponds to each integer solution.

With only constant labels, by contrast, specialization at $T=2$ preserves all vanishing minors and all factor equations. Every constant-field solution also lifts as a constant. Thus feasibility with constant labels is exactly the base-field problem. This explains the role of a named parameter here. Priority is unverified.
