# Arithmetic of capacity with finitely many possible channel states

Fix nonempty finite input and state sets $X,S$. In state $s$ the receiver sees a known deterministic function $f_s:X\to Y_s$. The sender does not know the state, which stays fixed throughout transmission. A code is a set of words whose images are distinct in every state. Write $M_n$ for the maximum size at length $n$ and $C=\lim M_n^{1/n}$, in multiplicative units. Concatenation gives the limit. A more general state can have any confusability graph $G_s$ on $X$. Two words must have a distinct nonadjacent pair of letters somewhere for each $G_s$, with positions allowed to depend on $s$.

We prove an algebraicity criterion for any finite number of deterministic states, and more generally for perfect confusability graphs. It uses real Schanuel. In one family with $r$ states, **all $2^r-r-1$ capacities of subfamilies of size at least two are simultaneously algebraically independent** under this hypothesis. Every one of those subfamilies has exactly the same one-use conflict graph. Without Schanuel we obtain simultaneous transcendence for a suitable choice of multiplicities, and can hide transcendental excesses behind identical initial optimal codes.

The number-theoretic hypothesis is the real case of OpenAI, *Schanuel's conjecture*, December 11, 2026 edition. For every rationally linearly independent tuple of real numbers, the field generated over $\mathbb Q$ by its entries and their exponentials has transcendence degree at least the length of the tuple. We indicate each dependence. Logs are natural.

## 1. Deterministic states

For an input law $p$ let $q_s$ be the output law and $H(q)=-\sum_j q_j\log q_j$, with $0\log0=0$. Then

$$
\log C=\max_p\min_s H(q_s).
$$

Indeed, put the uniform law on a code. In each state the output word has entropy $\log M_n$, bounded by the sum of the one-position output entropies. Concavity bounds that sum by $n$ times the output entropy at the average input law.

Conversely take a type $p$ with denominator $n$, meaning that $np_x$ are integers. Use the full set of words with those counts as candidate messages. Every output word of type $q_s$ has the same number of preimages in that set by permutation symmetry. Select messages greedily, each time removing all words agreeing in at least one state with the selected word. If $N_s$ is the number of output words of type $q_s$, each step removes at most $\sum_s 1/N_s$ times the original number of candidates. This gives at least $\min_s N_s/|S|$ messages. The multinomial estimate $\log N_s=nH(q_s)+O(\log(n+1))$ is uniform for the fixed alphabets. Rounding an optimizing law to a type changes each entropy by $O(\log(n+1)/n)$ by the modulus of continuity of $-x\log x$. Thus

$$
0\le n\log C-\log M_n=O(\log(n+1)).
$$

Fix any optimizing law $p$ and restrict attention to its support $T$. A **supporting mixture** consists of positive weights $\eta_s$ summing to one on a nonempty set $I$ of states of minimum output entropy, with

$$
\sum_{s\in I}\eta_s\log(C q_s(f_s(i)))=0\qquad(i\in T).
$$

Such a mixture exists. In directions of the simplex on $T$, the active entropy gradients have zero in their convex hull, since otherwise a common increasing direction would improve the minimum. The resulting weighted log probabilities are constant on $T$, and averaging gives the constant $-\log C$.

**Theorem 1.** Assume real Schanuel. The following are equivalent for any optimizing law and any supporting mixture.

1. $C$ is algebraic.
2. Every positive output probability in each supporting state is algebraic.
3. Every $C q_s(f_s(i))$ for $s\in I$, $i\in T$ is algebraic.

In particular, if one of the supporting distributions has a transcendental entry, every supporting mixture at every optimizer has such an entry. No assertion about a state outside the mixture is required.

The next sections prove the theorem, including the extension beyond deterministic maps.

## 2. A general entropy criterion

For a finite coordinate set, a convex corner $K$ here is a compact convex subset of the nonnegative orthant, closed under coordinatewise decrease within the orthant and containing a strictly positive vector. Suppose each $K_s$ is a convex corner defined by a semialgebraic condition over the real algebraic numbers. Put

$$
h_s(p)=\min_{a\in K_s}-\sum_i p_i\log a_i,\qquad
\log C=\max_p\min_s h_s(p).
$$

Omit zero-weight coordinates, and use infinite cost for $a_i=0$ at a positive weight. The minimum can equivalently be taken as an infimum over strictly positive $a$ by approximation with convex combinations. Thus $h_s$ is upper semicontinuous and the maximum exists.

At an optimizer restrict all corners to coordinates $T$ in its support by projection. These projections remain semialgebraic by real closed field elimination. Denote the projected corners again by $K_s$. The minimizing $a_s$ is unique there by strict convexity. It varies continuously with $p$ in the relative interior, by compactness and the fact that its coordinates stay bounded away from zero locally. Comparing costs at two nearby minimizers shows the directional derivative of $h_s$ is given by $-\log a_s$. Thus positive weights on some active states again give

$$
\sum_{s\in I}\eta_s\log(Ca_{si})=0\qquad(i\in T).
$$

Call this a supporting mixture. The weighted constant is fixed by averaging over $p$ as before.

**Theorem 2.** Under real Schanuel, $C$ is algebraic if and only if every $Ca_{si}$ in a supporting mixture is algebraic. The algebraicity of $a_{si}$ alone is insufficient in this generality. For deterministic states take $K_s$ to consist of vectors dominated by $(q(f_s(i)))_{i\in X}$ for an arbitrary probability vector $q$ on $Y_s$. The minimizing coordinates are the actual output probabilities, by the entropy inequality $\sum q_j\log(q_j/u_j)\ge0$ for probability vectors $q,u$. Section 4 establishes the additional equivalence for deterministic states.

**An unconditional case.** If a supporting mixture has rational weights then $C$ is algebraic without Schanuel. Indeed on the projected corners,

$$
C=\min_{a_s\in K_s,\ s\in I}\ \max_{i\in T}\prod_{s\in I}a_{si}^{-\eta_s}.
$$

The supporting mixture attains equality. For the opposite inequality average the log objective over $p$ and use the separate minima defining $h_s$. With rational weights the displayed optimization is semialgebraic over the real algebraic numbers, so its attained minimum is algebraic.

## 3. Proof of Theorem 2

Write $b_{si}=p_i/a_{si}$. The first-order condition for $a_s$ gives

$$
b_s\cdot a_s=1,\qquad b_s\cdot a'\le1\quad(a'\in K_s).
$$

Define the polar in the nonnegative orthant by $K_s^*=\{b\ge0:b\cdot a'\le1\text{ for all }a'\in K_s\}$. It is semialgebraic over the real algebraic numbers.

### Algebraic capacity forces algebraic coordinates

Assume $C$ algebraic. Write

$$
y_s=\log(Ca_s)=B_s z
$$

coordinatewise, with a common rationally independent tuple $z$ of length $k$ and integer matrices $B_s$, by choosing a basis of the rational span of all entries and clearing denominators. The stacked matrix has full column rank. The case $k=0$ is immediate. We have

$$
p\cdot y_s=0,\qquad \sum_s\eta_s y_s=0 .
$$

Here and below sums over states run over $I$. Work over the real field generated by $z,e^z,C,p,\eta,a_s,b_s$ and the real algebraic numbers. Consider all real-valued field derivations $\partial$ killing the real algebraic numbers. For each, put

$$
v=\partial z,\qquad u_j=\frac{\partial(e^{z_j})}{e^{z_j}} .
$$

These derivatives are algebraic derivations, with no exponential chain rule imposed. In particular the two vectors can differ. The pairs $(v,u)$ form a real vector space of dimension at least $k$. In fact Schanuel gives at least $k$ algebraically independent coordinates among $z,e^z$. Extend a transcendence basis selected there to one of the full field. The corresponding coordinate derivatives extend through the algebraic extension by differentiating separable minimal polynomials. Their images in the chosen coordinates remain independent.

We record the tangent inequalities used below. For every such derivative,

$$
b_s\cdot\partial a_s=0,\qquad
(\partial b_s)\cdot(\partial a_s)\ge0 .
$$

Indeed the pair $(a_s,b_s)$ stays infinitesimally in the semialgebraic incidence set $a\in K_s,\ b\in K_s^*,\ b\cdot a=1$. To see this precisely, vary a transcendence basis of the field along a small real line with the prescribed velocities. A primitive element of the remaining finite separable extension varies along the local simple-root branch of its polynomial. All field coordinates in the finite list are rational expressions in these elements and vary differentiably with the given derivatives. Polynomial identities over the real algebraic numbers in that list persist by reduction modulo the minimal polynomial and clearing denominators. Nonzero signs persist by continuity. Hence the semialgebraic membership conditions persist on a small two-sided interval. With initial vectors $a,b$ and nearby pair $a',b'$, we have $b\cdot(a'-a)\le0$ and $(b'-b)\cdot(a'-a)\ge0$ by the two support inequalities. Differentiate the first and divide the second by the squared parameter change to obtain the assertions.

Because $Ca_s$ is a vector of monomials in $e^z$ and $C$ is algebraic,

$$
\partial a_{si}=a_{si}(B_su)_i .
$$

Consequently $p\cdot B_su=0$ for each $s$. Differentiating $p\cdot y_s=0$ and averaging with the weights gives $g\cdot v=0$, where

$$
g=\sum_s\eta_s B_s^{\mathsf T}p .
$$

Also $g\cdot u=0$. Let $V$ be the space of possible $v$, and $U$ the space of $u$ with $(0,u)$ possible. By the dimension bound, $\dim U+\dim V\ge k$.

We claim $U\cap V=\{0\}$. Choose a derivative $\partial$ giving $(0,u)$ and a second derivative giving first coordinate $u$. The first gives $(\partial p)\cdot y_s=0$ for all $s$. Apply the second to $\sum_s\eta_s y_s=0$ and pair with $\partial p$. The terms from differentiating the weights disappear. Thus

$$
0=\sum_s\eta_s(\partial p)\cdot B_su .
$$

But $p_i=b_{si}a_{si}$ for every $s$, so

$$
(\partial p)\cdot B_su
=\sum_i p_i(B_su)_i^2+(\partial b_s)\cdot(\partial a_s)
\ge\sum_i p_i(B_su)_i^2.
$$

Positivity of all weights and full column rank give $u=0$. It follows that $U+V=\mathbb R^k$, and since $g$ annihilates both, $g=0$.

Now consider the objective

$$
\Phi(w)=\max_{s\in I,\ b\in K_s^*} b\cdot\exp(B_s w).
$$

At $w=z$ its value is $C$. It dominates $\sum_s\eta_s b_s\cdot\exp(B_s w)$, which equals $C$ there and has gradient $Cg=0$ there. The latter function has everywhere positive definite Hessian by full column rank and positivity. Thus $z$ uniquely minimizes $\Phi$. In coordinates $x=e^w$ the optimization is semialgebraic over the real algebraic numbers because all exponents are integral. The unique positive optimizer has algebraic coordinates by real closed field elimination. Hence $Ca_s$ and $a_s$ have algebraic coordinates.

### Algebraic scaled coordinates suffice

If all $Ca_{si}$ are algebraic then for any supporting state $s$ we have

$$
C=\max_{b\in K_s^*} b\cdot(Ca_s)
$$

by the support inequalities and attainment at $b_s$. This maximum is algebraic by real closed field elimination, without Schanuel. This proves Theorem 2.

## 4. Recovering the deterministic criterion

It remains to prove that algebraic supporting output probabilities suffice in Theorem 1. Take $a_{si}=q_s(f_s(i))$ and suppose these entries algebraic. Choose a rational basis $z$ of the span of their log coordinates. These basis elements are logs of positive algebraic numbers, so Schanuel makes them algebraically independent. For any $i_0\in T$ the equations

$$
\sum_s t_s=1,\qquad
\sum_s t_s(\log a_{si}-\log a_{si_0})=0\quad(i\in T)
$$

have a solution $\eta$. Their coefficients are rational linear forms in $z$ or rational constants. Gaussian elimination therefore gives a solution over $\mathbb Q(z)$, with no positivity requirement. Averaging with $p$ shows **every** such solution satisfies $-\sum_s t_s\log a_{si_0}=\log C$. Hence $\log C\in\mathbb Q(z)$.

For any supporting state we also have $\log C=-\sum_j q_{sj}\log q_{sj}$, omitting zeros. This is a linear form in $z$ with algebraic coefficients. Such a form lying in $\mathbb Q(z)$ has rational coefficients. Indeed clear the denominator, use algebraic independence and compare coefficients in a rational basis of a number field containing all coefficients, starting with one. Therefore $C$ is a product of rational powers of positive algebraic numbers. The empty basis gives $C=1$. This completes Theorem 1.

One consequence is an equivalent criterion in terms of adjacent positions in the output laws. Under real Schanuel, $C$ is algebraic precisely when in every supporting state the ratios of successive positive probabilities in an arbitrary ordering are algebraic. Normalization recovers all entries from those ratios.

## 5. The extension to perfect confusability graphs

For each state $s$ suppose $G_s$ is perfect. Take $K_s$ to be the convex hull of incidence vectors of cliques in $G_s$, including the empty clique. The capacity in Theorem 2 equals the common-code capacity.

Here we use the [Gargano–Körner–Vaccaro theorem on families, quoted as Theorem 2.1 by Korándi](https://korandi.org/docs/rainbowsat2.pdf#page=2). Apply it to the complements of our confusability graphs, since that paper puts an edge at a distinguishable pair. It gives the maximum over input laws of the minimum of the separate log capacities within the given type. The type convention allows arbitrarily small empirical deviations. We supply the perfect-graph evaluation of each separate rate.

Fix one graph $G$ and input law $p$, projecting to its support. Let $a$ minimize the entropy cost over the clique corner and $b_i=p_i/a_i$. For the upper bound, draw independent random cliques with incidence probabilities $a_i$. At most one codeword lies in their Cartesian product, giving $\sum_w\prod_j a_{w_j}\le1$. To treat approximate types with letters outside the support use the corresponding clique distribution in the original graph, mixed with an arbitrarily small positive proportion of a distribution giving all letters positive probabilities. Take the type tolerance to zero and then the mixing proportion to zero. This yields the log upper bound $-\sum_i p_i\log a_i$.

By the [stable set polytope characterization of perfect graphs](https://web.math.princeton.edu/~pds/papers/perfectprogress/paper.pdf), $b$ is a convex combination of incidence vectors of independent sets $D$ of the induced support graph, since $\sum_{i\in Q} b_i\le1$ on every clique $Q$. Write the mixture weights as $\lambda_D$. Each used $D$ has $\sum_{i\in D}a_i=1$ since $a$ comes from cliques and $a\cdot b=1$. Allocate a proportion approaching $\lambda_D$ of the positions to each such $D$. In those positions use every word with frequencies approaching $(a_i)_{i\in D}$. This is an independent code. The aggregate frequencies approach $a_i b_i=p_i$. Its rate by multinomial estimates approaches $-\sum_i p_i\log a_i$, as desired.

This also gives a single-graph use of Theorem 2. For any ordinary graph whose within-type log capacity is the lower envelope of finitely many of the semialgebraic corner entropies of Section 2, the same arithmetic test applies by taking the maximum over types. The unrestricted rate is this maximum, since there are polynomially many types at each length and any sequence of types has a convergent subsequence. Such a representation has not been established here for arbitrary graphs.

## 6. Two systems on the same alphabet

Fix $r\ge2$ and distinct primes $a_1,\ldots,a_r$ in $[x,2x]$, with $x$ sufficiently large in terms of $r$. Such choices exist by the prime number theorem. Tag $j$ contains $a_j$ input letters. We describe two fixed families. For a subset $S$ of states of size at least two, put

$$
z_j=\log a_j,\qquad R_S=\sum_{j\in S}\frac1{z_j},\qquad
\beta_S=1/R_S,\qquad p_{Sj}=\beta_S/z_j\quad(j\in S).
$$

### Perfect graphs with a single independent tag

In state $j$ only two different letters of tag $j$ distinguish each other. This is a perfect confusability graph consisting of an independent set joined to a clique. The one-use union of conflicts for any such $S$ is complete. The common capacity is

$$
J_S=\exp(\beta_S).
$$

In fact each code satisfies $\sum_w a_j^{-n_j(w)}\le1$, where $n_j(w)$ counts positions of tag $j$. Independently choose one uniform letter from tag $j$ and every letter from other tags at each position. At most one codeword survives. Weighted Hölder with weights $p_{Sj}$ gives $M_n e^{-n\beta_S}\le1$, using $\sum_{j\in S} n_j(w)\le n$. Conversely fix a tag pattern with counts approaching the proportions $p_{Sj}$. For each tag independently encode the same message in the indicated slots, giving $\min_{j\in S} a_j^{n_j}$ messages and attaining the limiting rate.

Use the optimizing law with tag proportions $p_{Sj}$ and uniform conditional letters, as in the lower bound. In each supporting state $j$ the entropy-minimizing clique vector takes value $1/a_j$ on tag $j$ and one elsewhere on the support. The weights $p_{Sj}$ give the supporting mixture. Thus even rational clique vectors may occur with transcendental $J_S$, as the theorem below shows under Schanuel.

### Deterministic maps revealing the tag

In state $j$ the output always gives the tag, and also gives the letter within tag $j$. The one-use union of conflicts for every such $S$ is the same disjoint union of $r$ cliques. Its ordinary graph capacity is $r$ by the clique cover and one representative per tag.

Allow $m_i$ copies of tag $i$, with the copy label always visible. Write $D_S(m)$ for the deterministic common capacity. Then

$$
D_S(m)=\sum_{i\notin S}m_i+
\exp(\beta_S+H(p_S))\prod_{j\in S}m_j^{p_{Sj}}
\tag{1}
$$

when the positive multiplicities are sufficiently close to equal in ratio. To see this, with $u$ the distribution of tags and copy labels, the best output entropy for state $j$ is $H(u)+u_j^{\rm tot} z_j$, achieved in every state at once by uniform letters within each tag. Here $u_j^{\rm tot}$ sums over copies. Group the active tags into one part of mass $w$. Within this part let $v_j$ be their conditional distribution and use uniform copies. The active conditional log capacity is

$$
\max_v\left[H(v)+\sum_{j\in S}v_j\log m_j+\min_{j\in S}v_j z_j\right].
$$

Its optimum is $p_S$ for the stated ratios. Indeed choose $\eta_j$ with $\sum\eta_j=1$ and $\eta_j z_j=\log p_{Sj}-\log m_j+c$ for a common $c$. For equal multiplicities the spread of the values on the right is at most $\log(\log(2x)/\log x)$, and their weighted mean with weights $p_{Sj}$ is $\beta_S\ge(\log x)/r$. Hence they are all strictly positive for large $x$, and remain so in an open neighborhood of equal ratios. Replacing the minimum by the weighted average with weights $\eta_j$ gives a concave upper bound stationary at $p_S$, with equality there. This proves the active formula. The remaining labels give a noiseless choice among the inactive copies. Maximizing over the group mass $w$ gives (1), by the identity $\max_w [H(w,1-w)+w\log L+(1-w)\log B]=\log(L+B)$ for $L,B>0$. With no inactive copy use $w=1$.

## 7. Joint algebraic independence

**Theorem 3.** Assume real Schanuel. The $2(2^r-r-1)$ numbers

$$
J_S,\quad D_S(\mathbf1),\qquad |S|\ge2
$$

are jointly algebraically independent, even over the field generated by all algebraic numbers and all logarithms of positive algebraic numbers.

**Proof.** It suffices to include any finite list of extra logarithms. Extend the $z_j$ to a basis $Z$ of their joint rational span with those logarithms. The $z_j$ are rationally linearly independent by prime factorization. The tuple $Z$ is algebraically independent by Schanuel. Put

$$
P_S=\sum_{j\in S}\prod_{i\in S\setminus\{j\}}z_i,\qquad
R_S=\frac{P_S}{\prod_{i\in S}z_i}.
$$

The $P_S$ are distinct nonassociate irreducible polynomials, coprime to all the variables. Indeed choose $j\in S$. As a linear polynomial in $z_j$, its constant term is the product of all other variables in $S$, and its leading coefficient is divisible by none of those variables. Apply the primitive polynomial lemma. The sets of occurring variables distinguish the polynomials.

The numbers

$$
E_i=\log z_i,\qquad F_S=\log R_S
$$

are rationally linearly independent modulo the span of $Z$. Exponentiate a proposed relation with integer coefficients. A product of powers of $z_i,R_S$ would be algebraic. Algebraic independence forces this to be a constant rational function, impossible by the distinct factors $P_S$ and then the factors $z_i$, except for the trivial product. The exponentials of $E_i,F_S$ belong to $\mathbb Q(Z)$, so Schanuel makes the entire tuple $Z,E,F$ algebraically independent.

Set

$$
L_S=\log(D_S(\mathbf1)-(r-|S|))
=\beta_S+F_S+\sum_{j\in S}p_{Sj}E_j.
$$

We claim that $\beta_S,L_S$ are rationally linearly independent modulo the span of $Z,E,F$. Suppose $\sum_S b_S L_S+\sum_S c_S\beta_S$ belongs to that span. Compare the coefficients of $E_j$ over the field of rational functions in $Z$. For each $j$ we have $\sum_{S\ni j} b_S p_{Sj}\in\mathbb Q$. Each $p_{Sj}$ has denominator $P_S$ and numerator a monomial coprime to it. Clearing denominators and reducing modulo $P_S$ forces $b_S=0$ for each $S$ containing $j$. Vary $j$ to remove all such terms. Then $\sum c_S\beta_S$ is a rational linear form in $Z$. Each $\beta_S$ again has denominator $P_S$ and numerator coprime to it, forcing every $c_S=0$.

Apply Schanuel to $Z,E,F$ together with the $\beta_S,L_S$. All the numbers themselves and the exponentials of the first three groups already lie in $\overline{\mathbb Q}(Z,E,F)$. Thus the exponentials of the last two groups must be algebraically independent over this field. Restoring the integer shifts in (1) proves the result. $\square$

## 8. Simultaneous transcendence without Schanuel

**Theorem 4.** For every $r\ge2$ there is a finite family of $r$ deterministic states such that every subfamily of size at least two has transcendental capacity. The capacities of those subfamilies can be taken pairwise distinct. They all have exactly the same one-use union of conflicts.

**Proof.** Vary the multiplicity vector in (1). First choose rational weights in a small product box around $\mathbf1$ where (1) applies to every $S$ under consideration. Rational weights mean that a common denominator will be cleared at the end. All formulas are homogeneous of degree one.

For each $S$ choose an index $j\in S$ with $p_{Sj}$ irrational. Such an index exists because the ratio of two of its entries is a ratio of logarithms of distinct primes. For each coordinate choose a list of $N$ multiplicatively independent positive rationals near one, for instance $(l+1)/l$ with primes $l$ successively larger than all preceding numerators and denominators. Independence follows by inspecting the largest prime in a relation.

Hold all coordinates except $j$ fixed. Along this line the capacity has form $B+L m_j^{p_{Sj}}$, with $B$ rational and $L>0$ fixed. At most three choices can give algebraic values. Otherwise subtract $B$, then divide three of the resulting values by a fourth. The three ratios of weights are multiplicatively independent, yet their powers to the same irrational exponent would all be algebraic. This contradicts the [six exponentials theorem](https://mathworld.wolfram.com/SixExponentialsTheorem.html) applied to one and that exponent, and to the three logarithms of ratios. Thus at most $3N^{r-1}$ points of the grid are bad for this $S$.

For a pair of different subfamilies choose a coordinate in the symmetric difference. On varying that coordinate one formula is strictly concave with exponent strictly between zero and one, and the other is affine. They agree in at most two places. Thus at most $2N^{r-1}$ points give equality for each fixed pair. The total excluded count is less than $N^r$ for sufficiently large $N$. Clear denominators of any remaining point. This multiplies all capacities by the same positive integer.

The one-use conflict graph for every subfamily of size at least two consists of one clique per tag copy. Indeed any two letters in the same tag copy are confused by some state of that subfamily, and distinct copies are always distinguished. The ordinary capacity of this graph is the integer number of copies. $\square$

Theorems 3 and 4 concern fixed states. In an ordinary strong power of the union of conflicts, a confusable pair can use different states at different positions. Consequently these constructions do not by themselves supply an ordinary finite graph of transcendental Shannon capacity.

## 9. Identical one-use conflicts and arbitrarily many identical optimum codes

**Theorem 5.** Fix an integer $L\ge1$ and any nonempty finite list of nonempty open intervals $U_i\subset(0,\infty)$. For every sufficiently large integer $n$ there are two-state families of perfect confusability graphs on a common alphabet with all of the following properties.

* The one-use union of conflicts is identical in every family. Its ordinary graph capacity is $n$.
* The unique optimum common code at every length $j\le L$ is $I^j$, with the very same $n$-letter set $I$ for every family.
* Family $i$ has capacity $n+\delta_i$ with $\delta_i\in U_i$ transcendental.

Under real Schanuel the capacities can be required to be algebraically independent. The alphabet size is $n+O(1)$ where the constant may depend on the intervals and $L$.

**Proof.** Start for each $i$ with a deterministic two-state example $X_i$ of transcendental capacity $\lambda_i$ from Theorem 4. We can use the same example repeatedly without Schanuel. Under Schanuel take separate two-element subsets from Theorem 3, restricting the deterministic system to each pair of states on the full original alphabet. The resulting $\lambda_i$ are algebraically independent. In either case let $k_i$ be the number of cliques in the disjoint union describing the one-use conflict graph of $X_i$. We have $\lambda_i>k_i$ since every code for the ordinary graph is a common code and equality is impossible.

For a family $X$ of capacity $\lambda$, allow words with wildcards which cannot distinguish any pair in any state. Require every pair to be distinguished in every state at a position specified in both words. Let $r(w)$ count the specified positions in $w$. Any such collection of length $j$ satisfies

$$
\sum_w \lambda^{-r(w)}\le1 .
$$

Indeed for any $0<t<\lambda$ there is $b_t>0$ with $M_k(X)\ge b_t t^k$ for every $k\ge0$, by convergence of roots. Concatenate $h$ words, then fill their wildcard positions jointly with a maximum common code. Different outer words stay distinguished in every state. The resulting size is at least $b_t(t^j\sum_w t^{-r(w)})^h$ and at most $\lambda^{jh}$ by repetition of a fixed block. Take roots and send $t$ to $\lambda$. If $\lambda$ is transcendental, the collection nonempty and every word has $r(w)>0$, equality would give a nonzero integer polynomial equation for $\lambda$. Thus by finiteness for each $X_i$ we may take $k_i<s_i<\lambda_i$ so that the strict bound still holds at $s_i$ for all these collections through length $L$.

Choose positive integers $m_i,R_i$ with $s_i<R_i/m_i<\lambda_i$ and $\delta_i=m_i\lambda_i-R_i\in U_i$. For this choose a subinterval between consecutive integers in $U_i$ and use the density of fractional parts of positive multiples of an irrational among arbitrarily large indices. This density follows by pigeonholing multiples to obtain arbitrarily small nonzero steps modulo one, then repeating a step from any starting index.

Write $mX$ for $m$ disjoint copies in each state. Let $E_R$ denote an independent set of size $R$. Construct module $i$ by joining $E_{R_i}$ completely to $m_iX_i$ in both states. Its **active** version has capacity $m_i\lambda_i$ and unique maximum common code $E_{R_i}^j$ through length $L$, writing a set also for its alphabet. To prove this, temporarily omit subscripts and fix a word $y$ over $E_R$. Keep codewords agreeing with $y$ wherever they use $E_R$, and erase those positions to wildcards. The result is injective and gives a partial common code on $mX$ since the complete join prevents a distinction across sides. Choose independent uniform copy labels at each position. Retain the partial words matching these labels wherever specified and remove labels. They now form a partial common code on $X$. Averaging its inequality gives the partial bound at $m\lambda$ on $mX$. For lengths through $L$ it gives strictness at $R>ms$ if the projected collection is nonempty without an all-wildcard word, since a nonempty selection has positive probability. A projected all-wildcard word excludes any other word.

Sum the inequalities over $y$. Each original word occurs for $R^{r(w)}$ choices. Thus $\sum_w(R/(m\lambda))^{r(w)}\le R^j$, bounding the size by $(m\lambda)^j$. Using just $mX$ attains the asymptotic rate, by arbitrary copy labels and a code on $X$. Through length $L$ the same sum using $R$ instead gives size strictly below $R^j$ if any word uses the $mX$ side.

The **inactive** version takes the union of the active conflict graphs as both states. This preserves the one-use union. Its capacity is $R$ with unique optimum $E_R^j$ at every length. Indeed the side opposite $E_R$ is a disjoint union of $mk<R$ cliques, so the same partial word argument applies with capacity $mk$ and strictness at $R$ for all lengths. More generally any code in a product of one inactive module with any other family $Y$ on the same states has size at most $R M_1(Y)$. Cover the module by $R$ cliques, attaching each of the opposite cliques to a separate independent letter. Within each covering clique the projection to $Y$ is injective and must be a common code. The bound is attained by the independent side.

Use the disjoint union of all modules, together with $n-\sum_i R_i$ isolated letters, for $n$ sufficiently large. In family $i$ activate only module $i$. Every state graph is perfect because cliques, independent sets and their disjoint unions and complete joins are perfect, as follows by the corresponding maximum and sum rules for clique and chromatic numbers on induced subgraphs. The aggregate conflict graph is the all-inactive graph. Its ordinary capacity is $n$ by the clique cover and the independent letters.

For family $i$, group the isolated letters and all inactive modules together as a graph $Y$ with the same conflicts in both states. It has independence number and clique cover number $n-R_i$ and unique maximum codes at every length by expanding disjoint-component patterns and using the inactive module property. In each power split by the positions using $Y$. With $a$ active positions and $b$ others, the maximum size is $(n-R_i)^b M_a$ where $M_a$ refers to the active module. This follows by the clique cover and a Cartesian product of codes. For total length at most $L$, equality forces the active projection in each covering clique of $Y^b$ to be the unique pure active code. Then for each fixed active word the $Y$-words must form its unique maximum code. This proves uniqueness in every pattern and hence overall. Summing sizes and using $b_t t^a\le M_a\le(m_i\lambda_i)^a$ for $0<t<m_i\lambda_i$ gives capacity $n-R_i+m_i\lambda_i$. Each change from $\lambda_i$ is an invertible rational affine change, preserving the asserted transcendence or algebraic independence. $\square$
