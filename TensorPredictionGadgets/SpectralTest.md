# How much of a cube must a linear sketch retain?

**Research draft for review.** Work over a fixed field $k=\mathbb F_q$. Write $\mathcal M=k^{n\times n}$. In the planted experiment take a uniform ordinary cube $A$, an independent uniform ordered frame $x,y,z$ in the first label space, and independent uniform invertibles $P,Q$. Supply $A$ and
$$
 Y=(P A(x)Q^{-1},P A(y)Q^{-1},\Lambda(P A(z)Q^{-1})),
$$
where $\Lambda$ is any fixed linear surjection $\mathcal M\to k^{3n}$. In the independent experiment $A,Y$ are independent uniform arrays of these shapes. The [critical measurement count](../TensorFrameDecisions/FrameTest.md) ensures constant distinguishing advantage if the whole input can be used without a time bound.

## 1. Two successive sketches

First retain a fixed linear sketch of $Y$ of rank $2n^2+3n-s$, with result $u$. Then, **as an arbitrary function of $u$**, choose one linear sketch of $A$ of rank at most $n^3-r$. Retain its result and $u$. Use any postprocessing. Independent public randomness can be included.

**Theorem 1.** For the retained transcript the chi-square divergence of planting relative to independence satisfies
$$
              \chi^2\le O_q(q^{-s-3r/n^2})+q^{-\Omega_q(n)}.         \tag{1}
$$
For $s<2n^2+3n$ and $r=tn^2$ with integers $0\le t\le n-3$, keeping $n-t$ entire slices gives $\chi^2\ge c_q q^{-s-3t}$ for **every** fixed first sketch. With $s=0$ this example has total variation at least $c_q q^{-3t}$ for sufficiently large $n$. Constants may change between occurrences.

Consequently a constant advantage requires losing only $O_q(1)$ dimensions of the observation and $O_q(n^2)$ of the cube. Advantage $q^{-o(n)}$ requires retaining $(1-o(1))n^3$ cube dimensions even with the observation available in full before the sketch is designed. This covers linear measurements mixing entries in all three modes. A sequence of cube sketches chosen using previous cube answers falls outside the theorem.

## 2. Likelihood on orbits

Use a nontrivial additive character of $k$ with the coordinate pairing. Identify frequencies of $Y$ with
$$
  W=\mathcal M^2\times D,\qquad D=\operatorname{im}\Lambda^* .
$$
Write $W'$ for the subspace of codimension $s$ retained by the first sketch, namely the image of its adjoint under this identification. Interpret each triple $T=(M,N,C)$ as a cube frequency by padding with zeros and let $O(T)$ be its orbit under independent invertible basis changes in the three modes.

Orthogonality on the uniform cube shows that the likelihood ratio minus one for $(A,u)$ has coefficients of magnitude $1/|O(T)|$ at the pairs of frequencies $(-S,T)$ for $0\ne T\in W'$ and $S\in O(T)$, with all such coefficients positive real. Indeed the adjoint of a uniform frame sends $T$ uniformly through its orbit. All other coefficients vanish. Thus its squared norm is
$$
                     \sum_{0\ne T\in W'}1/|O(T)|.                    \tag{2}
$$
For each fixed $u$, the Fourier coefficients in $A$ alone are constant on each orbit. Passing to the second sketch projects onto frequencies in a subspace $L_u$ of codimension at least $r$, by averaging on fibers under independence. Consequently an orbit $O$ contributes at most
$$
        \sup_{\operatorname{codim} L\ge r}\frac{|O\cap L|}{|O|}
                    \cdot\frac{|W'\cap O|}{|O|}                      \tag{3}
$$
to the squared norm after both sketches, by taking the supremum before averaging over $u$. This is the step allowing arbitrary dependence on the first answer.

Call a triple regular here if $\operatorname{rank} C\ge3$ and
$$
       \operatorname{rank}(aM+bN+cC)\ge n/2
       \quad\text{for every }(a,b)\ne(0,0),\ c\in k.
$$
It suffices that an orbit has one regular representative. We next prove that (2) is $O_q(q^{-s})+q^{-\Omega_q(n)}$, with irregular triples contributing at most the error.

## 3. Exceptional mass and the first sketch

First, $D$ contains at most $q^{3n-\Omega(n)}$ matrices of rank at most two. Rank at most one costs $O(q^{2n})$. For rank two choose two independent pivot columns and let $d\le 2n$ be the dimension of the projection of $D$ to these columns. For each pivot value with column span $U$ of dimension two the number of completions is at most $q^{a_U}$, where
$$
        a_U=\dim(D_0\cap (U\otimes k^n))
$$
and $D_0$ is the kernel of the projection on $D$. Values with $a_U\le 3n-d-n/8$ are harmless by summing over at most $q^d$ pivot values. For larger $a_U$ we have $a_U>7n/8$. Choose a maximal family of such $U$ in direct sum. There are at most three members since their matrix subspaces add directly in $D_0$. Every such $U$ intersects their joint span nontrivially, leaving $O_q(q^n)$ possibilities. Each allows only constantly many pivot values. If $d>3n/2$ this suffices since $a_U\le 3n-d$. Otherwise $a_U>11n/8$, so every line inside $U$ contributes more than $3n/8$ dimensions to $D_0$ on that line by deletion of one row in adapted bases. All these lines together span bounded dimension by the same direct-sum argument, leaving constantly many choices of $U$. Now use $a_U\le2n$. The polynomial number of pivot choices preserves exponential decay.

For triples with first support dimension below three the sum in (2) is at most $q^{-n+o(n)}$ by [Three rows, §3](../TensorRestrictionThresholds/ThreeRows.md), which allows all entries at these dimensions. Otherwise let $H(M,N,C)$ count simultaneous left-right stabilizers. Moving the first support and using orbit-stabilizer gives
$$
       1/|O(T)|\le O_q(q^{-3n-2n^2}) H(M,N,C).
$$
By [Frame testing, §4](../TensorFrameDecisions/FrameTest.md), for fixed $C\ne0$ the expectation of $H$ on uniform $M,N$ is $O_q(n^2)$ for rank one and $O_q(1)$ for higher ranks. Thus rank below three in the last position is negligible.

For the rest fix $C$ of rank at least three. We give the details that let us restrict the first two matrices. In the stabilizer sum write $P,Q$ for the two invertibles satisfying $PC=CQ$ and let $d,e$ be their defects, the codimensions of their largest geometric eigenspaces over an algebraic closure. For fixed $P,Q$ put
$$
         \mathcal B=\{B: P B=B Q\},\qquad b=\dim\mathcal B .
$$
The contribution of this pair before restricting $M,N$ is $q^{-2(n^2-b)}$, with $M,N$ then independent uniform on $\mathcal B$. We use two estimates from the type count in [Frame testing, §§2 and 4](../TensorFrameDecisions/FrameTest.md).

* Summing these weights over the two similarity classes and then all types with given defects, ignoring $PC=CQ$, costs at most $O_q(q^{d+e})$. This uses the bound by reciprocal centralizer unit fractions after the nonpositive squared-distance exponent is dropped.
* Keeping $PC=CQ$ costs at most $O_q(q^{d+e-3\max(d,e)})$. Indeed for this class sum one can average $C$ uniformly within its rank class. Its rank factorization and the more restrictive of the two one-sided intertwining equations give the extra factor $O_q(q^{-3\max(d,e)})$.

Hence $\max(d,e)>n/100$ contributes exponentially little. For smaller defects the two large eigenvalues are rational by uniqueness and Frobenius. If they differ, intertwiners send the large eigenspace of $Q$ into a space of dimension at most $d$, so $n^2-b\ge(n-e)(n-d)$. There are at most $O_q(q^{2n(d+e)})$ pairs by rank counting after subtracting scalars. This case is negligible.

With common large eigenvalue, $\mathcal B$ contains $U\otimes V$ for the right eigenspace $U$ of $P$ and left eigenspace $V$ of $Q$. Thus $b\ge(n-d)(n-e)$. Any nontrivial combination of $M,N$ plus a fixed matrix is uniform on a translate of $\mathcal B$. The number of matrices of rank below $n/2$ is at most $q^{3n^2/4+O(\log n)}$ by rank factorization. This proves the required irregular-mass estimate.

Project $W'$ onto the third matrix, losing $a$ dimensions there. The fibers in the first two matrices have codimension $s-a$. Choose $l=\min(s-a,\lfloor n/4\rfloor)$ independent equations of a fiber. Under uniform independent conjugations in the two classes, $U,V$ are independent uniform subspaces of their dimensions. Any fixed nonzero equation vanishes identically on $(U\otimes V)^2$ with probability at most $O_q(q^{-n+\max(d,e)})$. Indeed take a nonzero coefficient matrix, first check whether the entire right space $V$ lies in its kernel and otherwise test whether a fixed nonzero image annihilates $U$. Subspace counting gives the bound. Union over fewer than $q^l$ combinations. On this exceptional event drop $PC=CQ$ and use the first type estimate above, still giving exponentially small total weight. Off this event the $l$ equations are independent on $\mathcal B^2$, gaining $q^{-l}$ against the bounded total weight with $PC=CQ$ retained. Multiplying by the fraction $q^{-a}$ of allowed third matrices proves the claimed bound on (2).

## 4. Uniform escape from a cube subspace

Here is an elementary linear-algebra estimate. For an $s$-dimensional space $\mathcal R$ of maps from $k^n$ to a space of dimension $m$, write $h(v)=\dim \mathcal R v$. For uniform $v$ and $0\le i<m$,
$$
     \Pr[h(v)\le i]\le \min(1,q^{-(s-ni)/(m-i)}).                 \tag{4}
$$
Indeed if the indicated vectors span dimension $b$, evaluation on a basis extending $b$ independent such vectors gives $s\le bi+(n-b)m$.

For a subspace of $\mathcal M$ of codimension $s$, a uniform rank-$j$ matrix with $j\ge2$ lies in it with probability at most
$$
                O_q((1+s/n)^2 q^{-2s/n}).                       \tag{5}
$$
Generate it as $\sum_{i=1}^j u_i v_i^\top$ with independent uniform vectors, conditioning the two families to be independent frames at cost at most a constant. Before conditioning, take $\mathcal R$ to be the space of equations, acting by evaluation at $u_1$. Formula (4) with $m=n$ gives
$$
         \mathbb E q^{-h(u_1)}\le O_q((1+s/n)q^{-s/n})
$$
by summing through $i\le s/n$ and bounding the tail directly. The equations annihilating the first vector form a space of dimension $s-h(u_1)\ge s-n$ to which the same bound applies with the second vector. The rank of the equations on all $v_i$ is at least the sum of these two successive evaluation ranks, proving (5).

Fix a regular triple. An orbit sample has the form
$$
     x\otimes PMQ+y\otimes PNQ+z\otimes PCQ
$$
with independent uniform invertibles $P,Q$ and a uniform frame. We may sample $x,y,z$ independently before conditioning. Let $L$ have codimension $r$ and set $t=r/n^2$. Let $h(v)$ count the independent equations of $L$ restricted to $v\otimes\mathcal M$.

Suppose $h(x)$ or $h(y)$ exceeds $n/4$. Choose $\lfloor n/4\rfloor$ equations independent on that block. Every nonzero linear combination has additive character expectation $q^{-n/2+O(1)}$ or smaller in absolute value for these fixed labels. To see this, its coefficient on $P$ up to transpose is
$$
                 M Q R + N Q S + C Q T
$$
where $R,S$ are not both zero. Choose a column with this property. Express the three corresponding column vectors in an independent basis of their joint span. For unrestricted random $Q$ their basis images are independent uniform vectors, and at least one has coefficient of rank at least $n/2$ by regularity. Hence the column vanishes with probability at most $4q^{-n/2}$ after conditioning $Q$ to be invertible. For any nonzero coefficient on $P$, averaging the character over invertibles costs $O_q(q^{-n})$. Expose all but a column with nonzero coefficient and average outside their span, which gives zero unless that coefficient annihilates this uniform hyperplane. Fourier inversion on the chosen equations now bounds membership by $q^{-\Omega(n)}$.

Otherwise each of $x,y$ pays $O_q(q^{-t})$ by (4) with $m=n^2$. Given these labels, enlarge $L$ by both full matrix blocks, decreasing its codimension by at most $n/2$. Write $r'$ for the resulting codimension, $t'=r'/n^2$, and $h'$ for the new evaluation rank. Membership requires $z\otimes PCQ$ to belong to the enlargement. For fixed $z$, (5) bounds this probability by $O_q((1+h'(z)/n)^2 q^{-2h'(z)/n})$. By (4),
$$
          \Pr[i\le h'(z)/n<i+1]\le O_q(q^{-t'+i})
$$
for nonnegative integral $i$, using the trivial bound when $i+1\ge t'$. Sum the convergent series in $(1+i)^2 q^{-i}$ to obtain $O_q(q^{-t})$ for the last block. This proves the required orbit fraction bound $O_q(q^{-3t})+q^{-\Omega(n)}$. Equations (2) and (3) prove (1). Total variation is at most half the square root of chi-square by Cauchy–Schwarz.

For the lower bound every nonzero frequency of $W'$ has orbit size at most $q^{3n+2n^2}$ by counting frames. At least a constant times $q^{-3t}$ of each orbit is supported in the first $n-t$ slices, since it suffices to place all three labels there. Sum as in (2), now with the exact fraction in (3) for the specified fixed sketch. This argument requires $W'\ne0$. With $s=0$ test existence of a matching frame entirely inside the retained labels. Under planting its probability is at least
$$
              p_t=\prod_{i=0}^2\frac{q^{n-t}-q^i}{q^n-q^i}.
$$
Under independence the expected number of matches there divided by the scalar multiplicity is at most $p_t/q^2$ by [Frame testing, §4](../TensorFrameDecisions/FrameTest.md). Their difference gives the total variation claim.

## 5. A threshold in coordinate degree

Take the original observation of two matrices and three rows, so every regular triple has third rank exactly three. Write
$$
       \rho=(1-q^{-1})(1-q^{-3}-(q^{-2}-q^{-3})q^{-3}).
$$
For each fixed $\epsilon>0$ the likelihood ratio minus one has all but $q^{-\Omega_{q,\epsilon}(n)}$ of its squared Fourier mass on cube frequencies with between $(\rho-\epsilon)n^3$ and $(\rho+\epsilon)n^3$ nonzero entries. Thus any bounded test expressible, for each observation, as a sum of functions each depending on at most $(\rho-\epsilon)n^3$ cube entries has exponentially small advantage. This includes adaptive coordinate decision trees of that depth by summing over accepting leaves. Conversely at the upper cutoff a real score of bounded second moment under independence has constant expectation gap. No efficient implementation or pointwise boundedness of this last score is asserted.

For a uniform rank-$j$ matrix the nonzero fraction is within any fixed positive tolerance of $(1-q^{-1})(1-q^{-j})$ except with exponentially small probability uniformly in $j$. Indeed factor as in (5) before conditioning. The fraction of nonzero rows of the left factor concentrates around $1-q^{-j}$. Given these rows, the fractions of nonzero entries per product column are independent bounded variables of mean $1-q^{-1}$ times that row fraction. Use the bounded-variable exponential tail inequality twice and condition on full ranks. Apply this simultaneously to every transformed matrix $P(aM+bN+cC)Q$ on a regular orbit. The label coefficients on the $n$ slices are independent uniform triples before conditioning the frame. The fraction with $(a,b)\ne0$ concentrates around $1-q^{-2}$ and the fraction with only $c$ nonzero around $q^{-2}-q^{-3}$. The remaining slices vanish. The first class has rank at least $n/2$ and the second has rank three, giving $\rho$.

This proves the mass statement by §§2–3. The test bound follows from Cauchy–Schwarz since the described sums have Fourier support below the cutoff. For the converse project the centered likelihood onto the upper cutoff. Its squared norm equals its expectation gap by orthogonality and stays bounded above and below by Theorem 1 and localization. $\square$

## 6. Fully adaptive linear queries

**Theorem 2.** Allow any of the surjections $\Lambda$ above. Give the entire observation $Y$ to a test and let each query return one field element obtained by applying any linear functional to $A$. The functional may depend arbitrarily on $Y$ and **all previous answers**. For each fixed $0<\epsilon<1$, a test making at most $(1-\epsilon)n^2$ queries has distinguishing advantage at most $q^{-\Omega_{q,\epsilon}(n)}$.

More generally the same conclusion holds for any $[0,1]$ score whose Fourier support in $A$ for each $Y$ has cardinality at most $q^{(2-2\epsilon)n^2}$. This condition may be imposed separately at every fixing of the coins. Indeed a deterministic tree of depth $d$ has at most $q^d$ leaves. For a fixed $Y$ each nonempty leaf is an affine subspace of codimension at most $d$, because the equations of the path have fixed coefficients on that path. Its indicator has Fourier support of size at most $q^d$. Weighting these indicators by the leaf outputs and adding gives the condition.

To prove the more general assertion, call an orbit small if it has fewer than $q^{(2-\epsilon)n^2}$ members. Its weighted contribution, summed over all small orbits in (2) with $W'=W$, is exponentially small. In fact discard the irregular triples by §3. Every remaining small-orbit triple has
$$
              H(M,N,C)\ge |\mathrm{GL}_n(k)|^2/|O(T)|
                          \ge q^{\epsilon n^2}/16
$$
by considering just the two matrix groups. At most $q^{(4\epsilon/10)n^2+O_q(\log n)}$ pairs of matrices have both defects at most $\epsilon n/10$, by the scalar shift and rank count of §3. Thus at least half the stabilizer of each such triple has maximum defect above $\epsilon n/10$ for large $n$. Using only these pairs and doubling bounds the total weight by the second type estimate of §3, since $d+e-3\max(d,e)\le-\max(d,e)$ for the two defects.

For each $Y$ project the centered likelihood in $A$ onto the Fourier support of the score. This preserves their inner product under independence, which equals the expectation gap. The argument for (3) applies to arbitrary frequency sets, since the coefficients are constant on each orbit for fixed $Y$. Each orbit outside the small ones retains at most a fraction $q^{-\epsilon n^2}$ of its energy. By the bounded total mass from §3 and the small-orbit estimate, the projected squared norm averaged over $Y$ is exponentially small. Cauchy–Schwarz proves the theorem. $\square$

These results constrain how much information a test must use jointly. They do not rule out a polynomial-time test reading all entries, or give a time lower bound for the [conditional comparison algorithm](../TensorRestrictionThresholds/ThreeRows.md).
