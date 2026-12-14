# Exact synthesis from an unknown random source

## A degree boundary for returning a geometric solution

An input letter has unknown distribution $x=(x_1,\ldots,x_k)$ in the open probability simplex, $k\ge2$. A finite machine reads independent samples, one per step, until it halts with one of $m$ labels. Its transition table is deterministic given the letter. Require almost sure halting for every allowed parameter. Write $q(x)$ for the distribution of its answer. No external random bits are needed.

We ask for **one machine for the entire problem**. The specification consists of rational polynomial equations on $(x,q)$ to be satisfied on a given nonempty rational semialgebraic subset $S$ of the open simplex. A rational semialgebraic set is given by a Boolean combination of polynomial sign tests with rational coefficients. An arbitrary number of equations and any number of labels are allowed.

**Theorem A.** If the equations are affine in the unknown probabilities $q$, with arbitrary polynomial dependence on $x$, existence is decidable and a machine can be synthesized on positive instances. The same is true for finitely many simultaneous specifications on different semialgebraic subsets. One may also prescribe exactly which labels must occur with positive probability.

**Theorem B.** Already for one biased coin $0<p<1$ and a fixed number of labels and equations, systems of total degree at most two have a computably enumerable complete existence problem. One quartic equation suffices. For the hard family all of the following hold.

* Every positive instance has a machine with polynomial output probabilities strictly positive even on the closed interval, using a fixed number of biased samples if additional independent fair bits are free. The sample bound depends on the instance.
* Every instance has a strictly positive analytic solution on a neighborhood of the closed interval. Finite machines can approximate these solutions uniformly by polynomial output laws with arbitrarily small equation errors.
* For **any finite list of real algebraic biases** and any finite jet orders, one finite machine satisfies the equations through all those orders simultaneously. Its probabilities are polynomials. Even the analytic solutions' full Taylor data at the central bias can be matched to arbitrarily high finite order.
* On negative instances there is no exact machine, even if arbitrary fixed real transition probabilities are supplied for free. No computable state bound exists on the positive instances.

Thus the input to the geometric solver can have a global analytic section, solutions at every finite algebraic test, and uniformly accurate implementable sections. Exact implementation can still encode integer arithmetic.

### Context

[Christopher D. Long's Hexagon preprint](https://hexagonmath.org/2612.01354v1) tests a specified scalar rational output via Newton faces, following [Mossel and Peres](https://arxiv.org/abs/math/0304143) and the multivariate obstruction of [Paes Leme and Schneider](https://arxiv.org/abs/2606.29595). We allow a whole family of admissible output distributions and must select one uniformly. For a prescribed rational probability $a/b$ with $b$ nonzero on the allowed set, use $bq_1=a$. For a hidden parameter whose law must satisfy several identities, solve for all the coordinates at once. The argument below does not assume the conclusions of the Hexagon preprint.

The negative side uses the elliptic-curve method for Diophantine problems over local rings, as in [Moret-Bailly](https://arxiv.org/abs/math/0409103). We give a direct argument for the one germ needed here. Positive realization uses a module decision theorem. No efficiency or priority claim is made.

## 1. Exact normal form

For full-support sources a machine works on a nonempty parameter set if and only if every reachable transient (nonhalting) state has a directed route to an output, where we disregard the values of positive transition probabilities. Indeed any reachable trap has positive probability of being entered. In the other direction, at each fixed parameter there is a finite length and a positive lower bound for halting within that length from any reachable state. This gives a geometric tail. In particular halting and the set of possible labels are independent of the full-support parameter.

The exact form of the probability vector is
$$
q_j(x)=\frac{f_j(x)}{\sum_\ell f_\ell(x)},\qquad f_j\in\mathbb Q_{\ge0}[x_1,\ldots,x_k],
$$
with at least one nonzero component. For necessity, remove unreachable states, take the initial state as a root and return every output immediately to the root in an auxiliary chain. Take the initial point to be a nonhalting state, adding a dummy read if necessary. This finite chain is irreducible on its reachable states. During a cycle from one post-output reset to the next exactly one output is visited, so the stationary masses at the outputs, normalized by their sum, are $q_j$. Equivalently the expected occupation vector over such a cycle is invariant since its starting and ending states agree. The [Markov chain tree formula](https://www.stat.berkeley.edu/~aldous/RWG/Chap9.pdf#page=10) writes the stationary masses up to a common factor as sums of weights of directed spanning trees toward the respective states. Each tree weight is a product of nonnegative-coefficient polynomials. This argument also shows rationality over $\mathbb R$ for machines with arbitrary fixed real randomization.

Conversely, clear coefficient denominators and sample a labeled monomial with probability proportional to its coefficient. To generate fair bits, read pairs until unequal and compare the two letters in a fixed order. Such a pair occurs with positive probability, and either ordering has equal conditional probability. Finite rational choices use fair bits and rejection of unused codes. With fresh letters test a specific word with the selected exponent counts and output the label on a match. Otherwise restart. Each trial succeeds with positive probability, and only finitely many states are used. This proves the normal form and gives an explicit compiler.

## 2. A selection algorithm

For a single system $A(x)q=b(x)$ let $I(S)$ denote the ideal of rational polynomials vanishing on $S$. Form the submodule
$$
M=\{ f\in\mathbb Q[x]^m:(A-b{\bf1}^{\mathsf T})f\in I(S)^{\oplus l}\},
$$
where $l$ is the number of rows. For several systems intersect these modules. Delete forbidden coordinates, and enumerate the nonempty choices of the remaining support if it is unspecified. A machine exists exactly when the corresponding module contains a vector with each component a **nonzero** polynomial having nonnegative coefficients. It is essential here that the equations be homogeneous in the numerators after clearing their common denominator.

Here are details of effectiveness.

1. Compute $I(S)$ by writing a disjunction of sign conditions. Strict positivity $g>0$ is equivalent over the reals to $\exists u,\ gu^2=1$, and negativity is analogous. Compute the real radical in the extended polynomial ring, eliminate the extra coordinates and intersect over pieces. This uses the real Nullstellensatz and algorithms for [real radicals](https://www.sciencedirect.com/science/article/pii/S0747717119301294). Equivalently one can compute over the real algebraic numbers and contract to $\mathbb Q$. For the latter step take a common number field for a Gröbner basis, express the field using a primitive element, include its minimal polynomial and eliminate that element. Field extension preserves the Gröbner basis, so the contraction imposes precisely vanishing of rational polynomials. For an alternative deterministic construction decompose the extended zero set over the complex algebraic numbers. On each irreducible component not fixed by conjugation, its real points lie on its intersection with its conjugate, of smaller dimension. On an invariant component test existence of a smooth real point by real elimination, using the Jacobian criterion and real and imaginary parts of defining equations. At such a point real implicit coordinates give a Euclidean open set in a real chart of the full dimension, hence Zariski density by analytic continuation in the corresponding complex chart. Keep the component. If none exists recurse on its singular locus. This dimension descent computes the complex Zariski closure of the real points. Contraction and elimination then give the desired rational ideal. Kernels modulo the ideal, intersections, and coordinate restrictions are ordinary polynomial module computations by syzygies.
2. Extend to real Laurent polynomials. Use [Dong, Theorem 3.9](https://arxiv.org/pdf/2304.12893#page=12), taking both index sets to be the full nonempty coordinate set and all auxiliary integer vectors zero. The extra maximum condition is automatic. Clear rational denominators in the generators first. This decides the nonzero nonnegative-coefficient condition in each component. The algorithm is recursive in the number of variables. For the underlying local-to-global criterion see [Einsiedler, Mouat and Tuncel, Theorem 1.3](https://people.math.ethz.ch/~einsiedl/module.pdf#page=3).
3. Extension creates no spurious solution. Clear a common Laurent monomial from the multipliers expressing a positive vector in terms of the generators. On those fixed finite multiplier supports, force zero coefficients wherever the resulting vector has zeros and strict positivity at its other coefficients. This finite rational linear system has a real solution and hence a rational one. Conversely the extension preserves a rational positive vector. For synthesis on a YES answer, just enumerate rational polynomial multipliers until the test succeeds, and use Section 1.

For example, if a device is required to output a feasible discrete object and match specified rational marginals, let the labels index the allowed objects and write one equation per marginal. Forbidden outputs on even one nonempty full-support parameter region are impossible everywhere. The algorithm also works for several independently sampled full-support sources by reading a tuple of letters and imposing the product-law equations on its probability vector. Each marginal is a linear sum of tuple probabilities. An adaptive reader can discard the unused letters at each step.

A boundary of this method is illustrated even by a single rational function on three letters. On the open simplex prescribe
$$
q_1=((x_1-x_2)^2+x_3^2)/2.
$$
It lies strictly between zero and one. If $q_1=f/g$ as in Section 1, substitute $x_i=z_i/\sum z_j$ and clear degrees to get nonzero homogeneous nonnegative-coefficient $F,G$ with $2(\sum z_i)^2F=((z_1-z_2)^2+z_3^2)G$. At the lowest $z_3$ degree the right side vanishes at $z_1=z_2=1$ and the left side is positive, a contradiction. The vanishing along the limiting face cannot be detected by interior pointwise feasibility.


## 3. Returning integers from a local rational solution

Put $t=p-1/2$. A rational germ at zero means a rational function with no pole there. Write $f(z)=z^3-z$. Consider two unknown germs $U,W$ subject to
$$
 f(tU)=f(t) W^2. \tag{1}
$$

**Integer lemma.** For solutions over real rational germs, $W(0)$ must be an integer. Conversely each integer occurs over rational-coefficient rational germs.

On the elliptic curve $E:y^2=f(x)$ the assignment
$$
 (x,y)\longmapsto (xU(x),yW(x))
$$
is a rational self-map fixing $T=(0,0)$. With $y$ a local coordinate there, its derivative is $W(0)$. The map extends over the smooth complete curve, since at a missing point one can scale projective coordinates by the minimum valuation and reduce. Choose $T$ as origin. By [complex elliptic uniformization](https://math.mit.edu/classes/18.783/2023/LectureSlides16.pdf#page=2), a holomorphic self-map fixing the origin lifts to a holomorphic function on $\mathbb C$ fixing zero whose derivative is periodic for the lattice. This derivative is bounded and hence constant. The resulting multiplier sends the lattice into itself. A real multiplier with this property is an integer, by expressing the multiple of a first lattice basis vector in the real basis formed by both vectors. This includes the constant map.

Conversely, use the map $P\mapsto T+[n] (P-T)$ for any integer $n$ in the usual elliptic group law. It is defined over $\mathbb Q$, fixes $T$, and commutes with $(x,y)\mapsto(x,-y)$ since $2T=0$. For $n\ne0$ the image coordinates have the form $X(x),yW(x)$ by the even and odd components of the function field. Near $T$ the coordinate $x$ vanishes to order two and the output $x$-coordinate vanishes to order at least two. Thus $U=X/x$ and $W$ are regular at zero, and the derivative is $n$. Use $U=W=0$ for $n=0$.

Take a fixed integer polynomial $P(a,z_1,\ldots,z_s)$ whose integer solvability for natural input $a$ is computably enumerable complete. This is the [Davis–Putnam–Robinson–Matiyasevich theorem](https://isa-afp.org/entries/DPRM_Theorem.html) applied to a complete set, using four squares for any nonnegative witnesses. Introduce one extra variable $z_0$ and set
$$
 F_a(z)=(2z_0-1)P(a,z_1,\ldots,z_s).
$$
Use (1) for each pair $U_i,W_i$, $0\le i\le s$, and impose
$$
 F_a(W_0,\ldots,W_s)=tZ. \tag{2}
$$
Evaluation at zero gives an integer solution of the original problem since $2W_0(0)-1$ cannot vanish. Conversely an integer solution gives rational germs by the lemma and division in (2), whose numerator vanishes at zero. These statements remain equivalent after introducing a variable for every intermediate gate of a polynomial circuit, including one variable for $t$. Apart from setting this variable equal to $t$, the equations now have degree at most two in the unknowns alone.

The extra factor creates an analytic solution even on negative instances. Set every $W_i=1/2$ and $Z=0$. For $|t|\le1/2$ there is a unique root $X$ in $(-1/4,1/4)$ of $f(X)=f(t)/4$ by strict monotonicity and the endpoint values. This root is analytic on a neighborhood of the interval, vanishes at zero and has rational Taylor coefficients there by the implicit equation. Use $U_i=X/t$, extended at zero. All the circuit variables are analytic as well.

## 4. Encoding a germ by bounded probabilities

Write $y_1,\ldots,y_b$ for the circuit variables. Introduce signed coordinates $D,H,N_1,\ldots,N_b$, each represented by the difference of two separate output probabilities. Also use two ordinary label probabilities $R,S'$ and a leftover label. Impose
$$
 S'-R=t^2,\qquad D-R=tH. \tag{3}
$$
For each equation $G(y)=0$ of degree at most two impose its degree-two homogenization $D^2G(N/D)=0$ expanded as a polynomial. Use $N_i=tD$ for the input gate. All tests have total degree at most two, even counting the input.

In any exact machine, $R$ cannot vanish at $t=0$. If it did, the corresponding label would be absent everywhere by Section 1. Then $S'$ also vanishes at zero and would be absent everywhere, contrary to (3). Thus $D(0)=R(0)>0$. Division returns real rational germs $N_i/D$ satisfying the original system. No inequalities or output-support promises are needed in the reduction.

For the reverse implication take rational germs $y_i=n_i/d$ over $\mathbb Q$ with common polynomial denominator normalized by $d(0)=1$. Poles away from zero are harmless. Choose a sufficiently small positive rational $\delta$ and set
$$
 R=\delta,\quad S'=\delta+t^2,\quad D=\delta d,\quad
 H=\delta(d-1)/t,\quad N_i=\delta n_i.
$$
All signed values are polynomials on the entire interval, and the cleared identities hold identically. If there are $b+2$ signed coordinates, give each pair total mass $1/(4(b+2))$, splitting it to realize the required difference. A small enough $\delta<1/8$ makes every split strictly positive by compactness, and the leftover mass is positive. The same construction with $d=1$ works on the analytic solution.

**Polynomial realization.** Every rational-coefficient vector polynomial in $p$ positive on $[0,1]$ and summing to one is the output of a finite machine. At degree $L$ the Bernstein coefficients of $p^j$ are $\binom{k}{j}/\binom{L}{j}$ at index $k$, using zero for $k<j$. For fixed $j$ they differ uniformly from $(k/L)^j$ by $O_j(1/L)$, by expansion of falling factorials. Hence at sufficiently high common degree the output coefficients are strictly positive, and they sum to one at each index by uniqueness. Count successes in $L$ tosses and draw from that index's rational law. The fair bits for this last step can be extracted from fresh tosses. This proves exact synthesis on YES instances.

Enumerating finite deterministic machines and checking their halting graphs and polynomial identities gives the upper computability bound. A computable bound on their required states on YES instances would decide the problem by a finite search. The number of labels and tests is fixed by the initial universal polynomial. Summing the squares of the equations gives the single quartic version. This proves the exact assertions of Theorem B.


## 5. Why finite checks can miss the obstruction

For a jet of order $d$ at an algebraic bias use the $(d+1)$-st power of its minimal polynomial in $t$ as modulus. Work over $\mathbb Q$, combining repeated or conjugate requests by taking the highest order. At the central bias take the corresponding Taylor truncations of Section 3. At each other irreducible factor, $t$ is a unit. Set every $U_i=W_i=0$, take $Z=F_a(0)/t$ modulo that power and evaluate the gates. Chinese remaindering gives a polynomial vector satisfying all required equations modulo all the powers. Use $d(t)=1$ in Section 4 and a sufficiently small $\delta$. This proves simultaneous finite-jet feasibility by a genuine machine. The test points must be algebraic here. At even one transcendental point an exact rational-coefficient polynomial identity already follows from equality there.

For the uniform approximation assertion fix the analytic solution of Section 4 with its chosen rational $\delta$. To preserve its Taylor data at zero through order $j$, subtract the rational Taylor polynomial of each analytic circuit variable, divide by $t^{j+1}$ and approximate the continuous remainder uniformly by rational polynomials. Multiply back and restore the Taylor polynomial. Strict positivity persists for sufficiently close approximations, and the residuals of each fixed polynomial equation go uniformly to zero. Polynomial realization now applies. This approximation assertion is separate from the simultaneous finite test at other algebraic points, where the local solutions may be different.


## 6. A fixed stopping depth per machine

Exact synthesis stays undecidable even for **finite binary trees** reading the unknown coin, without auxiliary randomness. The depth is part of the sought witness. Make the following small change to the quadratic specification.

Keep $t=p-1/2$. Use three additional labels of probabilities $w=p(1-p), b'=pw, c'=pb'$, specified by those quadratic equations. Replace the first equation of (3) by
$$
 S'-R=w-4b'+4c'=w(2p-1)^2.
$$
The support argument still forces $R(0)>0$ in the $t$ coordinate, so the same integer obstruction holds. On a YES instance replace the common scale $\delta$ by $Cw^L$ where a positive integer $C$ clears the coefficients in the variable $p$ of $d,n_i,(d-1)/t$. To implement each signed coordinate $V$ use two labels $w^h+V$ and $w^h$ whose difference is $V$. First take $h$ so large that the sum of their baselines is smaller than half of the uniform slack in
$$
 w+b'+c'+w(2p-1)^2 <1\qquad (0\le p\le1).
$$
Indeed each of the four terms is at most $1/4$ and they cannot attain that bound simultaneously. Next choose $L>h$ so large that all perturbations (including both occurrences of $R$) fit in the slack and $|V|\le w^h/2$ for every signed coordinate. This follows from boundedness of the finitely many polynomials and $w\le1/4$. Complete with the leftover label.

All probabilities now have integer coefficients in $p$ and are strictly positive in the open interval. Factor any endpoint zeros as powers of $p$ and $1-p$ to see that all Bernstein coefficients are eventually nonnegative by Section 4. At degree $N$ the coefficient at index $k$ multiplied by $\binom Nk$ is an integer, since for $p^j$ this product equals $\binom{N-j}{k-j}$ (zero for $k<j$). The counts across labels sum to $\binom Nk$. Partition the words with $k$ successes accordingly. This is the required finite tree. The same modification works for each finite algebraic jet test with a separately chosen scale. We make no claim that the affine decision procedure of Theorem A works under a prescribed tree model.

## 7. Checks and limitations

[Check.py](Check.py) exercises polynomial realization, the integer doubling germ, the half-integer branch and exact finite word counts. The checks are illustrative. The decision result uses the module theorem, and undecidability uses integer Diophantine representation. Neither is inferred from simulation. The degree boundary concerns systems of equations in the output law. It leaves open smaller label counts and more restricted classes of quadratic constraints.
