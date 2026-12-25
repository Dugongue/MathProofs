# The sharp entropy law for variable conditional alphabets

Use natural logarithms, binary entropy $h$, Shannon entropy $H$ and relative entropy $D$. Write $L=\ln2$. A finite family $\mathcal B$ of sets satisfies the sharp law if for every random member $B$ with element frequencies at most $p\le1/2$,

$$
H(B)\le h(p)\log_2|\mathcal B|.
$$

We prove the law for a class of union-closed families that allow successive choices, with each collection of available letters depending on the entire history. The number of choices at a stage depends on the nonempty input blocks and can take arbitrarily many values. Neither the distribution of the choices nor the coordinates of the inputs need be independent. The proof also controls the conditional laws in a nearly sharp distribution.

The distinction between a blank and a nonblank letter in a product, and comparison of realized decoder outputs using common randomness, are motivated respectively by [The arithmetic of Shannon capacity and the delay of zero-error gains](https://hexagonmath.org/abs/2612.02558v1) and [Optimal strategies and exact costs in Witsenhausen's counterexample](https://hexagonmath.org/abs/2612.02440v1). The proof below uses finite probability spaces for the entropy comparisons and requires no graph capacity or control theorem.

## 1. Statement

Take pairwise disjoint input and output blocks of a finite ground set. In input block $i$ allow every member of a family $\mathcal B_i$ containing the empty set and satisfying the sharp law. Allow every combination of input choices. Let $I_i$ be one if input $i$ is nonempty, and zero otherwise. Singleton input families can be suppressed.

Process the output blocks in a fixed order. At stage $j$ the full history $z$ of inputs and previous outputs determines a nonempty menu $\mathcal T_j(z)$ of subsets of this block. Every listed choice is allowed. Assume the following.

* The menu has size $2^{a_j(I)}$ for a nonnegative real function $a_j$ increasing in the coordinatewise order. The menus themselves can differ between histories with the same indicator vector.
* For each $j$ and each $u\ge0$ there is a probability vector $v$ on the points of block $j$, common to **all** possible menus at that stage, such that, writing $v(A)=\sum_{i\in A}v_i$,

$$
\sum_{A\in\mathcal T_j(z)} e^{-u v(A)}\le\exp B(a_j(I),u),\qquad
B(a,u)=a\ln(1+e^{-u/a}),\quad B(0,u)=0. \tag{1}
$$

The vector may depend on $u$. Blocks having no points can be dropped.

Identify the resulting tuples with unions of the chosen sets. Assume this family $\mathcal S$ is union-closed. For example, it suffices that the input families be union-closed and that for any two attainable histories $z,z'$ and letters $A,A'$ allowed there, the letter $A\cup A'$ be allowed at the coordinatewise union of the histories. This test applies by induction along the stages.

**Theorem.** The family $\mathcal S$ satisfies the sharp law. If any $a_j$ is nonconstant on the attainable inputs, the bound is strict for $0<p<1/2$. In particular, if $\mathcal S$ contains a nonempty set, some point occurs in at least half of its members, by applying the law to a uniform member.

The proof for $1/4\le p\le1/2$ requires no assumption of union closure. That assumption permits passage to smaller caps by repeated unions.

### Examples of the menu condition

* If all nonempty choices at a stage contain a common point, take unit weight there. At size $m=2^a\ge2$ the required inequality reduces to $1+(2^a-1)q^a\le(1+q)^a$ with $q=e^{-u/a}$. Divide by $q^a$ and use monotonicity of $(1+x)^a-x^a$ for $x\ge1$.
* Suppose every nontrivial menu contains the empty and full sets, has size two or at least four, and a common probability vector gives mass at least $1/2$ to every nonempty choice across these menus. Then (1) holds. At size two it is immediate. For $a\ge2$ the left side is bounded by $1+(2^a-2)q^{a/2}+q^a$. The function $q^{-a/2}((1+q)^a-1-q^a)$ decreases weakly up to $q=1$. Its derivative has the sign of $1-q^a-(1-q)(1+q)^{a-1}$, nonpositive since $(1-r)^a-r^a\le1-2r$ for $r=q/(1+q)\le1/2$, by convexity and the endpoint chord. This includes any two fixed points meeting every nonempty choice, with half the weight on each.
* If every menu at a stage is either a singleton or one fixed family satisfying the sharp law, the criterion holds. For a nontrivial family, minimizing the logarithm of the left side over $v$ gives $\max_P(H(P)-u\max_i P(i\in A))$, where $P$ varies over laws on that family. Indeed use the relative entropy variational formula and compact convex minimax, with an objective concave in $P$ and affine in $v$. This maximum is at most $B(a,u)$ by the sharp law below half and the support bound above half. Every singleton satisfies (1) for every vector.

For a concrete construction take a collection of arbitrary increasing Boolean functions of the same input indicators. On one output block with two distinguished points allow the empty and full rows unconditionally. Each true function additionally permits all rows in an associated list of sets meeting the distinguished pair. Close these lists under unions of the currently allowed sets, ensuring that any nontrivial enlargement adds at least two distinct choices. The family on this block satisfies the second criterion. On a subsequent block reserve a disjoint copy of the first output block, a marker $b$ and one fresh point per function. Every choice must include an exact copy of the first output row, together with either nothing else or $b$ and any subset of the fresh points belonging to true functions. This is compatible with unions, the copy varies with the earlier row, and unit mass at $b$ gives (1) since exactly one choice avoids $b$. The number of choices can vary through many levels even within one output block.

## 2. A transport bound for overlapping events

For independent bits of probabilities $1-(1-r)^{b_i}$ with any $b_i\ge1$, write $\mu_r$ for the product measure. For $0<p<1/2$ let

$$
\kappa=\ln(1/p)/L,\qquad \phi_p(s)=\frac{\kappa s}{1+(\kappa-1)s}.
$$

We give the argument for the transport bound needed below. For any finite list of increasing events $G_j$, coefficients $w_j\ge0$ and arbitrary law $P$ on the bits,

$$
\sum_j w_j\phi_p(P(G_j))-D(P\|\mu_p)
\le \ln\mathbb E_{\mu_{1/2}}\exp\bigg(\sum_j w_j\mathbf1_{G_j}\bigg). \tag{2}
$$

Discard impossible events and zero coefficients. First an increasing event with probability $f(r)$ satisfies

$$
r\ln(1/r) f'(r)\ge f(r)\ln(1/f(r)).
$$

At general independent bit parameters $\theta_i$ this follows in the form $\sum_i\theta_i\ln(1/\theta_i)\partial_i f\ge f\ln(1/f)$ by applying entropy tensorization to the indicator. Indeed $\mathbb E[Z\ln Z]-(\mathbb E Z)\ln(\mathbb E Z)$ is bounded by the sum of expected one-bit versions by splitting off one variable and inducting on the conditional average, using convexity from the log-sum inequality. Each bit contributes only when pivotal, of probability $\partial_i f$. For $\theta=1-(1-r)^b$ we have $\theta\ln(1/\theta)\le r\ln(1/r)\theta'$. Divide by $(1-r)^b$ and write $y=-\ln(1-r)$. This is $F(by)\le bF(y)$ for $F(y)=(e^y-1)\ln(1/(1-e^{-y}))$, which follows since $F(0)=0$ by continuity and $F'(y)=\sum_{n\ge2}e^{-(n-1)y}/n$ decreases.

For $v_j>0$ write $V=\sum_j v_j\mathbf1_{G_j}$, $Z=\mathbb E_{\mu_r}e^V$ and let $R$ denote the tilted law $\mu_r e^V/Z$. Put $s_j=R(G_j)$. We show that with $v_j$ held fixed,

$$
r\ln(1/r)\frac{d}{dr}\ln Z\ge \sum_j v_j s_j(1-s_j). \tag{3}
$$

Let $F_A=\bigcap_{j\in A}G_j$, $c(A)=-\ln\mu_r(F_A)$, $b'_j=e^{v_j}-1$. Nonempty increasing events all contain the top of the cube. In the expansion $Z=\sum_A\mu_r(F_A)\prod_{j\in A}b'_j$, the normalized summands give the law of a set $K$ formed by sampling $X\sim R$ and marking its true events independently with probabilities $1-e^{-v_j}$. This follows by cancellation of the unmarked factors. The event inequality bounds the left side of (3) below by $C=\mathbb E c(K)$.

Take an independent copy $Y$ of $X$. Form $J$ by the same independent marking on $Y$ restricted to events false on $X$. Set $W=K\cup J$. Positive correlation of increasing events under product measures gives $c(W)\le c(K)+c(J)$, by induction conditioning on one bit since the two conditional means increase together. Given $X,J$ the posterior of $Y$ is supported on $F_J$, so its divergence from $\mu_r$ is at least $c(J)$. Taking expectations gives

$$
\mathbb E c(W)\le C+D(R\|\mu_r)+\mathsf I(Y;J\mid X),
$$

with $\mathsf I$ denoting mutual information. Since $J$ is recoverable from $X,W$, the last term is at most $\mathsf I(W;X,Y)$. By relative entropy applied to the expansion of $Z$,

$$
\begin{aligned}
\ln Z
&\ge H(W)+\sum_j\Pr(j\in W)\ln b'_j-\mathbb E c(W)\\
&\ge H(W\mid X,Y)+\sum_j\Pr(j\in W)\ln b'_j-C-D(R\|\mu_r)\\
&=\sum_j(2s_j-s_j^2)v_j-C-D(R\|\mu_r).
\end{aligned}
$$

Indeed given $X,Y$ each event true on either is tested exactly once. The identity $\ln Z=\sum_jv_j s_j-D(R\|\mu_r)$ proves (3).

Finally for $p\le r\le1/2$ maximize $\sum_j w_j\phi_r(Q(G_j))-D(Q\|\mu_r)$ over all laws $Q$. Strict concavity and the entropy slope at zero give a unique interior maximum. It varies continuously by compactness and equals the tilted law above with $v_j=w_j\phi'_r(Q(G_j))$, differentiating $\phi$ in the probability argument. The derivative of the maximum equals the partial derivative at fixed maximizing law, by bounding the difference quotient with the two optimizers. The derivative from the divergence term with its minus sign is $d\ln Z/dr$ at fixed $v_j$. Since

$$
\partial_r\phi_r(s)=-s(1-s)\phi'_r(s)/(r\ln(1/r)),
$$

(3) makes the maximum nondecreasing. Evaluation at $r=1/2$ gives (2).

## 3. Entropy cost of a changing menu

Take $1/4\le p<1/2$. Put $\alpha=h(p)/L$ and

$$
t_p(s)=s h(\min(1/2,p/s))/h(p),\qquad t_p(0)=0.
$$

We use $t_p(s)\le\phi_p(s)$, strictly for $0<s<1$. For $s\ge2p$ write $x=p/s$. This is $h(x)(1+(\kappa-1)p/x)\le\kappa h(p)$, with equality at $x=p$. The derivative of the left side has the sign of

$$
\frac{x^2 h'(x)}{-\ln(1-x)}-(\kappa-1)p .
$$

The first term decreases on $[p,1/2]$ since $x/(-\ln(1-x))$ decreases and $xh'(x)$ is nonnegative and decreasing there by $\ln3<4/3$. At $p$ the sign is negative by $h(p)<\kappa(-\ln(1-p))$. Indeed

$$
\frac{h(p)}{\ln p\,\ln(1-p)}=\int_0^1(p^u+(1-p)^u)\,du<1/L
$$

by strict concavity, symmetry and evaluation at half. For $0<s\le2p$, $t_p(s)/s$ is constant while $\phi_p(s)/s$ decreases, proving the claim.

Fix one output stage. Write $A=a_j(I)$ for its random dimension, $Z_0$ for the full history and $Y$ for the output letter. For $u\ge0$ choose the common vector $v$ in (1) and let $Q_z$ assign probability proportional to $e^{-u v(y)}$ to each letter $y$ allowed at history $z$. The conditional entropy identity and $\mathbb E v(Y)\le p$ give

$$
H(Y\mid Z_0)+\mathbb E D(\mathcal L(Y\mid Z_0)\|Q_{Z_0})
\le \mathbb E B(A,u)+pu. \tag{4}
$$

The common vector is what allows a marginal cap before conditioning to be used here.

For $0\le t\le\max A$ put

$$
C(t)=\min_{u\ge0}\{\mathbb E B(\min(A,t),u)+pu\}.
$$

We may take the maximum over all admissible histories when specifying the upper endpoint. We have $C(0)=0$. For $t>0$ the optimizing $u_t$ is unique. If $A=0$ almost surely it is zero. Otherwise strict convexity and the linear growth at infinity give existence and uniqueness, with $u_t=0$ when $\Pr(A>0)/2\le p$. The optimizer is continuous for $t>0$ by compactness, since $pu_t\le L\max A$. In every case, writing $r(x,u)=1/(1+e^{u/x})$ for $x>0$ and $r(0,u)=0$, the first-order condition gives

$$
\mathbb E r(\min(A,t),u_t)\le p .
$$

Away from the finitely many possible positive values of $A$ one therefore has, with $s_t=\Pr(A\ge t)$,

$$
C'(t)=s_t h(r(t,u_t))
\le h(p)t_p(s_t)\le h(p)\phi_p(s_t). \tag{5}
$$

Indeed $\partial_x B(x,u)=h(r(x,u))$ for $x>0$, and the derivative of the minimum follows by the optimizing-law comparison used above. The cap follows because all histories with $A\ge t$ now have the same clipped dimension. Also $C$ is Lipschitz since $B$ has slope at most $L$ in dimension. Integrating (5) from zero and taking the final optimizing $u$ in (4) proves

$$
H(Y\mid Z_0)+\mathbb E D(\mathcal L(Y\mid Z_0)\|Q_{Z_0})
\le h(p)\int_0^{\max A}\phi_p(\Pr(A\ge t))\,dt. \tag{6}
$$

This step charges for an increase in the size of a menu using the probability of reaching that size. It does not require the menus at different histories to be nested.

## 4. Assembly and quantitative stability

Let $b_i=\log_2|\mathcal B_i|$, $b=\sum_i b_i$ and let $P$ be the actual law of the input indicators. Under uniform independent input choices the reference law of indicators is $\mu_{1/2}$ of Section 2. Counting successive choices gives

$$
\ln|\mathcal S|=bL+\ln\mathbb E_{\mu_{1/2}}\exp\left(L\sum_j a_j(I)\right).
$$

Write $\lambda=\ln((1-p)/p)$. For a law on a sharp-law family of size $2^d$ and maximum marginal $v$, entropy is at most $d\ln(1+e^{-\lambda})+d\lambda v$, by tangency to $h$ below half and the cardinality bound above half. If the family contains the empty set, apply this to a mixture of a law $R$ on nonempty choices with mass $w$ and the empty set with mass $1-w$. Maximizing $h(w)+w(H(R)-d\lambda v_R)$ over $w$ gives

$$
H(R)\le \ln((1+e^{-\lambda})^d-1)+d\lambda v_R
$$

where $v_R$ denotes the maximum marginal under $R$. Conditional on input $i$ being nonempty, with probability $d_i>0$, its maximum marginal is at most $p/d_i$. The chain rule and discarding extra conditioning give

$$
H(\text{inputs})\le H(P)+\sum_i d_i\ln((1+e^{-\lambda})^{b_i}-1)+b\lambda p
=b h(p)-D(P\|\mu_p).
$$

The estimate also holds at $d_i=0$ by zero contribution to the conditional entropy. The logarithms are the log odds of the corresponding bits under $\mu_p$.

Use (2) for all threshold events $a_j(I)\ge t$ simultaneously, weighted by $L\,dt$. This is a finite sum since the thresholds partition into finitely many intervals on which the events are constant. Adding (6) over all outputs by the chain rule yields

$$
\alpha\ln|\mathcal S|-H(\text{row})
\ge(1-\alpha)D(P\|\mu_p)+\sum_j\mathbb E D(\mathcal L(Y_j\mid Z_j)\|Q_{j,Z_j}). \tag{7}
$$

Here $Z_j$ is the history at stage $j$ and each $Q_{j,z}$ uses its own final minimizing price and common vector. If $P\ne\mu_p$ the first term gives strictness. Otherwise every nonconstant dimension supplies a positive-length interval of thresholds with probability strictly between zero and one, giving strictness in (5).

In particular let the left side of (7) be $\Delta$. Run a second output process on the very same realized inputs, with successive letters distributed according to $Q_{j,z}$ at its own histories. By the conditional chain rule for divergence, the divergence of the actual conditional law of the entire output from the second conditional law averages at most $\Delta$. Thus the two full outputs can be realized on common randomness conditional on the same inputs, with probability of disagreement at most $\sqrt{\Delta/2}$ by Pinsker's inequality and Jensen. Concretely, match the smaller of each pair of probabilities first and then distribute the remaining mass. This is a coupling of whole outputs and need not be an online coupling at each step.

## 5. Small caps

For $0<p<1/4$ take independent samples $X,X'$ of the row. By [Sawin's entropy inequality, Theorem 2](https://arxiv.org/abs/2211.11504) in its small-marginal range,

$$
H(X\cup X')\ge h(2p-p^2) H(X)/h(p).
$$

The union is a row by hypothesis and has marginal cap $2p-p^2$. Repeat with independent copies of the new law until the cap first reaches $[1/4,7/16]$. This takes finitely many steps since the absence parameter squares each time. The ratio of entropy to binary entropy of the cap cannot decrease, so the result including strictness follows from Section 4. At zero and half the bounds follow from determinism and cardinality. Estimate (7) is asserted only for the original range $1/4\le p<1/2$.

The common weights and the increasing dependence of the conditional cardinalities are sufficient hypotheses. The argument does not show that arbitrary union-closed supports have this form.

