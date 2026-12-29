# A majority criterion for sections and adelic points on curves

**Status.** We prove a finiteness and compactness theorem for approximate Frobenius tests, including a sharp threshold. It gives a criterion for a Brauer–Manin adelic tuple to be diagonal if the section conjecture holds. We identify the relevant statement of the GLn release precisely. We do not prove its geometric input independently. For [ProofAtlas v36, problems 66 and 141](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), the remaining existence question is specified below.

## Finite tests

Let $C/k$ be a smooth projective geometrically connected curve of genus at least two over a number field. Use a geometric base point and the exact sequence

$$
 1\longrightarrow\Delta\longrightarrow\Pi\xrightarrow{p}G\longrightarrow1
$$

of the geometric and arithmetic étale fundamental groups and $G=\operatorname{Gal}(\bar k/k)$. Use continuous homomorphisms throughout. Let $x=(x_v)$ be an adelic point and use connected components at infinity.

For every finite quotient $\Pi\twoheadrightarrow E$ put $Q_E=\operatorname{im}(\Delta\to E)$, $D_E=E/Q_E$, and $H_E=\ker(G\to D_E)$. Write $\Sigma_E$ for the finite primes splitting completely in the fixed field of $H_E$. Use one quotient per open normal subgroup. For $v\in\Sigma_E$ record one bit

$$
 a_E(v)=\mathbf1\{\text{the Frobenius at }x_v\text{ maps to }1\text{ in }E\}.
$$

This uses the local point section followed by $\Pi\to E$. Outside finitely many places the cover and the proper curve extend to a finite étale cover of a proper model, so specialization at $x_v$ is unramified. The test is independent of conjugation and the Frobenius convention. Values at exceptional places can be arbitrary.

A candidate is a homomorphism $f:G\to E$ inducing the canonical $G\to D_E$. Put $b_f(v)=\mathbf1\{f(\mathrm{Frob}_v)=1\}$ outside the finitely many primes ramified for $f$. No common ramification set is imposed. Define

$$
 L_E(f)=\liminf_{s\downarrow1}
 \frac{\sum_{v\in\Sigma_E} a_E(v)(2b_f(v)-1)(Nv)^{-s}}
      {\sum_{v\in\Sigma_E}(Nv)^{-s}}.
 \tag{1}
$$

Here $Nv$ is the residue cardinality. An unmarked prime contributes zero. A positive score rewards a strict majority on the marked primes with a positive margin measured against all split primes.

Fix margins $0<\epsilon_E\le1/|Q_E|$. Call a finite family successful if its joint quotient $E_*$, the image of $\Pi$ in the product, admits a candidate whose projections $f_E$ all have $L_E(f_E)\ge\epsilon_E$. The candidates for different finite families may be unrelated.

## Theorem 1. Finiteness at one quotient

For arbitrary marks $a_E(v)\in\{0,1\}$ there are only finitely many candidates with $L_E(f)\ge\epsilon>0$. More precisely, with $m=\lfloor1/(4\epsilon^2)\rfloor$, all these candidates factor through one quotient of $G$ of order at most $|D_E|\,|Q_E|^m$.

**Proof.** Abbreviate $H=H_E$ and $Q=Q_E$. Choose any sequence $f_1,\ldots,f_t$ of qualifying candidates such that

$$
 H_0=H,\qquad H_j=H_{j-1}\cap\ker f_j\subsetneq H_{j-1}.
$$

Under normalized Haar measure on $H$ let $X_j(g)=2\mathbf1_{\{f_j(g)=1\}}-1$. Condition on the first $j-1$ images. On each resulting coset the image of $f_j$ is uniform on a coset of $f_j(H_{j-1})$, whose order is at least two. Thus the conditional mean $\mu_j$ of $X_j$ is nonpositive. The variables $Y_j=X_j-\mu_j$ are pairwise orthogonal, have mean zero, and have second moments at most one. Consequently

$$
 \mathbb E_H\Big(\sum_{j=1}^t X_j\Big)_+
 \le \mathbb E_H\Big(\sum_{j=1}^t Y_j\Big)_+
 =\tfrac12\mathbb E_H\Big|\sum_{j=1}^t Y_j\Big|
 \le \tfrac12\sqrt t.
$$

The leftmost positive part is conjugation invariant under $G$ and factors through a finite quotient. By [Chebotarev density](https://math.mit.edu/classes/18.785/2015fa/LectureNotes25.pdf), its mean on the split primes equals the Haar mean on $H$. The sum of the signed scores before taking limits is bounded above by this positive-part average because the same mark multiplies every summand. Taking lower limits gives $t\epsilon\le\sqrt t/2$. No density for the marks themselves is needed.

Extend the sequence as long as possible. It must stop at $t\le m$. Every qualifying candidate then kills $H_t$, a normal subgroup of $G$ of index at most $|D_E|\,|Q|^t$. This proves the claim. $\square$

**Sharpness.** The conclusion can fail for threshold zero even with marks from a rational point. Take a curve with a rational point $P$ and a geometrically connected étale double cover split at $P$. Such a cover comes, for example, from a rational nonzero two-torsion class represented by the difference of two rational Weierstrass points on a hyperelliptic curve, twisting by a constant if necessary to split at $P$. The class has order two by the hyperelliptic map and is nonzero because a function with one simple pole would give a degree-one map to the line. Its square trivialization constructs the cover. For $E=C_2$ the marks for $P$ are all one away from finitely many places. Every nontrivial quadratic character has score zero.

The $\epsilon^{-2}$ order for the length of a strictly decreasing kernel chain is also sharp for arbitrary marks. Use $t$ independent quadratic characters from distinct independent square classes and mark a prime when more than half the characters are trivial there. Chebotarev gives independent fair signs $X_1,\ldots,X_t$. By symmetry each score equals $\mathbb E|\sum X_j|/(2t)$. For $S=\sum X_j$ we have $\mathbb E S^2=t$ and $\mathbb E S^4=3t^2-2t$. Hölder gives $\mathbb E|S|\ge\sqrt{t/3}$, as required.

## Theorem 2. Joint tests and continuous sections

Every finite family is successful if and only if there is one continuous section $\sigma:G\to\Pi$ with every projected score at least its margin.

**Proof.** For each quotient $E$ let $B_E$ be its finite set of qualifying candidates from Theorem 1. Regard these sets as discrete. In the product $\prod_E B_E$ impose all projection equalities along quotient maps. These are closed conditions. Any finite list of them can be satisfied by taking the joint candidate on the finitely many quotients involved. Singletons guarantee all factors are nonempty. Compactness gives compatible maps. The inverse limit is continuous and is a section because the coordinates include every finite quotient of $G$ composed with $p$. The converse follows by projecting a section, including to each joint quotient. $\square$

The finite-family requirement concerns a shared lift. There is a precise correction calculation at an abelian refinement. Let $E'\to E$ have abelian kernel $A$, fix a candidate downstairs, and suppose an initial admissible homomorphic lift exists before imposing the scores. If the quotient of constants also changes, replace $A$ here by the kernel of the combined map $E'\to E\times D_{E'}$ and fix the prescribed constants. All lifts are translates of the initial one by $Z=Z^1(G,A)$ for the conjugation action through that lift. This follows by taking the pointwise ratio of two lifts and expanding the homomorphism law. For each index $i$ let a prescribed projected lift be tested in a quotient of $E'$, and let $K_i\le Z$ be the cocycles vanishing in that quotient. Write $K_S=\bigcap_{i\in S}K_i$. If two compatible lists of prescriptions indexed by $S,T$ have separate witnesses $z_S,z_T$, their exact obstruction to joint realization is

$$
 [z_S-z_T]\ \in\ K_{S\cap T}/(K_S+K_T).
$$

Indeed the solution sets are the cosets $z_S+K_S$ and $z_T+K_T$. Their difference belongs to the overlap kernel and changing witnesses changes it by the denominator. Conversely a decomposition of the difference in that sum gives an intersection point. This is the restriction calculation of *Joint obstructions*, applied to continuous cocycles. For projections with positive score constraints the projected lifts are a finite list of alternatives by Theorem 1, and the same prescription must be kept on every overlap. This argument does not supply the initial lift.

## Theorem 3. What Brauer–Manin supplies

Suppose $x\in C(\mathbf A_k)^{\mathrm{Br}}$. Every finite family with **abelian geometric images** $Q_E$ is successful, even for the largest permitted margins. If a section satisfying all the tests of Theorem 2 is a point section, then $x$ is diagonal in the modified adelic set.

**Proof of the abelian assertion.** We use [M. Stoll, *Finite descent obstructions and rational points on curves*](https://www.mathe2.uni-bayreuth.de/stoll/papers/covers-revised.pdf), in particular Theorems 7.1 and 6.4 and the discussion of torsors preceding 6.4. The image of $x$ on the degree-one Picard torsor $V$ of $J=\operatorname{Jac}(C)$ survives finite abelian descent. For every $n$ there is an $n$-covering of $V$ with adelic lifts of that image. Indeed its class in $\mathrm{Ш}(k,J)$ is divisible there by $n$ by the torsor description, giving an $n$-covering, and survival allows twisting the covering to obtain the lifts. This uses no rational degree-one class on $C$. Over an algebraic closure the covering is multiplication by $n$ in suitable coordinates.

The joint quotient has abelian geometric image since that image embeds into the product of the $Q_E$. Take $n$ divisible by its exponent. Pull the covering back to $C$. The geometric action on a fiber is regular by $J[n]$ after dividing $\Delta$ by the kernel of $\Delta\to\Delta^{\mathrm{ab}}/n=J[n](\bar k)$. This follows from the Abel–Jacobi identification of abelian geometric covers used in the proof of Stoll's Theorem 6.4. In the quotient of $\Pi$ by that same kernel, the stabilizer of one chosen fiber element projects bijectively to $G$. Surjectivity holds because any lift of an element of $G$ can be corrected by a geometric translation fixing the chosen element after the correction. Injectivity is freeness. This gives a continuous section there by compactness. Its projection to the joint finite quotient is defined by the exponent choice.

Each local lift of $x_v$ means its local section fixes some fiber element. The geometric translations take that element to the chosen one. Thus the local sections are geometrically conjugate to the restrictions of the constructed section in this quotient. For every projection $E$, the bits $a_E$ and $b_{f_E}$ therefore agree away from finitely many primes. The score is the relative density of the kernel on split primes, namely $1/|f_E(H_E)|\ge1/|Q_E|$ by Chebotarev.

**Proof of diagonality.** Let $P\in C(k)$ give the section, and write $\iota:C\hookrightarrow J$ for the embedding based at $P$. For each $n\ge1$, finite abelian descent applied to the pullback of $[n]:J\to J$ supplies a class $\theta_n\in H^1(k,J[n])$ whose localizations are the Kummer classes of $\iota(x_v)$. In particular $\theta_n$ lies in the $n$-Selmer group. No compatibility among the chosen $\theta_n$ is needed.

The crucial quotient is the action of $\Pi$ on a fiber of that pullback **twisted by the class of the adelic tuple**. In coordinates let $\chi_n:G\to\operatorname{Aut}(J[n])$ be the torsion action and $u_n\colon\Pi\to J[n]$ the translation cocycle of the untwisted action, based at the zero lift of $P$. With a cocycle representative of $\theta_n$ use the homomorphism

$$
 \gamma\longmapsto
 \big(u_n(\gamma)-\theta_n(p\gamma),\,\chi_n(p\gamma)\big)
 \quad\text{into }J[n]\rtimes\operatorname{im}\chi_n.
 \tag{2}
$$

The geometric image is the entire translation group, so $D_E=\operatorname{im}\chi_n$ for its image quotient $E$. At split primes the action on $J[n]$ is trivial on the decomposition group. Hence the local cocycle equality in cohomology is actual equality there. All such primes are marked outside finitely many exceptions. On the point section of $P$, the cocycle $u_n$ vanishes with the chosen path, and conjugating a section cannot change the identity test.

Writing $k_n=k(J[n])$, the score of this section is therefore

$$
 \frac{2}{|\theta_n(G_{k_n})|}-1,
$$

by Chebotarev, since the restriction to $G_{k_n}$ is a homomorphism. Positivity forces that homomorphism to vanish. Stoll's Lemma 3.3 gives a fixed positive integer $M$, independent of $n$, killing every $\theta_n$. At every finite $v$ it follows that $M\iota(x_v)\in nJ(k_v)$ for every $n$. The intersection of these subgroups is zero because $J(k_v)$ is profinite, so every nonzero element survives in a finite quotient of some exponent. Thus $x_v$ lies in the finite subscheme $Z=\iota^{-1}(J[M])$ at every finite place. Stoll's Theorem 8.2 applied to $Z$ and the finite abelian descent class of $x$ proves diagonality, including the connected-component convention at infinity. $\square$

In particular, if every section for $C$ is geometric, then for a fixed Brauer–Manin tuple

$$
 x\text{ is diagonal}
 \quad\Longleftrightarrow\quad
 \text{every finite family is successful}.
$$

For the forward implication use the actual point section and the same density $1/|f_E(H_E)|$ as above. The equivalence holds for any choice of the stated positive margins.

## A consequence with moving exceptional sets

Assume again that every section for $C$ is geometric. Choose an increasing cofinal sequence of finite quotients $E_j$ of $\Pi$, which exists because $k$ is countable and finite étale covers have finite presentations. Suppose $x$ is Brauer–Manin and for an unbounded sequence of $j$ there are candidates $f_j:G\to E_j$ matching the local Frobenius conjugacy classes of $x_v$ in $E_j$ except on sets of upper Dirichlet density tending to zero. Then $x$ is diagonal.

Indeed project to any fixed finite family. On the split primes for each fixed $E$ the relative upper densities of errors tend to zero, since the splitting density is the fixed number $1/|D_E|$. Where the projected Frobenius classes agree, $a_E=b_{f_E}$. Consequently (1) is at least $1/|Q_E|$ minus a quantity tending to zero. Take margins $1/(2|Q_E|)$ simultaneously. Theorems 2 and 3 apply. This allows the exceptional sets, ramification and homomorphisms all to vary with $j$.

## The precise section input

We record the link to [the GLn archive examined by A. V. Sutherland](https://math.mit.edu/~drew/gln/). Its [scheme formulation](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/SectionConjecture/Statement/Schemes.lean) agrees with the standard target of [Grothendieck's letter to Faltings](https://doi.org/10.1017/CBO9780511758874.005), with the following identifications.

* Compatible Kähler forms on the affine opens are the global regular differentials by the sheaf property. Their dimension gives the genus. The cover category and the functor of lifts of a geometric point give the usual [étale fundamental group](https://stacks.math.columbia.edu/tag/03VD). Pointwise stabilizers on these finite fibers give its profinite topology.
* The predicate `Above` tests the effect on every finite constant field seen through a cover. Taking the constant covers themselves determines the action on the algebraic closure, and naturality gives the converse for any cover mapping to a constant cover. Thus being above the identity means belonging to the geometric kernel, by the homotopy exact sequence. For paths between two fibers, being above the identity specifies geometric transport.
* The lemmas `isOf_conj` and `conj_of_isOf` in [SchemesToFields/Main](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/SectionConjecture/SchemesToFields/Main.lean) express exactly that replacing a path conjugates the transported point action by a geometric element. Indeed the ratio of two paths over the identity lies in the geometric kernel, and multiplying a path by any such element gives another allowed path. This is the conjugation calculation used in the finite tests above. The [original assembly](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/SectionConjecture/Statement/Main.lean) invokes the local-to-global and local section inputs. The first clause of `Results.section_conjecture_theorem` in the [statement file](https://math.mit.edu/~drew/gln/challenge/Challenge.lean), lines 37699–37700, gives a bijection with exactly the point-action graph.

Accordingly that clause, if accepted, gives the section hypothesis used here and addresses problem 66 directly. The new compactness argument never assumes that every finite quotient map admits a homomorphic lift. For problem 141 one still needs to prove that whenever the Brauer–Manin set is nonempty, **some** tuple in it passes the finite joint tests with nonabelian geometric images. The abelian assertion in Theorem 3 alone does not supply those lifts.

