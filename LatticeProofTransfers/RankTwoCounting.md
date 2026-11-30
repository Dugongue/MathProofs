# Exact point counting by binary rank-two completions

Let $X$ be the affine scheme defined by a finite polynomial system with integer coefficients. Use arithmetic circuits with integer literals in binary as the input representation. A completion fills independent blank entries of a rectangular partial matrix with field elements. Every matrix below prescribes only $0,1$ and contains a fully specified $I_2$.

**Theorem 1.** Let $s$ bound the number of wires and gates after expanding literals and reducing the circuit to pins to $0,1$ and gates $u+v=w$ and $uv=w$. A deterministic polynomial-time construction produces $D=O(s)$ binary masks, independent of the finite field. For every field $k$ of order $q>D$, the exact number $|X(k)|$ is a computable rational linear combination of their rank-two completion counts. The coefficients depend only on $D,q$. The mask for the $e$-th query has $O(es)$ rows, columns and prescribed entries. For each characteristic, this gives a single list of masks that recovers the point counts in every sufficiently large finite extension.

**Theorem 2.** For every finite field $k$ of order $q=p^r$, including $q=2$, suppose the completion field is presented as $E=\mathbb F_p[\theta]/(f)$ for a supplied monic irreducible $f$ of degree $4r$. One binary mask, constructed in time polynomial in the arithmetic circuit size and $\log q$, has exactly $4r\,|X(k)|$ rank-two completions over $E$. Identify $k$ with the unique subfield of order $q$ in $E$. The completions above a given point of $X(k)$ are then canonically indexed by the roots of $f$ in $E$.

These results strengthen the [portfolio's rank-two decision and geometric universality](https://github.com/Dugongue/MathProofs/blob/main/RankTwoGeometricUniversality/PROOF.md). The geometric result gives a smooth surjection from an open chart with field-dependent fibers. The counting theorem computes the exact base count using ordinary, unweighted completion counts. The [portfolio's Cook–Levin crossover](https://github.com/Dugongue/MathProofs/blob/main/CookLevinCrossovers/AffineTransfer.md) realizes finite zeta prefixes by a smooth hypersurface. Theorem 1 uses the same masks throughout each extension tower, and Theorem 2 covers the small fields by changing the completion field. The construction uses separated intermediate states in the spirit of the [fourth Anthropic paper, §§3–5](https://github.com/anthropics/formal-math/blob/487d55985d80f85f6b749248c513ec43eae38336/lattices/papers/04-pke-from-gapsvp-classical.pdf).

## A binary mask for nonzero gates with unique auxiliaries

In every completion with rank at most two, take the two anchor columns of $I_2$ as row coordinates and the two anchor rows as column coordinates. If $U$ and $V$ are these coordinate arrays, the entire matrix must be $UV$. Indeed, the anchor columns are independent and the anchor rows give the coefficients of every column in their span. Conversely any arrays satisfying the specified pairings give a completion, and the full matrix determines both arrays. A coordinate can be pinned against the opposite standard basis. Rows and columns $(1,1)$ can be pinned this way. A row or column $(1,-1)$ or $(-1,1)$ is forced by a coordinate pinned to $1$ and a zero pairing with the opposite $(1,1)$. The signed axes follow by pinning a zero coordinate and setting the pairing with the appropriate signed vector to $1$.

For every reusable nonzero scalar $a$, introduce the row $R_a=(a,1)$. Pin the displayed literal coordinates in the following list. Each further equation is an individual prescribed matrix entry. The annotations on the left name the row or column, and unspecified letters initially denote free coordinates.

| Auxiliary vector | Extra prescribed pairing |
| --- | --- |
| Column $U=(u,0)$ | $R_a U=1$ |
| Row $D=(d_1,d_2)$ | $D(1,-1)^\mathsf T=0$ and $DU=1$ |
| Column $V=(0,v)$ | $DV=1$ |
| Column $K=(-1,k)$ | $R_a K=0$ |
| Row $Q=(0,w)$ | $QK=1$ |
| Column $L=(l_1,l_2)$ | $(1,-1)L=0$ and $QL=1$ |
| Row $P=(b,0)$ | $PL=1$ |

The equations force $u=v=w=b=a^{-1}$, $k=a$, $D=(a,a)$ and $L=(a,a)^\mathsf T$. So any coordinate of a fresh row can be forced to $a$ by pairing with $U$ or $V$ to $1$. Any coordinate of a fresh column can be forced to $a$ by a corresponding pairing with $P$ or $Q$. This construction works in characteristic two. All negative literal pins use the signed axes.

A multiplication gate $ab=c$ uses a fresh row $(a,c)$, fresh column $(b,-1)^\mathsf T$ and a zero pairing. An addition gate $a+b=c$ introduces $d,e$ with $cd=a$ and $ce=b$, and pins the pairing of $(d,e)$ with $(1,1)^\mathsf T$ to $1$. All gate wires are nonzero. The multiplications and auxiliary coordinates have a unique extension from the satisfying scalar values. Equal or repeated scalar labels can be identified and all private vectors are fresh. To impose $d=1/a$, use $ad=1$.

A further gadget keeps a shared *unrestricted* input $x$ in a row $(x,1)$, with no accompanying inverse gadget. Given nonzero $t,A$, form the fresh column $(1/A,t/A)^\mathsf T$ using the nonzero gates. Pin the row–column pairing to $1$. It is exactly $x+t=A$. The unrestricted $x$ can be reused by any number of independent copies. This is the part that makes the power counts below independent over a fixed input point.

## One common shift and an exact fiber size bound

Retain one unrestricted row for each primary input. In one copy, use one scalar $t\ne0$, its squares and cubes $t^2,t^3$, and encode each arithmetic wire $x$ by $A_x=x+t$. Use the previous unrestricted-row gadget for the primary inputs. Pins to $0$ and $1$ set $A_x=t$ and $A_x=t+1$ respectively. A gate $x+y=z$ is enforced by $A_x+A_y=A_z+t$. A gate $xy=z$ is enforced by

$$A_x A_y+t^2+t=tA_x+tA_y+A_z.$$

For each displayed sum equality, start both sides at the same pad $t^3$. Use nonzero addition gates along both sides and identify their final labels. Intermediates of the original circuit need no inverse because only their shifted labels are used. Each nonzero gate has a unique extension from its arguments and a satisfying result. Thus for a given base point $x\in X(k)$ and shift $t$, there is one completion exactly when all shifted wires and both lists of partial sums are nonzero. There is no other completion. To see the converse, subtract $t$ from each wire and cancel the pad. The decoded gates are then precisely the original gates. The decoded intermediate wire values are determined by the input row values even when a circuit output is also pinned or equated to another output.

Fix $x\in X(k)$. A shifted wire is a monic linear polynomial in $t$. Each sum intermediate is monic of degree three in $t$, since all expressions added to the pad have degree at most two. A product of shifted wires is nonzero when the factors are. Every derived division is by a nonzero scalar already required in the mask. If $m$ counts shifted wires, $a$ counts two-term equalities, and $b$ counts three-term equalities, one may use

$$D=1+m+12a+18b.$$

Extra constraints equating outputs can be implemented by label identification. Include each pin wire in $m$. The union of the roots of the required nonzero polynomials has size at most $D$, including $t=0$. These polynomials remain monic in every characteristic. Writing $w_x$ for the number of shifts extending this point, $q-D\le w_x\le q-1$.

## Reconstruction

Form the $e$-th mask with $e$ copies, sharing only the unrestricted input rows and the fixed anchor vectors. All other names are private to their copy. The anchored factorization is unique, so extra cross-copy blanks are forced by the arrays. Consequently the number of *matrices* is exactly

$$C_e=\sum_{x\in X(k)}w_x^e.$$

For $q>D$, the polynomial

$$P(T)=1-\prod_{j=1}^{D}\left(1-\frac{T}{q-j}\right)$$

has zero constant term and equals $1$ on all $D$ possible values of $w_x$. If $c_e$ is its coefficient of $T^e$, then $|X(k)|=\sum_{e=1}^{D}c_e C_e$. One can compute these rational coefficients over the common denominator $\prod_{j=1}^D(q-j)$, of bit length $O(D\log q)$, and perform the exact sum in polynomial bit complexity. The completion counts have polynomial bit length because the matrices have polynomial size. The masks use $O(es)$ prescribed entries by the constant-size gate constructions, even when several pins are incident to the same anchor.

For fixed $\mathbb F_{q_0}$, the counts for all sufficiently large extensions determine the entire Hasse–Weil zeta function. Its logarithmic derivative multiplied by the formal variable is rational. If two normalized rational zeta functions agree on all sufficiently high point counts, the difference of these logarithmic derivatives is a polynomial that is bounded at infinity. It is constant and vanishes at zero. Then the two zeta functions agree. This assertion uses standard zeta rationality and places no runtime bound on reconstructing the rational function from finitely many evaluations. [Dwork, rationality of the zeta function](https://www.mathnet.ru/eng/mat201)

## One mask over the degree-four extension

Use just one copy of the gate construction. Require $t$ to be a root of the supplied $f(T)=T^{4r}+\sum_{i<4r}c_iT^i$. In addition to the original arithmetic constraints, impose $x^q=x$ on every primary input via a circuit of repeated squaring and multiplication, using $O(\log q)$ extra gates per input. The resulting arithmetic solutions lie in the unique subfield $\mathbb F_q\subseteq E$. Every circuit wire is then in that subfield. All excluded polynomials in $t$ in the common-shift construction have coefficients there and degree at most three. Every root of $f$ has degree four over this subfield, so none of these exclusions occurs.

To impose the equation $f(t)=0$ in nonzero gates, use $t^{4r}=\sum_{i<4r}(-c_i)t^i$. Omit all zero coefficients and build the nonzero residues in $\{1,\ldots,p-1\}$ by binary chains with all nonzero integer intermediates below $p$. The constant coefficient is nonzero by irreducibility. Multiplication produces each term, and addition accumulates the terms in increasing order. Every partial sum is a nonzero polynomial of degree below $4r$ in $t$, so it is nonzero at a root. The final value is identified with $t^{4r}$. Nonzero gates enforce the asserted equality in every completion, and above each root their auxiliaries are unique. The polynomial $f$ has exactly $4r$ distinct roots in $E$. This proves the exact completion count and correspondence.

The same construction in reverse expresses ordinary rank-two completion counting as affine point counting over its given field, with no multiplicity, when an $I_2$ is pinned. The variables are the nonanchor coordinates of $U,V$ and every prescribed entry is an equation. Both statements therefore concern exact arithmetic witnesses, including schemes whose equations are supplied as circuits. The proofs above are written mathematics. The Lean companion checks cancellation in the shifted gates and the finite weighted-count correction.
