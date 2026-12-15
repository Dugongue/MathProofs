# How many words does one outside letter cost?

For the [long-delay graphs](LongDelay.md), even **all codes within a linear additive loss of optimum** coincide. We prove an exact second-best size when a code is required to use at least one letter outside the common independent set. The proof combines the weighted partial-code estimate with an entropy bound on subsets of a discrete cube. It works at all the tested lengths, however large.

## 1. The exact loss in a product of joins

Use $J_i=E_R\vee X_i$ from [Returns](Returns.md) with the same $R$ in every position. Let $I$ be the independent side. Use its constants $\epsilon,c$ from (2) and the paragraph after it, shrinking $c$ if needed. Suppose $R$ is sufficiently large and $n\max_i\delta_i\le c$.

**Theorem.** The largest size of a code on $\prod_{i=1}^n J_i$ containing a word outside $I^n$ is exactly

$$
R^n-\min_i\{R-\alpha(X_i)\}.
$$

The subtracted quantity lies between $c_0 R$ and $R-1$ for an absolute $c_0>0$ independent of $n$ and all the grid choices. More generally, if the deficit from $R^n$ is below $c_1 R^2$ for a sufficiently small absolute $c_1>0$, then every word uses at most one outside position. All outside words arise by replacing disjoint coordinate lines of $I^n$ with independent sets of outside letters in the line direction. One may also delete pure words.

## 2. A local estimate

For a code $\mathcal D$ put $Y=I^n\setminus\mathcal D$ and $M=|Y|$. For $y\in Y$ retain words agreeing with $y$ wherever they use $I$, and erase those $I$ positions to blanks. This is a partial code $\mathcal A_y$ on the $X_i$ as in [Returns](Returns.md). It contains no all-blank word. A word with support $S$ of outside positions survives on an entire $R^{|S|}$-point coordinate subcube of $Y$, since any pure word there would be confusable with it.

Let $d(y)$ count the directions through $y$ whose full coordinate line lies in $Y$. The union of the supports in $\mathcal A_y$ is contained in these directions. Discard all other positions. For $d=d(y)>0$, estimate (2) in the shorter layout gives

$$
\sum_{w\in\mathcal A_y} R^{-|S(w)|}
\le 1-\frac{\kappa}{d}
$$

for an absolute $\kappa>0$. Indeed for $1\le r\le d$ the factor converting $\prod_{i\in S}T_i^{-1}$ to $R^{-r}$ is at most $e^{cr/d}\le 1+2cr/d$. Dividing by $1+\epsilon r/d$ leaves a ratio at most $1-\epsilon/(2(1+\epsilon)d)$ for $c\le\min(1/4,\epsilon/4)$. If $d=0$ the collection is empty. Summing over $Y$ counts each outside word once, so the deficit satisfies

$$
R^n-|\mathcal D|\ \ge\ \kappa\sum_{y\in Y}\frac1{\max(1,d(y))}. \tag{1}
$$

## 3. Entropy of the missing pure words

Suppose $M>0$ and let $U$ be uniform on $Y$. Conditional on all coordinates except $i$, the remaining coordinate is uniform on its available fiber. Each full fiber contributes $\log R$ to that conditional entropy. Hence

$$
(\log R)\mathbb E d(U)
\le\sum_i H(U_i\mid U_{-i})
\le\sum_i H(U_i\mid U_1,\ldots,U_{i-1})
=\log M .
$$

The second inequality is conditioning reducing entropy. By (1) and convexity,

$$
R^n-|\mathcal D|\ge\frac{\kappa M}{1+\log_R M}. \tag{2}
$$

The right side is increasing for $R\ge3$ and $M\ge1$. A word with at least two outside positions would imply $M\ge R^2$, hence deficit at least $\kappa R^2/3$.

Below that deficit every outside word has one outside position. Group words by the corresponding full line of pure words. Distinct such lines are disjoint. Otherwise two words retained at a common pure point have supports in distinct singleton positions and cannot distinguish each other. Within each line at most $\alpha(X_i)$ words are possible by fixing all other letters. Replacing just one full line by a maximum independent set of $X_i$ is feasible because every pure word off that line differs at some fixed coordinate. This proves the stated exact maximum, since a deficit at least $\kappa R^2/3$ is larger than $R$ for large $R$. Applying the same estimate in length one to a maximum outside independent set gives $R-\alpha(X_i)\ge\kappa R$.

## 4. The common list of nearly optimal codes

Apply the theorem before the padding in [LongDelay](LongDelay.md), using $R_0$ there in place of $R$. In any mixed product, choices of the newly adjoined isolated letters and of letters of the independent comparison graph split the product into disjoint parts. In each remaining part the pure core is the product of the original independent sides. A word using an original outside position therefore costs at least $\kappa R_0$ words in its part, and every other part has nonnegative deficit.

For universal padding, replace every universal symbol by an old letter. This preserves distinctions and size. If a universal symbol occurs at a position with a positive-gap graph, replace that occurrence by an original outside letter. The preceding bound applies. If the only outside symbols occur in comparison factors as universal letters, then either an original outside letter already exists or all other letters are pure. In the latter case we may work just with independent alphabets with universal padding. Replacing a word using a universal symbol in one coordinate by all $R$ pure alternatives there, fixing pure substitutions elsewhere in that word, preserves its distinctions from every other word. This costs at least $R-1$ words compared with optimum.

Consequently there is an absolute $b>0$ such that for every $j\le L$, in every product of $j$ members of the long-delay family, the complete list of codes of size greater than $R^j-bN$ consists of **exactly the subsets of $I^j$ of those sizes**. This holds also along the three edge insertions of that proof. The order $N$ of the loss cannot be increased to a superlinear order, since a single universal symbol can replace an entire pure line at cost $R-1$.
