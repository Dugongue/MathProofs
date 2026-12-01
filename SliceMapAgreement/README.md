# Recovering a slice map from partial agreement

Fix a finite field \(k=\mathbb F_q\). Present cubic tensors as pencils \(A,B:k^n\to M_n(k)\), using the transporter convention \(P A(x)=B(hx)Q\). A transporter is special-linear exactly when all three determinants equal one. Assume an integer \(r=O(\log_q n)\) is given. For a fraction \(1-q^{-n^2+O(nr+n)}\) of uniform source tensors the following deterministic algorithm works against every target satisfying the stated promise.

* Ordinarily nonisomorphic targets are unrestricted.
* For an ordinarily isomorphic target, there is a supplied invertible linear map \(L\) and the actual slice map \(h\) agrees with a nonzero scalar multiple of \(L\) on a subspace of codimension at most \(r\). Equivalently, \(\min_{\lambda\in k^\times}\operatorname{rank}(h-\lambda L)\le r\). One may take \(L=I\) without supplying any information, with the corresponding restriction on the target.

On that promise, ordinary TI decision on polynomial-size instances suffices to recover a full ordinary transporter and its determinant class, or reject ordinary inequivalence. The number of queries is \(O(n q^{2r+1})\) and all additional work is polynomial for fixed \(q\) and the stated \(r\). No matched vectors or agreement subspace are supplied. A list of candidate maps can be tried at linear cost in its size.

## Uniform control of restrictions

With the stated probability \(A\) is injective, its rational stabilizer is precisely the ineffective scalars, and the following holds simultaneously for **every** subspace \(U\subseteq k^n\) of codimension at most \(r\):
\[
  S A(x)=A(x)T\ \ \text{for every }x\in U
  \quad\Longrightarrow\quad S=T=cI .
\]
To see the last assertion it suffices to take codimension exactly \(r\). There are at most \(O_q(q^{nr})\) such spaces by the Gaussian binomial formula. The slices along a fixed basis for \(U\) are independent uniform matrices. Let \(j\) be the larger of the two deficits of the largest geometric eigenspace of \(S,T\), where each deficit is \(n\) minus that dimension. For \(j>0\) the linear operator \(X\mapsto SX-XT\) has rank at least \(jn\). Over the algebraic closure, each Jordan block of size \(d\) in the other operator has at most \(d(n-j)\) dimensions of intertwiners with the operator attaining the deficit. Sum over blocks. Extending the field preserves rank.

The number of pairs with maximum deficit \(j\) is at most \(q^{2+4nj}\). For \(j<n/2\), a largest eigenspace in each factor has a rational eigenvalue by Frobenius and dimension greater than half. Subtract that scalar and factor the result through \(k^j\). For larger \(j\), the trivial count \(q^{2n^2}\) suffices. A union bound over \(U\) and the pairs is at most
\[
O_q(q^{nr})\left(\sum_{j=1}^n q^{2+4nj-jn(n-r)}
                       + q^{2-n^2(n-r)}\right).
\]
The last term is for two distinct scalars. This is \(q^{-n^2+O(nr+n)}\) for the stated range. Noninjectivity has probability at most \(q^{n-n^2}\) by testing nonzero coefficient vectors. The scalar-stabilizer bound is the earlier cubic tensor theorem. [Stabilizer proof, Theorem 1](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/LatticeProofTransfers/TensorStabilizers.md)

## Learn an agreement subspace by exact marks

Begin with one ordinary TI decision and reject a negative. All valid slice maps for a positive answer are scalar multiples of any one \(h\), and every nonzero multiple occurs by rescaling an endpoint map. One ordinary TI call can test a simultaneous list of proposed exact vector images under a slice map. Append named vectors to the slice-label sort of the linear model for the pencil \(A(x)v\). A one-dimensional sort with its field multiplication fixes the coordinate one and allows constants to be recorded as linear maps. The typed bilinear map enforces \(P A(x)=B(hx)Q\). Apply the same-field reduction for linear-model isomorphism. [Grochow and Qiao, Theorem 7.3](https://doi.org/10.1137/21M1441110)

Enumerate the nonzero vectors of a fixed coordinate window of dimension \(r+1\), for \(0\le r<n\). For each seed \(u\), test \(u\mapsto Lu\). For a successful seed only one scalar multiple \(h_u\) of \(h\) realizes this match. The simultaneous marks \(u\mapsto Lu,\ x\mapsto Lx\) now test membership in the linear space \(W=\ker(h_u-L)\). If the promise holds, the fixed window intersects a largest agreement space nontrivially by dimension. At least one seed therefore yields \(\operatorname{codim} W\le r\).

Recover \(W\) with that membership test. Maintain a list of complement vectors spanning \(C\), initially zero. For each standard basis vector \(e_i\), try all \(c\in C\). If \(e_i-c\in W\), record \(e_i-c\) as a member of \(W\). Otherwise adjoin \(e_i\) to the complement basis. Each new complement vector is independent modulo \(W\). If more than \(r\) are needed, discard the seed. After a completed scan the recorded vectors span \(W\): the complement and the recorded vectors span the space of all processed basis vectors at each step, and \(C\cap W=0\). Each seed costs at most \(O(nq^r)\) queries. The process certifies every recovered match with ordinary TI and never enumerates the elements of a high-dimensional agreement space.

## Complete all three maps

On a completed scan, solve the linear equations \(P A(w)=B(Lw)Q\) over a basis of \(W\). A genuine full transporter with slice map \(h_u\) gives an invertible solution \((P_0,Q_0)\). Every solution is obtained by multiplying this pair by an endomorphism of the restricted source pencil: the pair \((P_0^{-1}P,Q_0^{-1}Q)\) satisfies its endomorphism equations. The uniform restriction property makes the solution space one-dimensional. Take a nonzero solution. Since \(B\) is injective, the equations \(B(h'x)=P A(x)Q^{-1}\) give all columns of \(h'\) by linear algebra. Verify invertibility and the original action. The resulting determinant triple, converting the two dual conventions back to the raw tensor action if desired, is unique modulo the determinant image of the scalar stabilizer. Explicitly enumerate the two independent field scalars to test for the all-one triple. This decides the signed question even when the initial candidate \(L\) has an incorrect determinant. Without a candidate covering the actual transporter the procedure can report inconclusive.

## A broader sufficient condition from lists of line images

Suppose instead a polynomial-time routine produces polynomially many candidate lines for a queried source line. For a fixed positive pair assume its list contains the true image on at least an inverse-polynomial fraction \(\eta\) of uniformly random source lines. This hypothesis can depend on the pair and need not favor any of the previously usable slice anchors. Ordinary marked queries verify the guesses. Fix a first verified nonzero vector match, thereby fixing the scalar of \(h\), and use at most \(q-1\) tests per verified projective match to align its scale with the seed. The representatives of a proper \(d\)-dimensional subspace occupy at most \(q^{d-n}\) of the projective lines. As long as their span has dimension below \(n-\lceil\log_q(2/\eta)\rceil\), a fresh random line extends the verified span with probability at least \(\eta/2\). Thus \(O(n/\eta)\) expected rounds give a matched space of codimension \(O(\log_q n)\). The preceding completion works on the same uniform source class for that codimension. This proves exact recovery from inverse-polynomial list success; producing such lists on arbitrary targets is open.

## Scope of the approximation

A fixed candidate \(L\) covers at most \((q-1)q^{2nr}\) invertible slice maps within projective rank distance \(r\), by factoring each difference through \(k^r\). There are \(\Theta_q(q^{n^2})\) invertible maps. Consequently even polynomially many candidates chosen independently of the target cover a vanishing fraction of uniformly recoded targets for logarithmic \(r\). A target-dependent construction could evade this counting bound. The unrestricted high-density square comparison still uses the previously established expected \(q^{n/2}\operatorname{poly}_q(n)\) additional work.

One can quantify the distinction between two proposed query interfaces. If a query could test membership of \(h[x]\) in a specified target hyperplane, at most \(n+q(n-1)\) queries would recover that line: find a nonzero coordinate \(i\), then test the hyperplanes \(y_j-cy_i=0\) for \(c\in k\). The exact-mark ordinary TI construction supplies equality to a specified target line. In an abstract model exposing only such equalities for a uniformly hidden projective linear map, any \(t\)-query algorithm has probability at most \((t+1)/|\mathbb P(k^n)|\) of finding the image of a fixed line. Fix its random tape and inspect the all-negative path. Each guessed pair on that path agrees with the hidden map with probability \(1/|\mathbb P(k^n)|\), and the final guess has that same marginal probability. A union bound proves the claim, even allowing queries at different source lines. Raw tensor data and general ordinary TI instances are available to the original problem, so this calculation concerns only the abstract equality interface.

## Verification

The complexity and density statements are written proofs. The [Lean companion](Core.lean) formalizes the scale uniqueness used in the two-mark query. The [finite control](check.py) exhaustively exercises the deterministic agreement-space learner on the promised invertible maps in dimension three over the field of order three at radius one, using the exact mathematical answers to the marked queries.
