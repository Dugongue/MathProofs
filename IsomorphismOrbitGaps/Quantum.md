# Exact two-message verification and the spectrum of transporter witnesses

Throughout, the objects are explicitly encoded and a finite group $G$ acts on the left in polynomial time. Its elements have unique polynomial-length encodings and efficient group operations. Write
$$
T=\{g\in G:gx=y\},\qquad A=G_x,\qquad B=G_y.
$$
We give two distinct results. The first uses no stabilizer information and two messages. The second uses a quantum witness and given subgroups, which may be proper.

## 1. No stabilizer data

**Theorem 1.** Suppose $M=|G|$ is polynomial-time computable with efficient ranking and unranking by $0,\ldots,M-1$. Orbit equivalence has a two-message honest-verifier quantum statistical zero-knowledge proof with **completeness one and soundness zero simultaneously**, using just Hadamards and classical reversible gates. For every polynomially bounded positive integer $p$, the protocol can be chosen so that on a yes input, **every** strategy accepted with probability at least $1-\epsilon$ gives a joint verifier view immediately after the reply at trace distance at most
$$
2\sqrt{2^{-2p}+4\epsilon}
$$
from the same polynomial-time simulated state. The bound includes the returned message. The honest prover runs in polynomial time given any transporter. The verifier sends one quantum register and receives a register of the same length.

This applies to GI and dense finite-field tensor comparison under general linear, special-linear or mixed actions, including rectangular arrays and varying order. This is a statement about a single protocol, including its two exact errors. It uses the [honest-verifier simulation framework of Watrous](https://arxiv.org/abs/quant-ph/0202111). For general perfect-completeness transformations see [Liu and Vidick](https://arxiv.org/abs/2609.15926).

### Indexing the groups

Permutations use successive choices from the remaining points. To rank a general linear matrix over $\mathbb F_q$, choose its columns successively. Given $j$ independent columns complete them to a basis deterministically by scanning standard vectors. The next column has arbitrary first $j$ coordinates in that basis and a nonzero remaining tuple, giving $q^d-q^j$ choices in dimension $d$. Use radix $q$ and skip the zero tuple for that part. For a special-linear matrix use this rule through the penultimate column. In the last column the first $d-1$ coefficients are arbitrary and the last is uniquely forced by determinant one, since it multiplies the determinant of the completed basis. This works also for $d=1$. Rank field elements by their coordinates in the supplied polynomial presentation. Combine the indices by mixed radices. All bit lengths and arithmetic costs are polynomial in the dense encoding. The same argument permits any polynomial list of shared modes and dual actions with the indicated acting groups.

### The protocol

Take $L=\lceil\log_2 M\rceil+2p+1$, $D=2^L$, $J=M\lfloor D/M\rfloor$ and $\delta=1-J/D\le2^{-2p}$. An index $i<J$ is **good**. On good indices use $g_i$ of rank $i\bmod M$, and on the remaining indices take $g_i=1_G$. For an object $z$ define
$$
|\Psi_z\rangle=D^{-1/2}\sum_{i<D}|i\rangle|[i<J]\rangle|g_i z\rangle .
$$
The verifier prepares $|\Psi_x\rangle$ using exactly $L$ Hadamards and reversible computation, clearing all work registers. It sends only the index register and keeps the flag and label. The prover returns an $L$-bit quantum register.

Given $\tau x=y$, the honest prover permutes the indices in each complete block of size $M$ by $g\mapsto g\tau^{-1}$. On the leftover block it need only return the rank of $\tau^{-1}$ in the first complete block. More precisely, implement an isometry which appends the same zero environment on all good indices and, on a leftover index, appends that index with a distinct nonzero tag. The images are orthonormal and the map and its inverse on its image are efficient. The prover retains the environment. This description allows a fully coherent verifier.

The verifier uses the following checks, controlled by its private flag.

* On a bad flag, interpret the response as a group rank below $M$, rejecting out-of-range ranks. Accept precisely if the indicated element carries $y$ to $x$.
* On a good flag with returned index $i$ and retained label $z$, first require $i<J$ and $g_i y=z$. Coherently erase the label using $i$. On the surviving index space test invariance under the following involution. Draw a uniform $L$-bit mask $u$. Swap $i$ with $i\mathbin{\mathrm{xor}}u$ when both are good, leaving $i$ unchanged otherwise. Use the plus outcome of the Hadamard test for this permutation.

Classical random bits and intermediate projective checks can all be implemented with coherent random registers and deferred measurements. In particular the good-flag equality check stores just its predicate bit and must not measure the index or the label separately.

### Analysis

On an honest yes instance the good branch after the reply is the normalized state
$$
|F_y\rangle=J^{-1/2}\sum_{i<J}|i\rangle|1\rangle|g_i y\rangle .
$$
Right translation of the original group element proves this formula even when many group elements give the same object. After erasure the index state is uniform on the good set, so every involution fixes it. The leftover branch passes its direct test as well. On a no instance the private good-flag labels have support only in $Gx$, disjoint from $Gy$, independent of the prover's channel. The leftover test cannot pass either. This proves both exact claims.

For the quantitative statement, the mean of the involution matrices on the good index space is
$$
\delta I+(J/D)|+\!_J\rangle\langle+\!_J|,
\qquad |+\!_J\rangle=J^{-1/2}\sum_{i<J}|i\rangle .
$$
Each good destination occurs for one mask and the other $D-J$ masks fix the starting index. The mean acceptance operator of the plus test is half the identity plus half this matrix. On the complement of $|F_y\rangle$ within the good branch the whole check thus has norm at most $1-J/(2D)\le3/4$, including the invalid subspace. The verifier's flag has fixed bad weight $\delta$ by locality. Therefore for the joint state $\sigma$ at receipt,
$$
\langle F_y|\sigma|F_y\rangle\ge1-\delta-4\epsilon .
$$
The efficient simulator prepares $|\Psi_y\rangle$, whose squared overlap with $|F_y\rangle$ is $1-\delta$. By the pure-state trace distance bound and the triangle inequality the distance to the simulator is at most $\sqrt{\delta+4\epsilon}+\sqrt{\delta}$, as claimed. The pure-state bound for a mixed $\sigma$ follows by convexity and concavity of the square root applied to its spectral decomposition. Earlier verifier states are prepared directly and later operations contract trace distance. Taking growing $p$ proves honest-verifier statistical zero knowledge. $\square$

The negligible branch carries a real transporter. This is why the claim is statistical simulation. Dropping that branch and just accepting there could introduce soundness error. Rejecting there could introduce completeness error. No exact sampler for a non-dyadic uniform distribution has been assumed. There is no assertion about a malicious verifier.

The same reasoning allows any prescribed number of simultaneous copies. For example, for honest simulation take a tensor product of the simulators and sum their distances. For an arbitrary joint prover passing all checks with probability $1-\epsilon$, each marginal meets the same acceptance lower bound. The product of the commuting rank-one target projectors has expectation at least $1-r(\delta+4\epsilon)$ for $r$ copies. Hence the full view is within $2\sqrt{r(\delta+4\epsilon)}$ of the product simulator, also for correlated replies.

## 2. Two-sided symmetries and exact counts of perfect quantum witnesses

Supply generators for any $L\le B\times A$, acting by $(b,a)g=bga^{-1}$. Check the generators individually. Write $d$ for the number of $L$-orbits in $T$, zero for an empty transporter set. For $L=K\times H$ this counts double cosets $K\backslash T/H$. Correlated actions are allowed as well.

**Theorem 2.** For every $j\ge1$ in unary and polynomial accuracy parameter $p\ge1$, a polynomial-time one-message quantum verifier has eigenvalue one with multiplicity exactly
$$
\binom dj,
$$
with all other eigenvalues at most $2^{-p}$. Consequently,

* Testing $d\ge j$ belongs to $\mathsf{QMA}_1$, even for exponentially large $d$.
* With the promise $d\le j$, testing $d=j$ belongs to $\mathsf{UQMA}_1$. In particular orbit equivalence belongs to this class when on positives $d$ is a specified polynomially bounded integer $j$.
* For $j=1$ a polynomial bound on $d$ gives $\mathsf{FewQMA}$ with perfect completeness. A single orbit suffices for $\mathsf{UQMA}_1$, even if neither supplied projection is the full stabilizer.

Quantum multiplicity means dimension of the accepting space. We combine the group invariance test of [Watrous](https://arxiv.org/abs/cs/0009002) with the exterior-power method of [Jain, Kerenidis, Kuperberg, Santha, Sattath and Zhang](https://theoryofcomputing.org/articles/v008a017/).

**Proof.** First project onto the space $\mathbb C[T]^{\otimes j}$ by coherently checking that all registers are valid transporters. The invariant space $W$ on one register has the normalized orbit sums as an orthonormal basis. Act independently by $L$ on every register and allow permutations of the registers with the sign of the permutation as a phase. This is a unitary representation of $L^j\rtimes S_j$. Its invariant space on the projected registers is $\bigwedge^j W$. Indeed averaging the independent actions restricts each factor to $W$. The signed permutation condition then requires alternating coefficients. In the orbit basis a repeated index forces zero and each increasing $j$-tuple gives one independent alternating tensor. This proves the dimension formula including $j>d$.

Use [Babai's generation theorem as stated in Watrous, Theorem 1](https://arxiv.org/pdf/cs/0009002#page=6) on this semidirect product with generators in the individual factors and adjacent swaps. It has polynomial-bit unique encodings and efficient group operations. For $s$ encoding bits take per-element error $2^{-s-5}$, giving total variation below $1/16$. Every sample lies in the group. For the sampled unitary $U$, require the plus outcome of a Hadamard test. Its effect is $(2I+U+U^\dagger)/4$. The exactly uniform average is $(I+\Pi)/2$ with $\Pi$ the invariant projector. The implemented average fixes the invariant subspace exactly. Its quadratic form on any unit vector differs from the uniform average by at most the variation error since probabilities lie in $[0,1]$. On the orthogonal complement the acceptance probability is at most $9/16$.

The unnormalized map on the witness for a plus outcome is $(I+U)/2$. It fixes the desired subspace and preserves its orthogonal complement. Repeat with fresh choices on the same witness, requiring all tests to pass. In the complement the squared norm contracts in expectation by a factor at most $9/16$ per test even conditional on earlier successful choices. On the desired space the action remains the identity. The initial invalid space is rejected. Thus $2p$ tests suffice, with no extra witness copies for amplification. $\square$

For edgeless graphs let $H=S_{n-1}$ fix one point and let $K$ be generated by an $n$-cycle. Transitivity of $K$ on $S_n/H$ gives $d=1$ although the indices are $n$ and $(n-1)!$. Both indices can even grow exponentially in a parameter. Compare the disjoint union of $2s$ cliques of distinct sizes $2,\ldots,2s+1$ with itself. Take the symmetric groups of alternating components on the left and of the remaining components on the right. Their product is the full group, so $d=1$ while each index is at least $2^s$. These examples distinguish the hypotheses without suggesting hardness of the examples.

For $K=1$ the count on positives is $[A:H]$. For self-comparison the theorem gives a perfect-completeness quantum test for index at least $j$. For $j=1$ and no symmetry information the dimension on positives is $|A|$. This does not establish a unique quantum witness for unrestricted isomorphism.
