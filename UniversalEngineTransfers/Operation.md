# One Boolean operation realizes compact polynomial solution spaces

Consider sites with binary inputs. Each site independently receives a law, described by its probability of one, and must choose a bit of positive probability. Use only triples of distinct sites and the fixed predicate

$$
C(A,B,Z)=(1-AB)Z.
$$

For each triple, forbid output $001$ when the independent expectation of $C$ is at most $1/2$ and forbid $110$ when the expectation of $1-C$ is at most $1/2$. No input bit is negated. The same results hold if both comparisons are strict.

**Theorem.** Existence of such rules is complete for the existential theory of the reals. More generally let $K\subseteq[0,1]^m$ be given by finitely many simultaneous rational polynomial equalities and weak inequalities. A finite system of the displayed triples has the following properties.

* Every feasible rule at every site is a threshold rule, with only the value at the threshold left to choose.
* Identify rules differing only at their threshold points. The resulting space is in bijection with $K$ by affine decoding of specified thresholds. All remaining thresholds are uniquely determined by the decoded point.
* With the sum of the Lebesgue measures of the sites' disagreement sets as distance on the quotient, the bijection is bi-Lipschitz. In threshold coordinates the inverse is rational on $K$, with no vanishing denominator there.

In particular a single fixed operation on three bits preserves the geometry of these solution spaces. The construction does not claim uniqueness of the choices at ties.

## From arbitrary rules to equations

Let $f_i:[0,1]\to\{0,1\}$ be a feasible rule, so $f_i(0)=0$ and $f_i(1)=1$. The two output sets have intersecting closures by connectedness. Independently choose a point in that intersection for every site. On any designated triple write $a,b,z$ for the chosen points. Approaching them with outputs $001$ gives $(1-ab)z\ge1/2$ by continuity, and approaching them with outputs $110$ gives the reverse inequality. Thus every independent selection satisfies

$$
(1-ab)z=1/2. \tag{1}
$$

If every coordinate in a constructed equation system is fixed by the others, each intersection of closures must be a singleton. On either side of that singleton the rule is locally constant, hence constant on the entire side. Endpoint support then makes it exactly a threshold rule, including when the threshold is zero or one.

We will also check the converse from the equations to feasible rules. We choose label one at all ordinary full-face centers. For a triple with positive ordinary first and second inputs and $z>1/2$, the check is as in [BooleanArithmetic.md](BooleanArithmetic.md). On $001$ the first law has probability strictly below $a$ and the second strictly below $b$, while the third has probability at least $z$. Hence its cost is strictly greater than $1/2$. On $110$ the first two probabilities are at least $a,b$ and the third is strictly below $z$, so the cost is strictly smaller than $1/2$. A few special constants are treated separately below.

## Forcing constants without negated inputs

Take separate sites $x,y,h,b,c$ and impose, by (1),

$$
(1-hy)x=(1-hx)y=(1-bc)h=(1-xb)h=(1-xc)h=1/2.
$$

The first two equations imply $x=y$, and $h\ge1/2$ by the third. Thus

$$
1/2=x-hx^2\le x-x^2/2\le1/2.
$$

It follows that $x=y=1$, $h=1/2$, and $b=c=0$. Use the supported tie labels at zero and one, and tie label zero at $h$. For the first two triples an output $001$ forces the input law at $h$ to have probability at most $1/2$, the other factor strictly below one and the last law exactly one. Thus the cost exceeds $1/2$. Output $110$ forces the probability at $h$ strictly above $1/2$ and the other factor exactly one, so the cost is less than $1/2$.

For $(1-bc)h$ on $001$, both first probabilities are zero and the last exceeds $1/2$. On $110$ both first probabilities are positive and the last is at most $1/2$. For $(1-xb)h$ or $(1-xc)h$ the same conclusions follow because the zero-threshold argument is zero on output zero and strictly positive on output one, and the unit-threshold argument is exactly one on output one.

Use $x,y$ as pinned units. A new half with ordinary tie label one is supplied by $(1-xv)y=1/2$. All further uses of (1) have positive inputs with first and second tie labels one and last argument strictly above $1/2$. Replicate the constant device whenever distinct names are needed.

## Arithmetic on small positive quantities

In the formulas below a symbol $1$ in an argument position means a distinct pinned unit site. Every displayed expression equal to $1/2$ is an instance of (1).

* To impose equality of $u,v<1/2$ use $(1-u)z=(1-v)z=1/2$, writing $u=u\cdot1$ and $v=v\cdot1$. This also provides fresh copies.
* To impose $u=ab$ with $0<u<1/2$ use $(1-u)z=(1-ab)z=1/2$. Here and in equality the fresh $z$ is uniquely $1/(2(1-u))$.
* To form $a'=1-a$ for $0<a<1/2$, use $(1-a)z=1/2$ and $(1-a'z)\cdot1=1/2$. They force $a'=1/(2z)=1-a$. The primed symbol is a new probability variable, never a negated literal in the predicate.

To impose $x+y=s$ with $0<x,y,s<1/2$, form $x'=1-x$, $s'=1-s$ and impose

$$
y=x' q,\qquad q'=1-q,\qquad
b=x'\cdot(1/2),\quad d=s'\cdot(1/2),\quad bq'=d.
$$

Here each factor $1/2$ is an ordinary half site. These identities imply $x'(1-q)=s'$, hence $x+y=s$. Conversely $q=y/(1-x)$ belongs to $(0,1/2)$ since $x+y<1/2$. All product outputs in this construction are strictly between zero and one half. Every auxiliary value is unique for given $x,y,s$. Repeated factors are replaced by equal copies. Copies of an ordinary half can instead be created independently from the pinned units.

A bound $l\le x\le u$ with prescribed $0<l\le u<1/2$ is imposed by $l=xv$ and $x=uw$. The new factors are uniquely $v=l/x$ and $w=x/u$, both in $(0,1]$. All ordinary arguments in the construction are positive on every solution. Every ordinary variable introduced so far occurs either as a last argument, or as a factor with strictly positive partner. Equation (1) therefore determines it when all others are fixed. The special constants have already been determined absolutely.

## Realizing the complete solution space

First convert a weak inequality $P\ge0$ into an equation $P=Mv$ with $v\in[0,1]$, using a positive rational $M$ larger than the sum of the absolute coefficients. This determines a unique slack value. Encode each box variable $X$ by $x=(1+X)/16$, imposing $1/16\le x\le1/8$ as above. Substitute $X=16x-1$ into the equations and clear rational denominators.

Split each polynomial into its positive and negative coefficient sums. Scale both sides by the same small positive dyadic factor making each coefficient sum less than $1/8$. Add $1/16$ to both sides, ensuring strict positivity even for an empty side. These expressions can be built by products and sums of positive numbers below one half. Use repeated halving from the ordinary half and additions for the positive dyadic constants. Every monomial of positive degree is a product of positive small inputs. Compute the two sides and equate them. Every intermediate threshold is uniquely determined and is rational as a function of the encoded point. The bound equations ensure every decoded variable is in its intended box.

Every real solution now gives the stated threshold rules, and any feasible rules yield a real solution from their intersections of closures. All coordinates are fixed by the others, so the first part of the proof forces these intersections to be singletons. This proves the exact bijection modulo ties. For two threshold rules the measure of their disagreement set is the absolute difference of the thresholds. Thus the quotient metric is exactly the sum norm on threshold coordinates. The inverse rational formulas have no zero denominators on the compact set, so are Lipschitz there by boundedness of polynomial differences and a positive lower bound for each absolute denominator. Decoding the observed coordinates is affine, proving the metric assertion.

## Complexity

Membership follows from the polynomial-size finite center criterion of [Endpoint.md](Endpoint.md). For a polynomial-size hardness reduction there is no need to expand an arbitrary encoded polynomial. Use [ETR-INV](https://arxiv.org/pdf/1704.06969#page=7) with $X\in[1/2,2]$ and encode $x=X/8$. Impose the bounds $1/16\le x\le1/4$. The equations $X=1$, $X+Y=Z$ and $XY=1$ become $x=1/8$, $x+y=z$ and $xy=1/64$. The required constants are fixed dyadics, all outputs remain below one half, and the constructions have bounded size per input equation. This proves completeness for both threshold conventions.
