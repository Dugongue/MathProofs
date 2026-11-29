# Continuity of rooted densities at each graphon

Let \(F\) be a finite simple graph with a specified set of roots. For a graphon \(W\), write its rooted density as \(T_W=P_WQ_W\), where \(P_W\) is the product of the edge factors whose endpoints are both roots. The value \(Q_W\) is the rooted density after deleting those edges. All assertions are up to equality almost everywhere in the root coordinates.

**Theorem.** For \(1\leq p<\infty\), the rooted-density map for ordinary \([0,1]\)-valued graphons is continuous at \(W\) from cut norm to \(L^p\) exactly when
\[
Q_W^2P_W(1-P_W)=0\quad\text{almost everywhere}.
\]
For signed kernels with values in \([-1,1]\), the criterion is instead
\[
|Q_W|^2(1-P_W^2)=0\quad\text{almost everywhere}.
\]
Both characterizations remain true when input cut distance and output \(L^p\) distance are taken up to simultaneous measure-preserving relabelling. The ordinary-graphon statement also holds for induced densities if the product \(P_W\) contains the edge or nonedge factor for every pair of roots and \(Q_W\) contains the other pair factors.

## Cut estimates needed in the proof

If \(U_n\to W\) in cut norm, then \(Q_{U_n}\to Q_W\) in \(L^1\). This follows by testing the difference of the rooted densities against its sign and telescoping one factor at a time. Every changed factor meets at most one root. After freezing all coordinates except its two endpoints, the sign test depends on at most one endpoint and can be absorbed into that factor. Each unchanged pair factor also depends on at most one endpoint. The absolute value of the integral of the changed factor against a product of two functions bounded by one is at most four times the cut norm, by decomposing those functions into signed superlevel indicators. In particular
\[
\|Q_U-Q_W\|_1\leq4m_0\|U-W\|_{\square},
\]
where \(m_0\) is the number of pair factors retained in \(Q\). All quantities are uniformly bounded by one.

The same telescoping shows that \(P_{U_n}\to P_W\) weak-star on the product of the root coordinates. For a test that is the indicator of a Cartesian product of measurable sets, even a changed factor between two roots has a test that separates between its endpoints. A finite linear combination of these test indicators then gives convergence, and density in \(L^1\), together with uniform boundedness, proves the claimed weak-star convergence. In particular \(U_n\to W\) weak-star on the original square.

## Sufficiency

For ordinary graphons, restrict to the set where \(Q_W\ne0\). If \(P_W=0\), one of its factors is zero and the product \(P_{U_n}\) is bounded by the corresponding factor of \(U_n\). If \(P_W=1\), every factor is one and \(1-P_{U_n}\) is bounded by the sum of the corresponding one-minus-factor values. Each resulting term in the integral is bounded by an integral over the square of a nonnegative difference restricted to a set on which a factor of \(W\) is zero or one. Those integrals tend to zero by weak-star convergence, with the relevant set indicator as test. In the induced case the factor may be \(1-W\), so the two roles interchange without affecting the argument. Hence \(Q_W(P_{U_n}-P_W)\to0\) in \(L^1\).

For signed graphons, \(|P_W|=1\) on \(Q_W\ne0\), so every factor has absolute value one there. Telescope \(P_{U_n}-P_W\) and bound it by the sum of absolute differences of the factors. On the sets \(W=1\) and \(W=-1\) the absolute differences are respectively \(1-U_n\) and \(1+U_n\). Weak-star convergence again drives the integrals to zero.

In either case, replace \(Q_W\) by \(Q_{U_n}\) using the first cut estimate. Boundedness upgrades \(L^1\) convergence to every finite \(L^p\). If \(W\) is constant on a grid with \(k\) measurable parts on each coordinate, the integrals over its extreme sets are sums of at most \(k^2\) rectangle integrals per root pair. When the criterion holds, this yields
\[
\|T_U-T_W\|_1\leq(4m_0+k^2m_1)\|U-W\|_\square,
\]
where \(m_1\) is the number of factors in \(P\). The finite-\(p\) estimates then have exponent \(1/p\).

## Necessity, including after relabelling

For ordinary graphons choose binary-valued cut approximants \(U_n\); for signed kernels choose approximants in \(\{-1,1\}\) by rescaling. Such approximants exist in the fixed coordinate space. First approximate \(W\) in \(L^1\) by dyadic step averages. Subdivide the step parts into an equal fine grid and round each unordered fine cell independently to zero or one with the appropriate mean. For a fixed pair of subsets of the grid, the centered sum over their rectangle has at most \(N^2\) independent summands, of ranges at most two. The probability of an absolute error above \(4N^{3/2}\) is at most \(2e^{-8N}\) by Hoeffding's inequality. There are at most \(4^N\) pairs of subsets. A realization exists with every rectangle error at most \(4N^{3/2}\). Rectangular integrals using fractions of cells are convex averages of these rectangle integrals. After normalization their error is at most \(4/\sqrt N\). The construction is a fixed-coordinate version of the usual graph approximation in dense graph limits. [Lovász and Szegedy](https://arxiv.org/abs/math/0408173)

For ordinary kernels \(P_{U_n}^2=P_{U_n}\). Boundedness, strong convergence of \(Q_{U_n}\), and weak-star convergence of \(P_{U_n}\) give
\[
\|T_{U_n}\|_2^2\ \longrightarrow\ \int Q_W^2P_W .
\]
The target squared norm is \(\int Q_W^2P_W^2\). Thus the limiting difference between the squared norms is the integral of the nonnegative expression in the theorem, and is positive if the condition fails. For signed kernels \(P_{U_n}^2=1\), so the limiting difference is instead \(\int|Q_W|^2(1-P_W^2)\).

Each simultaneous measure-preserving relabelling preserves the \(L^2\) norm. The reverse triangle inequality therefore bounds every relabelled output distance away from zero in \(L^2\) when the condition fails. Boundedness makes finite-\(L^p\) convergence imply \(L^2\) convergence, so it rules out continuity in every such output topology. Conversely, if input cut distance tends to zero, choose relabellings to make the cut norm tend to zero and apply sufficiency to those representatives.

The proof is informal. It extends the all-input continuity question for rooted homomorphism densities by identifying the continuity points even when the root set contains edges. [MathOverflow 407316](https://mathoverflow.net/questions/407316)

For a single rooted edge, the continuity criterion is the random-free graphon criterion of Pikhurko and Janson. The rectangle estimate above extends the step-graphon argument to the extremal values relevant to the rooted pattern. [Janson, Lemma 10.7 and Theorem 10.13](https://nyjm.albany.edu/m/2013/4p.pdf).
