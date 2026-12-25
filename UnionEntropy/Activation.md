# A sharp entropy inequality for recursively activated union-closed families

All sets and alphabets are finite. Write $h(x)=-x\log x-(1-x)\log(1-x)$ with natural logarithms and the usual convention at zero. Put
$$
L=\log 2,\qquad b(x)=h(\min\{x,1/2\})/L\quad (x\ge 0).
$$

We prove the bound
$$
H(X)\le b(p)\log|\mathcal S|
$$
for a recursive class of laws on union-closed families $\mathcal S$ with coordinate probabilities at most $p$. The estimate is sharp on Boolean cubes. At each level of the recursion only one part of the set needs an adaptive exposure with conditional probabilities at most the current cap. Other parts can have much larger conditional probabilities, can depend arbitrarily on each other, and can be activated by different, overlapping increasing events.

## The lifting theorem

Let $\mathcal S$ be union-closed and contain $\varnothing$. Let $X\in\mathcal S$ almost surely, with $\Pr(i\in X)\le p$ for every coordinate, where $0<p<1/2$. Partition the ground set into $B,T_1,\ldots,T_m$. Write $X_D=X\cap D$.

Assume the following.

1. Every positive-probability value of $X_B$ belongs to $\mathcal S$ as a set by itself. There is a deterministic decision tree exposing the coordinates of $X_B$, each once along a path, such that the next coordinate has conditional inclusion probability at most $p$ at every positive-probability history. Its choice may depend on previous answers.
2. For each $j$ there is a family $\mathcal S_j\subseteq 2^{T_j}$ containing $\varnothing$ and supporting $X_{T_j}$. Call a positive-probability value $x$ of $X_B$ enabling for $j$ when $\Pr(X_{T_j}\ne\varnothing\mid X_B=x)>0$. For every such $x$ and every $w\in\mathcal S_j$, the set $x\cup w$ belongs to $\mathcal S$.
3. Let $s_j$ be the probability of an enabling value for $j$. If $s_j>2p$, require the local estimate
$$
H(X_{T_j}\mid X_B\text{ is enabling for }j)\le b(p/s_j)\log|\mathcal S_j|.
$$
Here the conditioning is on the event, averaging the laws before taking entropy. It is not conditioning on the precise value of $X_B$. The conditional marginals on this event are automatically at most $p/s_j$.

**Theorem.** Under these assumptions $H(X)\le b(p)\log|\mathcal S|$. The local estimates can be supplied recursively to any finite depth with the indicated new caps. For $s_j\le 2p$ even the trivial support estimate suffices. In particular the $T_j$ may all be individual coordinates, with no conditional probability bound on them.

### Two scalar facts

For an increasing event $E$ on a finite Boolean cube, write $f(r)$ for its probability under independent bits of mean $r$. Define $\alpha=L/\log(1/p)$. Then
$$
f(1/2)\ge f(p)^\alpha. \tag{1}
$$

Here is a proof. For a nonnegative random variable $Z$ write $\operatorname{Ent}(Z)=\mathbb E[Z\log Z]-\mathbb E[Z]\log\mathbb E[Z]$. On a product probability space this is at most the sum of the expected one-coordinate entropies with all other coordinates fixed. Indeed, splitting off one variable gives the exact sum of its expected entropy and the entropy of the average over it. Induct on the remaining variables, using convexity of the entropy functional to move the average outside each one-coordinate term. Convexity follows from the log-sum inequality applied to the values of $Z$ and their mean.

For $Z=\mathbf1_E$, the one-coordinate term is $r\log(1/r)$ when changing just that bit changes membership, and zero otherwise. The sum of these pivotal probabilities equals $f'(r)$ by differentiating the multilinear probability in each bit parameter before equating them. Thus
$$
r\log(1/r)f'(r)\ge f(r)\log(1/f(r)).
$$
For nonconstant events this makes $\log f(r)/\log r$ nonincreasing. Comparing $p$ and $1/2$ gives (1). Constant events satisfy it directly.

For $0<s\le 1$ one also has
$$
s\, b(p/s)\le s^\alpha b(p), \tag{2}
$$
strictly if $s<1$. To see this, write $G(s)=s\,b(p/s)$. For $s<2p$ its logarithmic derivative $d\log G/d\log s$ equals 1. For $s>2p$ this derivative equals $-\log(1-x)/h(x)$, where $x=p/s$. The identity
$$
\frac{h(x)}{\log x\,\log(1-x)}
=\int_0^1 \big(x^t+(1-x)^t\big)\,dt
$$
and strict concavity and symmetry of the integrand for $0<t<1$ show that the left side is at most $1/L$, with equality only at $1/2$. Thus the derivative for $p\le x<1/2$ is strictly greater than $L/\log(1/x)\ge\alpha$. Consequently $G(s)/s^\alpha$ increases strictly to $b(p)$. This proves (2).

### The fair exposure

Use independent bits on $B$, each of mean $r$. Starting at $A=\varnothing$, query an unqueried coordinate $i$ for which $A\cup\{i\}\in\mathcal S$, choosing the least in a fixed order if there are several. Adjoin $i$ to $A$ if the answer is one. Stop when no such coordinate remains. Denote the final set by $Y_r$.

The output belongs to $\mathcal S$. It contains every set built from $\varnothing$ by single-coordinate additions that stay in $\mathcal S$ and use only bits equal to one. Indeed, if the preceding additions are contained in the output, union closure shows that the next addition to the output would be legal. Its bit must have been queried and accepted unless it is already present. This proves the assertion by induction. In particular $Y_r$ is increasing as a function of the underlying bits.

The fair output $Y=Y_{1/2}$ determines the entire query transcript by replaying the procedure and answering according to membership in $Y$. If $e_i$ denotes the probability that $i$ is queried in this fair procedure, the entropy chain rule, padding stopped paths by constants, gives
$$
H(Y)=L\sum_{i\in B} e_i. \tag{3}
$$

Couple $X_B$ to $Y_p$ using independent uniform variables, one per coordinate. Generate the adaptive tree for $X_B$ by thresholding the next variable at its current conditional inclusion probability. The bits for $Y_p$ threshold these same variables at $p$. Every positive-probability history of the adaptive tree can be completed by all zeros since each conditional probability is below one. Hence the set of ones seen so far is a possible value of $X_B$ and belongs to $\mathcal S$. Each successful addition therefore stays in $\mathcal S$ and uses a bit equal to one for $Y_p$. Thus $X_B\subseteq Y_p$ almost surely.

Let $a_i$ be the probability that the adaptive tree queries $i$ with strictly positive conditional inclusion probability. At such a history the set of ones already seen together with $i$ belongs to $\mathcal S$, again by zero completion. By union closure $i$ must be queried by the procedure for $Y_p$, regardless of the answer to its bit. The event that this procedure queries $i$ is increasing in the underlying bits. Indeed, its witness is the set of preceding successful additions, which is contained in the output on any larger bit vector. Union closure makes the query legal there unless it was already made. By (1), $e_i\ge a_i^\alpha\ge a_i$. It follows that
$$
H(X_B)\le h(p)\sum_{i\in B} a_i\le b(p)H(Y). \tag{4}
$$

### Installing the remaining blocks

Given $Y$, activate block $j$ if $Y$ contains any enabling value for $j$. This is an increasing event in the underlying bits. Its probability at bias $p$ is at least $s_j$ by the coupling. Its fair probability $d_j$ is therefore at least $s_j^\alpha$ by (1).

Choose a uniform word from $\mathcal S_j$ independently for each active block conditional on $Y$, and the empty set for the others. The union $W$ of these words and $Y$ is in $\mathcal S$ by assumption 2 and union closure. The words and $Y$ are recoverable as disjoint projections. Therefore
$$
\log|\mathcal S|\ge H(W)=H(Y)+\sum_j d_j\log|\mathcal S_j|. \tag{5}
$$
When $s_j>0$, conditioning first on the enabling event and then using assumption 3 or the support bound gives
$$
H(X_{T_j}\mid X_B)
\le s_j b(p/s_j)\log|\mathcal S_j|
\le b(p)d_j\log|\mathcal S_j|.
$$
The second inequality uses (2). When $s_j=0$ the conditional entropy vanishes. Adding, using conditional subadditivity and (4)–(5), proves the theorem.

## Terminal cases and equality

One may terminate the recursion at any family of size $M$ containing the empty set in which all nonempty sets contain a common coordinate. For cap $0<p<1/2$ the nonempty probability $r$ is then at most $p$. For $M\ge2$,
$$
H(X)\le h(r)+r\log(M-1)\le h(p)+p\log(M-1)\le b(p)\log M .
$$
The last inequality is equality at $M=2$. The derivative of $b(p)\log M-p\log(M-1)$ is positive for real $M\ge2$ since $b(p)>2p$ by strict concavity of $h$. Size one is immediate.

Suppose the recursive proof uses only these terminal cases, the empty ground set, and the trivial support bound at caps at least $1/2$. For $0<p<1/2$, equality at the root is possible exactly when $\mathcal S$ consists of all unions of disjoint nonempty groups of coordinates, and $X$ independently chooses each group with probability $p$. Coordinates never used can be ignored.

Indeed equality in (4) forces each $a_i$ to be zero or one and each strictly positive conditional probability to equal $p$. Consequently $X_B$ is a product of independent bits of mean $p$ on its used coordinates, even when the order is adaptive, as follows by the independent uniform coupling. Equality forces the fair procedure never to query unused coordinates. Every used coordinate is available at the start since its singleton is in the support of $X_B$. Hence the fair support is the full cube there. By strictness in (2), every nonsingleton block with $s_j>0$ has $s_j=1$. Such blocks are always active and attain their local estimates at the original cap. Blocks with $s_j=0$ never contribute. Equality in (5) forces the support of $W$ to exhaust $\mathcal S$. Equality in conditional subadditivity and in discarding knowledge of $X_B$ beyond activation makes the used blocks mutually independent and independent of $X_B$. Iteration and the terminal calculation give the stated structure. The converse follows by direct entropy addition.

For example, take $\mathcal S=\{\varnothing\}\cup\{\{b\}\cup U:U\subseteq T\}$ with $T$ nonempty. Include $b$ with probability $p$, take the empty set otherwise, and given $b$ include each element of $T$ independently with probability $t$ where $p<t<1$. No exposure order on the whole ground set satisfies the conditional cap. Querying $b$ first makes the next positive branch exceed the cap, and querying a tail coordinate first can force $b$. The lifting theorem applies with $B=\{b\}$ and individual tail blocks.

The theorem concerns laws admitting the specified decomposition. General union-closed families need not contain the empty set or allow the single-coordinate additions used in the exposure.
