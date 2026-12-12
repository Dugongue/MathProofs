# Tensor degeneration, rank distance and isomorphism

**Status.** Six proof drafts. The arguments have not been independently refereed. The arithmetic assumptions and the scope of each result are listed below.

## Main results

| Question | Answer in these notes | Proof |
|---|---|---|
| Are degenerations by rational polynomial curves decidable? | No. The problem is computably enumerable complete for one fixed target pencil, even with fixed diagonal weights after a constant basis change and with a solution over every completion. | [Rational curves, §§1–7](Degeneration.md) |
| Can the rational obstruction survive equal formats, full support or a single change of basis? | Yes. Both tensors can be concise. The construction also works for alternating and symmetric tuples, two-step Lie algebras with centre equal to derived algebra, commutative algebras with zero triple products, and homogeneous forms of every fixed degree at least three. | [Extensions, §§8–9](Degeneration.md) |
| Is a rational matrix space spanned by rank-one elements? What is the complexity of restriction with one invertible mode? | Both encode polynomial feasibility. The rank-one basis question remains undecidable on integral lattices, even with a fixed unit-tensor source for restriction and just one varying target slice. | [Rank-one bases, §§4–8](Distance.md) |
| What happens at fixed positive rank distance from an orbit? | Every fixed $k\ge1$ already encodes polynomial feasibility. Over each fixed finite field the decision problem is NP-complete. Every constant multiplicative gap is NP-hard. Bounded integral witnesses also give NP-completeness. | [Distance, §§1–3](Distance.md) |
| Can integral-pencil certificates handle reducible determinants and singular pencils? | All integral $2\times r\times s$ isomorphism instances are in NP. The large matrices can require exponential bit length already for irreducible pencils in each fixed square size $n\ge2$. | [Pencils](Pencils.md) |
| How small a rational tensor encodes conic solvability? | A $3\times3\times3$ tensor with symmetric slices suffices. The two neighboring concise formats $3\times3\times4$ and $3\times4\times4$ also work. | [Conics, §1](Rational.md) |
| Must rational tensor comparisons have polynomial-height entries? | No for growing formats. Coefficients $0,1,2$ suffice to force an entry of at least $2^{m-1}$ bits in dimensions $O(m^2)$. | [Witness height, §2](Rational.md) |
| Does short-isomorphism hardness persist with one central generator? | Yes. Even a single unimodular alternating matrix compared to the standard form gives NP-completeness at every fixed bound $N\ge1$, promised optimum $N$ or $N+1$. Two varying presentations give a gap from $1$ to above $2^{n^{1-\epsilon}}$. | [Heisenberg presentations](Stem.md) |
| Are large characteristic or a small common splitting degree necessary for the distinct-size isometry algorithm? | Neither is needed. Decision and exact transporter counts take Las Vegas polynomial time, deterministic with supplied split eigenvalues. Odd characteristic also permits arbitrarily many binary orthogonal residue factors. | [Isometries](Isometry.md) |

## Main proof ideas

**Rational degeneration.** A matrix with no nonzero rational singular direction cannot approach a regular pencil whose determinant vanishes at both coordinate points. Normalizing two Laurent parameter columns proves this even if the outer maps have poles. The construction realizes the required zero set by a determinant containing only powers of a field norm and of a sum of squares. The norm contributes no unwanted rational zero. Section 7 gives a direct degree-four construction and the local promise. Section 9 handles the extra ambiguity from mixing variables in cubic forms.

**Distance and spanning.** An identity block on the last slice makes the distance exactly an affine minimum matrix rank. For spanning, private rows and columns give a basis of rank-one products for the entire kernel of one specified entry. In the integer version the essential issue is that coprime nonunits could jointly generate the marker ideal. Section 7 resolves it by arranging integral solutions on yes instances and no rational solution on no instances.

**Integral certificates.** The delicate parts are approximating determinant-one matrix factors at the bad primes and checking divisibility after returning to the original lattices. Lemma 2 and §5 treat these separately. The finite-field isometry note uses a different method. Its prime-field complement construction in §3 and its synchronization of field embeddings in §4 are the key checks.

## Sources and boundaries

* For rational undecidability the notes use the [Bhargava–Burungale preprint](https://arxiv.org/abs/2611.16130v2) and [Poonen's projective construction](https://math.mit.edu/~poonen/papers/chatelet.pdf). The stronger simultaneous statement for subrings of a fixed totally real field uses [Burungale–Bhargava](https://arxiv.org/abs/2612.08971). The reductions from polynomial systems and the determinant obstruction can be checked independently of those arithmetic conclusions.
* The finite-field result addresses a subclass of [Chen–Grochow–Qiao–Tang–Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). Arbitrary higher multiplicities and the unrestricted special-linear comparison of Question 1.9 remain open here.
* The rational curve problem here permits generically invertible maps with poles or zeros at the special point. Geometric orbit closure, ordinary isomorphism, and border rank with a unit source are separate questions. The fixed target in the curve theorem and the fixed unit source in the exact restriction theorem belong to different constructions.
* The conic reduction does not separate complexity classes. The height example rules out polynomial bounds on plain witnesses and leaves open compressed verification for general rational tensors. The integral-pencil result does not supply a reduction of general cube isomorphism to a principality decision oracle.
* The Heisenberg height uses the forward generator images. The large gap is measured in matrix order with two varying presentations. The standard-source theorem has its own smaller gap.
