# Four problems on finite group actions and counting

These notes address four entries in the [ProofAtlas Top 500, December 23, 2026 edition](https://www.proofatlas.ai/open-problems/). The numbers refer to that edition. Each note gives a partial result with a proof. All four unrestricted problems remain open in this work. The arguments are research drafts and priority has not been established.

## Results and limits

### 441. Abelian planar difference sets

The [planar difference set note](planes.md) bounds the number of admissible orders $n\le X$ with at least two distinct prime factors by $O(X/(\log X)^{3/2})$. For any fixed $A\ge2$, apart from $O_A(X/(\log X)^A)$ composite orders, the group order factors as $(d^2+d+1)q$ with $q$ prime and $d^2+d+1<(\log X)^{8A}$. The small factor is the size of a subgroup fixed by a nonidentity multiplier. The bound allows individual exceptions to the prime-power conjecture. The starting point for comparison is [Peluse’s asymptotic theorem for cyclic point groups](https://arxiv.org/abs/2003.04929).

### 343. Higman’s PORC conjecture

The [group enumeration note](porc.md) gives a finite criterion at each exponent $n$ for whether the number of groups of order $p^n$ is polynomial on residue classes of primes. When the generator and nilpotency class bounds are fixed, even the best density of agreement with such formulas is effectively eventually periodic in $n$. The unrestricted count requires varying both bounds with $n$. The proof gives no uniform cutoff along that diagonal.

### 224. Graph reconstruction

[Vertex reconstruction from degree classes](reconstruction.md) proves reconstruction for equitable degree partitions when the average length of a maximal run of consecutive degrees is at most two. In particular it covers two equitable degree classes with arbitrarily many isomorphism types of vertex-deleted cards. Independently of the degrees, for any fixed $0<c<1/(2\sqrt{2})$ and sufficiently large $n$, reconstruction holds if some scalar shift of the adjacency matrix has rank at most $c\sqrt n$. The two criteria together still leave graphs with arbitrary degrees and large shifted ranks untreated. The switch argument builds on [Zinchenko’s two-card-type theorem](https://arxiv.org/abs/2611.13728).

### 392. Dade’s projective conjecture

The [projective character note](dade.md) gives a family of congruences equivalent to the universal numerical projective identities at a fixed prime and defect. It also proves an unconditional symmetry-preserving identity after summing over defects. The congruences for individual defects are the unresolved part. The target is [Rossi’s Conjecture 2.5.3](https://elekpub.bib.uni-wuppertal.de/ubwhsmig/download/pdf/6826134#page=28).

## How the methods connect

The planar argument uses the kernel of a scalar action twice. A large kernel forces a subplane, and a small fixed subgroup forces a common divisibility condition. A determinant correction in a matrix centralizer then makes the congruence counts uniform. In the group-counting argument an integral over stabilizers removes the multiplicity of lattice presentations. A finite quotient of a matrix algebra detects vanishing of the resulting trace functions.

In reconstruction each card comparison gives a column recording the changed neighbors. A rank argument on a terminal component forces the corresponding vertex set to be a module. For Dade’s problem, inserting or deleting one subgroup in a chain preserves an entire character coordinate, including its symmetries. In both arguments the useful choice is to retain the whole set of local data until after the cancellation or rank calculation.
