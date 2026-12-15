# Positivity at shrinking arcs for repeated characteristic roots

[ProofAtlas 206, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for a decision procedure for nonnegativity at every index of every rational linear recurrence. We prove two sufficient tests at arbitrary order. The first detects negative terms infinitely often, even when they require entry into a band of angular width proportional to $1/n$ that misses its own limiting center. The second gives an effective positivity test when the zeros of a moving nonnegative dominant term are covered by certain algebraic level sets. The general problem remains open.

For background on the Diophantine obstruction see [Ouaknine and Worrell](https://arxiv.org/abs/1307.2779) and the [2026 survey](https://people.mpi-sws.org/~joel/publications/skolem_and_positivity_survey26.pdf). The approach here compiles restrictions on consecutive continued fraction digits into finite relations, then contracts them by the graph solver of the Universal Engine. We also use the tensor product rule for recurrence sequences. No general Diophantine approximation oracle is assumed.

## 1. A two-sided approximation band

Write $\|x\|$ for distance to the nearest integer. Let
$$
 A=213/2000=0.1065,\qquad B=21/50=0.42.
$$

**Theorem 1.** For every irrational $\alpha$, there are infinitely many positive integers $n$ with
$$
 A<n\|n\alpha\|<B
$$
unless the regular continued fraction digits eventually repeat one of the two words
$$
 (1),\qquad (8,1,8,1,1)
$$
up to cyclic shift. Both exceptions have only finitely many hits.

The interval misses zero and $B<4A$. Thus a very good approximation cannot always be moved into the interval by taking a multiple. In particular a coefficient between $B/4$ and $A$ misses the band at multiplicity one and overshoots at every larger multiplicity.

**Proof.** Let $p_j/q_j$ be the convergents, with digits $a_i$, and put
$$
 D_j=a_{j+1}+[0;a_j,\ldots,a_1]+[0;a_{j+2},a_{j+3},\ldots].
$$
Here $p_j/q_j=[a_0;a_1,\ldots,a_j]$. The determinant identity for consecutive convergents gives $q_j|q_j\alpha-p_j|=1/D_j$. If $A D_j<m^2<B D_j$ for a positive integer $m$, then $n=m q_j$ is a hit. Indeed the distance to $mp_j$ is less than $B/n<1/2$. Conversely, if $n\|n\alpha\|<1/2$, reduction of the nearest fraction and [Legendre's theorem](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/khrushchev.pdf#page=48) give $n=m q_j$ and $n\|n\alpha\|=m^2/D_j$ for some $j,m$.

Suppose hits are finite. For all late $j$, write $a=a_{j+1}$. If $a\ge20$, the interval
$$
 \left(\sqrt{A(a+2)},\sqrt{Ba}\right)
$$
has length greater than $(0.64-0.35)\sqrt a>1$. Hence some multiplicity forces a hit. For $1\le a<20$, remove a digit whenever $A(a+2)<m^2<Ba$ for $m=1,2,3$ in at least one case. This leaves $D=\{1,2,8,9\}$.

Here is the complete finite calculation for the remaining digits. It is specified with strict rational comparisons so that a boundary case can only keep extra paths.

1. For a triple $(r,s,t)$ let $I(r,s,t)$ be the closed interval obtained from $[0,1]$ by applying $x\mapsto1/(d+x)$ for $d=t,s,r$ in that order. An unknown continuation is always included.
2. For every seven-letter word $w$ over $D$, in zero-based positions compute $[l,h]=w_3+I(w_2,w_1,w_0)+I(w_4,w_5,w_6)$. Keep the word if no $m=1,2,3$ has $Ah<m^2<Bl$. Of $16,384$ words, $5,398$ remain.
3. Take each surviving word as an edge from its first six letters to its last six. Repeatedly drop edges whose source has no incoming edge or whose destination has no outgoing edge. At termination the edge list, written as seven-letter words, is
$$
 1111111,\quad 8181181,\quad1811818,\quad8118181,\quad1181811,\quad1818118.
$$
These are the periods in the statement. Equivalently, contract five copies of the remaining adjacency matrix and impose equality or inequality of the two endpoints. The counts are respectively six and zero. Each of the six states has a successor, so every surviving path repeats after five shifts.

An infinite one-sided walk survives each pruning round after deleting at most one initial edge per round. This proves eventual repetition. For the converse, once sixteen digits on either side agree with the repeated word, the same interval recursion with sixteen steps bounds $1/D_j$ strictly between $0.106$ and $0.1062$ at an 8 and above $0.44$ at a 1. Thus no multiplicity hits the band at late convergents. Each early convergent permits only finitely many multiplicities below $B$. This proves both directions.

**Reusable test.** For any fixed rational $0<A<B<1/2$ the length argument gives a computable cutoff on digits. Use any finite context length on each side and any finite list of multiplicities. If every strongly connected component containing a cycle in the resulting graph is a simple cycle, any irrational with only finitely many hits must have an eventually periodic expansion. This assertion follows by passing to the final component visited by the walk. For the specific band above the converse was separately checked.

## 2. Consequence at the critical scale

Let $\lambda$ be algebraic of modulus one and of infinite multiplicative order. Put
$$
 t_n=n^2(1-\operatorname{Re}\lambda^n),\qquad
 L=223/1000,\qquad H=349/100.
$$

**Theorem 2.** Infinitely many indices satisfy $L<t_n<H$, with a fixed positive margin at both ends. Consequently a real recurrence of the form
$$
 u_n=\rho^n n^d\left(F(1/n,\lambda^n,\mu_1^n,\ldots,\mu_s^n)+o(1)\right),\qquad n\ge1,
$$
where $\rho>0$ and $|\mu_i|=1$, has infinitely many strictly negative terms if for all sufficiently small $x>0$,
$$
 |z|=|w_i|=1,\quad Lx^2\le1-\operatorname{Re}z\le Hx^2
 \quad\Longrightarrow\quad F(x,z,w)\le-\epsilon
$$
for some $\epsilon>0$. Here $F$ may be a real Laurent polynomial in $x$ with polynomial dependence on real and imaginary parts. With algebraic coefficients this condition is decidable by real quantifier elimination. Terms with strictly smaller exponential moduli supply an allowed remainder.

Indeed, write $\lambda=e^{2\pi i\alpha}$. The number $\alpha$ is irrational and cannot be quadratic irrational, since then the Gelfond–Schneider theorem applied to $(-1)^{2\alpha}$ would contradict algebraicity of $\lambda$. Eventually periodic continued fractions are quadratic by the fixed point equation of their period. Theorem 1 now gives infinitely many indices with $A<n\|n\alpha\|<B$. At these indices Taylor's theorem gives
$$
 t_n=2\pi^2(n\|n\alpha\|)^2+O(n^{-2}).
$$
The strict inequalities $L<2\pi^2 A^2$ and $2\pi^2 B^2<H$ follow already from $3.14<\pi<22/7$. This proves the assertion.

For example every sequence $(t_n-L)(t_n-H)+o(1)$ has infinitely many negative terms by the margin just proved. For an integer instance take $\lambda=(3+4i)/5$, of infinite order since its trace $6/5$ is nonintegral, and let $b_n=n^2(5^n-\operatorname{Re}(3+4i)^n)$. Then
$$
 (1000b_n-223\cdot5^n)(100b_n-349\cdot5^n)
$$
has negative terms arbitrarily late. Products are matrix coefficients of tensor products since $(U\otimes V)^n=U^n\otimes V^n$. Expanding the product gives bases $25,15\pm20i,-7\pm24i$ with polynomial coefficients of degrees at most four. An annihilator is
$$
 ((X-25)(X^2-30X+625)(X^2+14X+625))^5.
$$
The first 500 indices give negatives exactly at $1,7,27,61,393$. The infinite assertion comes from the approximation theorem.

For a complementary positive case we now allow the zero locations of the dominant term to vary with the index.

## 3. An effective positive test with moving zeros

**Theorem 3.** Suppose we have an algebraic presentation, valid for all $n\ge1$,
$$
 u_n/(\rho^n n^d)=P(1/n,\lambda_1^n,\ldots,\lambda_s^n)+R_n,\qquad
 |R_n|\le C\theta^n,\quad 0<\theta<1,
$$
with effective constants, $\rho>0$, integer $d$, algebraic unit-modulus $\lambda_i$, and $P$ real polynomial in $x$ and the real and imaginary coordinate parts with real algebraic coefficients. For a finite list of integer vectors $v$ suppose the numbers $\gamma_v=\prod_i\lambda_i^{v_i}$ have infinite multiplicative order. Write $z^v=\prod_i z_i^{v_i}$ on the unit torus. Assume for all small $x>0$ that

* $P(x,z)\ge0$ everywhere on the torus,
* every zero on that torus lies in at least one of the sets $G_v(x,z^v)=0$, for supplied nonzero bivariate polynomials $G_v$ with algebraic coefficients.

Then the recurrence is strictly positive beyond an effective index. This decides global positivity by a finite check of the original terms, including index zero. The hypotheses can be tested by real quantifier elimination and the root-of-unity test. No independence of the phases is needed.

**Proof.** For fixed $v$ put $G=G_v$ and $\gamma=\gamma_v$. Outside finitely many effectively computable $n$, the polynomial $G(1/n,Y)$ is nonzero and its nonzero leading coefficient in $Y$ has absolute value at least $c n^{-M}$ for effective $c>0,M$. Every root $\beta$ has bounded algebraic degree and absolute logarithmic height $O(\log(2n))$ effectively. Indeed take the product over the embeddings of a fixed coefficient field after clearing denominators by a fixed integer times a fixed power of $n$. This gives a nonzero integer polynomial of bounded degree and polynomial coefficient size. The root height bound follows from the Mahler measure bound by the sum of absolute coefficients.

Equality $\gamma^n=\beta$ is excluded for all sufficiently large $n$ since $h(\gamma^n)=nh(\gamma)$ and $h(\gamma)>0$ by Kronecker's theorem. For a nonzero root within distance $1/2$ of $\gamma^n$, choose principal logarithms and an integer $k=O(n)$ so that
$$
 n\log\gamma-\log\beta-2k\log(-1)
$$
is the small logarithm of $\gamma^n/\beta$. Its magnitude is at most a constant times $|\gamma^n-\beta|$. By the [Baker–Wüstholz estimate](https://assets.cambridge.org/97805218/82682/excerpt/9780521882682_excerpt.pdf), omitting zero logarithms, this nonzero form has magnitude at least $\exp(-C_1\log^2(2n))$. The field degree is bounded, only the height factor of $\beta$ grows, and the logarithm of the coefficient bound contributes the other logarithm. Constants are effective. Multiplying over the bounded number of roots gives the same type of bound for $|G(1/n,\gamma^n)|$.

For completeness, consider $0<y\le x$ with $x$ sufficiently small. On the compact subset of the torus cut out by $|G_v(x,z^v)|\ge y$ for every $v$, the minimum of $P(x,z)$ is positive whenever the subset is nonempty. More uniformly fix a small positive rational $x_0$ inside the range of the hypotheses. Minimize also over $y\le x\le x_0$, capping the result at one and using one for the empty set. The resulting positive semialgebraic function of $y$ is bounded below by $y^N$ for all sufficiently small positive $y$, by one-variable semialgebraic growth. One can find an exponent $N$ and rational cutoff by enumeration and real quantifier elimination. Taking $x=1/n$ and $y=\exp(-C_2\log^2(2n))$ for a sufficiently large effective $C_2$ now gives a lower bound for the dominant term that eventually exceeds $C\theta^n$ effectively. This proves the claim.

In particular, for one phase of infinite order the second hypothesis is automatic if $P$ is not identically zero on the circle as a polynomial family. Substitute $(z+z^{-1})/2$ and $(z-z^{-1})/(2i)$ for real and imaginary parts and clear negative powers. In multiple dimensions the criterion also covers arbitrary nonnegative sums of squared moduli whose simultaneous zeros force one of the specified character equations. For instance it applies to $|z_1z_2-(1+ix)/(1-ix)|^2$ after multiplication by $1+x^2$, provided $\lambda_1\lambda_2$ has infinite order. The zeros move and each zero fiber has positive dimension.

The two tests leave out, among other cases, arbitrarily narrow negative bands where the finite digit graph has branching recurrent components. They provide no decision procedure for all such bands or for general rational recurrences.
