# Tensor comparison by projected groups and determinant characters

Consider dense three-tensors over explicit finite fields $k=\mathbb F_q$ of characteristic $p$, with named modes and input length $N$ in bits. Comparison allows ordinary invertible maps, special-linear maps, or prescribed determinants on any subset of the modes. A count is the number of actual triples of maps. A unique transcript for a count means that exactly one word passes a deterministic polynomial-time verifier, with the count as output, even when the count is zero. On the stated domains this gives both UP and coUP for comparison. An ambiguity bound alone concerns the positive decision and does not give the negative decision.

## How much projected symmetry is enough?

Take the projection of the source stabilizer onto one mode. Use a containing algebra $R$ on that mode with a reference map as in [the index calculation](Index.md). Full matrices always work. Write $R/J=\prod_i M_{m_i}(K_i)$ for the quotient by the radical. The following are separate routes.

* [Counting by an index](Index.md) works over varying fields. Let $S$ be the preimage in $R^\times$ of the product of the special linear groups and $L$ the actual homogeneous stabilizer projection. For $I=[S:S\cap L]$ the running time is $I^2\operatorname{poly}(N)$ with complete polynomial factorizations over finite fields. In particular polynomial $I$ suffices for a unique count transcript. The proof uses four unitriangular factors and the earlier projective slice calculation, independently of the next three arguments.
* [Uniform triangular comparison](Uniform.md) extends the earlier basic label argument to give at most $\min(q^{2h},I^2)$ accepting words in polynomial verification time. Here $h$ is the codimension of the reduced connected ordinary geometric projection in the group of units, subject to the scheme containment in the index calculation. Polylogarithmic $h\log q$ or $\log I$ gives quasipolynomial ambiguity. The field factorization transcripts here and above concern **polynomials**, without an assumption of efficient integer factorization.
* [Full individual projections](Panels.md) gives a unique count transcript when the image on each matrix factor contains a Sylow $p$-subgroup of that factor. The factors can be arbitrarily dependent. Section 6 realizes this on concise tensors with exponentially large joint index.
* [Partial joint projections](Loss.md) gives a unique count transcript if the **joint** index in the product of general linear groups has polynomial $p$-part. Individual projections need not contain full Sylows. In particular a single mode with this property suffices when using the full matrix algebra.

The last two count results assume their respective group conditions at both ends and charge no index in $1+J$. They use the uniform triangular argument and earlier research proofs identified there. Their projection tests use no supplied generators. None of these results assumes a unique-maximum certificate theorem.

## Two other routes

[Linear congruences on graph pieces](Boundary.md) gives permutation transport with shifts of arbitrary binary modulus on graphs excluding a subdivision of $K_h$ for $h=O(\log N/\log\log(N+4))$. A version with small explicit alphabets admits $h=2^{O(\sqrt{\log N})}$. This uses the specified theorems of [Ye](https://hexagonmath.org/2701.00751v1). Section 7 applies the proofs to the graph of the tensor's pair algebras and triangle entries, giving unique count transcripts on the indicated domains, including multiplicity one over varying fields.

[Repeated signed bits](Entropy.md) puts **special-linear isomorphism** in NISZK on ordinary-equivalent inputs with known ordinary orbit size when the prime factorization of $q-1$ is supplied or efficiently available. There are also variants avoiding that factorization. The method needs no list of possible determinant images. Knowing one additional integer, the number of tests trivial on the image, gives the reverse direction too. For example this integer is one for a quotient of prime order in the factored version, even if the prime is unknown.

## Context and scope

[Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135) study reductions among classical group actions. [Qiao and Zhang](https://arxiv.org/abs/2612.33273) give a $q^{O(n)}$ bound for ordinary cubic tensor isomorphism of side $n$. [Chen and Li](https://hexagonmath.org/pdf/2612.12053v1) give a higher-order transport extension using a cubic transporter result. The bounds above instead measure accepting words, exact counts under projection hypotheses, or entropy gaps under orbit promises. The source notes identify the specific algebraic and group algorithms used in each proof.

These are informal arguments. Cited research results are dependencies whose full proofs have not all been independently audited. No priority claim is made. We do not obtain an unrestricted reduction of special-linear to ordinary comparison, or unrestricted quasipolynomial ambiguity, FewP, UP and coUP, or coNISZK for the tensor problems. The graph argument does not give a general graph isomorphism bound.
