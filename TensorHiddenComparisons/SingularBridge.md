# Contracting through one singular slice

Let $k=\mathbb F_q$ be fixed and let a cube be a linear map $A:X\to\operatorname{Hom}(Y,Z)$ on three $n$-spaces. Suppose the hidden tangent detector of [From a detector of hidden tangent conditions to ordinary tensor search](TangentDetector.md) is available at the coranks
$$
                           L\le c\le 2L ,
$$
where $L=L(n)\to\infty$ and $L=o(\sqrt n)$. The experiment fixes a uniformly hidden projective point $kx$, a uniform slice $M=A(x)$ of corank $c$, and a uniform projective witness $B$ inducing an isomorphism from $\operatorname{coker}M$ onto $\ker M$. The remaining basis slices are uniform subject to $\operatorname{tr}(BA(y))=0$. The detector sees the cube and $c$ only, and has absolute mean acceptance gap at least $\epsilon$ against a uniform cube, with worst time $T$.

**Theorem.** With these hypotheses the randomized listing algorithm for ordinary cube isomorphisms can use time
$$
                         (1+T)q^{O_q(L)}\operatorname{poly}_q(n,1/\epsilon)
$$
on every pair, with success probability at least $1-q^{-10n^3}$ for each eligible source in any presentation and any target. Eligibility is invariant and has uniform probability $1-q^{-\Omega_q(L)}$ or higher. Outputs are always verified.

In particular for any constant $D>0$ one can take $L=\lceil C_{q,D}\log_q n\rceil$ to obtain coverage at least $1-n^{-D}$ with polynomial overhead in $n,1/\epsilon$. This leaves construction of the detector open. A coverage estimate alone does not bound the mean running time of a fallback on the exceptional sources.

The key step uses only one matched projective point. For intuition, a singular slice identifies a quotient of one matrix mode with a subspace of the other. Contracting through this identification gives a family of bilinear forms on a common quotient of the label space.

## 1. The bilinear forms

Fix a representative $x$, write $M=A(x)$ and set
$$
 \begin{aligned}
    K&=\ker M,\quad I=\operatorname{im} M,\quad H=I^\perp,\quad W=Y/K,\\
    E&=\{u\in X:A(u)K\subseteq I\},\qquad U=E/kx .
 \end{aligned}
$$
Write $J:W\to I$ for the isomorphism induced by $M$. For $y\in K$ and $\ell\in H$ define
$$
 \begin{aligned}
   R_y &: U\longrightarrow W,\qquad [v]\longmapsto J^{-1}A(v)y,\\
   L_\ell &: U\longrightarrow W^*,\qquad [u]\longmapsto \ell A(u).
 \end{aligned}
$$
These maps are well defined because $A(v)y\in I$, $\ell A(u)$ annihilates $K$, $My=0$ and $\ell M=0$. They give bilinear forms
$$
                       F_{\ell,y}([u],[v])=L_\ell([u])R_y([v]).
                       \tag{1}
$$

Use the transporter convention
$$
                   P A(v)=A'(g v)Q.
$$
If $g x=x'$, then $Q$ carries $K$ to $K'$, $P^{-\mathsf T}$ carries $H$ to $H'$, and $g$ induces $D:U\to U'$. Write $G:W\to W'$ for the map induced by $Q$. For $y'=Qy,\ \ell'=P^{-\mathsf T}\ell$ the transport equations give
$$
                G R_y=R'_{y'}D,\qquad
                F_{\ell,y}=D^{\mathsf T} F'_{\ell',y'}D
                \tag{2}
$$
in coordinates. No choice of inverse of a singular matrix is involved.

## 2. A certificate for one point

Set $b=12$ and assume $c\ge b$. We seek a nonzero $\ell\in H$ and independent $y_1,\ldots,y_b\in K$ satisfying two tests.

1. The list of square matrices $F_j=F_{\ell,y_j}$ has only common scalar intertwining pairs. This means that $S F_j=F_j T_0$ for all $j$ forces $S=T_0=\lambda I$.
2. The images of the maps $R_{y_j}$ span $W$.

Also require that $A$ be injective as a map on labels and that $n-c>2c$. On $U$ consider the maps $R(v):K\to W$ and $L(v):W\to Z/I$ given by the two off-diagonal blocks of $A(v)$ in the splitting of $M$. Explicitly $R(v)y=R_y(v)$ and $\ell L(v)=L_\ell(v)$. Require two elements $u_1,u_2\in U$ for which the two $R(u_i)$ are injective with disjoint images and both $L(u_i)$ are onto. All these requirements are invariant under transport. We will use a randomized search for the last pair.

Given a source point with these data and a proposed target projective point, try all nonzero representatives $x'$ of the latter. Compute the target spaces, requiring compatible dimensions. Enumerate all candidate images of $\ell$ and the $y_j$. This takes $q^{O(c)}$ trials. In a trial solve the linear equations
$$
                        S F_j=F'_j D
$$
using the candidate image data. If a transporter exists for these data, (2) gives an invertible solution with $S=D^{-\mathsf T}$. Composing with its inverse identifies the solution space with the source intertwining pairs. Hence only a one-dimensional solution space need be tried, with all nonzero scalings. For each candidate $D$, recover $G$ by the first equations in (2) on the selected $y_j$. The span condition makes it unique. Discard inconsistency and singular candidates.

### Completing the lifts

Choose source and target bases making $M,M'$ the same diagonal block matrix with first block $I_{n-c}$ and second block zero. Choose linear sections $\sigma:U\to E,\ \sigma':U'\to E'$. Write
$$
       A(\sigma(v))=
                  \begin{pmatrix}C(v)&R(v)\\ L(v)&0\end{pmatrix},
$$
and use corresponding primed notation. In these bases the equation $P M=M' Q$ forces
$$
 P=\begin{pmatrix}G&P_1\\ 0&P_2\end{pmatrix},\qquad
 Q=\begin{pmatrix}G&0\\ Q_1&Q_2\end{pmatrix}.
$$
For the label map we must have $g\sigma(v)=\sigma'(Dv)+\alpha(v)x'$ for a linear functional $\alpha$. Thus the remaining equations on $E$ are linear in the unknown blocks and $\alpha$. They read
$$
 \begin{aligned}
    G C(v)+P_1 L(v)&=C'(Dv)G+\alpha(v)G+R'(Dv)Q_1,\\
    G R(v)&=R'(Dv)Q_2,\qquad P_2 L(v)=L'(Dv)G .
 \end{aligned}
$$

If an invertible transporter exists with these data, the two $R'(Du_i)$ are injective with disjoint images by the second equation. This and the surjectivity of $L(u_i)$ determine $Q_2,P_2$. Subtract any two solutions of the first equation. The difference satisfies
$$
         \Delta P_1 L(v)-R'(Dv)\Delta Q_1=\Delta\alpha(v)G .
$$
The left side has rank at most $2c<n-c$, forcing $\Delta\alpha(v)=0$. At $v=u_1,u_2$, the image of $\Delta P_1$ is then contained in both disjoint images of $R'(Du_i)$. This gives $\Delta P_1=0$ and then $\Delta Q_1=0$.

It follows that only a unique linear solution need be retained. Verify invertibility and solve for the full $g$ by $A'(g v)=P A(v)Q^{-1}$ on all label basis vectors. A positive target must be injective on labels, so this gives at most one $g$. Verify the full transporter directly. Every transporter matching the points appears in this search.

## 3. Probability of the certificate

Work in the planted experiment for a fixed $x,M,B$. Use a fixed complement of $kx$ and condition on the bottom-right blocks of the other basis slices. This determines $E$ and $U$. Those blocks are uniform independent in a hyperplane of dimension $c^2-1$, since the only constraint $\operatorname{tr}(BN)=0$ uses this block alone. Except with probability at most $q^{c^2-n}$ they span the hyperplane by a union bound over its nonzero linear functionals. Then
$$
                  d=\dim U=n-c^2,\qquad w=\dim W=n-c .
$$

The maps $R,L$ on $U$ remain independent uniform linear maps into their respective matrix spaces. Indeed the off-diagonal blocks were entirely unrestricted on the chosen complement, and the chosen subspace is determined without them. For any fixed nonzero $\ell$ and fixed independent tuple $y_1,\ldots,y_b$, the map with rows $L_\ell(v)$ on a basis of $U$ is uniform of size $d$ by $w$, and the matrices $R_{y_j}$ are independent uniform of size $w$ by $d$, independently of those rows. With failure probability at most $q^{d-w}$ the first matrix is onto. Conditional on being onto, the products (1) are independent uniform matrices of side $d$. The probability that the $R_{y_j}$ fail to span in image is at most $q^{w-bd}$ by a union bound on annihilating functionals.

For completeness, the probability of an extra intertwining pair on $b=12$ independent uniform matrices of side $d$ is $q^{-\Omega(d)}$. If the larger of the two geometric eigenspace defects is $u>0$, each equation has codimension at least $du$ by triangularization. Here defect means $d$ minus the largest geometric eigenspace dimension over the algebraic closure. There are at most $q^{4du+2}$ pairs of defect at most $u$ in both entries. For $u<d/2$ the unique largest eigenvalues are rational by Frobenius and each operator is scalar plus rank at most $u$. For $u\ge d/2$ the trivial count suffices. Sum the resulting bounds and note that unequal scalars require every matrix to vanish.

Also, for any two fixed independent $u_1,u_2$ in the determined space $U$, the concatenation $[R(u_1)\ R(u_2)]$ is a uniform $w$-by-$2c$ matrix. It has full column rank except with probability at most $q^{2c-w}$. Both $L(u_i)$ are onto except with probability at most $2q^{c-w}$.

These estimates apply to independent uniform choices of the tuple and pair in their specified sets. By Markov's inequality the fraction of successful choices is at least $1/2$ except with planted probability $q^{-\Omega_q(c^2)}$ for the range in the theorem. This criterion on fractions is invariant even though a particular choice of bases may not be. The injectivity requirement on $A$ can be imposed directly in the uniform law with failure probability at most $q^{n-n^2}$.

## 4. From the detector to comparison

We specify where the parameter range enters the detector proof.

* For $L\le c\le 2L$ the expected number of full-rank witness lines at type $c$ stays bounded above and below by positive constants depending only on $q$. The counting argument through the Bonferroni estimate in Section 1 of the detector paper uses factorial moments of orders $O_q(L)$ with additive errors $q^{-n+O_q(L^2)}$. It applies for $L=o(\sqrt n)$ by the same support bounds. Outside probability $q^{-\Omega_q(L)}$ there is at least one mark, the number of marked points is at most $\lceil4\mu\rceil$ with $\mu$ the total expected mark count, and all witnesses there are unique up to scaling.
* The weighting identity bounds the uniform probability of any mark failing the preceding fraction criterion by $O_q(L)q^{-\Omega_q(L^2)}$. The translation and Fourier decoder of Section 3 of the detector paper uses only $O_q(L+\log(1/\epsilon))$ steps. The matrix-only frequency recovery there still works since the simultaneous zero products impose $2nc-c^2-1$ constraints on the trace hyperplane. Thus the exact list of marked points is obtained on eligible cubes within the claimed costs and probability. Neither a joint span of different marks nor an ordering by distinct types is needed.

Decode both inputs. Pick any marked point on the source and search for certificate data by $O_q(n^3)$ independent trials, with the constant large enough to make failure at most $q^{-12n^3}$ on an eligible source. Try the successful data against every decoded target point of the same corank. Use the bounded search of Section 2, retaining verified transporters and dropping repetitions. An isomorphic target is eligible, so both decodings and the successful choice give complete coverage. A negative target cannot yield any verified output. Apply the detector paper's caps to arbitrary inputs. The claimed bounds follow. $\square$
