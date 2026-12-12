# Exact and strict tests for two embeddable stochastic matrices

Fix any computably enumerable set $K$ of positive integers and any rational $0<\lambda<1$. Two fixed rational, strictly positive, doubly stochastic matrices suffice for the following tests. Both use the same single output state and its equilibrium probability $1/N$, where $N$ is the number of states. Only the initial distribution varies, at parameter $t=1/(n+1)$ for integer $n\ge1$.

* On an affine path of distributions, some finite word gives **exactly** $1/N$ if and only if $n\in K$.
* On a quadratic path, some finite word gives **more than** $1/N$ if and only if $n\in K$. The same holds for **at least** on this path.
* For any fixed system and output test, either one-sided comparison on an affine path gives a decidable set of these integers. Thus degree two is sharp for the one-sided tests.

The matrices are simultaneously triangularizable over the rationals. Every word of length $k$ has spectrum $1,\lambda^k,\ldots,\lambda^k$. Both letters can be arbitrarily close to the same lazy uniform mixing matrix. Each is the time-one map of a continuous-time Markov chain with all off-diagonal rates strictly positive. The word tests use discrete unit steps.

## A common embedding

Take the two upper unitriangular matrices $G$ of [the bounded branching construction](../TensorMethodsR9/Branches.md), of size $d$. Their negative product corners are exactly $-K$. Write $A=G\otimes G$, $m=d^2$, $N=2m$, $S=(I_m,-I_m)^\top$ in block notation, and let $P$ have every entry $1/N$. For small rational $0<\delta<1$ put

$$D=\operatorname{diag}(1,\delta,\ldots,\delta^{m-1}),\qquad B=D^{-1}AD.$$

Conjugation multiplies every strictly upper entry by a positive power of $\delta$. Define

$$M=P+\lambda(I-P)+\tfrac{\lambda}2S(B-I)S^\top.$$

This has unit row and column sums and is strictly positive for small enough $\delta$. On the constants it is the identity, on the columns of $S$ it acts by $\lambda B$, and on the remaining orthogonal complement by $\lambda I$. These simultaneous invariant spaces give the spectrum assertion, using lexicographic order for the tensor basis. In particular all letters are invertible.

Let $L=\log B$ by the finite nilpotent series. Then

$$Q=(\log\lambda)(I-P)+\tfrac12 S L S^\top$$

has zero row and column sums, and exponentiating on the same spaces gives $M$. As $\delta$ tends to zero all off-diagonal rates tend to $-\log(\lambda)/N>0$. This works simultaneously for both letters. The rates may be irrational. The choice is effective since $-\log\lambda\ge1-\lambda$ and the perturbations tend to zero with rational coefficients.

## A single observed state

For $0\le t\le1$ let $z(t)=t e_d+(1-t)e_1$ and choose respectively

$$v(t)=z(t)\otimes e_1,\qquad
v(t)=\tfrac12 t^2 e_1\otimes e_1-z(t)\otimes z(t).$$

Start with the uniform column plus $\eta SD^{-1}v(t)$ for a fixed positive rational $\eta$ small enough to keep strict positivity on both paths. The perturbation sums to zero and a bound on coefficients suffices. Measure the first state of the first block. Since $G_w e_1=e_1$, at the specified parameter its probability minus equilibrium after a word $w$ is respectively

$$\eta\lambda^{|w|}t(c_w+n),\qquad
\eta\lambda^{|w|}t^2\big(\tfrac12-(c_w+n)^2\big),\qquad c_w=(G_w)_{1d}.$$

Here the two products use the same order. Integrality gives both equivalences. Neither test needs the empty word as a witness. Word enumeration gives semidecision, so a complete $K$ gives computable-enumerability completeness. There is no uniform positive separation from equilibrium.

For sharpness, the parameters where **no** word succeeds in a one-sided test are an intersection of half-lines, empty sets or entire lines since each word gives an affine function. They form an interval, possibly empty or a singleton. On the monotone sequence $1/(n+1)$ its preimage is an integer interval. Any fixed such set is decidable by finite endpoint data. This last argument gives no uniform algorithm for finding endpoints from matrices.

**Context.** [Rote](https://page.mi.fu-berlin.de/rote/Papers/pdf/Probabilistic%2BFinite%2BAutomaton%2BEmptiness%2Bis%2Bundecidable%2Bfor%2Ba%2Bfixed%2Bautomaton.pdf) already proves undecidability for a fixed pair of positive stochastic matrices and variable initial distribution. [Bell and Semukhin](https://doi.org/10.4230/LIPIcs.MFCS.2021.15) study small alphabets and ambiguity restrictions. The point here is the joint spectral and continuous-time restriction with a sharp input degree on a prescribed sequence. Priority is unverified.
