# Reading the hypotheses for actual isomorphism

Use $G,T,S$ as in [Degrees](Degrees.md). In this chapter count the **original three positions**, so even equal degrees occupy separate positions. A cut is the length of the prefix on which a property holds. A zero cut means it fails already at $G$. The numerical rules below are implications. The [abstract realizations](Realization.md) give no evidence that a particular negative claim is true for graphs or tensors.

## 1. Thirteen profiles for unambiguous verification

Let $u$ be the UP cut and $v$ the coUP cut. UP means one accepting witness on members and zero elsewhere. Write $U=\mathsf{UP}\cap\mathsf{coUP}$.

**Graph rule.** If $v>0$ then $u>0$. Indeed on a positive graph comparison guess an isomorphism in vertex order. At each step certify the impossibility of each smaller unused image extending the preceding choices. These are negative isomorphism queries with pinned vertices. Color corresponding pins alike and distinctly, encoding colors by attaching a different number of leaves, at least two, to each original vertex of each color. Original vertices have degree at least two and their leaf counts determine their colors. A coUP test for $G$ provides exactly one proof per required negative. Thus only the first isomorphism passes, in one way. See [Graphs](../TensorUnambiguityWorlds/Graphs.md).

Use B for both, Y for UP alone, N for coUP alone and a dash for neither. Each entry gives the statuses in order $G,T,S$.

| $u$ versus $v$ | 0 | 1 | 2 | 3 |
| --- | --- | --- | --- | --- |
| 0 | – – – | impossible | impossible | impossible |
| 1 | Y – – | B – – | B N – | B N N |
| 2 | Y Y – | B Y – | B B – | B B N |
| 3 | Y Y Y | B Y Y | B B Y | B B B |

This refines the [nine two-tensor profiles](../TensorUnambiguityWorlds/README.md). Every off-diagonal entry separates UP from coUP. If $u<3$ then $\mathsf{UP}\ne\mathsf{NP}$ by explicit matrix witnesses for $S$. If $u=v=3$ there is no converse equality claim. The missing UP and coUP statuses of even a single problem rule out P for that problem and every later one.

## 2. Every boundary has a consequence

Put $A=\mathrm{EP}\cap\mathrm{MNP}$. Write $p,q,c$ for the P, QP and coNP cuts and $a,e$ for the cuts of **negative** membership in $A$ and EP. All positive sides lie in $A$ by [Targets](../IsomorphismAndRestrictedCounts/Targets.md). The tensor assertions using this result inherit its two counting dependencies. Then

$$
 p\le\min(u,v)\le v\le a\le e\le c\le3,\qquad
 p\le q,\qquad q\ge1.
$$

The QP lower bound uses [Babai](https://arxiv.org/abs/1512.03547). A UP witness gives the count one allowed by both EP and MNP. Every EP verifier is an NP test. The following are exact readings for any selected problem $X$, or for a tagged collection with the last selected problem at position $i$.

| Condition | Equivalent assertion |
| --- | --- |
| $i\le p$ | $\mathsf{TotP}^X=\mathsf{TotP}$ |
| $i\le\min(u,v)$ | $\#\mathsf P^X=\#\mathsf P$, equivalently $\mathsf{UP}^X=\mathsf{UP}$ |
| $i\le a$ | $\mathsf P^X\subseteq A$, equivalently exact adaptive transcripts with both power-of-two and Mersenne survival |
| $i\le e$ | $\mathsf P^X\subseteq\mathrm{EP}$, equivalently exact adaptive transcripts with power-of-two survival |
| $i\le c$ | $\mathsf{NP}^X=\mathsf{NP}$, equivalently $\mathsf{SpanP}^X=\mathsf{SpanP}$ |
| always | $\mathsf{GapP}^X=\mathsf{GapP}$, equivalently simultaneous lowness for the two exact Fourier models at 2 and 3 |

The transcript rows follow from [Acceptance](Acceptance.md). For classical lowness compare [Ivanashev](https://arxiv.org/abs/2507.04110) and [Queries](../TensorUnambiguityWorlds/Queries.md). A TotP function counts all paths minus one. Its positivity is testable by following the deterministic prefix to the first split. An oracle bit can trigger exactly one split, giving the converse, and P queries can be removed deterministically. For unsigned path counts simulate every answer by its unique certificate. Conversely each polarity's indicator is an oracle count, so elimination gives both UP tests. The UP equality follows by the same simulations. For NP and distinct outputs (SpanP), any number of correct certificates suffices. Conversely the support of each SpanP function is in NP. For gaps, sum over proposed histories with the product of true-answer selectors. Exactly one history has weight one. See [Quantum](Quantum.md) for the selectors and the coherent analogue.

Each of $p,q,\min(u,v),a,e,c$ must end an adaptive degree block, unless zero. For $a,e$ this follows by composing the deterministic oracle programs in the equivalent assertions. Thus **any** one of these cuts strictly between adjacent problems $X,Y$ proves $Y\notin\mathsf P^X$. At an $a$ boundary, for example, even $\mathsf P^Y\subseteq A$ fails while $\mathsf P^X\subseteq A$ holds. At an $e$ boundary the analogous difference witnesses failure of exact dyadic transcript simulation.

The separate cuts $u,v$ always end many-one blocks but need not end adaptive blocks by the abstract results. A change Y to neither costs a many-one degree and can leave even truth-table access unchanged. The reverse direction of a class implication matters here.

## 3. Additional classes and contradictions

For every complement-closed class closed under polynomial-time Turing reductions the only possibilities are prefixes ending at adaptive boundaries. Examples include P, QP, ZPP, BPP, BQP with classical decision queries, PSPACE, EXP and P/poly. For ZPP concatenate the expected polynomial bounds over a polynomial number of calls. For BPP or BQP amplify per call and use the first-error union bound on the truthful path. For BQP a classical adaptive driver needs only classical outcomes. For P/poly supply circuits for every query length up to the polynomial bound. For deterministic time or space bounds substitute the deciding algorithm. One should check closure separately for classes below P or with special promise conventions.

Here are useful combined tests.

* If $T\in\mathrm{BPP}$ but $S\notin\mathrm{BPP}$, then $S\notin\mathsf P^T$ and $T\not\equiv_m S$. If also $S\in\mathrm{BQP}$, this world separates BPP from BQP by $S$. The latter quantum membership alone cannot supply an ordinary reduction.
* If $T$ lacks the negative EP verifier but $G$ has it, then $T\notin\mathsf P^G$. If additionally $S$ has a negative Mersenne verifier, it transfers MNP to $\bar T$. The transcript argument for $A$ also needs EP, and the compatibility of these hypotheses is left open. A negative **pair** of EP and MNP tests for $S$ would contradict the hypothesis directly.
* If $\bar T\le_m S$ then $a\ge2$. If also $\bar G\notin\mathrm{EP}$, the two assumptions are inconsistent. More generally any $Y$ in the chain with $\bar X\le_m Y$ gives $\mathsf P^X\subseteq A$ by the positive result for $Y$ and the transcript law.
* If $S\le_T T$ then $a,e,c,p,q,\min(u,v)$ cannot be 2. If $S\le_m T$ then **no** many-one downward class distinguishes the two on either polarity. Conversely universal indistinguishability under the specified closure gives the corresponding reduction by [Degrees](Degrees.md).
* If a later problem belongs to one class and an earlier problem lies outside another, the first class cannot be contained in the second whenever the first is many-one downward. For example $S\in\mathrm{BQP}$ and $G\notin\mathrm{P/poly}$ would give $\mathrm{BQP}\not\subseteq\mathrm{P/poly}$. This conclusion needs neither a direct separation proof between machines nor a reverse reduction.

## 4. Hardness assumptions

Let $X$ be any of the three. Since $X\in\mathsf{NP}$,

$$
 \mathsf{NP}\subseteq\mathsf P^X
 \iff \mathsf P^X=\mathsf P^{\mathsf{NP}} .
$$

The implication to equality substitutes the decision procedure for SAT. In that world the following equivalences all hold at once.

| Property of $X$ | Equivalent collapse |
| --- | --- |
| $X\in\mathsf P$ | $\mathsf P=\mathsf{NP}$ |
| $X\in\mathsf{coNP}$ | $\mathsf{NP}=\mathsf{coNP}$ |
| $X\in U$ | $\mathsf{UP}=\mathsf{NP}=\mathsf{coNP}$ |
| $\bar X\in A$ | $A=\mathsf{NP}=\mathsf{coNP}$ |
| $\bar X\in\mathrm{EP}$ | $\mathrm{EP}=\mathsf{NP}=\mathsf{coNP}$ |

Indeed in each row the relevant closed simulation contains $\mathsf P^X$, hence both NP and coNP, and lies inside NP. In the last two rows use the transcript inclusions. The converses use $X\in\mathsf{NP}$. The hypothesis also gives $\mathsf{NP}\subseteq\mathsf{SPP}$ by gap simulation, hence $\mathsf{SpanP}\subseteq\mathsf{GapP}$ by summing the NP predicate of output occurrence.

Even $\mathsf{NP}\subseteq\mathsf{BPP}^X$ would collapse PH to its second level. To see this, take a bounded-error oracle decider for a coNP language, amplifying error below $1/10$. Arthur sends its random tape and asks for a consistent accepting transcript with ordinary witnesses for all yes answers. For each no answer Arthur secretly chooses one of the two objects at random, acts by a uniform group element, and asks Merlin which side was used. Repeat independently a constant number of times. Correct no answers have disjoint orbits. A false no answer gives identical distributions so all its guesses succeed with probability at most $2^{-k}$ for $k$ repetitions. Invalid instances are handled deterministically. These challenges run in parallel after the transcript is fixed. A true instance has a truthful accepting transcript on at least nine tenths of tapes. On a false instance except on at most one tenth of tapes a false claim is needed.

Uniform choices may be approximated to negligible total variation with polynomially many fair bits. Use permutation ranks or rejection of singular matrices, whose invertible fraction is bounded below by the positive product $\prod_{j\ge1}(1-2^{-j})$. Adjust a general linear matrix to determinant one by multiplying one row by the inverse determinant. Every special-linear output has the same number of preimages. Cap rejection, including uniform field sampling, at polynomially many attempts. This gives constant-round private-coin proofs for coNP, so apply [Boppana, Håstad and Zachos](https://www.sciencedirect.com/science/article/pii/0020019087902328).

Under the stronger hypothesis that $X$ is many-one NP-hard, all later levels are many-one equivalent to it and the last cross-sign index into its degree is **exactly** the coNP cut in the merged chain. Indeed $\bar Y\le_m X$ now holds exactly when $\bar Y\in\mathsf{NP}$. The complete degree therefore determines the whole negative NP profile, even when it is not itself self-complementary.
