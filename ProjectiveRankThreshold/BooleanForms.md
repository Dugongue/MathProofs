# The same Boolean forms in odd characteristic admit linear-scale avoidance

Consider the $N=2^n-1$ nonempty subset sums
$$
                   L_s(X)=\sum_{i=1}^n s_i X_i,\qquad
                   s\in\{0,1\}^n\setminus\{0\}.
$$
Their density, the maximum cardinality of a sublist divided by its rank, is $r=N/n$ over **every** field. A subspace of dimension $j$ injects under projection onto some $j$ coordinates and so contains at most $2^j-1$ nonzero Boolean vectors. Use that $(2^j-1)/j$ increases with $j$ and take the whole list for equality.

In characteristic two this family rules out a uniform field-size threshold linear in $r$, as shown in [Sharp characteristic bounds](../ProjectiveGradedInjectivity/SharpCharacteristic.md). Here is a contrast for the **identical coefficient array**.

**Theorem.** Take $X$ uniform on $\mathbb F_Q^n$ for any odd prime power $Q$, or Haar uniform on $\mathbb T^n$ for $\mathbb T=\mathbb R/\mathbb Z$. For each nonempty subset choose any measurable forbidden set $B_s$ of normalized size
$$
                       p_s\le \frac{1}{10^4 r}.
$$
Then some $X$ avoids every forbidden value simultaneously. In fact, for $n\ge100$,
$$
 \left|\Pr\{\forall s,\ L_s(X)\notin B_s\}
              -\prod_s(1-p_s)\right|\le e^{-n/100}.
 \tag{1}
$$
Since the product is at least $\exp(-n/5000)$, this gives exponentially small relative error as well.

The same absolute bound holds for **total variation** between the entire random set of failed tests and independent Bernoulli failures with the corresponding means. This concerns avoidance, leaving the general injectivity question for prime fields in [Jafari, §11](https://hexagonmath.org/pdf/2612.04439) open. The extra fact used beyond rank density is that a short independent random sample almost never spans an additional label.

## 1. A finite comparison lemma

Let $E$ be a finite list of nonzero vectors over a field. Let $S\subseteq E$ be a random subset having the property
$$
      \Pr(I\subseteq S)=p_I:=\prod_{s\in I}p_s
           \quad\text{whenever }I\text{ is linearly independent}.
$$
Labels are distinct indices even if some vectors coincide. Call $I$ closed if its span contains no label outside $I$. For each $j$ put
$$
 b_j=\sum_{\substack{|I|=j,\ I\text{ independent}\\ I\text{ not closed}}}p_I,\qquad
 \Lambda=\sum_s p_s .
$$
Write $S_0$ for the independent Bernoulli model on the same labels. Then for every integer $k\ge1$,
$$
 d_{\rm TV}(S,S_0)\le 2\left(
      \sum_{j=1}^{k}3^j b_j+
          \frac{(3\Lambda)^k}{k!}\right). \tag{2}
$$

Indeed, for an arbitrary indicator $f$ on subsets let
$$
 c_I=\sum_{J\subseteq I}(-1)^{|I|-|J|} f(J).
$$
Then $f(S)=\sum_{I\subseteq S}c_I$ and $|c_I|\le2^{|I|}$, improved to $2^{|I|-1}$ when $I\ne\varnothing$ by counting the signs. Retain only terms indexed by **closed independent** $I$ with $|I|\le k$, giving a sum $T(S)$. By hypothesis the expectations of $T(S)$ and $T(S_0)$ agree.

All subsets of a closed independent set are closed independent. Therefore if $S$ itself is closed independent with $|S|\le k$, then $T(S)=f(S)$. Otherwise extend each retained $I\subseteq S$ by adding elements from $S$ until reaching size $k$ or first losing closed independence. The first loss must give an independent but nonclosed set, because no outside label lies in the span of a closed set. Every retained term is thus contained in a set $J\subseteq S$ of one of the following two types.

* an independent but nonclosed set of size at most $k$,
* an independent set of size $k$.

For each such $J$, the sum of the absolute coefficients over all its subsets is at most $(3^{|J|}+1)/2$. There is at least one such $J$, by starting at the empty set, and every such $J$ is nonempty. Thus even allowing for $|f(S)|\le1$, we have
$$
              |f(S)-T(S)|\le\sum_{J\subseteq S\text{ of either type}}3^{|J|}.
$$
Taking expectations uses only independent subsets. Their total weight at size $k$ is at most $\Lambda^k/k!$. Applying the same bound to $S_0$ proves (2).

## 2. How often does a span contain an extra vertex?

Use a field of characteristic different from two. Draw $j$ independent random rows in $\{0,1\}^n$, meaning each of their $jn$ entries is an independent fair bit. The probability that these rows are linearly independent but their span contains some additional nonzero Boolean vector is at most
$$
                   \binom{n}{j}2^j(3/4)^{n-j}. \tag{3}
$$

Indeed choose a possible set of $j$ pivot columns and expose them. When the minor is invertible the extra vector has at most $2^j$ possible patterns there. Each specifies unique coefficients for its expression in the rows, excluding zero and standard unit vectors. For a coefficient vector with one nonzero entry different from one, the chance of a Boolean result on a fresh column is $1/2$. With two or more nonzero entries, retain two such coefficients $a,b$ and condition on all other bits of that column. The four possible outcomes are $x,x+a,x+b,x+a+b$. At least one fails to be Boolean. If the first three are Boolean then either $x=0$ and $a=b=1$, or $x=1$ and $a=b=-1$, and the fourth fails in either case. The remaining columns are independent, proving (3) by a union bound.

## 3. Application

In the finite-field case take the rank over that field. In the torus case take rank over $\mathbb Q$. The random set of failed labels meets the hypothesis of (2), since independent forms give a surjective linear map in the finite case, and a surjective continuous homomorphism of tori in the other case. Surjectivity there follows by lifting a target to real coordinates and solving the full row rank system over the reals. Normalized Haar measure pushes forward to normalized Haar measure.

For $n<100$ the union bound gives the required existence. For $n\ge100$ take $k=\lfloor n/50\rfloor$ and $M=n/10^4$. Here $\Lambda\le M$. For $1\le j\le k$, sorting the ordered samples of (3) into unordered independent sets gives
$$
 b_j\le\frac{(2^n M/N)^j}{j!}
          \binom n j 2^j(3/4)^{n-j}
      \le \frac{2 M^j}{j!} e^{-n/8}.
$$
Indeed $(2^n/N)^j\le2$ and $(2en/j)^j\le(100e)^{n/50}$. Use $\log(100e)<6$ and $\log(4/3)>1/4$. Substitution in (2) gives
$$
 d_{\rm TV}(S,S_0)\le 4e^{-n/8+3M}+2(3eM/k)^k
                  \le 4e^{-0.12 n}+2e^{-n/50}
                  \le e^{-n/100},
$$
where $k\ge n/100$ and $3e/100<e^{-2}$. Finally $\log(1-p_s)\ge-2p_s$ here, proving the claimed lower bound for the independent passing probability and finishing the proof. $\square$

The characteristic contrast is visible already in (3). In characteristic two the Boolean vectors form a subspace over the prime field, and the sum of any two distinct nonzero Boolean vectors gives another nonzero Boolean vector.
