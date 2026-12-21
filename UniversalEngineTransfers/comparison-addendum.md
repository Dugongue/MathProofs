# Independent support for the capacity and channel comparison proofs

Three arguments in this collection used the graph-join formula of [Vrana, Proposition 4.3](https://arxiv.org/abs/1903.01857). There is a finite issue in the proof chain of the cited arXiv version. This note gives proofs of every affected conclusion of *Recovering spectral evaluations from sparse channel experiments*, *Preserving every optimal short code while changing the next block length*, and *A single edge invisible to bounded auxiliaries at every block length* without requiring that formula on the full spectrum.

Write $GH$ for the strong product, $G+H$ for disjoint union, $G\vee H$ for complete join and $E_n$ for the edgeless graph of order $n$. Graphs are finite and nonempty unless otherwise indicated. As usual $\alpha$ is independence number, $\Theta$ is Shannon capacity and $\kappa$ is fractional packing number.

## The finite issue

In [arXiv:1903.01857v1, Lemma 3.9, equation (48)](https://arxiv.org/pdf/1903.01857v1), take outer graph $K_2$, inner graphs $E_2$ and $E_1$, and type one occurrence each of the binary letters $0,1$ and the singleton letter $*$. The three words

$$
01*,\qquad *01,\qquad 1*0
$$

are pairwise distinguished in the third strong power of the join. The upper comparison graph in that equation is $K_3E_2$, of independence number two. Indeed the outer type has three choices, all mutually confusable, and the binary inner type has two distinguished choices. Thus the proposed finite distinction-preserving map cannot exist. This example does not disprove the asymptotic formula. The proofs below bypass the finite assertion entirely.

## Two ingredients

Use [Zuiddam's spectrum duality](https://arxiv.org/abs/1807.00169). The compact graph spectrum $\Delta$ consists of normalized nonnegative graph evaluations additive on disjoint sums, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs. Its minimum at $G$ is $\Theta(G)$ and its maximum is $\kappa(G)$. Write $\mathcal M$ for its pointwise minimal elements. Every point dominates a minimal one by minimizing a positively weighted summable combination of the evaluations divided by graph orders in the compact lower set of that point. Hence the minimum on any one graph is attained at a minimal point.

**Isolation by disjoint sums.** Fix $\psi\in\mathcal M$, a neighborhood $U$ of $\psi$, and positive constants $\epsilon,L$. There exist $X$ and an integer $D>0$ with

$$
\psi(X)\le(1+\epsilon)D,\qquad
\phi(X)\ge D\quad(\phi\in\Delta),\qquad
\phi(X)>LD\quad(\phi\notin U).
$$

Every point outside $U$ exceeds $\psi$ on some graph by minimality. Compactness gives finitely many $F_i$, say $b$ of them, and $\gamma>1$ such that each outside point has $\phi(F_i)>\gamma\psi(F_i)$ for some $i$. Choose $c$ a positive integer with $b/c\le\epsilon$, then $q$ with $\gamma^q>2Lc$, then an integer $M$ large enough that $a_i=\lfloor M/\psi(F_i)^q\rfloor\ge M/(2\psi(F_i)^q)$ for all $i$. Set

$$
X=E_{cM}+\sum_i a_i F_i^q,\qquad D=cM.
$$

Additivity gives all the bounds. In particular, for each graph $T$,

$$
\psi(T)=\sup_X\Theta(TX)/\psi(X).
\tag{1}
$$

The upper bound is immediate. For the lower choose $U$ where $\phi(T)>\psi(T)-\epsilon$ and $L>\psi(T)$. Every point has $\phi(TX)\ge D(\psi(T)-\epsilon)$, and $\epsilon$ may tend to zero.

**Filling unused coordinates.** The following argument is also given in the companion note on minimal joins. For $J=G\vee H$, any $\phi\in\Delta$ and any auxiliary $Z$,

$$
\alpha(J^n Z)\le\phi(Z)\max(\phi(G),\phi(H))^n .
\tag{2}
$$

To prove it take a code in $J^n Z$. Replace each word by a block in $G^n H^n Z$. At each $G$ position fix the given $G$ letter and leave the $H$ letter free, and do the reverse at each $H$ position. Keep the $Z$ letter fixed. Two different words distinguish either at $Z$ or on the same side of the join at some common position. Hence their blocks are disjoint and anticomplete. A word with $a$ positions from $G$ contributes an induced copy of $H^aG^{n-a}$. Applying $\phi$ to the disjoint union of all blocks gives

$$
\sum_{\text{words}}\phi(H)^a\phi(G)^{n-a}
\le\phi(G)^n\phi(H)^n\phi(Z).
$$

Dividing yields (2). Put $Z=X^n$ and take roots and limits. Then $\Theta(JX)\le\phi(X)\max(\phi(G),\phi(H))$. Equation (1) now proves

$$
\psi(G\vee H)=\max(\psi(G),\psi(H))\qquad(\psi\in\mathcal M).
\tag{3}
$$

The reverse inequality uses induced subgraphs. No join identity on nonminimal points enters (1)–(3).

## Application to spectral profiles

Recall that $\mathcal B$ consists of spectral points satisfying $\phi(G[E_n])=n\phi(G)$ for independent blow-ups. For every $X$,

$$
\alpha(G[E_n]X)=n\alpha(GX).
$$

Partition by twin index for the upper bound and repeat an optimal code with each index for the lower. Applying this fact one factor at a time to every power gives $\Theta(G[E_n]X)=n\Theta(GX)$. Equation (1) immediately shows $\mathcal M\subseteq\mathcal B$. All earlier claims in the profile argument, including the regularized ratio and the exact description of the multiplicative profile limits, precede the use of the join formula and are unchanged. An alternative argument using only products and type classes appears in *A proof of minimal profile representation by type classes*.

## Application to short codes

The weighted selection argument and Theorem 1 on the next-block jump never use a join identity for spectral points. In Theorem 2 choose all the finitely many minimizing points pointwise minimal. If the list is empty choose any minimal point. No minimal point equals $\kappa$ because $\kappa$ is the largest point and is strictly larger than the Lovász number on $C_5$.

For clarity, for each listed $(A,j)$ take $\psi\in\mathcal M$ minimizing $\phi(AX^j)$. For every chosen $\psi$ select a graph $D_\psi$ with $\psi(D_\psi)<\kappa(D_\psi)$, and let $D$ be their strong product. Given rational $z>\kappa(X)$, use $H=D^q$ and $M/N=z/\kappa(H)$. Then $(M/N)\psi(H)\to0$ simultaneously, as does $(M/N)\max_{1\le r\le k}\alpha(H^r)^{1/r}$. This permits exactly the short-code selection estimate. Set $U=X[E_N]$, $Z=H[E_M]$, $Y=U\vee Z$. The linear constraints of fractional packing give $\kappa(Y)=\max(\kappa(U),\kappa(Z))=Nz$ directly. For the chosen minimizer, (3) and the profile conclusion give $\psi(Y)=N\psi(X)$ for large $q$. Hence

$$
\Theta(AU^j)\le\Theta(AY^j)\le N^j\psi(AX^j)
=N^j\Theta(AX^j)=\Theta(AU^j).
$$

The final equality follows by splitting and repeating indices in every power. This proves the same exact capacity claims and justifies the application to finite observations.

## Application to the hidden edge

The real fitting matrices and the complete characterization of optimal bounded-auxiliary codes use no spectral join assertion. For the two bounded capacity tests it suffices throughout to minimize over $\mathcal M$. In the notation of that proof put $x=\psi(H)$ for $\psi\in\mathcal M$, $N=60^n$, and $s_n=\lfloor(33/32)^n\rfloor$. For every intermediate graph $Y$, (3) gives

$$
\max(N,(8x)^n)\le\psi(Y)\le\max(N,(8x)^n,x^{2n}).
$$

Some minimal point has $x\le7$ and hence $\psi(Y)=N$. When $x>\sqrt{60}$ we have $\psi(Y)>N(8/\sqrt{60})^n>s_nN$. Such points cannot minimize the bounded product or additive test against the low point, for all large $n$ and all $j\ge1$. On the remaining region the two bounds coincide for every intermediate graph. This proves both capacity equalities.

For the large-auxiliary separation the Lovász join formula is valid directly. In the semidefinite program maximizing the sum of all entries of a positive semidefinite matrix of trace one, with zeros on edges, every feasible matrix on a complete join is block diagonal. Its objective is a convex combination of the normalized block objectives. Thus the endpoint comparison using the Lovász number is unchanged and a single edge has the asserted strict product-capacity decrease.

For completeness let $Y^-,Y^+$ be the selected pair and $B$ an auxiliary witnessing that decrease. Some power of $BY^-$ has larger independence number than the same power of $BY^+$. Replacing the copies successively gives an auxiliary $D_0$ with $\alpha(D_0Y^-)>\alpha(D_0Y^+)$. A minimal point $\psi$ minimizing $\phi(BY^+)$ has $\psi(Y^-)>\psi(Y^+)$. Choose a neighborhood $U$ where this strict inequality holds. Apply disjoint-sum isolation above with $\epsilon=1$, $L>4(1+|V(Y^-)|)$ and $D$ arbitrarily large. Put $W=X+D_0$. Comparing with $\psi$ forces every minimizing point for $\Theta(WY^-)$ and $\Theta(W+Y^-)$ into $U$, since $\psi(W)\le2D+|V(D_0)|$ while outside $U$ one has $\phi(W)>LD$. Replacement by $Y^+$ strictly lowers both minima. Additivity on disjoint sums gives strict decrease in $\alpha(WY^-)$ as well. This proves the same three simultaneous detections.
