# Completions of a real-Hadamard pair

Designolle and Farkas construct nonbinary 3-UMs using a real Hadamard pair and Clifford matrices. Here the prescribed pair is fixed and the additional projective measurements are arbitrary. The first theorem characterizes every 3-UM completion and its possible ranks. The second classifies the smallest completions and excludes a fourth setting of full unbiasedness through that pair. These are informal proofs.

[Designolle and Farkas, Theorem 7 and Appendix C](https://arxiv.org/html/2609.20728v1#S3.SS3)

## A Clifford classification for a fixed real pair

Let $H=(h_{ab})$ be a real Hadamard matrix of order $n\ge2$. On $\mathbb C^n\otimes\mathbb C^r$, take the coordinate PVM $P$ and the PVM $Q$ with columns of $H/\sqrt n$ tensored with $I_r$ as outcome isometries. The following assertions hold.

- The 3-UM completions of $(P,Q)$ are exactly the block Hadamard matrices $Z=(Z_{ac})$ with $Z_{ac}\in U(r)$, $Z/\sqrt n$ unitary, and $Z_{ec}Z_{ac}^*+Z_{ac}Z_{ec}^*=0$ for each $e\ne a$ and every $c$.
- In each column of a completion, choose a row and multiply the column on the right by a unitary so that the chosen block becomes $I_r$. The other $n-1$ blocks are skew-Hermitian anticommuting unitaries. They therefore form a Clifford representation, and the possible outcome ranks of completions are exactly the positive multiples of $2^{\lfloor(n-1)/2\rfloor}$.

For the proof, pairwise unbiasedness of a candidate third measurement $R$ with $P$ gives outcome isometries $U_c=n^{-1/2}(Z_{1c},\ldots,Z_{nc})^\top$ of the indicated form. The PVM condition is unitarity of $Z/\sqrt n$. The triple identity at $P_a$ is precisely
$$
\sum_e h_{ab}h_{eb}\bigl(Z_{ec}Z_{ac}^*+Z_{ac}Z_{ec}^*\bigr)=2I_r.
\tag{1}
$$
The term $e=a$ gives $2I_r$. For each fixed $a$, the vectors $(h_{ab}h_{eb})_{b=1}^n$ indexed by $e$ are orthogonal, since multiplying each coordinate of the Hadamard rows by $h_{ab}$ preserves their dot products. Equation (1) for all $b$ forces all the $e\ne a$ coefficients to vanish.

Conversely, under the stated block conditions, the $Q_b,R_c$ transition matrix is $n^{-1/2}\sum_e h_{eb}Z_{ec}$. It is unitary since its product with its adjoint has diagonal part $I_r$ and all symmetrized off-diagonal terms vanish. Consequently all three pairs are mutually unbiased. Equation (1) proves the triple relation at $P_a$. The cyclically anchored normalized triangle products are unitarily conjugate, because each normalized pair transition is unitary and cyclic rotation is conjugation by its first factor. This proves the other anchors.

The first block $I_r$ makes each remaining block skew-Hermitian. The same relation between two remaining blocks becomes anticommutation. Multiplication by $i$ gives Hermitian involutions, the generators of a complex Clifford representation on $n-1$ generators. By the complex Clifford classification, each irreducible has dimension $2^{\lfloor(n-1)/2\rfloor}$, so the dimension of the representation must be a positive multiple of that integer. Conversely, given a representation at any such rank, let $E_a$ be $I_r$ and the skew-Hermitian generators, and set $Z_{ac}=\widetilde h_{ac} E_a$ for any real Hadamard $\widetilde H$ of order $n$, such as $H$. Row orthogonality gives unitarity of $Z/\sqrt n$, and the column conditions follow from anticommutation. This proves that all and only those ranks occur.

## Order four at rank two

Fix $n=4,r=2$, and choose $H$ to be the Sylvester Hadamard. Every third measurement completing $(P,Q)$ to a 3-UM admits the following description. Identify $\mathbb H$ with its standard real $*$-subalgebra of $M_2(\mathbb C)$, with adjoint given by quaternionic conjugation. Multiply each outcome column on the right so its first block is $1$. Its other three blocks are pure unit quaternions forming an orthonormal frame in $\operatorname{Im}\mathbb H\cong\mathbb R^3$. Write $U_c\in O(3)$ for the matrix with those three vectors as columns. Then:

1. All four frames have the same orientation.
2. For two different columns $c,c'$, the proper relative rotation $U_c U_{c'}^\top$ is through angle $\pi$.
3. Conversely, any four frames satisfying 1 and 2 give a completion.

For the first step, the first theorem shows that the three nonidentity blocks in each column anticommute. Each is skew-Hermitian unitary of size two. A scalar skew-Hermitian unitary cannot anticommute with another nonzero matrix, so each is traceless and is a pure unit quaternion in the fixed identification. The anticommutations give orthogonality of their vectors. Write $u_{ec}$ for the $e$th pure vector in frame $c$, and $d_c=\det U_c$. The row orthogonality relations of $Z/\sqrt4$ between the first row and each pure-quaternion row give $\sum_c U_c=0$. Between two different pure-quaternion rows, use $uv=-u\cdot v+u\times v$, so $u_{ec}\overline{u_{fc}}=-d_c\,u_{gc}$ up to the sign of the permutation $(e,f,g)$. These row relations give $\sum_c d_c U_c=0$. Thus the frames in each orientation class sum to zero independently. A nonempty orientation class cannot have one frame, or two frames: in the latter case they would be $U,-U$ of opposite orientations. With four frames in all, this forces a single orientation.

For two frames of the same orientation, their Frobenius inner product is the trace of a rotation, at least $-1$ with equality precisely at angle $\pi$. Since
$$
0=\Bigl\|\sum_c U_c\Bigr\|_F^2=12+2\sum_{c<c'}\operatorname{Tr}(U_c U_{c'}^\top),
$$
all six pairs attain that equality. Conversely conditions 1 and 2 force a zero sum by the same squared norm identity; the orientation-weighted sum is then automatically zero. These are the row orthogonality conditions, so they give a completion by the first theorem. Equivalently, after factoring out any fixed orthogonal frame of the same handedness, the four rotations are represented by an orthonormal basis of unit quaternions: for unit $q,p$ the relative rotation has trace $4\langle q,p\rangle^2-1$.

### No fourth setting through the fixed rank-two pair

There is no algebraic 4-UM, and hence no spectral 4-UM by the equivalence above, containing this fixed real pair at $n=4,r=2$. The third and fourth settings are allowed to be arbitrary.

Suppose $P,Q,R,T$ are a 4-UM. By heredity $R$ and $T$ are both completions of the fixed pair, with normalized frames $U_c$ and $W_t$ as above. Fix one outcome $c$ of $R$ and one outcome $t$ of $T$, with frames $U,W$. Take the anchor to be the first coordinate of $P$. The normalized $R,T$ overlap there is
$$
y=\frac12\left(1+\sum_{e=1}^{3}\overline{u_e}w_e\right).
$$
The $P,R,T$ triple identity gives $\operatorname{Re}y=1/2$, hence $\operatorname{tr}(WU^\top)=0$. Write $O=WU^\top=\varepsilon R_\nu(\theta)$, where $\varepsilon=\det O\in\{1,-1\}$, $R_\nu(\theta)\in SO(3)$, and $\nu$ is a unit rotation axis. The trace forces $\cos\theta=-1/2$. In the normalized triangle form $y=1/2+(\sqrt3/2) B$ with $B$ pure, Rodrigues' formula gives
$$
\sum_e u_e\times w_e=\varepsilon\,2\sin\theta\,\nu,\qquad
B=-\varepsilon(2\sin\theta/\sqrt3)\nu.
\tag{2}
$$
Thus $B=\pm\nu$. The sum identity follows by substituting
$R_\nu(\theta)u=\cos\theta\,u+\sin\theta(\nu\times u)+(1-\cos\theta)(\nu\cdot u)\nu$
and summing in the orthonormal basis $u_e$.

As the outcome $b$ of $Q$ varies, the other two anchored normalized triangle products are $x=1/2+(\sqrt3/2)A$ and $z=1/2+(\sqrt3/2)C$, where
$$
A=U\chi/\sqrt3,\qquad C=W\chi/\sqrt3=O A,\quad
\chi\in\{(1,1,1),(-1,-1,1),(-1,1,-1),(1,-1,-1)\}.
$$
These are the three nontrivial Sylvester column signs, with the first row normalized. The rooted sum of normalized four-cycles is $2\operatorname{Re}(xy+zy^*+x^*z)$. In the unnormalized anchored operator each cycle has the factor $4^{-2}$, and the algebraic unbiasedness relation requires the normalized sum to be $6/4$. Expanding the real part gives
$$
A\cdot B=A\cdot C+C\cdot B.
\tag{3}
$$
If $\varepsilon=-1$, then $C\cdot B=-A\cdot B$. Put $q=A\cdot B$; Rodrigues' formula yields $A\cdot C=1/2-3q^2/2$, so (3) gives $3q^2+4q-1=0$. This polynomial has a unique root in $[-1,1]$, which is positive. It cannot be the value of $A\cdot B$ for all four choices because their sum is zero.

If $\varepsilon=1$, then $C\cdot B=A\cdot B$. Equation (3) gives $A\cdot C=0$; therefore $(A\cdot\nu)^2=1/3$ for all four signs. With $\omega=U^\top\nu$, this is $(\chi\cdot\omega)^2=1$. The constant term of that square is $\sum_e \omega_e^2=1$, and its three other terms are $2\omega_e\omega_f\chi_e\chi_f$ for $e<f$. The three sign functions are distinct orthogonal Sylvester rows. Thus all $\omega_e\omega_f$ vanish, and $\nu$ is one of the three frame axes, up to sign.

The orientation signs are constant across each completion. Since the opposite orientation case is impossible, all four relative rotations $W_t U_c^\top$, with $c$ fixed, are through angles $\pm 2\pi/3$ around one of the three fixed axes $u_e$. Their representatives with positive real part are among the six quaternions $1/2\pm(\sqrt3/2) u_e$. No two distinct members of that set are orthogonal: their dot product is $1/4$ for different axes and $-1/2$ for opposite signs on the same axis. Identical representatives are likewise nonorthogonal. But the four frames of $T$ have pairwise relative angles $\pi$, so the four representatives must be pairwise orthogonal. This contradiction proves the claim.

## Scope

The characterization uses any real Hadamard pair at any rank. The explicit three-setting classification and four-setting exclusion treat the prescribed pair of order four, rank two. The latter covers the order-four real Hadamard class, since all real Hadamards of order four are equivalent to Sylvester by row and column signs and permutations, realizable by coordinate conjugation, outcome relabeling, or column phases. It leaves arbitrary pairs at order four outside its scope. No proof in this note has been formalized in Lean.
