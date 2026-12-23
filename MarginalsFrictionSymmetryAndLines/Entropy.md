# Every entropy at fixed finite-dimensional marginals

Suppose we know the exact joint law of a stationary process at every choice of $q$ times, however far apart. How much randomness can we infer? For data from a finite-state hidden Markov model, the compatible rates include every value from zero to the entropy rate of the model.

## Theorem 1

Let $X$ be a finite-alphabet observation of a stationary irreducible finite-state Markov chain. Fix an integer $q\ge 2$. For every $h\in[0,h(X)]$ there is a stationary **ergodic** process $Y$ with entropy rate $h$ such that

$$
(Y_{t_1},\ldots,Y_{t_q})\ \stackrel{d}{=}\ (X_{t_1},\ldots,X_{t_q})
\qquad (t_1,\ldots,t_q\in\mathbb Z).
$$

At $h=0$ the number of length-$n$ words of positive probability can be taken to be $O(n^{8(q+4)})$. We can even preserve the $q$-time laws of the underlying states, with the entropy requirement imposed on the observations. For a fully observed chain the interval is exact, since the two-time laws bound the entropy rate above by $H(X_1\mid X_0)$.

Observation means a fixed function of each state. Conditionally independent emissions are included by adjoining each emission to its state and retaining the support. Logarithms are natural.

D. Hamdan proved existence of ergodic non-Markovian processes of positive entropy matching the prescribed marginals of an ergodic finite Markov chain in [*An ergodic Markov chain is not determined by any p-marginals*](https://doi.org/10.1016/S0019-3577(02)80028-3). We prescribe the entropy and control word complexity at the zero endpoint. The key extra constraint preserves the joint laws of pairs of whole shorter paths, allowing us to prove ergodicity after taking a limit.

## 1. Replacement between endpoints

Let $P$ be the transition matrix on a finite set $E$, $\pi$ its stationary distribution and $d$ its period. At length $L$ coprime to $d$ assign a distribution $K_L(a,b)$ to paths of $L$ steps from $a$ to $b$ whenever $(P^L)_{ab}>0$. Paths include both endpoints. The ordinary bridge is the original Markov path conditioned on the endpoints.

To form the state law $\mu_L$, put a stationary Markov chain with transition $P^L$ on the grid $L\mathbb Z$. Independently given the grid states, fill each interval with its assigned path. Finally randomize the grid by a uniform shift modulo $L$. This gives stationarity. Before randomizing, the successive paths form a stationary irreducible finite Markov chain on the paths of positive probability. The next path is sampled from the current terminal state, and irreducibility of $P^L$ connects any two allowed paths.

At an initial scale take ordinary bridges, with a modification for zero entropy given below. At the next scale $N=bL$ with $b\ge2$ coprime to $d$, provisionally take the usual joint law of $b$ consecutive aligned paths conditioned on their two outer endpoints. Thus the intermediate grid states have the ordinary $P^L$ bridge law and the children are conditionally independent given the grid states. With uniform phase this gives exactly $\mu_L$.

For each outer endpoint pair separately, replace this provisional distribution by one supported on its support preserving both of the following.

1. All joint state laws at up to $q$ positions in the long path.
2. The joint distribution of the two whole children at any two distinct specified child indices, including endpoints.

The second requirement includes one-child marginals. By induction each bridge has the ordinary bridge's $q$-time laws. Indeed, in the provisional distribution condition on the intermediate grid states. Each child uses at most $q$ positions and the grid states have their original law. The replacement preserves the result. Conditioning on the exterior grid in the stationary construction gives the desired agreement also across different long paths.

Let $S_L$ count all possible paths of positive probability over all endpoint pairs. There is a replacement with

$$
S_N\le C\big(N^q+b^2 S_L^2\big), \tag{1}
$$

where $C$ depends only on $E,q$. Attach to each possible long path the vector of indicators of the events in the two requirements. Its dimension is bounded by a constant times $N^q+b^2 S_L^2$. By Carathéodory's theorem the desired expectation is a convex combination of at most one more vector than this dimension. Sum over the bounded number of endpoint pairs. Interpolation by mixtures between this sparse choice and the provisional law preserves both requirements.

## 2. Choosing the entropy

Let $h_L$ be the observed entropy rate under $\mu_L$ and $B_L$ the entropy of the observed word on the first $L$ sites of an aligned path, taking the mixed law over the endpoints. Then

$$
\frac{B_L-H(\pi)}{L}\le h_L\le\frac{B_L}{L}. \tag{2}
$$

Past and future aligned words are conditionally independent given the intervening state. Their mutual information across the cut is at most $H(\pi)$. Each whole word in the entropy chain rule therefore contributes between $B_L-H(\pi)$ and $B_L$. The phase costs at most $\log L$ in any sample and the two end fragments have bounded length for fixed $L$. Grouping $m$ successive whole words gives an error at most $H(\pi)/(mL)$ in approximating $h_L$ by their normalized entropy. This proves continuity along the interpolation by uniform approximation with continuous finite-word entropies.

For $0<h<h(X)$ choose $b$ at each step so large that the sparse law has rate below $h$, possible by (1) and $B_N\le\log S_N$ with $L$ fixed. The provisional rate is $h_L$. Interpolate to $h_N=(h_L+h)/2$. The rates decrease to $h$. For $h=h(X)>0$ the original model suffices.

For zero entropy take $N=L^4$ and always choose the sparse law. Put $A=q+3$. Start with sufficiently large $L_0$ coprime to $d$, sparsifying the ordinary bridges using just requirement 1, so that $S_{L_0}\le L_0^A$. Inequality (1) preserves $S_L\le L^A$, since $4q<4A$ and $6+2A<4A$. Thus $h_L\to0$.

## 3. An ergodic limit

Take a weak subsequential limit of the stationary state laws, keeping also the phases of all earlier grids, obtained at each stage by subdividing the current grid. This is possible by compactness on a countable product of finite spaces. The phases remain uniform, consistent and shifted along with the state process. Write $\mu$ for the limiting state law. Finite marginals pass to the limit.

Fix an earlier length $L$. Conditional on its phase, **any two aligned $L$-paths have the same joint law in the limit as in the aligned construction at length $L$**. At one enlargement, for two children in one parent use requirement 2. For children in distinct parents use conditional independence given the parent grid states and the preserved one-child laws. Integrating the endpoints restores the original joint law for every fixed placement of the parent grid. At each later enlargement the two $L$-paths are functions of at most two specified children, so the same argument preserves their joint law. Average over the coarser placement and take the limit.

Take a cylinder function $g$ bounded by one depending on $w$ consecutive states. For $L>w$, average its translates over a long interval, omitting starts that cross grid boundaries. Up to end effects the result is a mean of the single-path functions

$$
G_L(z)=L^{-1}\sum_{i=0}^{L-w}g(z_i,\ldots,z_{i+w-1}).
$$

Conditional on phase this mean has the same first and second moments as for the irreducible aligned path chain. Its variance tends to zero by the mean ergodic theorem, with limiting mean independent of phase. The omitted terms cost at most $(w-1)/L$ in the limit. Thus the limiting upper bound on the standard deviation of the full average tends to zero as $L$ increases. Density of cylinder functions in $L^2(\mu)$ proves ergodicity. The observations are an ergodic factor.

Entropy rate on a finite alphabet is upper semicontinuous as the infimum of normalized block entropies. Hence the limiting observed rate is at least $\limsup h_L=h$. For each earlier $L$ the aligned one-word law is preserved. Conditioning on phase and applying subadditivity bounds the limiting rate by $B_L/L\le h_L+H(\pi)/L$. This proves equality.

At the zero endpoint choose the first scale $L\ge n$, so $L<n^4$ for large $n$. Each word fits in two adjacent aligned paths. Counting the starting offset gives at most $L S_L^2\le n^{8(q+4)}$ possibilities. This proves Theorem 1.

### Prediction from the future

Take the original chain to be fair independent bits. The zero-rate example gives a nonconstant binary process for which the entire future determines the present almost surely, while any $q-1$ future bits leave it fair. Indeed, $H(Y_0\mid Y_1,\ldots,Y_n)$ decreases to the entropy rate by the reverse chain rule and stationarity. Its limit is the conditional entropy given the whole future by martingale convergence.

This process cannot be a measurable shift-equivariant factor of independent identically distributed labels. Otherwise approximate its bit at zero by a function of labels in $[-m,m]$ with error $\epsilon<1/4$, possible by finite-coordinate approximation. The approximate bits spaced $2m+1$ apart are independent, with bias from fairness at most $\epsilon$. For $s$ such bits the true joint entropy is at least

$$
s\big(H_2(1/2-\epsilon)-H_2(\epsilon)\big),
$$

where $H_2$ is binary entropy. Indeed the true bits and the error indicators recover the approximations. Dividing by the full interval length and letting $s$ increase gives positive rate, a contradiction. Thus even complete access to the prescribed finite-order laws cannot detect this obstruction to an independent-label representation.

## 4. Optimal disk packings with indistinguishable observations

We use the row construction in Section 2 of Xuda Ye's [*Maximum Density of Disk Packings with Radii 1, 2 and 3*](https://github.com/xuda-ye-math/Disk123/blob/2254adf4d327a39455ea977eb1f58eac10c42da2/Paper/main.tex). Only the assertion of global optimality uses Ye's upper bound.

**Theorem 2.** Fix a positive integer $k$ and a radius $0<R<\infty$. Take as reference the stationary row packing with independent fair signs. For every $h\in[0,\log 2]$ there is a translation-ergodic packing law with density $7\pi/24$ and sign entropy rate $h$ per row such that the marked centers in **any $k$ balls of radius $R$** have exactly the reference joint distribution. At zero entropy the signs can have polynomial word complexity. For $k\ge2$ all these laws have the same marked pair correlations and diffraction. The entropy is directional, measured in successive rows.

Let $U_n$ be the stationary random walk on $\mathbb Z/25\mathbb Z$ with independent increments $16$ or $9$ with equal probability. The chain is irreducible. Write $\sigma_n=1$ for the former and $-1$ for the latter. In coordinates multiplied by five place the following centers in strip $n$, with horizontal period $50$.

| Radius in original units | Horizontal coordinate | Vertical coordinate |
| --- | --- | --- |
| $3$ | $2U_n$ | $24n$ |
| $2$ | $2U_n+25$ | $24n$ |
| $1$ | $2U_n+16\sigma_n$ | $24n+12$ |

The large-center offset changes by $25+7\sigma_n$ modulo $50$. On adjacent rows of the larger two sizes the vertical separation is $24$ and horizontal separations are at least $18$ for equal sizes and $7$ for unequal ones, giving distances at least $30$ and $25$. Each small center has horizontal separations at least $16$ and $9$ from the large and medium centers on both adjacent rows, at vertical separation $12$. The distances are at least $20$ and $15$. Within rows the separations follow from the table, and all other pairs are separated vertically. This proves packing for every sign sequence. Each half-open rectangle of width $50$ and height $24$ aligned with the strips contains one center of each size. The area fraction is $14\pi/48$ in original units, up to a boundary error in covered area of order the perimeter for expanding disks or squares.

Apply Theorem 1 to $U$ with $q=2k(\lceil10R/24\rceil+3)$ and entropy $h$. Consecutive states still have the allowed increments almost surely. A state word determines its signs and conversely signs plus one state determine the word. Their entropy rates agree. Translate independently and uniformly in $[0,50)\times[0,24)$ in scaled units. Horizontal translations preserve uniformity and crossing a strip boundary shifts the sequence. This gives stationarity. An invariant event is independent of horizontal phase by horizontal translations, independent of vertical phase by translations within a strip, and then shift invariant on the sequence by translation by $24$ vertically. These assertions hold modulo null sets by averaging over translations. Thus the law is ergodic.

Given the phases, each ball meets at most $\lceil10R/24\rceil+3$ strips, each read from two consecutive states. The joint assertion follows, regardless of distances between balls. The uniform horizontal phase absorbs the initial offset in the reference walk. The signs themselves are visible from successive large rows. For $k\ge2$, partitioning arbitrary bounded test regions into pieces contained in radius-$R$ balls gives equality of the second moment measures by additivity, hence of autocorrelations and their Fourier transforms for every weighting by radius.

For the classical comparison with varying entropy at fixed diffraction see Baake and Grimm, [*Homometric Point Sets and Inverse Problems*](https://arxiv.org/abs/0808.0094). Here the fixed data include entire patches in any prescribed finite number of windows of prescribed size. The law may depend on both bounds.
