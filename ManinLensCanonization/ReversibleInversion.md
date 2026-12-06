# One reversible channel for finite canonization and branch-space inversion

There is a computable strictly positive reversible stochastic channel that contracts total variation by an arbitrarily prescribed positive rational factor \(\delta<1\) and acts as a positive semidefinite operator on its stationary \(L^2\) space. It has both of the following properties.

1. **Computable branch-space inputs.** There is a uniform computable map from a tree to a requested output law. The full prior fibre is computably affinely homeomorphic to the probability measures on the branch space. The channel's range is analytic-complete. Finding any prior for these promised outputs is Weihrauch-equivalent to closed choice on Baire space.
2. **Finite priors.** On a marked sector, equality of observed laws for finite rational priors has a polynomial-time complete invariant. Choosing an invariantly determined finite prior is polynomial-time computable exactly when \(P=NP\). The claim includes grammar-compressed names for the output states. It also includes approximation of the observed law to any error \(\eta<\delta\). At \(\eta\ge\delta\) one constant choice suffices.

There is also a channel for property 1 alone whose output laws have a uniform effective tightness bound. The construction below gives all of these assertions at the level of complete fibres.

## 1. The linear equations for branch measures

For a tree \(T\subseteq\mathbb N^{<\mathbb N}\), let the input probability alphabet \(I\) have symbols \(X_s,S_s\) for each finite sequence and an additional symbol \(*_I\). Write \(x_s=p(X_s)\) and \(u_s=p(S_s)\). Choose a computable enumeration \(e(s)\) of sequences by the naturals, let \(a=1/4\) and \(\epsilon_s=2^{-e(s)-4}\), and impose
\[
 x_{\varnothing}=a,\qquad
 \sum_i x_{si}=x_s/2,\qquad
 \epsilon_s x_s+u_s=\epsilon_s\mathbf1_T(s).
\tag{1}
\]
The normalization forces \(m_s=2^{|s|}x_s/a\) to be the consistent cylinder masses of a probability measure supported on \([T]\). Conversely a probability measure \(\mu\) on \([T]\) gives
\[
x_s=a2^{-|s|}\mu([s]),\qquad
u_s=\epsilon_s\bigl(\mathbf1_T(s)-x_s\bigr),
\]
with the residual mass at \(*_I\). The total \(X\)-mass is \(2a=1/2\), and the total slack mass is at most \(1/8\), so this is a probability vector.

The correspondence is affine. Weak convergence of probability measures implies convergence of all clopen cylinder masses. On each fixed level these masses sum to one, hence converge in the \(\ell^1\) norm on that level by finite truncation. The geometric sum of weights of levels and the summable slack weights then give norm convergence on \(I\). Conversely, coordinate convergence of cylinder masses to those of a probability measure implies weak convergence by the open-set form of the Portmanteau criterion. Effectively, approximate the retained levels by searching for finite sets of cylinders of mass above \(1-\varepsilon\). Search terminates from the probability-measure representation. The summable tails give the \(\ell^1\) name in one direction. In the reverse direction compute the cylinder masses and approximate open-set masses from below by finite unions of cylinders. This gives the stated effective homeomorphism. A branch is recovered from any solution by choosing successive children of strictly positive mass. A named branch gives a solution via its point mass.

To implement (1) by positive stochastic transitions, enumerate the linear left sides as \(L_j\) and the targets as \(b_j(T)\). Each coefficient of \(L_j\) on a point input has modulus at most one. With any fixed rational \(0<\gamma<1\), define an observation operator \(Q\) from \(I\) to the paired alphabet \(J\) by
\[
 Q((j,\pm)\mid i)=r_{j,\pm}\bigl(1\pm\gamma L_j(e_i)\bigr),
 \qquad r_{j,\pm}=2^{-j-2}.
\]
The target \(y_T\) replaces \(L_j(e_i)\) by \(b_j(T)\). Pair sums show that columns and targets are probability laws. Every column lies between \((1-\gamma)r\) and \((1+\gamma)r\). Those explicit tail bounds make \(Q\) and \(T\mapsto y_T\) computable in total variation. The equality \(Qp=y_T\) is exactly (1).

## 2. Reversing the channel without adding solutions

Here is the lifting construction. Let \(A\) be any computable full-support probability on \(I\), let \(q=QA\), and enumerate \(J\) as \(j=0,1,\ldots\). Put \(w_j=2^{-j-1}\), \(Z=\sum_j w_jq_j\), and \(B_j=w_jq_j/Z\). These are computable, \(Z>0\), and \(B_j/q_j\to0\) effectively. Take the disjoint union \(I\sqcup J\) as the visible alphabet, with stationary law \(\pi=(A/2,B/2)\). Use the latent alphabet \(J\sqcup\{\star\}\). Under the stationary law, a visible input in \(I\) sends its latent law through \(Q\). A visible input \(j\in J\) sends its latent law to \(j\) with fixed rational probability \(t\in(0,1)\), and to \(\star\) with probability \(1-t\).

Define \(P\) by drawing the latent symbol given the starting visible symbol, then drawing a new visible symbol from its stationary posterior given that latent symbol. Write \(R(\cdot\mid z)\) for the posterior column. For \(z=j\in J\), the mass of the posterior on the visible copy of \(j\) is
\[
c_j=\frac{tB_j}{q_j+tB_j}>0
\]
and its mass at \(i\in I\) is \(A_iQ(j\mid i)/(q_j+tB_j)\). For \(z=\star\) the posterior is \(B\) on \(J\). The posterior construction gives detailed balance: multiplying the transition by the starting stationary weight yields the sum over latent symbols of the latent stationary weights times the product of the two posterior weights. This expression is symmetric. On \(L^2(\pi)\),
\[
\langle f,Pf\rangle=\mathbb E_\pi\bigl[\lvert\mathbb E[f\mid z]\rvert^2\bigr]\ge0 .
\]
Thus \(P\) is positive semidefinite as a self-adjoint Markov operator. This is a two-step conditional resampling construction. [Dyer–Greenhill–Ullrich](https://web.maths.unsw.edu.au/~csg/papers/DGU-heatbath.pdf)

The posterior columns are uniformly effectively tight. On \(I\), their entries are bounded by \(\frac{1+\gamma}{1-\gamma}A_i\) because \(Q(j\mid i)\le(1+\gamma)r_j\) and \(q_j\ge(1-\gamma)r_j\). On \(J\) there is at most one spike of mass \(c_j\), with \(c_j\to0\) effectively, or a draw from \(B\). These bounds also make \(R\) and \(P\) computable on probability laws, by finite approximations.

For a latent probability law \(v\), the visible part on \(J\) of its posterior mixture is
\[
 (Rv)(j)=c_jv_j+B_jv_\star.
\]
It satisfies the exact identity
\[
\sum_{j\in J}\frac{(Rv)(j)}{c_j}
 =1-v_\star+v_\star\sum_j\left(B_j+\frac{q_j}{t}\right)
 =1+\frac{v_\star}{t}.
\tag{2}
\]
The positive terms have finite sum by the displayed equality. Equation (2) is used to prove equality of fibres, without requiring the displayed unbounded functional to be computable on arbitrary probability laws. [Lean proof of the identity](PosteriorIdentity.md)

Given \(T\), form the visible target \(R(y_T,0)\). If \(Pp\) equals this target, (2) implies \(v_\star=0\), where \(v\) is the latent distribution of the prior. But \(v_\star=(1-t)p(J)\). Therefore \(p\) is supported on \(I\). Equality of the visible \(J\)-coordinates then gives \(Qp=y_T\) since all \(c_j\) are positive. Conversely any prior supported on \(I\) with \(Qp=y_T\) has the specified output. Thus the reversible positive-semidefinite lift retains the complete fibre.

Mix this Markov operator with a reset to \(\pi\), using weight \(\delta\) on \(P\) and \(1-\delta\) on the reset. This gives strict positivity, total-variation contraction at most \(\delta\), reversibility and positive semidefiniteness. Mixing the target with the same reset preserves the fibre exactly and leaves the effective tightness bound intact. In particular contraction and reversibility coexist with a nonclosed, analytic-complete range.

## 3. Uniformity and the selection degree

Membership of the range in the analytic pointclass follows because it is the continuous image of the Polish probability simplex. The reduction \(T\mapsto y_T\), followed by the posterior and reset, maps ill-founded trees precisely to attainable outputs because their prior fibres are the measures on \([T]\). This yields analytic completeness.

For selection, suppose a nonempty closed subset of Baire space is given by an enumeration of forbidden prefixes. Put \(s\) in \(T\) iff none of the forbidden prefixes enumerated by stage \(|s|\) is a prefix of \(s\). This yields a decidable-relative-to-the-name tree with exactly the given body. One call for any prior, followed by positive-child selection in (1), recovers a branch. Conversely, one call to closed choice on Baire space suffices to find a prior for a promised attainable output of any computable channel on a countable alphabet in total variation. Encode a candidate by a fast Cauchy sequence from an effective dense list of finite rational laws. As closed conditions require successive distances at most \(2^{-n}\) and distances of their channel images from the prescribed output at most \(2^{1-n}\). Violations are semidecidable, every exact prior admits such a sequence, and every valid sequence converges to an exact prior by continuity. Closed choice returns one valid sequence. This proves the equivalence. [Brattka, de Brecht and Pauly](https://arxiv.org/abs/1002.2800)

These targets also have the lexicographic selection interpretation. Enumerate nodes \(s\) in increasing order of \(|s|+\sum_{i<|s|}s_i\), breaking finite ties lexicographically. This puts every ancestor before its descendants and smaller siblings before larger siblings. Among the priors in an attainable tree fibre, lexicographically maximize the \(X_s\)-coordinates in that enumeration. The unique maximum comes from the Dirac measure at the lexicographically least branch. Indeed, for two distinct branches the first distinguishing cylinder contains the lexicographically smaller one, by the ancestor and sibling order. If a competing probability first beats the least branch's Dirac probability at a coordinate, all earlier cylinder indicators agree almost surely with those of that branch. A point in the competing cylinder and in this finite full-measure intersection would then be lexicographically smaller, a contradiction. A competing measure distinct from the Dirac probability must differ on some cylinder. This identifies the selected prior and permits its conversion from and to the selected least branch.

## 4. A finite canonization sector for the same channel

Use a disjoint second sector with labels \((x,d)\), where \(x\) is a binary formula encoding of length \(n\) and \(d\ge1\) is unary. Each block has \(2^{n+1}\) states encoded by a type bit, a self-delimiting header for \((x,d)\), and an index \((j,u)\in\{0,1\}\times\{0,1\}^n\). The type is short precisely if \(j=1\) and \(u\) passes the fixed polynomial-time satisfiability verifier on \(x\). Every other state has the long type and the additional suffix \(B_m\), the lexicographic concatenation of all \(m\)-bit words, with \(m=d\lceil\log_2(n+2)\rceil+1\). Every index gives one state. A long state at \(j=0,u=0^n\) is known. The short states encode exactly the satisfying assignments.

Let the Markov operator on this sector resample uniformly in the current block. It is reversible and positive semidefinite with a stationary measure uniform within each block and assigning it total mass \(2^{-2n-1-d}\). The block masses sum to one by summation over \(n,x,d\). Use the direct sum of this operator and the operator \(P\) from Section 2 on the first sector. Then apply a common reset to any positive-weight mixture of the two stationary laws, with reset probability \(1-\delta\). This is the single channel in the opening statement. Its contraction coefficient is exactly \(\delta\), witnessed by point inputs in distinct finite blocks. For tree targets mix with the same reset. Subtracting the reset forces the entire prior into the tree sector by sector mass, and Section 2 applies there.

For a finite-sector prior, its exact observed law determines exactly the weights of its blocks. Parse the labels of the explicit support states, add the rational weights and sort the labels to obtain an invariant in deterministic polynomial time. For a point input in a finite block \(C\), with an arbitrary prior \(\nu\) as proposed output, the observed total-variation distance is exactly \(\delta(1-\nu(C))\). The resampling image inside \(C\) is uniform and no other sector or block can feed mass into \(C\) before the reset. Thus if the allowed error is \(\eta<\delta\), every accepted output prior has positive support in \(C\).

Any binary straight-line grammar that expands to a long name has at least \(2^m/(m-1)\) concatenation rules. Each of the \(2^m\) distinct \(m\)-bit words appears in \(B_m\). In a binary derivation tree, assign an occurrence of each distinct such substring to the lowest node covering it. It straddles that node's concatenation cut. Each rule gives at most \(m-1\) distinct substrings crossing its cut. This gives the bound even when output names share grammar rules. [Charikar et al.](https://www.cs.ucla.edu/~sahai/work/web/2005%20Publications/TransOnInfoTheory2005.pdf)

Under a polynomial output clock, fix \(d\) sufficiently large that no run on a short point input in \(C_{x,d}\) can name a long state of that block, for all sufficiently large \(n\). On the known long point input, canonization must return the same probability measure as on any short point in its fibre. A requested approximation error below \(\delta\) requires positive mass in the block. For satisfiable \(x\) that mass must be on short states. For unsatisfiable \(x\) the block has no short state. The long input has polynomial length for the chosen fixed \(d\). Reading and verifying any positive short output state in the block thus decides SAT. A candidate grammar can be expanded after checking its length against the polynomial short bound. Finite exceptional lengths can be handled directly.

If \(P=NP\), prefix-existence tests produce the first shortlex state in each positive block of an explicitly supplied prior. The length of a listed support state in that block bounds the search. Place its complete block mass on the selected state. This solves exact canonization in polynomial time and hence every approximation version. At \(\eta\ge\delta\), use one fixed point prior, since the total-variation diameter of all observations is at most \(\delta\).

The finite-prior claim is on the specified finite sector and allows outputs from the full alphabet. The full analytic claim uses probability laws named in total variation. They are two restrictions of the same reversible channel, with explicitly specified input and output representations in each restriction.
