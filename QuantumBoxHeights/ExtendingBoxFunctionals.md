# Extending weighted box functionals across valued domains

Take an inclusion of integral domains $B\subseteq O$ with nonarchimedean absolute values agreeing on $B$. Let $h_B,h_O$ be ring seminorms used for heights, with $h(1)\le1$. Fix the same finite collection of at least two labelled sites throughout. Assume only that for some constants $C,a\ge1$,
$$
 h_O(b)\le C\max(1,h_B(b))^a\qquad(b\in B).\tag{1}
$$

**Extension theorem.** Every weighted box functional $f$ on $B$ extends to a weighted box functional on $O$, agreeing on **every** tensor over $B$. Moreover one can prescribe a tensor $T$ over $O$ at which the extension is largest among all such extensions. Section 4 gives an infimum formula for that maximum.

If $h_B$ is bounded or $h_B(b)<1$ for some nonzero $b$, every weighted box functional on $O$ restricts to one on $B$. This last statement needs no hypothesis (1). With both hypotheses, restriction from the larger spectrum is a continuous surjection in the pointwise topologies.

Here are examples.

* One can pass from a valued field with height zero to every isometric extension with height zero, even if extension of the value group is necessary. The theorem also applies with the height given by the absolute value on each field.
* For $B=\mathbb Z$ with the ordinary height and trivial detection absolute value, every extension of domains with trivial detection on nonzero integers satisfies (1). Indeed $h_O(n)\le |n|_{\rm usual}$. Thus if $O$ has residue characteristic zero for the detection absolute value, **every** functional on these integers extends, with any height on $O$.
* In particular any strict inequality between products of the values on integer wire tensors that is witnessed by one such functional persists on $O$. No assertion of existence of a particular strict inequality is required.

The definitions and pinning method come from the anonymous project *gln*, [scalar data](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Scalars.lean), [hulls](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean), [asymptotic restrictions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean), [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean) and especially [logarithmic bounds and pins](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/LogBounds.lean). We give a direct proof for coefficient extension, including the sparse height argument that verifies preservation of the old values.

## 1. Comparisons

Use arrays of weights on the product of the site alphabets, formed by aggregating any weighted sample by its tuple of local labels. An experiment optionally merges sites and supplies a list of joint questions. At each resulting group a response is a subset of its joint alphabet depending only on its local question. The answer vector records the sums of weights in the resulting boxes. Products $\boxtimes$ group corresponding sites. Write tensor powers and products without the symbol when there is no ambiguity. The scalar unit is denoted by $1$.

Use a collection $\mathcal M$ of pairs $(Q,y)$ of a tensor and a real charge. Write $(T,x)\preceq\mathcal M$ if the following holds with some fixed finite subcollection. For every $\epsilon>0$, all sufficiently large integers $N$, each $0\le k\le N$, every experiment and every attainable answer $S$ of $T^k$, there is a list of at most $e^{\epsilon N}$ answers $R_j$ from products of $k$ members of the subcollection, in the same experiment. With $y_j$ the respective total charges, require
$$
 |\phi S|\le e^{kx+\epsilon N}\max_j e^{-y_j}|\phi R_j|
 \qquad\left(\sum_i h(\phi_i)\le e^N\right).\tag{2}
$$
Pairings are linear, test entries are in the chosen domain, and an empty maximum is zero. This is the source's strict threshold condition after varying the free threshold. We may include the zero tensor at any charge as an unused competitor when needed.

Say a finite-valued nonnegative function $p$ obeys comparisons if
$$
 (T,x)\preceq\mathcal M
 \quad\Longrightarrow\quad
 p(T)e^{-x}\le\sup_{(Q,y)\in\mathcal M}p(Q)e^{-y}.\tag{3}
$$
Empty supremum means zero. It suffices to check finite collections. This agrees with the source's normalized version by shifting all charges by the same constant, using a limit for a zero supremum. A functional additionally has $p(1)=1$ and is multiplicative. Such functions descend to mutual simulation classes. Indeed inclusion of attainable answers persists upon adjoining factors, by including their labels in the questions, simulating all slices and then summing against the other weights. Thus inclusion gives comparison at equal charge.

We use the following rules.

* Comparisons multiply, using the pairwise product collection with charges added. In particular one can append the same tensor on both sides without a change of charges.
* Comparisons compose. If each member of a finite witnessing collection is itself compared to another collection, the original target compares to the union of these latter collections.

Here are details concerning the height budget. To replace a product block of $k'$ identical factors by a comparison, include in every question the labels of the remaining product $W$ at that group. Apply the comparison to the expanded answer list. Afterward sum the answers over the added labels against the entries of $W$. A test on the original list becomes the product test with that array of entries. The height increases by at most a factor of $\sum h(W_i)$, bounded by $\exp(O(N))$ since $W$ uses at most $O(N)$ factors from a fixed finite collection. Thus a parameter $N'=cN$ for a fixed integer $c$ suffices, and the error tolerance in that comparison can be chosen correspondingly smaller.

For multiplication perform two such replacements in succession. For composition start with the first list and group each product in it by the distinct members of the finite witnessing collection. Perform one replacement per group, with lengths $k'\le k$ and allowing a bounded number of steps. List lengths multiply and logarithmic errors add, so any prescribed final tolerance is available. Reorder products by permuting local coordinates. These arguments also cover zero factors by dropping zero answers. At power zero the unit comparison is automatic.

A function obeying comparisons with $p(1)=1$ has $p(0)=0$, takes scalar $s$ to $|s|$, and satisfies $p(T)\ge\|T\|$, the largest absolute value of an entry. A zero tensor compares to the unit at arbitrarily negative charge, and a nonzero scalar compares to the unit in both directions with logarithmic shift $\log|s|$, since each power scales all readings by the common factor $s^k$. Use entry selection for the last inequality.

## 2. Reflection of comparisons

For tensors and charges defined over the smaller domain, (1) implies
$$
 (T,x)\preceq_O\mathcal M\quad\Longrightarrow\quad
 (T,x)\preceq_B\mathcal M .\tag{4}
$$
The attainable answers themselves agree, since the box choices are purely set-theoretic. Only the tests have changed.

Suppose first that $h_B(b)\ge1$ for all nonzero $b$. A test of total height at most $e^N$ over $B$ has total height at most $Ce^{aN}$ over $O$ by (1). Use the comparison over $O$ with parameter $N'=cN$ for an integer $c>a$ and error tolerance $\epsilon/c$. For all sufficiently large $N$ this gives exactly what is needed.

Suppose now there is a nonzero $b$ with $h_B(b)<1$. In any fixed list with $m$ competing answers a violation of (2) over the fraction field of $B$ has a witness with at most $m+1$ nonzero entries. Indeed the vector of its $m+1$ pairings with $S,R_1,\ldots,R_m$ is in the span of the rows of that array, so can be obtained using a basis of rows. Clear denominators and multiply by a large power of $b$. This retains the strict violation since both sides scale alike. Now every coefficient is in $B$ with $h_B$ at most one, so each has $h_O$ at most $C$. In the comparison over $O$ choose tolerance $\epsilon'<\min(\epsilon,1)$. For large $N$ the bound $C(m+1)\le C(e^{\epsilon'N}+1)\le e^N$ rules out any violation. This proves (4). In particular the maximum with one in (1) causes no difficulty even when the original height is identically zero.

## 3. Restriction of functionals

If $h_B$ is bounded or is less than one on some nonzero element, the same sparse test argument over $B$ yields (2) over the entire fraction field $K$ of $B$ for the lists in a $B$-comparison, taking the tolerance smaller than one. In the bounded case simply clear denominators. In the other case use a power as above.

This unrestricted inequality persists over every isometric extension, with arbitrary positive real weights $\mu_j$ in place of $e^{kx+\epsilon N-y_j}$. In fact
$$
 |\phi S|\le\max_j \mu_j|\phi R_j|
 \quad(\phi\text{ over }K)
 \quad\Longleftrightarrow\quad
 S=\sum_j c_j R_j,\quad c_j\in K,\quad |c_j|\le\mu_j.
 \tag{5}
$$
The reverse implication holds by the ultrametric inequality, even after extension. For the forward direction $S$ must lie in the span of the $R_j$, by ordinary linear separation. Choose a basis $R_j$ of that span maximizing the absolute value of its determinant in reference coordinates **times** the product of its $\mu_j$. A coordinate covector dual to a chosen $R_j$ thus satisfies $\mu_i|\phi R_i|\le\mu_j$ for every $i$, by replacing column $j$ by column $i$. Extend the covector arbitrarily and apply the displayed inequality. This bounds the coordinate of $S$ by $\mu_j$. The zero-dimensional case is immediate.

Consequently each comparison over $B$ is a comparison over $O$, without (1). Restricting any functional gives a functional as asserted.

## 4. Maximum extension formula

Assume (1) and fix the old functional $f$ on $B$. Use the priced collection
$$
 \mathcal U_f=\{(Q,\log f(Q)):Q\ne0\text{ over }B\}.
$$
It contains the priced unit and is closed under products. Define
$$
 p(T)=\inf\left\{e^x:
 \text{ for some nonzero }A\text{ over }B,\quad
 (TA,x+\log f(A))\preceq_O\mathcal U_f\right\}.
 \tag{6}
$$
Then the desired maximum is
$$
 \boxed{\displaystyle\max_{F|_B=f} F(T)=p(T)}.
 \tag{7}
$$
In particular no additional limiting operation over powers of $T$ is needed in (6).

First, $p$ is finite. If $T\ne0$ has $m$ entries, use the diagonal $\Delta_m$ as competitor. There are integral zero-one local maps from its labels to the coordinate labels, and on one leg include the corresponding entries of $T$ as scalar factors. This produces $T$ exactly. Pulling back any experiment at power $k$ through these maps gives a sum of polynomially many legal answers over the diagonal with scalar coefficients of absolute value at most $\|T\|^k$. Indeed pulled-back selections at each group have entries given by subset indicators times products of the fixed tensor entries, and grouping by their letter counts gives polynomially many zero-one selections. This applies after any merging as well. Thus (2) holds at target charge $\log f(\Delta_m)+\log\|T\|$ by the ultrametric inequality. For zero use arbitrarily negative charges.

Taking $A=1$ shows $p(Q)\le f(Q)$ on nonzero old tensors. Conversely (4) applied to any witness in (6) for such $Q$ gives $f(Q)f(A)\le e^x f(A)$. Thus $p$ agrees with $f$.

Multiplying witnesses proves submultiplicativity of $p$. It is exactly multiplicative against each old tensor $B_0\ne0$. Indeed the upper bound follows from submultiplicativity. A witness with auxiliary $A$ for $TB_0$ gives one for $T$ with auxiliary $AB_0$, dividing the cost by $f(B_0)$.

The function $p$ obeys comparisons. Suppose $(T,x)\preceq\mathcal M$ with finite $\mathcal M$ and $p(Q)<e^{y+c}$ throughout $\mathcal M$. For each $(Q,y)$ choose a witness in (6) below this bound. We may use the same old tensor $A$ in all witnesses, by taking the product of the chosen ones and appending the other priced old tensors to each comparison. Shift the first comparison's charges by $c$, append $A$ with charge $\log f(A)$, and compose with the witnesses. The result shows $p(T)\le e^{x+c}$. Let $e^c$ decrease to the supremum in (3). Empty collections force the target to be zero by a coordinate test. In particular $p(T)\ge\|T\|$.

We also have
$$
 p(T^n)=p(T)^n\qquad(n\ge1).\tag{8}
$$
Indeed if $(D^n,nx)\preceq\mathcal U_f$, then $(D,x)\preceq\mathcal U_f$. For powers of length $k=nj+l$ with $0\le l<n$ apply the given comparison at length $j$. Keep the $l$ extra factors during this step using the expanded-question argument of Section 1. For them use the fixed diagonal construction above, which takes a bounded list and a bounded charge error since $l<n$. Pad the resulting products by the priced unit from length $j+l$ to $k$. Only finitely many menu entries are needed and the bounded losses fit every final tolerance by starting with a smaller tolerance. This proves the root assertion.

Given a witness
$$
 (T^n A,x+\log f(A))\preceq\mathcal U_f,
$$
append $A^{n-1}$ at its old price and apply this root assertion with $D=TA$. It follows that $p(T)\le e^{x/n}$. The opposite inequality in (8) is submultiplicativity.

## 5. Attaining the bound

Call a nonnegative finite function $q$ a gauge here if it obeys (3), is submultiplicative, and takes the unit to one. Say it is calibrated at a tensor $D$ if $q(XD)=q(X)q(D)$ for every $X$. All gauges are positive on nonzero tensors by the entry bound.

We recall the pinning step in a form using sequential limits. For any such $q$, its regularization
$$
 q_\infty(X)=\lim_{m\to\infty}q(X^m)^{1/m}
$$
is a gauge below $q$, by submultiplicativity. Here are details for (3). For a finite comparison raise it to the $m$th power by the product rule. Each product of menu members can be regrouped by counts. If $q_\infty(Q)<e^{y+c}$ for each priced member, then $q(Q^j)\le C_Q e^{j(y+c)}$ for all $j$, with a fixed constant per member. Applying (3) to the powered comparison gives $q(T^m)\le(\prod C_Q)e^{m(x+c)}$. Take roots and limits as before. This proves (3) for $q_\infty$. Existing calibrations and their values are preserved.

For a gauge $q$ satisfying (8) in place of $p$ and a nonzero $D$, set
$$
 q_D(X)=\lim_{m\to\infty}\frac{q(XD^m)}{q(D)^m}.
$$
The ratio decreases by submultiplicativity, and (8) gives normalization. The limit is a gauge below $q$. For (3) append $D^m$ to the comparison and divide the resulting bounds by $q(D)^m$, using a finite menu before passing to the limit. For submultiplicativity estimate $q(XY D^{2m})$ by $q(XD^m)q(YD^m)$. Existing calibrations with values are preserved. Shifting $m$ by one shows that $q_D$ is also calibrated at $D$ and takes the value $q(D)$ there.

Fix a nonzero tensor $T$ where the maximum is desired. Apply the last step to $p$ with $D=T$. Among gauges below $p_T$, agreeing on all old tensors and on $T$, and calibrated there, take a pointwise minimal one. Such a gauge exists by the descending-chain principle. A chain's pointwise infimum still satisfies all the requirements, using finiteness of the menu in (3) and directedness to approximate finitely many coordinates simultaneously. Thus Zorn's lemma applies.

By minimality, regularization leaves this gauge unchanged. It therefore satisfies (8) and the second step may be applied to any nonzero $D$. Again minimality forces equality, so it is calibrated at every tensor. It is a functional extending $f$ with value $p(T)$. Any extension is bounded by (6) by applying (3) and cancelling the positive factor $f(A)$. This proves (7), with the case $T=0$ automatic. Continuity of restriction when defined is just continuity of coordinate projections. $\square$

These arguments are informal. Formula (7) maximizes at one specified tensor. It does not assert that a single extension attains all the separate maxima.
