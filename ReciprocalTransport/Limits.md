# Two other rank parameters and an obstruction

All ranks are over the rationals. In both alternatives the [joint learner](Learning.md) constructs the indicator of zero cost using polynomial time in input size and the largest rank of the indicated helper tables.

## First failed test

Let $D_i$ be the Boolean failure tables. Learn the indicators $F_i$ of first failure at $i$. Impose

$$
F_iD_i=F_i,\qquad F_iD_j=0\quad(j<i),\qquad
(1-\sum_i F_i)D_j=0\quad(\text{all }j).
$$

At a word with failures only the earliest can have a nonzero coefficient, which must equal one. At a successful word all coefficients vanish. The indicator is $1-\sum_i F_i$.

## Successive divisibility

Let $E_j$ indicate $2^j\mid C$, starting at $E_0=1$. Given the learned $E_j$, verify a guess $h$ for $E_{j+1}$ by

$$
h^2=h,\qquad hE_j=h,\qquad
2^j(E_j-h)\equiv E_j C\pmod{2^{j+1}}.
$$

Check the exact identities first, so the congruence concerns integer values. Where $E_j=1$ it forces the next bit of the quotient, and elsewhere $h=0$. Stop once $2^{j+1}>\max C$, using any explicit upper bound. This last mask indicates success.

For clarity, the congruence oracle needs no field assumption. Clear one common denominator per layer including boundaries in the difference table, obtaining an integer product scaled by $D$. Test zero modulo $D2^{j+1}$. Retain generating suffix columns for the module modulo this integer. Membership is ordinary integer lattice membership after adjoining the modulus times the coordinate basis, via Hermite normal form. Keep a new column only if it increases the subgroup. Its size then at least doubles, so in dimension $d$ at most $d\log_2(D2^{j+1})$ columns survive. As in the rational test these are actual suffixes. Learning each fresh mask uses only its own Boolean samples to build its final matrices, so denominator lengths do not compound between stages.

## Separation

Take independent swaps on pairs of points $L_i,R_i$ (each symbol denotes a two-point set), for $1\le i\le k$. In both graphs match the two points of $L_i$ to those of $R_i$ in order. Add an edge on two fixed extra points to just one graph. Count mismatched **unordered** pairs. With left swap bits $x$ and right swap bits $y$,

$$
C(x,y)=1+4\,\mathrm{Ham}(x,y).
$$

With all left choices first the reciprocal matrix at the middle cut has rank $2^k$. It is the integral from zero to one of the $k$-fold tensor power of the matrix with diagonal one and off-diagonal $t^4$. Each such power is positive definite for $0<t<1$. Yet every positive-level divisibility mask is zero, and testing the fixed edge first gives only constant first-failure tables. With interleaved choices even the reciprocal has polynomial rank, since a prefix needs only the accumulated distance and at most one pending bit.

Removing the extra edge gives a different obstruction. The success matrix at the same grouped cut is the identity. Any polynomial width representation of success by the displayed first-failure sum or last divisibility mask is impossible there, since a product of width $d$ factors the cut matrix through dimension $d$. This is an ordering obstruction for the specified group problem. It gives no complexity lower bound for unrestricted GI.
