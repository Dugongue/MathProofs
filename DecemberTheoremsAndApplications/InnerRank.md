# When an integral bilinear factorization needs one extra summand

**Question.** Over the integers of a number field, how many terms are needed to represent prescribed bilinear data? The equations studied here are special cases of the scalar products and determinants in [Fedor Manin, §7](https://arxiv.org/pdf/2007.10632#page=17). We prescribe every entry. The distinction between ordinary products and determinants already appears over $\mathbb Z[\sqrt{-5}]$.

**Status.** The algebraic criteria below use the classical structure theory of modules over Dedekind domains. The explicit sizes of the obstruction matrices use [OpenAI, The extended Riemann hypothesis for Dedekind zeta functions, Theorem 1.1 and Corollary 1.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf) as an input. We make no priority or independent certification claim.

Let $R=\mathcal O_K$. For a matrix $M\in R^{m\times n}$ write $r=\operatorname{rank}_K M$. Its inner rank is the least $t$ permitting
$$
 M=\sum_{i=1}^t u_i v_i^{\mathsf T}\qquad
 (u_i\in R^m,\ v_i\in R^n).
$$
For an alternating matrix $\Omega$ ask instead for the least number of terms $u_i v_i^{\mathsf T}-v_i u_i^{\mathsf T}$. The answers are as follows.

* Ordinary products need either $r$ or $r+1$ terms. A finite ideal-divisor test distinguishes the two cases. At every completion $r$ terms suffice.
* An alternating matrix of rank $2r$ always needs exactly $r$ determinant terms over $R$ itself.
* For $1\le r<\min(m,n)$, the rank-$r$ matrices whose $r$-minors generate $R$ form exactly $h_K$ global orbits under invertible row and column transformations. They form a single orbit over every local integer ring. Only one global orbit admits $r$ products. Below we bound the sizes of representatives of all these orbits.

## A finite obstruction test for ordinary products

The zero matrix is immediate. Assume $r>0$, and let
$$
 P=MR^n,\qquad Q=(MK^n)\cap R^m,\qquad
 \mathfrak d=(\text{all }r\text{-minors of }M).
$$
The saturation $Q$ is a projective module of rank $r$. Write $c(Q)$ for the ideal class of its determinant line $\bigwedge^r Q$.

**Criterion.** Exactly $r$ products suffice if and only if there exists an integral ideal $\mathfrak a\mid\mathfrak d$ with $[\mathfrak a]=c(Q)^{-1}$. Moreover, factorizations $M=UV$ through $R^r$, modulo change of the middle basis, correspond bijectively to free intermediate lattices $P\subseteq W\subseteq Q$. If $\mathfrak d$ is squarefree there is exactly one orbit for each such divisor $\mathfrak a$.

**Proof.** Use the Steinitz classification, for instance [Keith Conrad, Ideal classes and relative integers, Lemma 5 and Theorems 6 and 10](https://kconrad.math.uconn.edu/blurbs/gradnumthy/relativeintandidealclasses.pdf). A torsion-free finite module of positive rank $r$ is isomorphic to $R^{r-1}\oplus I$ for an invertible ideal $I$ representing its determinant, so it is free exactly when that class is trivial.

If $M=UV$ with middle rank $r$, the columns of $U$ are independent over $K$, span the column space there and form an integral basis of $W=UR^r$. Conversely choose a basis of a free intermediate $W$ for $U$ and write the columns of $M$ in it to get $V$. This gives the claimed orbit bijection.

At each prime $\mathfrak p$, local Smith form identifies $Q_\mathfrak p/P_\mathfrak p$ as a direct sum of cyclic modules with lengths adding to $v_\mathfrak p(\mathfrak d)$. In a basis of $Q_\mathfrak p$, the determinant of $W_\mathfrak p$ has valuation $\operatorname{length}(Q_\mathfrak p/W_\mathfrak p)$. Hence
$$
 \bigwedge^r W=\mathfrak a\bigwedge^r Q,\qquad
 v_\mathfrak p(\mathfrak a)=\operatorname{length}(Q_\mathfrak p/W_\mathfrak p).
$$
Every length from zero to $v_\mathfrak p(\mathfrak d)$ is possible by taking a composition series of the finite-length quotient. The choices combine independently by the primary decomposition of $Q/P$. At length at most one each choice is unique. Freeness of $W$ now gives precisely the criterion and the count in the squarefree case.

For an unconditional upper bound on the number of summands, choose an ideal $J$ with class $c(Q)^{-1}$. Then $Q\oplus J$ is free of rank $r+1$. Factor $M$ through this module by using the inclusion of $P$ into its first summand and then projecting onto $Q\subseteq R^m$. Over any completed local ring $Q$ is itself free, so no extra summand is needed. $\square$

The test is constructive with ordinary ideal and class group algorithms. More generally the middle-basis orbits can be counted by enumerating submodules of the finite module $Q/P$ and testing the determinant class of each inverse image.

## Determinants always attain the field bound

Regard $\Omega$ as a bivector in $\bigwedge^2 R^m$. Let $Q$ be the saturation of its column space. This is a direct summand since the quotient of $R^m$ by $Q$ is torsion-free and therefore projective. The bivector belongs to $\bigwedge^2 Q$, since it does after tensoring with $K$ and all other summands in the exterior-square decomposition are torsion-free.

If $\operatorname{rank}_K\Omega=2r>0$, Steinitz gives $Q=Re\oplus N$ with $N$ projective of rank $2r-1$. Write
$$
 \Omega=e\wedge v+\Omega',\qquad v\in N,\quad \Omega'\in\bigwedge^2 N .
$$
The alternating rank of $\Omega'$ is at most $2r-2$ since $N$ has odd rank. It is at least $2r-2$ because $e\wedge v$ has rank at most two. Repeat inside the saturation of the column space of $\Omega'$ in the original free module. Induction gives $r$ determinant terms. The field rank bound proves minimality.

Apply this to
$$
 \Omega_M=\begin{pmatrix}0&M\\-M^\mathsf T&0\end{pmatrix}.
$$
Its field rank is $2r$. If each wedge must use one vector supported on the first block and one on the second, the problem is precisely the ordinary product factorization of $M$. Allowing both vectors to use both blocks always permits $r$ terms. Thus a support constraint on a fixed determinant system can cost exactly one summand, even when that constraint costs nothing at every prime.

## A concrete failure invisible modulo all ideals

Take $R=\mathbb Z[w]$ with $w^2=-5$, $a=1+w$, $b=-2+w$, and
$$
 M=\begin{pmatrix}2&a\\a&b\end{pmatrix}.
$$
We have $a^2=2b$, and the entries generate $R$ since $a-b=3$. The ideal $I=(2,a)$ has index two and cannot be principal, since $u^2+5v^2=2$ has no integer solution. Also $I^2=(2)$ by the entry calculation. Over $K$, write $M=(2,a)^\mathsf T(1,a/2)$. Its image over $R$ is isomorphic to $(1,a/2)=I^{-1}$ and is saturated because its entries generate $R$. The criterion rules out a single integral product. There are single-product solutions over the field, over every completed local ring and modulo every nonzero ideal, the latter by the Chinese remainder theorem.

Yet the block matrix $\Omega_M$ is a single integral wedge. Explicitly take
$$
 x=(2,a,a,b)^\mathsf T,\qquad y=(a,b,a-2,-3)^\mathsf T.
$$
The two within-block minors vanish and the four cross minors form $M$. This makes the distinction checkable by multiplication in a quadratic ring.

## Global orbits and small representatives

Suppose $\mathfrak d=R$ and $1\le r<\min(m,n)$. Then $P=Q$. Left and right basis changes preserve its class. Conversely the map splits as projection onto $P$ followed by its inclusion as a summand. Both complementary modules, the kernel in the source and the cokernel in the target, have determinant class $c(P)^{-1}$ and fixed ranks. Thus isomorphic images imply equivalent matrices by Steinitz and the splittings. Every ideal class occurs since both complementary ranks are positive and one may take either complement of the required class. This proves the orbit count and the unique orbit of inner rank $r$. Over a local ring all the summands are free, giving one orbit. Compare [Marc Ensenbach, Theorem 2.2](https://arxiv.org/pdf/0904.0524), on determinantal divisors and column classes in the square case.

Here are quantitative representatives. Write $D=|\operatorname{disc}K|$, $n_K=[K: \mathbb Q]$ and $h=h_K$. Fix an integral basis $e_1=1,e_2,\ldots,e_{n_K}$ and let $e_i e_j=\sum_k c_{ijk}e_k$. Set
$$
 C=\max\left(1,\max_k\sum_{i,j}|c_{ijk}|\right).
$$
Measure an entry by the largest absolute value of its integral coordinates in this basis.

For any prime ideal $\mathfrak p$ above the rational prime $l$, choose
$$
 (l,\alpha)=\mathfrak p,\qquad
 \beta\in l\mathfrak p^{-1}\setminus lR .
$$
The first choice is possible by the Chinese remainder theorem on the prime powers dividing $lR$. At $\mathfrak p$ use a residue of valuation one if its ramification index exceeds one, and zero modulo $\mathfrak p$ otherwise. At the other primes above $l$ use units. The second choice exists by strict inclusion. Reducing both elements modulo $lR$ gives coordinates in $[0,l-1]$ without changing these properties. Then $(1,\beta/l)=\mathfrak p^{-1}$ because this fractional ideal lies between $R$ and $\mathfrak p^{-1}$ and strictly contains $R$. Form the matrix
$$
 M_\mathfrak p=
 \begin{pmatrix}l&\beta\\ \alpha&\alpha\beta/l\end{pmatrix}.
$$
Its entries are integral and generate $R$ since their ideal is $\mathfrak p\mathfrak p^{-1}$. Its image has class $[\mathfrak p]^{-1}$ by the same outer product calculation as above. All entries have size at most $Cl$ by the multiplication table. Appending an identity block of size $r-1$ and zero padding realizes the corresponding orbit in every allowed shape and rank.

Two explicit bounds follow from the Dedekind zeta input.

1. **A small obstruction whenever $h>1$.** By [Grenié and Molteni, Breaking the 4 barrier, Theorem 2](https://arxiv.org/pdf/2212.09461), some nonprincipal prime has norm at most $(4-1/(2n_K)+1/(2n_K^2))\log^2 D$, since these primes collectively generate the class group. Thus some matrix requiring the extra summand has entries of size at most $4C\log^2 D$, using $l\le N\mathfrak p$.
2. **Every orbit.** Each class has a prime representative of norm at most $(1.075h\log D+2h+15)^2$ by [Grenié and Molteni, Conditional upper bound for the k-th prime ideal, p. 2](https://arxiv.org/pdf/1906.01994#page=2) applied to the Hilbert class field. That extension is unramified at finite places, of degree $h$ and absolute discriminant $D^h$. Its Frobenius corresponds to the ideal class by reciprocity. Thus all $h$ orbits have representatives with entries bounded by $C(1.075h\log D+2h+15)^2$.

These bounds concern the input matrices. They give no bound for witnesses of unrestricted bilinear systems.
