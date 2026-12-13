# Decoding binary tensor derivatives from a noisy matching bit

**Research draft.** Suppose an algorithm predicts the parity of perfect three-dimensional matchings on a raw uniform binary cube with probability at least **58 percent**. Its errors may be unflagged and concentrated on arbitrary inputs. We show how to compare ordinary cubes on a $1-o(1)$ fraction of sources, with all targets allowed. There is no assumption of success on individual orbits or on any particular restriction. The construction does not supply the predictor itself.

This addresses a different accuracy range from [amplification by tensor perturbations](../TensorRestrictionThresholds/BinarySearch.md). The price here is a weaker bound on the exceptional fraction. In particular, this draft does **not** give an exact subexponential total mean from the 58 percent hypothesis.

## 1. Result

All three distinguished modes have dimension $n$ over $\mathbb F_2$. For a cube $A$ let
$$
          D(A)=\sum_{\sigma,\pi\in S_n}\prod_i A_{i,\sigma(i),\pi(i)} .
$$
The addition is binary. This is alternating multilinear in the slices of each mode, as exchanging two equal slices pairs off the matching terms. In particular $D$ is invariant under the three general linear groups.

**Theorem.** Let a possibly randomized algorithm of worst time $T$ predict $D(A)$ correctly with probability at least $0.58$ over $A$ and its coins. Then there is a randomized algorithm with time
$$
                  (1+T)\,2^{O(\sqrt n)}
$$
which lists every transporter of a source cube to a target cube, without repetition, with probability at least $1-2^{-10n^3}$ for each pair outside an invariant source exception of raw probability
$$
                   O((\log n)^{-1/2}).
$$
The bound applies in every presentation and against arbitrary targets. Outputs are always verified. There is also a deterministic algorithm with advice bounded by the same time bound, exact on every pair and meeting that time bound on the same fraction of sources. A known mean time and success probability strictly above $0.58$ suffice by truncation with a constant depending on the excess.

The comparison step uses the previously established marked-vector and pointed-record estimates cited in [the binary parity reduction](../TensorCubeRestrictions/CubeAlgebra.md). The central decoding result below is independent of them. It recovers a list containing the full array of second derivatives of $D$ on almost all raw inputs.

## 2. A class of alternating forms

Let $V=Y\otimes Z$ be the space of $n$ by $n$ matrices, of dimension $m=n^2$. Let $\mathcal C_j$ consist of $j$-linear forms $F$ on $V$ whose value
$$
                 F(y_1\otimes z_1,\ldots,y_j\otimes z_j)
$$
is separately alternating in the $y$ and $z$ arguments. All coefficients are indexed by a pair of $j$-subsets, since signs disappear in characteristic two. These forms are symmetric and alternating in the **matrix** arguments as well. Indeed on equal matrix arguments expand both into the same rank-one summands. Unequal summands cancel in pairs and equal summands vanish. Contraction by one matrix gives a member of $\mathcal C_{j-1}$. The restriction of $D$ to $j$ variable slices with all other slices fixed belongs to $\mathcal C_j$ by the matching expansion.

For $F\ne0$ in $\mathcal C_j$ the linear map $x\mapsto F(x,\cdot)$ has rank at least $j^2$. Take two $j$-subsets on which the corresponding coefficient is nonzero. On the resulting $j$ by $j$ block, contracting with each of the $j^2$ matrix units yields distinct complementary subset coordinates, giving independent contractions. We call the annihilator of the kernel of this map the support of $F$, a subspace of $V^*$ of dimension equal to the rank.

## 3. List recovery from random matrix arguments

Write $P$ for a bit oracle on $V^j$ and
$$
              c(P,F)=\mathbb E(-1)^{P(x_1,\ldots,x_j)+F(x_1,\ldots,x_j)}
$$
for independent uniform matrix arguments and oracle coins. Use the thresholds
$$
 \theta_1=.001,\qquad\theta_2=.128,\qquad\theta_3=.156,\qquad
 \theta_4=.158,\qquad
 \theta_j=\theta_{j-1}+2^{-j-10}\quad(j\ge5).
$$
All are below $.159$.

**List lemma.** A randomized algorithm outputs a list in $\mathcal C_j$ containing any specified $F$ with $c(P,F)\ge\theta_j$ with probability at least $.999$. The success guarantee is individual for each such $F$. For
$$
                  j\le \tfrac12\log_2\log_2 n
$$
the list length, number of oracle calls and other time are at most $2^{n^{o(1)}}$.

For $j=1$ use binary Fourier list decoding. For completeness let $f(x)=\mathbb E(-1)^{P(x)}$ and $\widehat f(v)=\mathbb E_x f(x)(-1)^{vx}$. The squared mass at a prefix $a$ of a frequency is
$$
 \sum_b\widehat f(a,b)^2
       =\mathbb E_{u,u',w} f(u,w) f(u',w)(-1)^{a(u+u')}.
$$
This follows by orthogonality on the suffix. Use independent samples of the two oracle signs. Extend prefixes one bit at a time and keep estimated masses at least $\theta_1^2/2$. Abort if more than $4/\theta_1^2$ survive a level. Parseval precludes abort when all errors are below $\theta_1^2/4$, and every required frequency survives. Independent averages with polynomially many samples suffice by Chebyshev and a union bound over the capped number of fresh estimates.

For $j\ge2$ set
$$
 h=\begin{cases}2&j=2,\\ 4&j=3,\\ 8&j=4,\\ j+10&j\ge5,\end{cases}
 \qquad \lambda=2^{-(h+1)}.
$$
For a uniform $x$ call the preceding list algorithm on $P(x,\cdot)$. A trial consists of $x$ and its returned list. Denote the true contraction by $F_x$. Call a trial good if $F_x$ is listed. This property is used only in the proof. Its probability $\eta$ satisfies
$$
 \eta\ge .999\frac{\theta_j-\theta_{j-1}}{1-\theta_{j-1}}
                  \ \ge\ (1+\kappa)\lambda,\qquad\kappa=.003 .
$$
The first inequality follows by averaging conditional correlations, using one as the upper bound. The slack at $j=2$ is small but positive.

Draw
$$
          N=\left\lceil 100(m+20)/(\kappa\lambda)\right\rceil
$$
independent data trials. Except with probability below $10^{-5}$ their good inputs span a subspace $U$ of codimension at most $h$. Until this holds, the current span has raw mass at most $\lambda$ and the next trial increases the rank with probability at least $\kappa\lambda$. For example domination by a binomial count follows by coupling the steps with independent uniforms. The lower tail below $m$ increases is bounded by the exponential Markov estimate applied to $2^{-\text{count}}$.

### Filtering the lists

Let $L$ be a known bound for the preceding list size. For each data trial at $x$ discard any label $B$ for which the further contraction $B(x,\cdot)$ is nonzero. A genuine label always passes. To filter further, a seed trial at $y$ with guessed label $C$ imposes the linear consistency test
$$
                          B(y,\cdot)=C(x,\cdot).                       \tag{1}
$$
The genuine labels pass by symmetry. In a branch with genuine seed labels, a false label of difference $E=B-F_x$ passes precisely when $E(y,\cdot)=0$.

Put $\xi=\kappa/(4(h+1))$. Let $H\le V^*$ be the span of linear functionals $a$ with
$$
                  \Pr[a(y)=1\mid\text{good seed trial}]\le\xi .
$$
Then $\dim H\le h$. Otherwise $h+1$ independent generating functionals vanish simultaneously on a subset of raw trials of probability at least $\eta(1-(h+1)\xi)>\lambda$, contradicting the size of their common kernel.

Take $b=\lceil\xi^{-1}\log(10^6 N(L+1))\rceil$ with natural logarithm. Draw a fresh pool of $\lceil100(b+20)/\lambda\rceil$ trials and enumerate all choices of $b$ distinct seed trials and one label from each. With probability at least $1-10^{-5}$ the pool has at least $b$ good trials by the same binomial estimate. The first $b$ good trials have the independent conditional law, also given the pool has enough successes. Consider the branch with these trials and their genuine labels. If the support of $E$ is not contained in $H$, some member of that support takes value one with conditional probability greater than $\xi$. Thus survival through (1) has probability at most $(1-\xi)^b$. By a union bound, except with probability below $10^{-5}$ all surviving differences are supported in $H$.

Finally enumerate up to $h$ more seeds from the **data** trials, with guessed labels, imposing (1) again. In the proof choose genuine good trials spanning the images of all good data inputs under projection $V\to H^*$. Each remaining difference now annihilates $U$ in its first argument. Indeed it is supported in $H$ and kills these projected generators. All genuine data labels remain.

### The bilinear step

For $j=2$ we have $h=2$. Compare all surviving pairs $(x,B),(y,C)$ with one another. Simultaneously discard each label inconsistent with any other label, using (1). Genuine labels survive since every error annihilates $U$. Set $W$ to the span of the remaining inputs. On every branch test that the values $B(y)$ for the remaining pairs define an alternating bilinear form $K$ on $W$ and skip inconsistent branches. On the good branch this test succeeds. Indeed the table is symmetric with zero diagonal, linear in the second argument, and hence respects every relation also in the first. Moreover $K-F|_{W^2}$ kills $U$ and so is alternating on $W/U$.

**Proper $W$.** Now $\dim W/U\le1$, so $K=F|_{W^2}$. If $W$ has codimension one, this determines $F$ by linear equations. A difference has rank at most two since it maps $W$ into its annihilator, contradicting the minimum nonzero rank four.

If $W$ has codimension two we have $U=W$. With failure probability below $10^{-5}$, simultaneously for each such space with no good data trial outside it, the unconditional probability of a good trial outside is at most $.001$. Indeed apply the union bound $2^{2m}(1-.001)^N$. Thus for such a space
$$
   \mathbb E_x {\bf1}_{x\notin W}\,c(P(x,\cdot),F_x)
                 \le .001+.001/.999 .
$$
This uses the first-level listing guarantee for every conditional correlation of at least $.001$. The correlation conditioned on $x\in W$ therefore exceeds $4(.128-.001-.001/.999)>.503$. Split $y$ among the four cosets of $W$. At least two distinct nonzero cosets have conditional correlation at least $.005$ each, since otherwise the sum of the four correlations is at most $2.01$.

For each nonzero coset representative $v$, Fourier decode on $x\in W$ with oracle $P(x,v+w)+K(x,w)$ for fresh uniform $w\in W$. At the two high correlations this lists $F(x,v)$ as a linear function of $x$, with failure probability below $10^{-5}$ each by increasing the first-level sample count. Enumerate pairs of cosets and listed linear functions. Their representatives are independent modulo $W$, so the correct choice specifies $F$ on $W\times V$, determining it uniquely in $\mathcal C_2$ by the minimum rank bound. Return consistent unique extensions. Fresh coins after selecting the branch suffice for the individual guarantee.

**Full $W$.** The error $E=K-F$ is alternating of rank at most two. Include the zero-error candidate if admissible. Every rank-two error has the form $E=a\wedge b$ for independent matrix functionals $a,b$, by factoring out its radical. We show how to list the possibilities in polynomial time. For $y\in Y$ write $a_y=a(y,\cdot)$ and similarly for $b$. On the subspace $y\otimes Z$ the restriction of $K$ is exactly $a_y\wedge b_y$ since $F$ vanishes there. The corresponding column restrictions give $a^z\wedge b^z$. Basis vectors and sums of two basis vectors determine each family of wedges by quadratic expansion.

Suppose both families contain a nonzero wedge. Choose one such row and one such column. Guess their ordered factors in at most six ways each, since a nonzero wedge identifies its two-space. For the chosen row $y$ polarize the row tests with every basis row $u$. This gives
$$
                  a_y\wedge b_u+a_u\wedge b_y .
$$
Project the second tensor factor modulo $D=\langle a_y,b_y\rangle$. Independence of the first factors determines both $a_u,b_u$ modulo $D$. Likewise the column data give them as matrices modulo $C\otimes Z^*$ where $C=\langle a^z,b^z\rangle$. Hence each matrix is fixed modulo the intersection $(Y^*\otimes D)\cap(C\otimes Z^*)=C\otimes D$ of dimension four. Solve these linear constraints and enumerate the at most $2^8$ completions per guess.

If all row wedges vanish, the two-row matrices with rows $a_y,b_y$ form a linear space of rank at most one. All share a common factor on one side by the rank-one argument below. A common dependence between the two rows would contradict independence of $a,b$. Thus $a=A\otimes z^*$ and $b=B\otimes z^*$ for independent $A,B$ and one nonzero $z^*$. The nonzero standard column wedges indicate exactly the ones in $z^*$ and each gives $A\wedge B$, determining $E$. Exchange the roles for vanishing column wedges. In particular both families cannot vanish for a rank-two error. Retain only candidates $K-E\in\mathcal C_2$.

### Recovering the higher forms

For $j\ge3$ let $W$ be the span of data inputs having a surviving label in the current branch. On the branch just proved to exist, $U\subseteq W$ and every surviving difference kills **all of $W$**. Here the separate alternation is essential.

* When $j\ge4$, the difference belongs to $\mathcal C_{j-1}$. Its support has dimension at most $h<(j-1)^2$, so it is zero.
* At $j=3$ a nonzero difference has support dimension at least $(j-1)^2=h$, hence its support equals $H$. If there is any such difference, then $U\subseteq H^\perp$. Every input with a surviving false label belongs to $H^\perp$ by the initial self-contraction test. Every input with a surviving true label belongs to $U$. Thus $W\subseteq H^\perp$, as required.

For $j\ge4$ solve $F'_x=B$ for every surviving label at every input, with $F'\in\mathcal C_j$. Uniqueness on the good branch follows from $\operatorname{codim} W\le h<j^2$. For $j=3$ solve the weaker linear equations
$$
                             F'(x,w,\cdot)=B(w,\cdot)
$$
using a basis of $W$ for $w$. We have just shown that $F$ is a solution on the good branch. A difference $J$ of two solutions vanishes on $W,W$.

For $j=3$ a nonzero $J$ restricts on some three by three matrix block to the alternating trilinear determinant polarization, namely the coefficient of $stu$ in $\det(sX+tY+uZ)$. The intersection of $W$ with this block has dimension at least $9-h=5$. No such space $S$ can have zero contractions on $S,S$. Indeed $S$ contains a matrix $X$ of rank at least two. A linear space of rank-at-most-one matrices has dimension at most three, since two nonzero members with independent left and independent right factors would sum to rank two, forcing a common factor on one side throughout. By independent row and column operations make $X=\operatorname{diag}(1,1,a)$. Vanishing of the polarization at $X,Y$ against every $Z$ requires all mixed two by two minors of $X,Y$ to vanish. In particular $Y_{13},Y_{23},Y_{31},Y_{32}$ vanish and $Y_{11}=Y_{22}$, $Y_{33}=aY_{11}$, leaving dimension at most three. This contradicts $Y$ ranging over $S$.

Return the unique solution on each branch where it exists. The probability estimates together give the required success rate. This finishes the correctness induction.

### Cost

Store each child list only once. With $B_j$ bounding list size, oracle count and elementary time, enumeration and linear algebra give, for an absolute $C$ and $b_j=\log_2(B_j+2)$,
$$
                b_j\le C(j+1)^C(b_{j-1}+\log(n+2))^2 .
$$
Indeed the seed count is $O((j+1)\log(N(L+1)))$, the pool and data counts have logarithms $O(j+\log(n+2)+\log(b_{j-1}+2))$, and linear systems on the explicit coefficient tables take $n^{O(j)}$ time per branch. Taking logarithms once more gives $\log_2(b_j+\log(n+2))=O(2^j\log\log(n+3))$. At the stated depth this gives $b_j=n^{o(1)}$. This proves the list lemma.

## 4. Obtaining second derivatives in two modes

Put $k=\lfloor\tfrac12\log_2\log_2 n\rfloor$, assuming $n$ sufficiently large that $k\ge4$. For a fixed source $A$ set $f(A)=\mathbb E(-1)^{P(A)+D(A)}$ using the original predictor. Its raw mean $\mu$ is at least $.16$. Choose an ordered independent frame $x_1,\ldots,x_k$ in the first mode uniformly. Complete to a basis and write
$$
 A=A_0+\sum_{i\le k} x_i\otimes M_i
$$
where $A_0$ lies in the complementary coordinates. Apply the list lemma to the oracle evaluating $P$ on $A_0+\sum_i x_i\otimes N_i$ with arbitrary matrix arguments $N_i$. The corresponding true form is in $\mathcal C_k$ by invariance of $D$.

The conditional correlation is the average of $f$ over the translate through $A$ of the frame span tensored with the matrix space. Its squared deviation from $\mu$, averaged over $A$ and the frame, is at most $2^{1-k}$. Indeed a nonconstant additive character survives this averaging only when every frame vector kills its matrix contraction. This happens with probability at most $2^{-k}$ for independent unrestricted vectors, and conditioning on independence costs at most a factor two. Orthogonality and $\|f\|_2\le1$ prove the claim. Hence the chance of correlation below $.159$ is $O(2^{-k})$.

Substitute the original $M_3,\ldots,M_k$ in each returned form. The true bilinear result is
$$
 H^1_A(x_1,x_2)(B,C)
       =[st]D(A+s x_1\otimes B+t x_2\otimes C).
$$
Indeed the two variable summands affect only the first two slices in the chosen coordinates. This expression is bilinear alternating in $x_1,x_2$ and separately alternating in the other two pairs of directions upon evaluating on rank-one arguments. It is independent of the frame completion. Repeat in the second mode to obtain lists for $H^2_A(y_1,y_2)$. On rank-one arguments we have
$$
 H^1_A(x_1,x_2)(y_1\otimes u,y_2\otimes v)
       = H^2_A(y_1,y_2)(x_1\otimes u,x_2\otimes v) .                 \tag{2}
$$
Both sides are the very same coefficient.

By Markov, outside a source event of probability $O(2^{-k})$, in each mode fewer than $.005$ of frames give low correlation. Call such sources good. Then on a fresh trial in either mode the correct bilinear entry appears with probability at least $.99$. The good property may depend on presentation. We randomize presentations in §5.

Use $N'=100(n^2+1)$ independent first-mode data trials. With probability at least $.99$ the argument wedges $x_1\wedge x_2$ of trials listing the true result span the full exterior square. Indeed a nonzero linear functional on this square evaluates nontrivially on two random vectors with probability at least $1/4$ by successive linear tests, and conditioning on independence can only increase it. Subtract $.01$ for failures and union bound over at most $2^{n^2}$ functionals.

Use a fresh pool of second-mode seeds and branch over guesses of $r=\lceil100\log(N'(B_k+1))\rceil$ correctly answered trials and one label per trial among $100(r+1)$ independent trials. With probability at least $.99$ enough correct trials occur. Conditional on this event, the first $r$ correct trials have independent conditional laws. On the branch guessing those true labels, impose (2) on every data label for every seed, testing $u,v$ on coordinate bases. Each false data label differs on some pair of coordinate arguments $u,v$ by a nonzero bilinear form in $y_1,y_2$. Consequently each correct seed detects the discrepancy with conditional probability at least $1/4-.01$. A union bound over $N' B_k$ labels shows that except with probability below $.01$ no false data label survives this branch. True labels always pass it.

Interpolate a linear map on the first exterior square from the surviving values in each branch with a consistent unique solution. This gives a list containing the full second derivative array with probability above $.9$ on good sources. The logarithm of the additional enumeration cost is $O((\log(N'(B_k+1)))^2)=n^{o(1)}$. Exact uniform frames can be sampled by rejection. Cap the number of full attempts at each required draw so their total failure probability is below $.001$.

## 5. From a derivative list to comparison

Use the marked vector $v(A)=\sum_z z\det(\sum_i z_i A_i)$ in first-mode slice coordinates. Its coordinate $c$ equals
$$
        D(A)+\sum_{j\ne c}\sum_{i<l}
                 H^1_A(e_j,e_c)(P_i A_j,P_l A_j) ,
$$
where $P_i$ projects onto matrix row $i$. Indeed summation over labels retains just determinant monomials involving every variable other than possibly $z_c$. The squarefree term gives $D$, and each term repeating $z_j$ uses two distinct rows whose assignments give the displayed second derivative. Guess both values of $D(A)$ for every listed array. Remove zero and duplicates.

For a fixed source randomize its presentation uniformly, run this list construction, and undo the basis change on the list of marks. On sampling failure return the empty list. The law is equivariant under every transporter. Outside an invariant set of raw source mass $O(2^{-k})$, at least $90$ percent of presentations are good, by Markov and uniform preservation. Thus whenever $v(A)\ne0$ there, the probability of listing this particular mark exceeds $.75$. Truncating the presentation draw with failure probability below $.001$ preserves the inequality.

We use the following estimates from [the binary reduction, §1](../TensorCubeRestrictions/CubeAlgebra.md) and [total cube search](../TensorMeanTime/Cubes.md). The vector vanishes with probability $O(2^{-n})$. Except on an invariant event of probability $2^{-n+O(\sqrt n)}$, every nonzero source mark passes a complete pointed-record test. On a passing source mark all transporters to any given target mark can be listed and checked in $2^{O(\sqrt n)}$ time. There is an exact fallback on arbitrary pairs.

Estimate inclusion probabilities of marks on both sides with independent repetitions using $O(n^3)$ tapes. Count inclusion once per list and treat unseen marks as having frequency zero. By the bounded indicator tail inequality and a union bound over $2^{n^3+n}$ presented cubes and marks, with probability at least $1-2^{-10n^3}$ all frequencies are within $1/32$ simultaneously, using a sufficiently large absolute constant. In particular such tapes exist as fixed advice.

Choose any nonzero source mark of frequency at least $2/3$ that passes the source test. For every target mark of frequency at least $1/2$ run the pointed comparison. Every transporter carries the chosen mark to one of these target marks by equivariance and the two frequency errors. Verify results and remove duplicates. If no source mark qualifies, the randomized algorithm can signal failure and the exact advice algorithm uses total search. Under accurate frequencies this last step is unnecessary on the indicated good source fraction in every presentation.

The list work is $(1+T)2^{n^{o(1)}}$ and the pointed comparisons give the stated time. The advice uses at most the stated time bound in bits. This proves the theorem. The inverse-logarithmic exceptional estimate is insufficient to charge the full exponential fallback in subexponential mean time. Both a fast predictor and stronger coverage for that mean objective remain to be found.
