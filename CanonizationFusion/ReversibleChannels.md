# Canonical inversion of a reversible channel with a fixed spectral gap

Fix a positive dyadic rational \(\delta<1\). There is a single explicit reversible stochastic channel \(K\) on a countable, logspace-decidable set of binary words with the following properties.

1. Every transition probability is positive, dyadic, and computable exactly with polynomial bit cost in the two named states. The channel has sharp total-variation contraction coefficient \(\delta\). Its spectrum on \(L^2(\pi)\), for its full-support stationary law \(\pi\), is exactly \(\{0,\delta,1\}\).
2. Equality of two observed laws \(K\mu=K\nu\), for explicitly given finitely supported rational priors, is decidable in polynomial time. The class masses give a polynomial-time complete invariant. On point priors the invariant is computable in logspace.
3. Choosing in polynomial time a canonical finitely supported rational prior with the same observed law is possible if and only if \(P=NP\). The equivalence still holds when outputs can name their support states using binary straight-line grammars instead of explicit words, and different descriptions of the same output probability measure are allowed.
4. The approximation threshold is exactly \(\delta\). Maintaining a fixed total-variation error \(\eta<\delta\) in the observed law is still equivalent to \(P=NP\), while one constant output suffices for \(\eta\ge\delta\). For \(\eta<\delta\), a worst-case polynomial-time randomized algorithm that returns the fixed approximate canonical prior with probability at least \(2/3\) per input exists exactly when \(NP=RP\).

A canonical prior here is a probability measure constant on each observed-law fibre. The observed law itself need not be written as an infinite list. We supply one explicit finite rational prior as input, so the requested output must always exist.

## A state space with known block sizes

Use a fixed logspace CNF satisfaction verifier \(V(x,w)\) whose assignment strings have length \(n=|x|\), with excess assignment bits ignored. Give the actual formula encodings a leading \(1\). Reserve \(x=0^n\) for a block with an easy short name, by accepting \(w=0^n\) for that \(x\). Other invalid formula encodings have no accepted assignment. The satisfiability problem restricted to words beginning with \(1\) is still NP-complete. For each binary word \(x\) and integer \(d\ge1\), create a block \(C_{x,d}\) of \(2^{n+1}\) states indexed by \((j,w)\in\{0,1\}\times\{0,1\}^n\). The header of every state has a type bit, the self-delimiting \(1^n0x\), the unary \(1^d0\), and the bits \(j,w\). There is exactly one state for each \((j,w)\).

If \(j=1\) and \(V(x,w)=1\), use type bit 1 and no suffix. Otherwise use type bit 0 and a suffix \(B_m\), where \(m=d\lceil\log_2(n+2)\rceil+1\), and \(B_m\) concatenates the \(2^m\) binary words of length \(m\) in lexicographic order. Call the corresponding states short and long. The state with indices \((0,0^n)\) is always long. A formula block contains a short state precisely when its formula is satisfiable. Replacing a rejected assignment by a long state keeps the block size fixed as the number of satisfying assignments varies.

Membership and the block label are computable in logspace on the explicit input. Check the type bit and verifier, and for a long state check the suffix length using arithmetic capped above the input length. If the length is correct, \(2^m\) fits a logarithmic-space counter. Reconstruct each successive \(m\)-bit label to check \(B_m\) by scans of the input. The block label itself uses at most the length of the input.

## Positive reversible transitions and their observed fibres

Assign total stationary mass \(\omega(x,d)=2^{-2n-1-d}\) to \(C_{x,d}\), uniformly within the block. The masses sum to one because
\[
\sum_{n\ge0}2^n2^{-2n-1}=1,\qquad \sum_{d\ge1}2^{-d}=1.
\]
Thus every state \(v\) in \(C_{x,d}\) has mass \(\pi(v)=2^{-3n-d-2}\). From state \(u\), resample uniformly in its block with probability \(\delta\) and from \(\pi\) with probability \(1-\delta\). In notation with \(K(v\mid u)\) the output at \(v\) from input \(u\),
\[
K(v\mid u)=(1-\delta)\pi(v)+\delta\,\frac{\mathbf 1_{\{u,v\text{ in the same block}\}}}{|C(u)|}.
\]
Both terms are reversible with respect to \(\pi\), since \(\pi\) is uniform in each block. The first term implies positivity. Parsing headers and forming the displayed dyadic numbers gives the claimed polynomial bit bound. This is the heat-bath resampling construction for a partition with a global reset. [Dyer–Greenhill–Ullrich on heat-bath chains](https://web.maths.unsw.edu.au/~csg/papers/DGU-heatbath.pdf)

On \(L^2(\pi)\) the within-block term is the orthogonal projection onto block-constant functions. The reset is the orthogonal projection onto constants. Their mixture acts by \(1\) on constants, by \(\delta\) on mean-zero block-constant functions and by \(0\) on functions of conditional mean zero in each block. All three subspaces are nonzero, proving the spectrum assertion. The global reset cancels in any difference of priors. The remaining Markov operator is nonexpansive in total variation, and equality in the contraction estimate is achieved by two point priors in different blocks.

Let \(q_{x,d}=\mu(C_{x,d})\). The observed law at \(v\in C_{x,d}\) is
\[
(K\mu)(v)=(1-\delta)\pi(v)+\delta\,q_{x,d}/|C_{x,d}|.
\]
Since \(\delta>0\), equality of observed laws is exactly equality of all block masses. An explicit finite rational prior has only finitely many nonzero masses. Sort its support by block labels, add rational weights, reduce fractions, and omit zero weights. Standard rational arithmetic has polynomial bit cost because the total bit length of denominators bounds the bit length of their product. This gives the claimed complete invariant. The fibre of each such law is the product of probability simplexes on the blocks with positive mass, scaled by those masses.

## Why canonical inversion is hard

First consider grammar-compressed outputs. A binary straight-line grammar with \(s\) concatenation rules generates at most \(s(m-1)\) distinct substrings of length \(m\ge2\). Indeed, assign an occurrence of each distinct substring to the lowest concatenation node in its derivation tree whose expansion contains that occurrence. The occurrence crosses the cut at that node. For each rule, at most \(m-1\) distinct substrings cross its cut. Every length-\(m\) binary word occurs in \(B_m\). Consequently any grammar that generates a long state has at least \(2^m/(m-1)\) concatenation rules. In the compressed representation each positive-mass support state is given by a finite straight-line grammar or by a start variable of a shared finite straight-line grammar. The same lower bound applies when there is sharing. [Charikar et al., The Smallest Grammar Problem](https://www.cs.ucla.edu/~sahai/work/web/2005%20Publications/TransOnInfoTheory2005.pdf)

Suppose the canonical-inversion algorithm takes at most \(C(s+1)^k\) steps on input length \(s\). Fix \(d>k+1\). A point prior on any short state in \(C_{x,d}\) has an explicit encoding of length \(O_d(n+1)\). On it, for all sufficiently large \(n\), the procedure cannot write a grammar generating even one long state in that block, since \(2^m/(m-1)=\Omega_d((n+2)^d/\log(n+2))\). The same is true a fortiori with explicit outputs. The output prior must be supported on \(C_{x,d}\), by preservation of block masses and nonnegativity.

On a formula \(x\), form the explicit long point prior at indices \((0,0^n)\) for that fixed \(d\). Its length is polynomial in \(n\). If \(x\) is satisfiable, its output is the same probability measure as the output on any short point prior in the class. All states of positive mass in this measure are short. If \(x\) is unsatisfiable, every state in the block is long. The type bit of any positive-mass support state decides SAT. For grammar output this bit is obtained by following left children from the appropriate start variable. The finitely many short formula lengths can be decided separately. This proves \(P=NP\).

Conversely, under \(P=NP\), process each positive block mass from the complete invariant. Compute the shortlex least valid state of that block by existential prefix tests. Its length is bounded by the length of the shortest listed support state in that block. Guessing and validating a state up to that length is an NP test. Finding its minimum length and extending one bit at a time yields the same state from every prior with the same observed law. Return the finite probability measure placing each block mass on the selected state. This is an explicit polynomial-time algorithm and also gives grammar output by literal grammars.

Thus even exact access to a polynomial-time complete invariant, strict positivity, reversibility and a uniform spectral gap leave a canonization problem of the full worst-case difficulty. The proof uses finite priors throughout. Its obstruction is the cost of selecting one measure consistently across a fibre, whereas any given prior already witnesses that its observed law is attainable.

## Approximate canonical inversion

Now require the output \(\nu\) to depend only on the exact observed law \(K\mu\), and permit \(\|K\nu-K\mu\|_{\mathrm{TV}}\le\eta\). Thus output constancy is still imposed on exact equivalence classes. For a point input in \(C_{x,d}\), writing \(q'_{x,d}=\nu(C_{x,d})\), the block formula gives
\[
\|K\nu-K\mu\|_{\mathrm{TV}}=\delta(1-q'_{x,d}).
\]
Indeed, both laws have the same reset component and the block-wise uniform components have disjoint supports on distinct blocks. For \(\eta<\delta\) the output must contain at least one state of positive mass in \(C_{x,d}\). When \(x\) is satisfiable, the short input rules out long states in that block on the canonical output. When \(x\) is unsatisfiable, the block has no short state. On the long input, it suffices to find a short output state of positive mass with label \((x,d)\). In a grammar representation test the fixed-length header and verify the purported assignment without expanding unrelated states. A grammar's expansion length capped above a polynomial bound is computed recursively on its directed acyclic graph. If it has the required length for a short state in this block, the expansion can then be read in polynomial time. This proves the deterministic lower implication also for approximate output. The exact construction gives the reverse implication. At \(\eta=\delta\) or larger, the global contraction estimate shows that any fixed point prior works as the output on all inputs.

For the randomized version assume that for each observed law one fixed prior satisfies the error guarantee and is returned with probability at least \(2/3\) on every input yielding that law. The short input has at least one run returning that prior, so a worst-case polynomial clock still excludes long support states in the target block from it. Consequently the test on the long input finds a valid short state with probability at least \(2/3\) if satisfiable. The test verifies the state and assignment individually and so cannot accept an unsatisfiable formula even on a failed run. This gives \(NP=RP\). Conversely use amplified RP feasibility queries for every minimum-length and prefix test above. An upper bound on the total number of tests is polynomial in the given prior length. A union bound yields the exact, fixed canonical output with probability at least \(2/3\) while maintaining a worst-case polynomial clock. This proves the claimed equivalence for both explicit and compressed output.

## Finite-dimensional quantum version

Fix \(n,d\) and take the computational basis consisting of all states in all blocks \(C_{x,d}\) with \(|x|=n\). There are \(D=2^{2n+1}\) basis states and \(k=2^{n+1}\) in each block. Let \(P_x\) be the orthogonal projection on the basis states of \(C_{x,d}\). On matrices set
\[
\Phi_{n,d}(X)=\delta\sum_{|x|=n}\operatorname{Tr}(P_x X)\frac{P_x}{k}
                  +(1-\delta)\operatorname{Tr}(X)\frac{I}{D}.
\]
This is a unital trace-preserving entanglement-breaking channel: measure the block and prepare its maximally mixed state with weight \(\delta\), and reset to the maximally mixed state otherwise. Every output density matrix is positive definite. The first linear operator is the Hilbert–Schmidt orthogonal projection onto the span of the \(P_x\), and the reset is the projection onto the scalar identity. On density matrices, one-half trace norm between channel outputs is \(\delta\) times total variation between their block-trace distributions. Thus the contraction coefficient is exactly \(\delta\) whenever \(n\ge1\).

Use sparse rational density matrices given by their nonzero entries, with explicit word names for both indices of each input entry. A representative must be a valid density matrix. It may name its output indices by grammars. This defines a uniform family in \(n\ge1,d\ge1\), with \(n,d\) supplied as part of the input. The polynomial-time exact or approximate canonical selection problem has the same thresholds proved above when error is measured by one-half trace norm. Equality is tested by collecting diagonal block masses. For upper bounds choose the diagonal density matrix placing each mass on the first shortlex state of its block. The length of any listed input basis state with positive diagonal mass in the block bounds the search. For the lower bound use a diagonal basis state input. A correct approximate output with error less than \(\delta\) must have a positive diagonal entry in the target block, by positivity of diagonal entries and the trace bound. The short-input capacity bound excludes every long name in that block from the canonical output on a satisfiable input. On the long input, cap both index expansion lengths at the target short-state length. Expand and compare the two names when they fit, then check for a positive rational diagonal entry and a valid short state in the target block. The supplied matrix entries include all such names even when the output uses coherences. In particular a failed run cannot cause a false SAT acceptance, even if its claimed matrix is invalid.

The representation of basis states matters in both versions. Allowing unrestricted symbolic references to \((x,d,j,w)\) without the designated word expansion would give cheap names for every long state and would invalidate the lower-bound argument.

At error \(\eta\ge\delta\), in each finite-dimensional instance return the basis state with label \((0^n,d)\) and indices \((1,0^n)\). The reserved label makes this state short for every \(n,d\), and the contraction bound makes this constant choice valid at the threshold.
