# A seventh point at the extremal six-point configuration in Besicovitch's density problem

A packing of disjoint balls is a sufficient certificate in the Besicovitch pair problem. Only the parts of the balls carrying mass of the appropriate colour need to be disjoint. A possible overlap therefore gives a choice. If the overlap is empty of that colour, enlarge two radii at the expense of a third. Otherwise use a point of the overlap as an additional centre in a different packing.

We prove an explicit local exclusion by this argument. It covers a neighbourhood of the proposed sharp six-point configuration even at density $0.6933$. **The local result is unconditional.** We also prove a transfer theorem. The sharp six-point rigidity statement in [Yongxi Lin, *The optimal two-colour six-point constant for Besicovitch’s 1/2 problem*, Theorem 7.1](https://raw.githubusercontent.com/CoolRmal/Besicovitchs-1-2/8b0e98aa712374c96da7e619624f5b36ed8d5fd3/paper/six-point-constant.pdf) implies a **strict** improvement over that constant for the planar rectifiability threshold.

The transfer is stated conditionally. Lin's [separate verified bound](https://raw.githubusercontent.com/CoolRmal/Besicovitchs-1-2/8b0e98aa712374c96da7e619624f5b36ed8d5fd3/paper/gram-certificate-bound.pdf) is $0.6934$. The stronger sharp finite rigidity assertion is a preprint input whose computational certificates are not verified here. Lin's sharp manuscript explicitly distinguishes the incomplete formal verification of its endpoint inequality. The full $1/2$ question, [ProofAtlas](https://www.proofatlas.ai/open-problems/) problem 468 in the December 19 list, remains open in this argument.

## 1. Local exclusion

Write $o=(0,0)$ and $e=(1,0)$. Let $R,S$ be disjoint Borel sets in the plane, with $o\in R$ and $e\in S$. Call their points red and blue. Let $\mu$ be a Borel measure with $\mu(W)\le\operatorname{diam} W$ on nonempty Borel sets. For a point $z$ in either set write $C_z$ for its colour class. Use open balls.

**Lemma.** Suppose

$$
 \mu(C_z\cap B(z,r))\ge 1.3866\,r-10^{-6}
 \quad (z\in (R\cup S)\cap B(o,3),\quad 0<r\le1).
 \tag{1}
$$

It is impossible to have red points $u,v$ and blue points $u',v'$ within Euclidean distance $10^{-6}$ of the respective locations

$$
 a=(-0.814601377,0.580021204),\qquad
 b=(-0.255008891,-0.688659776),\qquad
 e-a,\qquad e-b .
$$

**Proof.** For chosen centres $z_i$ and radii $r_i$, let

$$
 L=\sum_i r_i,\qquad
 D=\max_{i,j}(|z_i-z_j|+r_i+r_j).
$$

If the sets $C_{z_i}\cap B(z_i,r_i)$ are disjoint and there are $n$ of them, (1) yields

$$
 1.3866 L-n\,10^{-6}\le D .
 \tag{2}
$$

Here and throughout, all finite decimals used in the estimates are rationals. For either colour the distances of its first and second child from its root and the distance between its children lie in

$$
 (0.999998,1.000002),\qquad
 (0.734356,0.734360),\qquad
 (1.386610,1.386616)
$$

respectively. Upper bounds for distances between colours are

$$
\begin{array}{c|ccc}
 &e&u'&v'\\ \hline
 o&1&1.9051&1.433\\
 u&1.9051&2.873747&2.073\\
 v&1.433&2.073&2.045
\end{array}
$$

These follow by squaring the coordinate distances at the given locations and allowing $10^{-6}$ for each perturbed point.

First use the radii

$$
\begin{array}{c|ccccc}
 z_i&o&u&v&u'&v'\\ \hline
 r_i&0.173667&0.826326&0.560684&0.386608&1
\end{array}
$$

Here $L=2.947285$, and $D\le 4.086681$ by the table, the largest upper bound coming from $u,u'$. Thus $1.3866L-5\cdot10^{-6}>D$. The only possible same-colour overlap is between the balls about $u$ and $v$. By (2) this overlap must contain a red point $w$.

Let $\lambda=0.4042$ and $T=\lambda u+(1-\lambda)v$. Put $\alpha=0.826326$, $\beta=0.560684$. The Euclidean square identity gives

$$
\begin{aligned}
 |w-T|^2
 &\le \lambda\alpha^2+(1-\lambda)\beta^2
       -\lambda(1-\lambda)|u-v|^2\\
 &\le (\lambda(\alpha+\beta)-\beta)^2
       +\tfrac14\big((\alpha+\beta)^2-1.386610^2\big)
 < 0.018^2 .
\end{aligned}
$$

In particular $w\in B(o,3)$. From the coordinates,

$$
 -0.4814<T_1<-0.4809,\qquad -0.1762<T_2<-0.1755 .
$$

Hence $|T|>0.51$, $|T-v|>0.56$, $|T-u'|<2.332$, $|T-v'|<1.95$, and $|T-e|<1.50$.

Now change the packing and include the seventh centre $w$:

$$
\begin{array}{c|cccccc}
 z_i&o&v&w&e&u'&v'\\ \hline
 r_i&0.451&0.283&0.001&0.1738&0.8261&0.5604
\end{array}
$$

Within each colour these balls are disjoint. In particular the new centre is farther than $0.51-0.018$ from $o$ and farther than $0.56-0.018$ from $v$. The diameter bound is $D\le3.1822$. Indeed the terms for $o,u'$ and $v,u'$ are at most $1.9051+0.451+0.8261$ and $2.073+0.283+0.8261$. The term for $w,u'$ is less than $2.332+0.018+0.001+0.8261$, and the other terms are smaller. But $L=2.2953$, so $1.3866L-6\cdot10^{-6}>3.1822$. This contradicts (2). $\square$

The two arrays of radii perturb the supports called 76 and 57 by Lin. The surplus of the left side of (2) over the displayed diameter bound is $0.000019381$ in the first case and $0.00045698$ in the second. The first change opens a small lens at the tangency of two red balls. Any new point of that lens fits inside the diameter allowed by the second test with room to spare. This is why the argument can be made with rational radii and strict inequalities.

## 2. From a finite rigidity theorem to a strict threshold gap

Let $\sigma_1$ be the infimum of density thresholds $\sigma$ such that every planar Borel set of finite $\mathcal H^1$ measure with lower one-dimensional density greater than $\sigma$ almost everywhere is countably $1$-rectifiable. Density is normalized by $2r$.

We use the following finite hypothesis at a parameter $s>0.6933$.

* Take two roots $o,e$ and two children of each root in its closed unit disk. Children of the same root must be at distance at least $2s$ from each other. A packing uses a subset of the six labels containing both colours, with radii between zero and one and with $r_i+r_j\le |z_i-z_j|$ for different labels of the same colour in the subset. The symbols $D,L$ are as above.
* For every such configuration either some packing satisfies $D<2sL$, or the configuration falls in the neighbourhood excluded in Section 1, allowing isometries, exchange of the colours and permutations of siblings.

This is weaker than the assertion of the sharp nine-packing theorem in Theorem 7.1 of the cited six-point manuscript, since the hypothesis allows all supports and a neighbourhood in place of a unique extremizer. At the value $s_*=0.6933064218\ldots$ defined by the isolated system in that manuscript, the reported unique configuration has coordinates inside the stated neighbourhood.

**Transfer theorem.** If the finite hypothesis holds at $s$, then $\sigma_1<s$. In particular, the sharp rigidity assertion at $s_*$ would give $\sigma_1<s_*$. No explicit global bound of $0.6933$ is asserted.

**Proof.** Use the compact pair condition of [De Lellis, Glaudo, Massaccesi and Vittone, Definition 6.4 and Proposition 6.5](https://arxiv.org/pdf/2404.17536). If $\sigma_1\ge s$, the condition fails at each $\sigma_j=s-1/j$ for all sufficiently large $j$. We detail its consequence in the normalization of the lemma.

For each such $j$, failure gives a Borel measure bounded above by diameter for which we may take the exceptional mass parameter $1/j$. For some $\rho>0$ there are nonempty compact sets at distance $d$ with $0<d<\rho$ such that the mass in every ball of radius $0<r<\rho$ centred on either set exceeds $2\sigma_j r$. Yet every open ball meeting both sets has mass off their union at most its radius divided by $j$. All this data may depend on $j$.

Choose a closest pair, translate and rotate it to $o,de$, dilate by $1/d$, and divide the transported measure by $d$. Denote the normalized sets by $R_j,S_j$ and measure by $\mu_j$. The diameter bound is preserved. A ball of radius at most one centred on one colour misses the other. The mass off the colours in $B(o,5)$ is at most $5/j$. Thus

$$
 \mu_j(C_z\cap B(z,r))\ge 2\sigma_j r-5/j
 \qquad (|z|<3,\ 0<r\le1)
 \tag{3}
$$

at all points of the normalized sets. In particular for large $j$ this implies (1).

Take as children two diameter endpoints of each colour within the closed unit ball of its root. Compactness and (3) for the open unit ball give sibling distances at least $2\sigma_j-5/j$. Passing to a subsequence gives a limiting configuration at $s$.

There cannot be a limiting packing with $D<2sL$. Indeed remove any zero-radius labels and decrease the positive radii by a sufficiently small common amount, retaining the strict inequality. All remaining same-colour disjointness constraints now have slack. Use these radii at the corresponding approximating centres. Their coloured portions are disjoint, even if only one colour remains. Summing (3) and using the diameter bound gives a contradiction as $j\to\infty$.

Consequently the finite hypothesis forces the limit into the excluded neighbourhood. Here take the neighbourhood to be open, with distances strictly smaller than $10^{-6}$. After the fixed symmetries, all sufficiently late configurations are in it as well. In case the roots are exchanged, (3) also holds on $B(e,3)$ by the same argument using $B(o,5)$. The lemma now contradicts (3), as required. $\square$
