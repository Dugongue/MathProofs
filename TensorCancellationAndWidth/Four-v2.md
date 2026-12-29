# Failure of local unitary cancellation at four parties

Write $X^a$ for an $a$-fold tensor power with like parties grouped together. All states are unit vectors over $\mathbf C$. Local unitaries (LU) may mix all registers held by one party. Local filters are arbitrary partywise linear maps between the indicated spaces. Fidelity means squared absolute overlap after normalizing a nonzero output.

**Theorem.** There are four-party states $X,Y$ of common local dimensions $d=2^{24}$ and $d^2$, respectively, satisfying
$$
 X^3\simeq_{\rm LU}Y\otimes X,
 \qquad
 X^{2m}\not\simeq_{\rm LU}Y^m\quad(m\ge1).
$$
Both states have maximally mixed reductions on every pair of parties. For all positive $a,b$ the following thresholds hold.

| Transformation | Exact filtering is possible precisely when |
|---|---|
| $X^a\longrightarrow Y^b$ | $a\ge 2b+1$ |
| $Y^a\longrightarrow X^b$ | $2a\ge b+1$ |

The thresholds are unchanged if the output need only have fidelity strictly greater than $99/100$. In particular, $X^2$ and $Y$ have identical spectra on every flattening and agree at every ordinary tensor spectral point, yet cannot degenerate to one another, even at any common positive power. A single returned copy of $X$ suffices for LU equivalence at all those powers.

We use Zibo Diao's stabilizer identities and rigidity estimates in [*Equal Tensor Spectra and a Uniform Local Filtering Gap*](https://hexagonmath.org/pdf/2612.10865v2), referred to below by theorem number. The catalytic identity comes from [Diao's earlier work](https://hexagonmath.org/pdf/2612.01744v1). The construction below uses a four-coordinate label group with three different cyclic exponents. This allows a local endomorphism obstruction even when every two coordinates determine the label.

The choice of Pauli alphabet matters. [Diao, *Four-Party Stabilizer States: Unique Factorization and a Filtering Gap*](https://hexagonmath.org/pdf/2612.03826v1) treats qubit stabilizer states, whose local label groups have exponent two. The example here has local dimension a power of two but uses labels of exponent $32$. It lies outside the binary hypothesis.

## 1. A symplectic group with a constrained centralizer

Put $R=\mathbf Z[\alpha]$ with $\alpha^2+\alpha+1=0$, and write $R_n=R/2^nR$. Thus $R_1=\mathbf F_4$. Let
$$
 n_0=3,\qquad n_j=2j-1\quad(1\le j\le3),\qquad
 V=\bigoplus_{i=0}^3 R_{n_i}^{\,2}.
$$
Use column vectors and the perfect alternating pairing
$$
 \omega(v,w)=\sum_{i=0}^3
  \frac{\operatorname{Tr}_{\mathbf Q(\alpha)/\mathbf Q}
    \det(v_i,w_i)}{2^{n_i}}\pmod{\mathbf Z}
$$
into $\mathbf Q/\mathbf Z$, taking arbitrary integral lifts. Perfection follows since the trace pairing in the basis $1,\alpha$ has determinant $-3$. Write $\dagger$ for the adjoint relative to $\omega$.

Let $M_1,M_2,M_3$ be two-by-two matrices with second column zero and first columns
$$
 (1,1)^t,\qquad(1,0)^t,\qquad(0,1)^t,
$$
respectively. The only nonzero blocks of $N:V\to V$ are
$$
 N_{0j}=2^{3-j}M_j,\qquad
 N_{j0}=2^{n_j-j}\operatorname{adj}(M_j).
$$
These maps are well-defined since $j\le\min(3,n_j)$. The indicated adjugate is the adjoint for the determinant pairing in rank two, and dividing by the target moduli gives the same coefficient $2^{-j}$ in both directions. Hence $N=N^\dagger$. In fact $\omega(v,Nv)=0$, since the two contributions across each pair of opposite blocks cancel. Put
$$
 T=\alpha I+N .
$$
Then $T=T^\dagger$ and $\omega(v,Tv)=0$. Also $N^3=0$, since the central diagonal block of $N^2$ vanishes by $M_j\operatorname{adj}(M_j)=0$, and $N$ interchanges the central and outer spaces. Thus $T,T-I$ are invertible since $\alpha,\alpha-1$ are units modulo two and hence in every $R_n$.

**Lemma 1.** No additive endomorphism $B$ of $V$ satisfies both $BT=TB$ and $B+B^\dagger=I$.

**Proof.** We have $T^{64}=\alpha I$ since $\alpha^3=1$ and both $64$ and $\binom{64}{2}$ are divisible by $32$, which kills $V$. Thus $B$ is $R$-linear and commutes with $N$. Its block from outer space $j$ to outer space $k$ has entries divisible by $2^{\max(0,n_k-n_j)}$. In position $(0,j)$, the equation $BN=NB$ reads
$$
 B_{00}\,2^{3-j}M_j=\sum_{k=1}^3 2^{3-k}M_k B_{kj}\pmod{2^3}.
$$
For $k\ne j$, the exponent on the right is at least
$$
 3-k+\max(0,n_k-n_j)=3-j+|k-j|.
$$
Dividing by $2^{3-j}$ and reducing modulo two gives
$\overline B_{00}\overline M_j=\overline M_j\overline B_{jj}$. Therefore $\overline B_{00}$ preserves the two coordinate lines and their diagonal and is scalar over $\mathbf F_4$. Its adjoint has the same reduction because scalar multiplication is self-adjoint for the trace determinant form. More explicitly, the central block of $B^\dagger$ is $\operatorname{adj}(B_{00})$. Thus the central block of $B+B^\dagger$ vanishes modulo two, proving the claim. $\square$

## 2. The four-party labels

Give the four copies of $V$ the respective pairings
$$
 \omega_i(u,v)=\omega(u,L_i v),\qquad
 (L_1,L_2,L_3,L_4)=(T-I,\ T-T^2,\ -T,\ I).
$$
They are perfect alternating pairings. For the term in $T^2$ use $\omega(v,T^2v)=\omega(Tv,Tv)=0$. In their orthogonal sum take
$$
 M=\{(x,y,x+y,x+Ty):x,y\in V\}.
 \tag{1}
$$
Every pair of coordinates determines $(x,y)$ bijectively, using the units $T$ and $T-I$. Expanding the four pairings on two elements of (1) gives zero. Indeed the coefficients of the two diagonal terms are $L_1+L_3+I$ and $L_2+L_3+T^2$, and the mixed coefficient is $L_3+T$. Thus $M$ is isotropic and by cardinality $M=M^\perp$.

Write $V=Q\oplus P$ by separating the first and second entries in each column, so $Q,P$ are copies of $\bigoplus_i R_{n_i}$ of order $2^{24}$. The operator $T$ preserves $P$ since $M_j$ kills the second coordinate and $\operatorname{adj}(M_j)$ has image there. Hence $P$ is maximal isotropic for every $\omega_i$, meaning $P=P^{\perp_i}$. Identify the four local phase spaces with $Q\oplus\widehat Q$, where $\widehat Q=\operatorname{Hom}(Q,\mathbf Q/\mathbf Z)$, keeping the first coordinate equal to the given projection to $Q$. Here the usual pairing is
$$
 \Omega((q,\chi),(q',\chi'))=\chi(q')-\chi'(q).
$$
To make the identification, send $(q,p)$ to $(q,\eta_i(p)+\theta_i(q))$ with
$\eta_i(p)(q')=\omega_i((0,p),(q',0))$. This identifies $P$ with $\widehat Q$ by perfection. Choose $\theta_i$ so that
$\theta_i(q)(q')-\theta_i(q')(q)=\omega_i((q,0),(q',0))$.
Such a bilinear form is obtained by taking the strictly upper triangular part of the alternating pairing in a decomposition into cyclic generators.

For clarity, the Weyl operator of label $(q,\chi)$ sends $|z\rangle$ to
$\exp(2\pi i\chi(z))|z+q\rangle$. Its commutator pairing in additive notation is $\Omega$. Take $X$ to be a simultaneous unit eigenvector for the Weyl operators with labels in $M$. They commute and their linear span has dimension $|M|=|Q|^4$ by trace orthogonality. Thus they span a full diagonal algebra in a simultaneous eigenbasis. The full group of labels stabilizing the chosen line is exactly $M$, since any such label must commute with $M$. Let $Y$ be the subgroup code state
$$
 Y=|M|^{-1/2}\sum_{m\in M}|m_1,m_2,m_3,m_4\rangle
$$
in computational bases indexed by the underlying groups $V$. The choice of local identifications above only permutes coordinates of this code state.

Both states have maximally mixed pair reductions. For $X$ this follows from the Weyl expansion of its rank-one projector in the displayed diagonal algebra. Only the identity label survives tracing out any two parties, by bijectivity of projection in (1). For $Y$ the same bijectivity on a pair and its complement makes the flattening a scalar times a permutation matrix.

## 3. Cancellation fails

For each $m\ge1$ the labels of $X^m$ are $M^{\oplus m}$, and have no nonzero element supported on at most two parties. The labels with $x=0$ and those with $y=0$ generate $M$ and are supported on triples. This applies unchanged to direct powers. Thus the minimal support generation hypothesis (4) of Diao holds.

If $X^m$ were LU equivalent to any finite abelian subgroup code state, Proposition 10 of Diao would give local endomorphisms $F_i$ on $V^{\oplus m}$ preserving $M^{\oplus m}$ jointly and satisfying
$$
 \omega_i^{\oplus m}(F_i u,v)+
 \omega_i^{\oplus m}(u,F_i v)=\omega_i^{\oplus m}(u,v).
 \tag{2}
$$
Indeed this condition comes from the translation coordinate projection for the code labels, transported by a commutation-preserving label isomorphism. Equation (1) in the third position forces $F_1=F_2=F_3$ by setting either input to zero. The fourth position gives $F_4=F_1$ commuting with $T^{\oplus m}$. Compress $F_4$ to a single diagonal copy. Its endomorphism $B$ commutes with $T$ and, by (2) in the fourth position restricted to that copy, satisfies $B+B^\dagger=I$. This contradicts Lemma 1. In particular $X^{2m}$ is not LU equivalent to $Y^m$.

We next show $X\simeq_{\rm LU}\overline X$. On the four **internal** summands of $V$, numbered $0,1,2,3$, take a block diagonal map $J$ with blocks
$$
 H,\quad H,\quad H,\quad -H,\qquad H=\operatorname{diag}(1,-1).
$$
Each block reverses its determinant pairing. The map commutes with $T$. For $N_{02}$ and $N_{03}$ the indicated sign on the first column is exactly that of the corresponding image line. For $N_{01}$ one needs commutation only modulo two before the factor $2^2$, and there the signs coincide. The reverse blocks follow by adjoints since $J^\dagger=-J$. Therefore the same $J$ on all four parties preserves (1) and reverses all four pairings $\omega_i$.

Complex conjugation on Weyl operators changes labels by $(q,\chi)\mapsto(q,-\chi)$, also reversing the pairing. Composing the two reversals gives local isometries carrying the labels of $X$ to those of $\overline X$. They lift to LU equivalence by the lifting argument of Diao's Theorem 8. One can see the lift directly by choosing images of the shifts and phases on cyclic generators. Rescale each image to satisfy the generator's order. The commutators then give all defining relations of the Weyl matrix algebra. Since the image labels generate, this gives a unital star automorphism of the full matrix algebra, hence unitary conjugation. The remaining eigenvalue ratios along the common label subgroup form a character and can be corrected by a Weyl operator, since the ambient perfect pairing realizes all subgroup characters.

Diao's Theorem 5 now gives
$$
 X^3\simeq_{\rm LU} X^2\otimes\overline X
 \simeq_{\rm LU}X\otimes Y .
$$
Iteration proves $X^{2m+1}\simeq_{\rm LU}X\otimes Y^m$. Multiplicativity and positivity of ordinary tensor spectral points give the claimed numerical equality. Positivity follows because any nonzero tensor restricts to the scalar unit. The flattening spectra agree by the pair reductions and purity.

## 4. Exact copy thresholds

The label group of $Y$ is $M\oplus M^\circ$, where $M^\circ$ is its annihilator in the dual alphabet. The four pairings identify $M^\circ$ with $M^\perp=M$ by partywise isomorphisms. Thus the same minimal support generation holds for all powers of $Y$. Both directions at matched dimensions therefore satisfy the hypotheses of Corollary 9 of Diao, giving the fidelity bound $99/100$ for every nonzero filtered output by the failure of LU equivalence in Section 3. If the source dimension is strictly smaller, it is at most $1/d$ times the target dimension at any single party. The source rank there cannot increase under filtering. Projection onto the output support at that party captures squared norm at most $1/d$ of the target by its maximally mixed marginal. These observations establish the necessity of both thresholds, even at the stated fidelity tolerance.

For sufficiency the catalytic identity gives $X^{2b+1}\longrightarrow Y^b$, since a surplus state may be removed by any product covector having nonzero contraction with it. For the reverse direction it suffices to prove
$$
 Y\longrightarrow X.
 \tag{3}
$$
Indeed then $Y^a\longrightarrow Y^{a-1}\otimes X\simeq_{\rm LU}X^{2a-1}$, from which any smaller positive number of copies can be retained.

Let $S$ be the endomorphism of $Q$ induced by $T$ on $V/P$. The translation projection of $M$ is
$$
 C=\{(u,v,u+v,u+Sv):u,v\in Q\}.
$$
The state $X$ is supported on a single coset of $C$. Indeed the pure phase labels in $M$ annihilate $C$ and exhaust its annihilator by counting. Their joint eigenvalues fix the coset, and the translations in $M$ act transitively on it. After a local shift write the amplitudes on $C$ as $f(u,v)$.

To obtain exactly these amplitudes from $Y$, write a label in $V$ as $(q,p)$ and identify $P$ with $Q$ by their displayed coordinates. In the first party keep only basis vectors $(u,u)$ and send them to $|u\rangle$. In the second keep only $(v,0)$ and send them to $|v\rangle$. The third label in (1) is now $(u+v,u)$, so this party sees both $u$ and $v$. Send $|(q,p)\rangle$ there to
$$
 |M|^{1/2} f(p,q-p)\,|q\rangle .
$$
In the fourth party send every $|(q,p)\rangle$ to $|q\rangle$, obtaining $|u+Sv\rangle$. The retained words are indexed once each by $(u,v)$, so these four linear maps give precisely the shifted state. Undo the shift to prove (3). This completes the theorem.
