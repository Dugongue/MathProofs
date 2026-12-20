# A uniform system for the two shared linear maps

Use the parameters of [the theorem](README.md). This section constructs one fixed system of polynomial equations with external integer data. Its gates will be expanded in [the matrix construction](Construction.md). We adapt the local tests of [Ganz, Section 5](https://hexagonmath.org/pdf/2612.03148v1) and give a separate denominator argument so the distinguished prime can be chosen independently of the program.

## Testing integer variables

Let $b$ be the product of the odd primes in $S$ and choose a positive integer $a$ nonsquare and nonzero modulo each such prime by the Chinese remainder theorem. For $b=1$ use $a=2$. For a variable $u$ test rational representation by
$$
 X^2-a Y^2+b Z^2=1+64 b a^3 u^2.
$$
If $2\in S$ also test $X^2+Y^2+Z^2=1+7u^4$ with fresh variables. A public bit activates the latter test. Implement each rational test by multiplying its right side by $h^2$ with $h=1+\sum_{i=1}^4 t_i^2$. This implements rational representability over any $D_U$ because every positive integer clearing the denominators is an available $h$ by Lagrange's four-square theorem. For the forward implication to existence of witnesses, all auxiliary coordinates can thus be integers.

At an odd $p\mid b$, if $v_p(u)<0$ the first target has odd valuation and leading unit that of $b$ times a nonsquare. The binary part on the left has even valuation when nonzero, so an odd valuation requires the leading unit of $b$ times a square. At 2 if $v_2(u)<0$, divide the second representation by $u^4$ to obtain a sum of three rational squares congruent to 7 modulo 8. All three roots must be integral at 2, since clearing a minimal positive power of 2 would yield a sum of squares divisible by four with an odd root. The residue 7 is then impossible.

Conversely both required tests hold for every integer and also for $u=1/t$ with $t$ a prime outside $S$. The first target is a unit square locally at primes dividing $2ab$, by its congruence to 1 modulo every such odd prime and modulo 8 at 2. The exponent three on $a$ covers $t\mid a$, and the factor 64 covers $t=2$. At other finite primes the form is isotropic, since a nondegenerate ternary form over a finite field of odd characteristic has a nonzero zero which lifts. Such a form over the local field contains a hyperbolic plane and represents everything. For the second test, at 2 the target for even $u$ is a unit square and for odd $u$ is 8 modulo 16. Divide the latter by four and subtract 1 or $1+4$ to leave a unit square. At odd primes again use isotropy. Real representations exist. Hasse–Minkowski on the homogenized equations gives rational representations, since a solution at infinity would already give isotropy.

## Encoding the collection

Use one public integer code $c$ for the program, $S$ and $e$. The following is one computably enumerable relation on integers for fixed $d$. For some $V\subseteq S$, the pair $(A,B)$ is enumerated for $V,e$ and $m=\prod_{p\in V}p$. Use the Davis–Putnam–Robinson–Matiyasevich theorem to write it as
$$
 \exists w\in\mathbb Z^l\qquad F(c,m,A,B,w)=0.
$$
Integer signs can be coded by differences of natural numbers, with nonnegativity imposed by four squares. Use two alternatives, selecting with a bit, multiplying equations by the active flag and setting inactive variables to zero. Keep $A,B$ common to both.

1. Require $F=0$ and $m v=1$. Apply the integer tests to $m,A,B,w$.
2. Require $A=B=0$ and $u^2(2+\sum_{i=1}^4 t_i^2)=1$, applying the integer tests to $u$.

When $U\subseteq S$, the tests force integrality of their arguments over $D_U$. The second clause is impossible. The first clause works exactly when the pair is admissible, since the product $m$ can be inverted just for $V\subseteq U$ and the collections are increasing. For a prime $t\notin S$ take $u=1/t$ in the second clause and use four squares for $t^2-2$. The only noninteger unknown needed there is $1/t$.

Always require the shared outputs $P=Ax$ and $W=By$. Introduce two additional unrestricted variables $T_1,T_2$ to be used in constructing bases.

## A prime shared by all rational solutions

Fix an auxiliary prime $q\equiv3\bmod8$ outside $S$, which exists by Dirichlet's theorem. Apply the following test to **every** internal unknown $z$ so far, including selectors, witnesses of earlier tests, outputs and the two additional variables. These final tests stay active even on zeros. Use fresh unknowns for each.
$$
 f^2+g^2+q l^2=(1+q a_0)^2(1+q(q-1)z^2),\qquad
 a_0^2+b_0^2-q(c_0^2+d_0^2)=1.
$$
All rational solutions have every coordinate integral at $q$. Indeed the valuation of a nonzero sum of two squares is twice the minimum valuation of the roots as $-1$ is nonsquare modulo $q$. In the second equation the two pieces have opposite valuation parity when nonzero. Thus the four coordinates are integral at $q$ and $1+q a_0$ is a unit there. An argument $z$ of negative valuation would give odd valuation with nonsquare leading unit on the right of the first equation, impossible on its left. The same valuation comparison now gives integrality at $q$ for $f,g,l$.

Conversely for **any** rational $z$ integral at $q$ these final tests have ordinary integer witnesses. First represent $1+q(q-1)z^2$ rationally by the ternary form. At $q$ it is a unit square. At 2 the form is isotropic since $-q\equiv5\bmod8$ is four plus a unit square. Use isotropy at all remaining finite places and positivity at infinity, then Hasse–Minkowski. The rational representation is automatically integral at $q$, so choose a common denominator $m_0$ prime to $q$.

We need integral solutions to the second equation with $1+q a_0$ divisible by $m_0$. The form is the reduced norm on the quaternion algebra $(-1,q)$ in the usual basis. This algebra splits at infinity. By [Voight, *Quaternion algebras*, Main Theorem 28.5.3](https://link.springer.com/chapter/10.1007/978-3-030-56694-4_28), rational norm-one elements are dense in the finite adelic norm-one group. Impose integral coordinates at every finite place and the required congruence at divisors of $m_0$. These are open conditions, using the order of the displayed basis, maximal outside finitely many primes.

For local nonemptiness away from $m_0$ take the identity. At each prime dividing $m_0$ set $a_0=-1/q$. At odd primes there the remaining unimodular ternary form represents every local integer. Indeed a primitive isotropic vector lifts from the residue field and splits off an integral hyperbolic plane. At 2 the remaining target $1-q^{-2}$ has valuation three. Divide by four. The coefficients $1,-q,-q$ are $1,5,5$ modulo 8, so setting two entries to one and one to zero realizes either required residue 2 or 6. Adjust one odd root using that a unit congruent to 1 modulo 8 is a square, then double the three entries. Strong approximation now gives the integral quaternion, and multiplying the rational ternary representation by $1+q a_0$ gives the required integers.

## Stored coordinates

Store $qz$ for **all** unknowns, including the witnesses of the final tests. Substitute and clear powers of $q$ before compiling equations. Thus all stored coordinates reduce to zero modulo $q$ at every rational solution. If they are in $D_U$ and $q\notin U$, division by $q$ still yields elements of $D_U$ by the integrality just proved. For $U\subseteq S$ every intended choice lifts, since the inverted products are prime to $q$. For $t\notin S\cup\{q\}$ the second alternative lifts with every stored denominator dividing $t$ if the two additional variables have denominators dividing $t$. The remaining case of inverting $q$ uses two columns together in [the basis proof](Powers.md).

Only the two equations for the output vectors use the private data. Write each scalar equation as **one** linear combination of products, for example
$$
 qP_i-\sum_j(qA_{ij})x_j=0 .
$$
No private product or partial sum is stored as a tied wire. This distinction lets the common registers depend only on the two matrix products, even when the private inputs themselves remain undetermined.
