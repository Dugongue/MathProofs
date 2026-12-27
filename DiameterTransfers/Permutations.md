# Small support and short transporters

Let $G=\langle S\rangle\le S_n$ be doubly transitive. Write $D_j$ for the undirected Schreier diameter on ordered distinct $j$-tuples when the action is $j$-transitive. In particular $D_j<n^j$. Suppose a nonidentity word of length $L$ moves at most $\delta n$ points.

**Theorem.** For fixed $\delta<1/3$ and sufficiently large $n$ depending on $\delta$, we have $A_n\le G$ and
$$
\operatorname{diam}_S G\ll_\delta n(\log n)^2(L+nD_2).
$$
For fourfold transitivity the conclusion holds for fixed $\delta<1/2$ with $nD_2$ replaced by $n^2D_4$. In particular the first estimate is $O_\delta(n^4\log^2 n)$ for a generator.

For broader support ranges see [Bamberg, Gill, Hayes, Helfgott, Seress and Spiga](https://arxiv.org/abs/1205.1596). For the general polynomial diameter claim see the [Bucić, He and Kučerák manuscript](https://hexagonmath.org/pdf/2612.04299v2). The estimates here use only short transporters.

For permutations $a,b$ with supports $P,Q$, put $I=P\cap Q$. Then
$$
\operatorname{supp}(aba^{-1}b^{-1})\subseteq I\cup aI\cup bI.
$$
Indeed a moved point is $bat$ with $abt\ne bat$. For $t\in I$, either $at\in I$ or $bat=at$. For $t\in P\setminus Q$ disagreement requires $at\in I$, and for $t\in Q\setminus P$ it requires $bt\in I$ and $bat=bt$. If $x\in I$ and $ax\notin Q$, the commutator is nontrivial since $b$ moves $x$ and fixes $ax$.

## Two averaging estimates

On a transitive set of size $N$ suppose each point transport costs at most $D$. For a nonnegative vector of mass $k>0$ write $E$ for its squared Euclidean distance to its constant mean. Average with a translate carrying a maximum to a minimum. The drop in $E$ is at least one quarter of the squared range, hence at least $E^2/(4k^2)$ since $E\le k(\max-\min)$. After $s$ steps $E\le4k^2/s$ by taking reciprocals. The resulting vector is the expectation of a translate by words of length at most $sD$. Further averaging cannot increase $E$.

For the second estimate put $v=1_P-(|P|/n)\mathbf1$. For fixed $\epsilon>0$ there is a distribution on words $f$ of length $O_\epsilon(nD_2)$ such that
$$
F=\mathbb E[(fv)(fv)^t],\qquad \|F\|_{\rm op}\le\epsilon n.
$$
Start at identity. Always $F$ is positive semidefinite, kills constants, has diagonal at most one and trace at most $n$. While its top eigenvalue exceeds $\epsilon n$, cut the spectrum in a gap of width $\gg_\epsilon n$ inside $[\epsilon n/2,\epsilon n]$, possible since at most $2/\epsilon$ eigenvalues lie there. The upper spectral projection $P_0$ has rank between one and $2/\epsilon$, kills constants and has diagonal at most $2/(\epsilon n)$ by comparison with $F$. Its off-diagonal entries have sum of squares at least $1-O_\epsilon(1/n)$ and mean $-\operatorname{rank}(P_0)/(n(n-1))$. Thus their range is at least $1/(3n)$ for large $n$.

Transport a pair attaining one extreme to a pair attaining the other by $h$ of length at most $D_2$. Put $Q_0=hP_0h^t$. From
$$
P_0-Q_0=P_0(P_0-Q_0)+(P_0-Q_0)Q_0
$$
each entry is bounded by $2\sqrt{2/(\epsilon n)}\|P_0-Q_0\|_F$, using the diagonal bounds on the projections. Hence $\|P_0-Q_0\|_F^2\gg_\epsilon 1/n$. Expressing the difference of $F$ and $hFh^t$ between their respective eigenbases multiplies each overlap by the eigenvalue difference. Across the cut this has magnitude at least the gap, so
$\|F-hFh^t\|_F^2\gg_\epsilon n^2\|P_0-Q_0\|_F^2\gg_\epsilon n$.
Average $f$ with $hf$. The squared Frobenius norm of $F$ drops by one quarter of that squared difference and starts at most $n^2$. This proves the estimate.

## From density below one third to a 3-cycle

Let $m=|P|$, $x\in P$, $y=ax$. While $1/5\le m/n\le\delta<1/3$, use the second estimate. Some ordered pair has probability at least $m(n-m)/(n(n-1))$ of lying respectively inside and outside $fP$, by averaging. Postcompose by a transporter taking this pair to $(x,y)$, preserving the operator bound. Then
$$
\mathbb E(|P\cap fP|-m^2/n)^2=v^tFv\le\epsilon n^2.
$$
For fixed $\eta>0$, choosing $\epsilon$ sufficiently small gives a word with $x\in fP$, $y\notin fP$ and intersection at most $m^2/n+\eta n$. Commuting $a$ with $faf^{-1}$ gives nonzero support at most $3m^2/n+3\eta n$. Choose $\eta$ so this decreases density by a fixed amount on the indicated interval. A bounded number of steps suffices, each replacing length $l$ by at most $4l+O_\delta(nD_2)$.

Now $m\le n/5$. Put $A=P\setminus\{x\}$, $k=m-1$, $N=n-1$. In the stabilizer of $x$ every point transport on the remaining set costs at most $D_2$. Start $g$ uniformly among $N$ choices carrying $y$ to each possible destination. Thus $gy$ is uniform. Apply the first averaging estimate to $\mathbb E1_{gA}$ by postcomposition, preserving uniformity of $gy$. Independently do the same for $f$ starting from identity. In $O(N)$ steps each squared residual is at most $k^2/(10N)$. For $h=g^{-1}f$ independence and Cauchy–Schwarz give
$$
\Pr(y\in hA)=k/N,\qquad
\mathbb E|A\cap hA|\le1.1 k^2/N.
$$
Some choice avoids $y$ and has intersection at most $1.1 k^2/(N-k)$. The nontrivial commutator with $hah^{-1}$ therefore has new support minus one bounded by
$$
k'\le 2+3.3k^2/(N-k)\le 2+4.125 k^2/N.
$$
While $k^2/N\ge6$, the next value of $4.5k/N$ is at most its square and it begins below $0.9$. In at most $\log_2\log n+O(1)$ steps $k=O(\sqrt N)$, then $k=O(1)$, and the next intersection outside $x$ is empty for large $n$. A nontrivial even permutation on at most three points is a 3-cycle. The length recurrence gives cost $O_\delta((\log n)^2(L+nD_2))$.

By transporting ordered pairs we now have cycles $(x,y,b)$ and $(x,z,e)$ for any distinct $x,y,z$ at an additional cost of at most $2D_2$ each. If either already uses the desired triple, take it or its inverse. If $b=e$, conjugate the second by the first to carry $\{x,b\}$ onto $\{x,y\}$. Otherwise the commutator is $(x,y,z)$. Every even permutation is a product of at most $n$ triples by pairing transpositions, and one odd generator handles the other coset when present. This proves the first assertion.

## Fourfold transitivity

It suffices to reduce densities $\rho=m/n$ in $[1/4,\delta]$ for $\delta<1/2$. Choose a fixed point $z$ of $a$ and $h_0$ fixing $x$ and carrying $z$ to $y=ax$. Take independent conjugates $a'=gag^{-1}$ and $b'=fh_0ah_0^{-1}f^{-1}$ with $g,f$ fixing $x,y$. Their supports $P',Q'$ contain $x$ and $Q'$ excludes $y$, so disagreement is assured.

On ordered distinct pairs outside $x,y$, each transport costs at most $D_4$. For each conjugate separately average its expected indicator of pairs in its support to Euclidean residual at most $\eta n$ from the constant mean. Next average its expected indicator of directed edges $(i,a'i)$ or $(i,b'i)$ with moved source on the same pair set to residual at most $\eta$. The masses are at most $n^2$ and $n$ respectively, so the first averaging estimate costs $O_\eta(n^2D_4)$ and the second step preserves the first bound.

The pair-support means are $\rho^2+O(1/n)$, and each edge mass is $m+O(1)$ since deleting two points deletes at most four edges. Row sums of the support-pair vectors divided by the outside support size minus one give the point marginals, with residual $O(\eta\sqrt n)$ by Cauchy–Schwarz. Thus for $I=P'\cap Q'$ independence gives
$$
\mathbb E|I|=\rho^2 n+O(\eta n+1),\qquad
\mathbb E|I\cap a'I|=\rho^3 n+O(\eta^2 n+1)
$$
for $0<\eta<1$. The second equality pairs the expected directed edges of $a'$ with the expected support pairs of $b'$, up to the deleted edges. The same holds with roles exchanged. The union bound refined by subtracting both intersections with $I$ gives some commutator with support at most
$(3\rho^2-2\rho^3)n+O(\eta n+1)$.
Since $\rho-3\rho^2+2\rho^3=\rho(1-\rho)(1-2\rho)>0$, a sufficiently small fixed $\eta$ yields a bounded number of reductions to the first assertion. This proves the second estimate.
