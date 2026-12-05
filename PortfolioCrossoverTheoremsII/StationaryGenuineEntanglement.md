# Undecidable genuine multipartite entanglement in a fixed stationary output family

## Theorem

There is one fixed finite-dimensional primitive pure-ancilla quantum Markov source and a fixed family of one-site output postprocessings parametrized by a coin bias \(u\in[0,1]\). The postprocessing uses two tosses of that coin per opening and has rational matrix entries for rational \(u\). The postprocessed process has the same rational memory channel, faithful stationary memory state, classical flag law and uniform trace-distance contraction bound for every \(u\).

It is computably enumerable complete, on rational \(u\), to decide whether one finite consecutive marginal is genuinely multipartite entangled. For every positive input, such entanglement occurs in every sufficiently long consecutive marginal. For every negative input all finite marginals on at least two sites are biseparable. For every input, every finite set of sites of size at least two that is not an interval has a biseparable marginal.

Here biseparability means a convex combination of pure states that are product across some nontrivial partition into two sets of sites, with the cut allowed to vary across terms. Genuine multipartite entanglement means failure of biseparability. On two sites these notions reduce to ordinary separability and entanglement. In addition, the proof gives an exact formula for the convex-roof genuine multipartite concurrence of each stationary interval in terms of the signed arithmetic scores of its possible complete renewal blocks.

## The arithmetic and renewal register

Use the earlier rational fixed-base stationary generator with its single-coin construction. The fixed alphabet \(\mathcal A\) contains padding \(0\), a letter counting an integer \(n\), and letters counting the entries of \(x\in\mathbb N^s\). It has rational commuting positive doubly stochastic matrices \(T_a\) on a finite hidden set, its uniform row \(\omega\), a fixed rational column \(h\) with entries in \([-1,1]\), and a row \(\pi(u)\) such that
\[
 p_{u,w}=\pi(u)T_w h=2\gamma\beta^{|w|}
 \left[u^2/16-\big((n(w)+1)u-1\big)^2-U(n(w),x(w))^2\right],
\tag{1}
\]
with \(\gamma,\beta>0\) fixed and \(U\) a fixed integral Diophantine representation of halting. For completeness, this identity uses the translation matrices \(A_a\) on the monomial column for \(n,x\). Multiply each signed row \((c,-c)\) by
\[
 T_a=\mathbf1\omega+\frac{\beta}{2}\begin{pmatrix}A_a&-A_a\\-A_a&A_a\end{pmatrix}.
\]
The result is \(\beta(cA_a,-cA_a)\). With \(h\) the column of the monomials evaluated at zero followed by their negatives, evaluation gives (1). Here \(c=c(u)\) is the coefficient row of the bracketed polynomial. The uniform start can be split into a kept branch with starting row \(\pi(u)=\omega+\gamma(c(u),-c(u))\) and an erased branch with starting row \(2\omega-\pi(u)\), each having unconditional probability half. The two-toss implementation expands \(c(u)\) in the fixed degree-two Bernstein basis, using one corresponding fixed rule for each possible number of successes and choosing \(\gamma\) small enough for positivity.

An idle memory step remains idle with probability \(1/2\), emitting a classical idle flag and a fixed qubit. Otherwise it creates a Bell pair, stores one qubit in a uniformly chosen hidden active sector, and emits the other qubit. The keep rule emits flag \(B\) and leaves its qubit in place. The erase rule emits flag \(F\) and substitutes an independent maximally mixed qubit. During an active step, the closing branch has probability \(1/2\), emits flag \(E\), and resets the memory to idle; the stored qubit becomes the visible qubit after applying \(D_{\lambda_j}\) in hidden sector \(j\), where \(D_\lambda(X)=\lambda X+(1-\lambda)\operatorname{Tr}(X)I_2/2\) and \(\lambda_j=1/3+h_j/6\). Otherwise it emits a uniformly chosen letter \(a\) and updates the hidden sector by \(T_a\).

**Change in the letter branch.** Instead of emitting a fixed qubit during an active letter step, apply the isometry \(e_b\mapsto e_b\otimes e_b\) for \(b=0,1\), retaining the first register and emitting the second. The resulting memory transfer in the active letter branch has computational-basis dephasing in addition to \(T_a\). The parameters still affect only the local relabelling and possible erasure at an opening. The memory channel is a half mixture of a reset-to-idle channel and another channel, and hence contracts trace distance by a factor at most \(1/2\). Its square sends every nonzero positive operator to a positive definite one: each input first contributes positive idle mass, and from idle the next step reaches all active blocks with positive multiples of \(I_2/2\) as well as the idle sector. Its faithful stationary state puts half its mass at idle and half into active sectors with law \(\omega\), each carrying \(I_2/2\); the fixed doubly stochastic transitions and the dephasing both preserve this state on the active blocks.

To obtain one fixed pure-ancilla source, keep the opening flag \(O_j\) indicating the sampled \(j\) and retain the first Bell qubit before any postprocessing. Take one Stinespring dilation of this fixed instrument with the environment emitted along with the displayed flags and qubit. Discarding the environment, locally reading \(O_j\), and applying the specified relabelling and erasure yields the desired process. The emitted environment is part of the fixed source and never depends on \(u\). This source has the same primitive memory transfer. The visible classical flag law remains independent of \(u\) because the total keep probability averaged under the uniform opening law is exactly half, and the active branch probabilities are fixed independently of the hidden sector.

## A coherent repetition encoding of a two-qubit threshold

Condition on the visible flags of a complete block starting with \(B\), followed by a word \(w\) of \(m\) letters, and closing with \(E\). Let \(r=m+1\) and let \(W_r\colon\mathbb C^2\to(\mathbb C^2)^{\otimes r}\) send \(e_b\) to \(e_b^{\otimes r}\). Repeatedly applying the copy isometry gives the conditional state
\[
 (W_r\otimes I_2)
 \tau(\bar\lambda_{u,w})
 (W_r^*\otimes I_2),\qquad
 \tau(\lambda)=\lambda|\Phi\rangle\langle\Phi|+(1-\lambda)I_4/4,\quad
 \bar\lambda_{u,w}=1/3+p_{u,w}/6.
\tag{2}
\]
To see (2), use that the hidden law conditional on the opening \(B\) is \(\pi(u)\), that letter selection and the probability of the closing do not depend on hidden state, and that the terminal channel averaged over \(\pi(u)T_w\) is \(D_{\bar\lambda_{u,w}}\). The hidden transitions act only on the hidden classical sectors and commute with each copying operation. When the opening is \(F\), tracing out the original first Bell half before copying instead leaves a mixture of products on the emitted qubits of that block.

For every two-qubit density matrix \(\tau\), the encoded state \((W_r\otimes I_2)\tau(W_r^*\otimes I_2)\) is biseparable if and only if \(\tau\) is separable. A rank-one term in a positive decomposition of the encoded state lies in its support, so it has form
\[
 \psi=e_0^{\otimes r}\otimes\alpha+e_1^{\otimes r}\otimes\alpha'
\]
with \(\alpha,\alpha'\) on the final qubit. If a cut splits the first \(r\) sites, the two displayed branches have orthogonal vectors on both sides of that cut. Thus \(\psi\) can be product across such a cut only if one branch vanishes, in which case it is also product across the last-site cut. A cut that keeps those \(r\) sites together is already the last-site cut. Therefore any biseparable decomposition is separable across the last-site cut. Compressing \(W_r\) on the other side gives a two-qubit separable decomposition. The converse follows by applying \(W_r\) to the logical qubit of each product pure state. For \(r=1\) there is only one cut and the same equivalence holds directly.

The multipartite statement also holds at the concurrence level. For a pure state on at least two sites, define \(C_{\rm GME}(\psi)=\min_A\sqrt{2(1-\operatorname{Tr}\rho_A^2)}\) over nontrivial cuts \(A\mid A^c\), and on mixed states use the convex roof. With \(p=\|\alpha\|^2,\ p'=\|\alpha'\|^2\), the concurrence across a cut splitting the repeated sites is \(2\sqrt{pp'}\), while across the last-site cut it is \(2\sqrt{pp'-|\langle\alpha,\alpha'\rangle|^2}\). The latter is both the minimum and the two-qubit concurrence of the compressed pure state. The support argument identifies all mixed-state decompositions before and after encoding. Thus the convex roofs are equal as well.

In particular, the concurrence of (2) is
\[
 C_{\rm GME}= \max\bigl(0,(3\bar\lambda_{u,w}-1)/2\bigr)
             =\max(0,p_{u,w})/4.
\tag{3}
\]
For a self-contained proof, the Bell overlap of a pure two-qubit vector is at most \((1+C)/2\): if its coefficient matrix has singular values \(a,b\), its Bell overlap is \(|\operatorname{Tr}M|^2/2\le(a+b)^2/2\) and its concurrence is \(2ab\). Averaging gives \(C(\tau(\lambda))\ge(3\lambda-1)/2\), using Bell overlap \((1+3\lambda)/4\). At \(\lambda=1/3\), the uniform mixture of the six product states \(Q_{j,\pm}\otimes\overline{Q_{j,\pm}}\), where \(Q_{j,\pm}=(I_2\pm\sigma_j)/2\) for the Pauli matrices, equals \(\tau(1/3)\). Below this value, mix with \(I_4/4\); above, mix \(\tau(1/3)\) with \(|\Phi\rangle\langle\Phi|\) in the weight \((3\lambda-1)/2\). This supplies the upper bounds in (3), and the biseparability criterion equivalently follows by the encoded-support argument.

## Arbitrary marginals and the exact interval formula

Once flags are specified, separate successive renewal blocks factor because the closing resets the memory and subsequent branch randomness is fresh. For a partially selected block, tracing any copied site or the opening qubit kills the off-diagonal branch coherence. Tracing out the final qubit also kills it, since the terminal depolarizing map preserves trace and the incoming off-diagonal matrix unit has trace zero. The other diagonal branch terms are mixtures of product states on the selected sites. The same reasoning covers incomplete blocks at the boundaries of a stationary interval: the memory at the beginning is diagonal on the qubit in each active sector, and ending without a closing traces out that qubit. Hence, conditional on all flags within a finite observation span, multiple blocks occupying different sets of selected sites give a product across some nontrivial cut, and any single partial block is fully separable on its selected sites. The only possible genuinely multipartite contribution is a retained complete block whose sites are precisely the selected sites. If the selected sites have a hole, such a block is impossible. When ignoring flags of missing sites, take the convex combination over those flags. This preserves biseparability.

For an interval of length \(m+2\), the one relevant flag format is \(B\,w\,E\) with \(w\in\mathcal A^m\). Its stationary probability is
\[
 \Pr(B\,w\,E)=\frac1{16}(2|\mathcal A|)^{-m},
\]
since the idle weight, opening probability, retained probability and closing probability are all \(1/2\), and each interior letter has probability \(1/(2|\mathcal A|)\). The genuine multipartite concurrence of the unconditioned interval is exactly the average of the conditional concurrences under local flag measurements:
\[
 C_{\rm GME}(\rho_{m+2}(u))
   =\frac{(2|\mathcal A|)^{-m}}{64}
       \sum_{w\in\mathcal A^m}\max(0,p_{u,w}).
\tag{4}
\]
For this averaging identity, convexity gives the upper bound. For the other direction, pure bipartite concurrence across a fixed cut is nonincreasing on average under each local projective measurement: the other side's average density is unchanged and \(\rho\mapsto\sqrt{2(1-\operatorname{Tr}\rho^2)}\) is concave. On pure states the minimum across cuts also has this average monotonicity, since the average of a minimum is bounded above by the average for any particular cut. The convex roof then gives average monotonicity on mixed states, by applying the pure-state bound to any ensemble and taking the infimum. This establishes the lower bound under the local flag measurements. Local flag projectors in each conditional state are pure, so they do not change the conditional concurrence. Equation (3) and zero concurrence for all other flag formats give (4).

The bracketed score in (1) is positive exactly if \(U(n,x)=0\) and, for \(u>0\), \(\left|(n+1)-1/u\right|<1/4\). Thus the set of entangled parameters is the intersection with \([0,1]\) of the union over halting \(n\) of the disjoint open intervals
\[
 \left(\frac1{n+1+1/4},\frac1{n+1-1/4}\right).
\]
At rational \(u=1/(t+1)\) this tests halting of \(t\). For rational \(u\) the scores are rational and the word enumeration semidecides the positive cases. Padding by \(0\) preserves the sign, so an entangled marginal exists at each sufficiently large length on positive inputs. On negative inputs each complete conditional block is biseparable, and the flag analysis applies to every finite set.

## Sources and verification

The earlier stationary crossover treats Bell entanglement of two endpoints. The present result uses a coherent repetition subspace to make all sites necessary for genuine multipartite entanglement, including an exact reduction of the convex-roof quantity to ordinary two-qubit concurrence. The two subjects differ because a state that is entangled across a fixed cut can still be biseparable. The formula also distinguishes it from undecidability of deciding positivity of an arbitrary matrix-product description: all output density matrices exist here through a fixed primitive completely positive realization. These are written proofs; external priority for the stated constraints remains provisional. [Earlier commuting entanglement result](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/TensorHaltingThresholds/Network.md) · [Stationary reconstruction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/InvariantConjectures/Quantum.md) · [Ma et al., genuine multipartite concurrence](https://arxiv.org/abs/1101.2001) · [Wootters, two-qubit concurrence](https://arxiv.org/abs/quant-ph/9709029) · [Kliesch–Gross–Eisert](https://arxiv.org/abs/1404.4466)
