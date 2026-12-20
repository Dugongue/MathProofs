# When an auxiliary channel reveals a delayed zero-error gain

## Statements

All graphs are finite, simple and nonempty. Two letters are confusable if equal or adjacent. A code is a set of words any two of which are nonconfusable in some coordinate. Write $\alpha$ for the largest size, use juxtaposition for the strong product, $+$ for disjoint union, $E_a$ for $a$ isolated vertices and $\vee$ for complete join. Multiplication by a positive integer denotes disjoint repetition. Put $\Theta(X)=\lim_n\alpha(X^n)^{1/n}$, which exists by supermultiplicativity.

This note answers the necessity question at the end of §23.2 of [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, version 1](https://hexagonmath.org/pdf/2612.02558v1#page=96). Two endpoint product bounds at $\alpha(W)$ need **not** hold for an auxiliary graph $W$ that preserves all the specified short optima. A single useful example is
$$
W=E_{17}\vee(2G).
$$
We give a criterion on a larger class and a separate transition for two competing choices. The main proof uses a real probability distribution constructed by taking the real part of a complex product measure. This permits a phase shift for the auxiliary graph.

Use Mergen's complementary pair $G,H$ as in Ganz, Theorem 2.1. On the 63 nonzero elements of the even weight subspace of $\mathbb F_2^7$, distinct letters are adjacent in $G$ when their dot product is zero and in $H$ when it is one. Put
$$
Y=63G+64H,\qquad J_i=E_{R_i}\vee(YF_i),\qquad
T_i=1008\lambda_i,\qquad \delta_i=T_i/R_i-1\ge0.
$$
Call $E_{R_i}$ pure. The following two hypotheses isolate the inputs from the arithmetic construction.

* The graphs $F_i$ have positive numbers $\lambda_i$ such that for all nonnegative integers $a,b,k_i$,
$$
\alpha\left(G^aH^b\prod_iF_i^{k_i}\right)
\le \min(7^a9^b,9^a7^b)\prod_i\lambda_i^{k_i}. \tag{1}
$$
* When a lower construction uses a repeated $F$ at varying scales with a horizon $L\to\infty$, assume integers $1\le t_0=o(L)$ for which $\alpha(F^t)/\lambda^t\to1$ uniformly for $t_0\le t\le L$.

Both conditions hold immediately for $F_i=E_{M_i}$ and $\lambda_i=M_i$ by the elementary endpoint calculation below. We identify the inputs for Ganz's specific rational family separately.

**Theorem 1.** Fix a polynomial $P$ with nonnegative integer coefficients, nonzero, and
$$
 W=E_s\vee P(G,H),\qquad s\ge\alpha(P(G,H)),\quad s\in\mathbb N.
$$
Thus $\alpha(W)=s$. Write $p=P(8,63/8)$.

1. If $p\le s$, there exist constants $c,\kappa>0$ depending only on $P,s$ such that for $R_{\min}=\min_i R_i\ge3$ and $n\max_{i\le n}\delta_i\le c$,
$$
\alpha(J_1\cdots J_n W)=s\prod_i R_i .
$$
Every code using even one nonpure $J_i$ letter loses at least $\kappa R_{\min}$ words. In particular the entire list above this cutoff consists of the choices of arbitrary auxiliary codes over the pure words, subject to the cutoff.
2. If $p>s$, in the repeated setting with the second hypothesis there is a strict improvement over $sR^L$ at length $L$ for all sufficiently large scales. One can use only $o(L)$ copies for the strict improvement.

In particular this criterion holds throughout the rational family of Ganz, Theorems 22.1 and 23.1, with the parameters from its construction. It extends by additivity to disjoint sums of such $W$.

**Theorem 2.** Let $J=E_R\vee(MY)$, $R,M$ positive integers with $\delta=1008M/R-1\downarrow0$. For fixed $m\ge1$ take a common positive integer $s$ such that $q=s/8^m$ and $v=s/(63/8)^m$ are integers. Put
$$
W_m=E_s\vee(qG^m)\vee(vH^m).
$$
Write $n_*(W)$ for the first $n\ge1$ such that $\alpha(J^n W)>R^n\alpha(W)$. For all sufficiently small positive $\delta$,
$$
\begin{array}{c|c}
\text{auxiliary} & n_* \\ \hline
E_s\vee(qG^m)\ \text{or}\ E_s\vee(vH^m)&\Theta_m(\delta^{-1})\\
W_m,\quad 1\le m\le 3&m\\
W_m,\quad m\ge4&\Theta_m(\log(1/\delta)).
\end{array}
$$
Here $\Theta_m$ in an estimate denotes order of growth. The baseline has $\Theta(J)=1008M$ and $\alpha(J)=R$ for small $\delta$. Both individual alternatives in the first row have the same interpolated value $s$ as the independent auxiliary, and all three rows have independence number $s$. The transition concerns one use of the auxiliary with $n$ uses of the main channel.

## Endpoint and partial-code bounds

For the pair $G,H$ the left side of (1) without the $F_i$ is exactly
$$
63^{\min(a,b)}7^{|a-b|}.
$$
Here is the argument from Ganz §2. The seven vectors $\mathbf 1+e_i$ are independent in $G$. The seven nonzero vectors in the span of $e_1+e_2,e_3+e_4,e_5+e_6$ are independent in $H$. Pairing copies of $G,H$ by the 63 diagonal words proves the lower bound. For $G$ the binary matrix with entries $1+x\cdot y$ is a Gram matrix of the vectors $\mathbf1+x$ and has rank at most seven. It has diagonal one and vanishes on distinct nonneighbors, so its tensor powers restrict to identity matrices on codes. For $H$ the real adjacency matrix $A$ has row sum 32 and $A^2=16I+16\mathbf J$ where $\mathbf J$ denotes all ones, by nondegeneracy of the alternating form. Thus $I+A/4\succeq\mathbf J/7$ in positive semidefinite order. Taking tensor powers and restricting to a code gives the same upper bound of seven per coordinate. Each graph is vertex transitive since a nonzero vector extends to a symplectic basis. Each has a seven-vertex clique by complementarity. Uniform translates of the clique cover a given letter with probability $1/9$. Restrict one type of coordinates to independent random cliques and project off those coordinates. This gives the two bounds in (1).

A blank cannot distinguish any pair of words. If graphs $Z_i$ have prices $t_i>0$ with $\alpha(\prod_i Z_i^{a_i})\le \prod_i t_i^{a_i}$ for all nonnegative integral exponents, a code allowing blanks satisfies
$$
\sum_w\prod_{i\ \mathrm{occupied\ in}\ w}t_i^{-1}\le1. \tag{2}
$$
For completeness, concatenate $k$ members and group by the vector $a$ of occupied counts of each coordinate type. For a class of size $D$ put $U=\prod_i Z_i^{a_i}$. Delete entirely unused types, then add blanks to reach $(k+1)a_i$ slots of type $i$. For $\ell$ consecutive class members fill the blanks in order by a code in $U^{k\ell}$. Distinct original strings retain a distinction and distinct fillings of the same string also do. Hence $D^\ell\alpha(U^{k\ell})\le\alpha(U^{(k+1)\ell})$. Taking roots gives $D\le\Theta(U)\le\prod_i t_i^{a_i}$. Summation over at most $(k+1)^{\#\{i\}}$ classes and taking $k$th roots proves (2). This is the argument of Ganz, Lemma 2.3.


## A shifted test for partial words

Consider partial words in $YF_1,\ldots,YF_n$ with a fully specified auxiliary $W$. The auxiliary may more generally be the join of $E_s$ with several $P_j(G,H)$. For a word $w$ write $S$ for its specified ordinary positions, $r=|S|$, and $D$ for the sum of its signs, where $G$ has sign $+1$ and $H$ has sign $-1$. A monomial $G^aH^b$ has imbalance $d=a-b$ and price $h=8^a(63/8)^b$. Count repeated monomials separately and put $p_j=P_j(8,63/8)$.

Independently for each polynomial choose a monomial with probability $h/p_j$. Conditionally on these choices draw a sign string in $\{\pm1\}^n$ by a law to be specified. Given signs, choose the associated summand in each $Y$ uniformly and independently among its 63 or 64 options. Also choose a uniform letter of $E_s$. Keep words matching all choices where applicable. Erase an auxiliary $E_s$ letter to a blank, and regard each chosen auxiliary monomial as a separate slot. A retained word occupies at most one of these slots. Distinctions persist because different join sides cannot distinguish, and within each side there is just one retained summand. Apply (2) using first the endpoint prices $(7,9)$ on $(G,H)$, then $(9,7)$, with $F_i$ prices $\lambda_i$. This is valid by (1).

Define
$$
u=\log(8/7),\quad v_0=\log(9/8),\quad
\eta=\frac{v_0}{u+v_0},\qquad
B(z)=\eta e^{uz}+(1-\eta)e^{-v_0z}.
$$
Then $B(0)=1$ and $B(z)\ge1+\gamma$ for a fixed $\gamma>0$ on nonzero integers, by strict convexity and $B'(0)=0$. Let $L(r,D)$ be the ratio of the conditional probability of the specified signs to $2^{-r}$, for laws where it depends only on $r,D$ and the selected monomials. Averaging the two bounds with weights $\eta,1-\eta$, taking expectations and multiplying by $s$ gives
$$
\sum_w A(w)\prod_{i\in S}T_i^{-1}\le s. \tag{3}
$$
For a letter from $E_s$, $A(w)=B(D)\mathbb E L(r,D)$. For one in a monomial of $P_j$ of imbalance $d$,
$$
 A(w)=\frac{s}{p_j}B(D+d)\,\mathbb E[L(r,D)\mid \text{that monomial is chosen}].
$$
Indeed the fair probabilities of a specified summand are $8/1008$ and $(63/8)/1008$. Division by the endpoint prices gives precisely the two exponentials. At $r=0$ the ratio is one.

The following law is useful. For $0<\theta<\pi/2$ and $\cos\beta>0$, the signed mass of a complete sign string $(x_i)$ is
$$
 2^{-n}\operatorname{Re}\left(\frac{e^{i\beta}}{\cos\beta}
 \prod_{i=1}^n(1+i x_i\tan\theta)\right).
$$
It sums to one. Mix it with the fair law, giving the signed part weight $\rho$. The ratio on any partial pattern becomes
$$
 L(r,D)=1-\rho+\rho(\sec\theta)^r
             \frac{\cos(\beta+D\theta)}{\cos\beta}. \tag{4}
$$
In particular this is a genuine probability law whenever
$\rho(1+(\sec\theta)^n/\cos\beta)\le1$. We will keep the left side smaller than $\gamma/(2+2\gamma)$, so every word with nonzero total imbalance has $B$ times this ratio at least $1+\gamma/2$.

For Theorem 1 choose, conditionally on the selected monomial of imbalance $d$,
$$
 \theta=\frac{a}{\sqrt n},\qquad \beta=d\theta/2
$$
with $a>0$ small enough that $\theta\le1/2$ and $\cos\beta\ge1/2$ uniformly. Since $(\sec\theta)^n\le e^{a^2}$, one fixed $\rho>0$ suffices. The crucial equality is
$$
 \cos(\beta+D\theta)=\cos\beta\qquad(D=0\ \text{or}\ D=-d).
$$
Since $\log\sec\theta\ge\theta^2/2$, equations (3) and (4) give, for $p\le s$,
$$
\sum_w(1+\epsilon r/n)\prod_{i\in S}T_i^{-1}\le s \tag{5}
$$
with fixed $\epsilon>0$. This includes the equality case $p=s$. If no auxiliary side is present, the same proof uses $\beta=0$.

## From the weighted bound to the list of codes

Here are details adapting Ganz, Lemma 17.2. Fix a pure word $y$ in $\mathcal I=\prod_i E_{R_i}$, identifying sets with alphabets. Retain the words that agree at every pure position with $y$ and erase those positions. This remains a partial code. A word whose nonpure positions are $S$ survives on an entire box of size $\prod_{i\in S}R_i$.

Let $U$ be the union of these boxes for words with $r>0$, and let $d_y$ count the full coordinate lines through $y$ contained in $U$. When $y\in U$ all retained nonpure positions are among those $d_y\ge1$ directions. Let $m_y$ be $s$ minus the number of codewords over the exact pure word $y$. This is a nonnegative integer. By (5) restricted to the $d_y$ directions, for small enough fixed $c$ and $n\max\delta_i\le c$,
$$
 t_y=\sum_{\substack{w\text{ retained}\\r>0}}\prod_{i\in S}R_i^{-1}
 \le (1-\kappa/d_y)m_y
$$
for some fixed $\kappa>0$. In fact the ratio $\prod_{i\in S}(1+\delta_i)/(1+\epsilon r/d_y)$ is at most $(1+2cr/d_y)/(1+\epsilon r/d_y)$ for $c\le1$. As $t_y>0$ on $U$, one has $m_y\ge1$ there. Summing $t_y$ counts every nonpure word exactly once. Thus the loss from $s|\mathcal I|$ is at least $\kappa\sum_{y\in U}1/d_y$.

For uniform $Z$ on nonempty $U$, the entropy chain rule gives
$$
 (\log R_{\min})\,\mathbb E d_Z
 \le \sum_i H(Z_i\mid Z_{-i})\le\log |U|.
$$
Indeed a full conditional line has entropy $\log R_i$. Jensen's inequality gives loss at least $\kappa |U|/\log_{R_{\min}}|U|\ge\kappa R_{\min}$, since $|U|\ge R_{\min}\ge3$. This proves Theorem 1(1).

For $W=E_{17}\vee(2G)$ the calculated price is 16. But $\alpha(WH)\ge2\cdot63>17\cdot7$, contradicting even the one-use product inequality required at the endpoint pricing $H$ at seven. Both endpoints can fail at once, for example for the disjoint sum of this $W$ and $E_{17}\vee(2H)$, since each summand admits at least the baseline product with either test, and one of the two contributes a strict surplus for each test.


## Constructing codes by partial sign patterns

A sign pattern specifies signs on a subset of coordinates. Two patterns conflict if they require opposite signs at some common specified coordinate. For a single fixed auxiliary monomial of price $h$ and imbalance $d$, any family of pairwise conflicting patterns of sum $-d$ gives, in the repeated problem, a code of size divided by $R^n$ equal to
$$
 h\sum_{\text{patterns}} 2^{-r}(1+\delta)^r
                 \frac{\alpha(F^r)}{\lambda^r}. \tag{6}
$$
In each specified position take all summand labels of the indicated sign. Pair all $G$ and $H$ factors, including the monomial, using 63 diagonal words per pair. Use a maximum $F^r$ code and arbitrary pure letters in the other positions. The product of the prices on a pair is 63 and either sign gives total price 504 over its labels. Different patterns conflict and different labels of a given pattern distinguish within a disjoint union. This proves (6). We may add contributions of different monomials in a disjoint sum without imposing conflicts across them. We may also choose among joined sides separately for each pattern provided all different patterns conflict.

For Theorem 1(2), fix a monomial and stop fair signs on the first visit to $-d$ at or after $t_0$, discarding failures after $l=\lceil\sqrt{t_0L}\rceil$ steps. The successful prefixes conflict. The failure probability is $O((\sqrt{t_0}+|d|+1)/\sqrt{l-t_0})=o(1)$. Indeed conditional on the initial sum at $t_0$ the reflection principle bounds the chance of avoiding a target at distance $b$ for $k$ more steps by $(2b+1)\max_x\Pr(S_k=x)=O((b+1)/\sqrt{k})$, where $S_k$ is the sum of $k$ independent fair signs. The reflection bound follows by reflecting paths after the first hit and subtracting the reflected tails from the full law. The maximal atom estimate is the central binomial bound, and $\mathbb E|S_{t_0}|\le\sqrt{t_0}$. Using (6) independently on every monomial gives relative size at least $(1-o(1))p>s$ at length $l$. Fill the remaining positions with pure words.

For $F=E_M$ the last ratio in (6) equals one. To obtain the unassisted upper estimate on delay, stop at the first zero in $[\lceil n/2\rceil,n]$. This event has probability bounded below by a positive constant. The expected number of zeros in this interval is $\Omega(\sqrt n)$ by the central binomial estimate, and given the first such zero the expected number from then on is $O(\sqrt n)$ by independence of future signs. Thus for $n=\lceil C/\delta\rceil$ with $C$ sufficiently large, (6) at the constant monomial gives a strict gain. The same code works with the pure auxiliary. The single-branch lower delay in Theorem 2 follows from Theorem 1. To check the stated capacity, the fair version of (3) with trivial auxiliary and $B\ge1$, summed over pure words, bounds the code size by $(1008M)^n$. Keeping just balanced full sign strings for even $n$ gives at least a constant times $(1008M)^n/\sqrt n$. Finally $\alpha(MY)=889M$ proves the one-use claim.

For $W_m$ and $n<m$, the only possible zero total imbalance occurs for a pure auxiliary and $D=0$. Apply (4) with $\beta=0$ and the small angle used for (5), so the inequality holds for these lengths. For sufficiently small $\delta$ no strict improvement is possible there. At $m=1$ use the two single signs, at $m=2$ use all full sign strings, and at $m=3$ use
$$
 +++,\quad ---,\quad +-* ,\quad *+-,\quad -*+ ,
$$
where $*$ denotes an unspecified coordinate. These are disjoint cylinders covering all sign strings. Every pattern has sum $0$ or $\pm m$. Choose the branch with the cancelling imbalance, whose total price is $s$. Formula (6) gives a strict gain since all $r$ are positive and the sum of $2^{-r}$ is one. The three-coordinate construction uses no common first coordinate.

For $m\ge4$, take $\beta=0$ and a fixed $\theta\in(0,\pi/2)$ with
$$
 \cos(m\theta)>(\cos\theta)^m.
$$
For $m=4$ choose $\theta$ close to $\pi/2$, and for $m\ge5$ take $2\pi/m$. In (4) use $\rho=a(\cos\theta)^n$ with $a>0$ small enough as above. At $r>0$ the factor $(\sec\theta)^r\cos(D\theta)$ is uniformly greater than one for $D=0$, and for $D=\pm m$ because then $r\ge m$. All other noncancelled patterns have the fixed slack from $B$. Consequently (3) holds with every nonempty-pattern coefficient replaced by $1+b(\cos\theta)^n$ for some $b>0$, and all other coefficients replaced by one. Summing over erased pure words rules out improvement if
$$
 (1+\delta)^n\le 1+b(\cos\theta)^n.
$$
In particular
$$
 \liminf_{\delta\downarrow0}
 \frac{n_*(W_m)}{\log(1/\delta)}\ge\frac1{-\log\cos\theta}.
$$

For the upper bound, after the first step stop on hitting $0,m,-m$. Failure after $n$ steps is at most $C_m\cos(\pi/m)^{n-1}$. On the positive half the killed walk on $1,\ldots,m-1$ has positive eigenfunction $\sin(\pi j/m)$ with eigenvalue $\cos(\pi/m)$ by addition of sines. Bounding the constant one by a multiple of this function proves the estimate and reflection covers the other half. Use the cancelling branch on every successful prefix. Formula (6) gives relative size at least $s(1+\delta)(1-C_m\cos(\pi/m)^{n-1})$. This proves
$$
 \limsup_{\delta\downarrow0}
 \frac{n_*(W_m)}{\log(1/\delta)}\le\frac1{-\log\cos(\pi/m)}.
$$
No equality of these two constants is asserted.

## Application to the question in §23.2

We spell out the dependence on the preprint. In [Ganz, §§14, 15, 22–23](https://hexagonmath.org/pdf/2612.02558v1), Lemma 14.1 and the endpoint certificates for the grid factors give (1), exactly the mixed-product input used there in §15.3. Theorem 14.2 gives an error bounded by $Ce^{-ct/\lambda}$ for $t\ge\lambda$ in the second hypothesis. The construction of §22.1 has $R_0=1008M$ proportional to $N$, $\lambda_h=M+h/K$, $1\le h\le\sqrt K$, $\delta_h=h/(KM)$ and a horizon $L$ growing faster than any power of $N$ with $L\le K^{1/4}$. Thus one can take $t_0=\lceil M^2\rceil$. In particular $L\max_h\delta_h\to0$. These inputs suffice without any claims about the minimal possible graph order or field of the capacity.

The graphs used there also admit a comparison factor $E_{R_0}$, disjoint padding by $R-R_0$ isolated letters and universal vertices. Partition a code by positions and values of disjoint padding letters, and by values at comparison positions. The individual pure maxima sum to $sR^n$. A nonpure word in any part has the established loss at least $\kappa R_0$. Universal letters can be replaced individually by any old letter without losing any distinction. If the word has only a universal letter outside the enlarged pure region, replace that occurrence by all $R$ pure letters simultaneously and other universal occurrences by fixed pure letters. This increases size by $R-1$, so again the original loss was linear. Conversely, for a strict gain on the unpadded join, use that gain in the part with no padding, and pure maxima elsewhere. All parts using different padding patterns distinguish. This verifies both directions of the criterion under the stated construction. The estimates about the arithmetic factors in this application are imported from the cited preprint. The elementary examples with $F=E_M$ and the two-branch transition are independent of those estimates.

The endpoint example originates in [G. Mergen](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html), *Quantitative water-filling bounds, projective antiflag graphs, and low-threshold superadditivity of Shannon capacity* (2026), as credited by Ganz. The basic partial-word inequality, use of random summand labels, unshifted characteristic-function tilt (§13.3), entropy estimate and coding by a return are from Ganz. The shifted probability law, auxiliary criterion and two-branch comparison here use those ingredients.

