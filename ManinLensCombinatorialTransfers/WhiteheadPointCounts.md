# Counting matrix completions by relative homotopy classes

The anchored rank-two completion chart gives a uniform construction of Manin extension problems with exact witness counts. The same construction transports every affine scheme of finite type over the integers to one marked source. The coefficient ring enters only through a fixed target and marking.

## Exact Whitehead targets

Let $r\ge2$ and let $R$ be a commutative unital ring whose additive group is finitely generated. The zero ring gives the same conclusions with a point as target, so take $1\ne0$ while constructing the targets. There is a finite $(r-1)$-connected complex $Y_R$ of dimension at most $2r+1$, and there are identifications
$$
\pi_r(Y_R)=R^2\oplus R^2,\qquad \pi_{2r-1}(Y_R)=R,\qquad \pi_{2r}(Y_R)=0
$$
under which
$$
 [(u,v),(u',v')]= u\cdot v'+(-1)^r u'\cdot v .
$$
Here the dot denotes the usual two-coordinate pairing in $R$. The pair of canonical coordinate blocks is distinguished. The target can instead be taken to be a closed smooth $(r-1)$-connected manifold of dimension $4r+2$.

Write the additive group $R^2\oplus R^2$ as a direct sum of infinite and finite cyclic groups $A_i$, doing this separately in each coordinate. Use a wedge $W$ of the spaces $M(A_i,r)$ and one space $M(R,2r-1)$ representing the desired output group. A Moore space with finitely generated additive group here means the wedge of corresponding spheres and degree-attachment Moore spaces. Each summand at degree $r$ is a suspension of a connected space, including when $r=2$. The Hurewicz map identifies $\pi_r(W)$ with the four coordinate modules.

In degree $2r-1$, the Hilton–Milnor decomposition of the wedge gives the output copy of $R$, the groups $\pi_{2r-1}(M(A_i,r))$, and a mixed term $A_i\otimes_{\mathbb Z}A_j$ for each distinct pair $i,j$ in degree $r$. The mixed factor is the suspension of the smash product of two desuspensions of the Moore spaces. Its first homotopy group is the tensor product, by Hurewicz and the bottom-degree Künneth formula. The Hilton–Milnor factor map sends the tensor of the bottom generators to their Whitehead product. A smash factor on three or more degree-$r$ letters starts in dimension at least $3r-2>2r-1$; combining any output letter and another letter starts in dimension greater than $2r-1$ as well. [Hilton–Milnor for wedges of suspensions](https://arxiv.org/abs/1912.04130)

Kill the individual degree-$r$ summands' groups in $\pi_{2r-1}$ by attaching $2r$-cells on a generating set. For each mixed term use the homomorphism to $R$ specified by the displayed bracket, and attach $2r$-cells imposing that a generating set of that mixed term equals its image on the output Moore space. This homomorphism is well-defined on the tensor product because the pairing is additive in each variable. The quotient of $R\oplus \bigoplus_{i<j}(A_i\otimes A_j)$ by those relations is exactly $R$, even for torsion cyclic groups. Relative Hurewicz and the homotopy exact sequence of the attachment identify this quotient with the new $\pi_{2r-1}$. The lower $\pi_r$ is unchanged. The symmetry identity for Whitehead products supplies the sign when the order of the two input blocks is reversed. Bilinearity then gives the formula on every input.

The groups of a simply connected finite complex in any fixed degree are finitely generated. Attach finitely many $(2r+1)$-cells killing the new $\pi_{2r}$, which preserves the lower data. All attachments can be represented by finite simplicial mapping cylinders and cones. The target can be constructed from homotopy group presentations and representatives for the attaching classes. [Computation of simply connected homotopy groups](https://arxiv.org/abs/1211.3093) · [Simplicial representatives](https://doi.org/10.1007/s41468-018-0021-5)

For the smooth version, embed a finite polyhedral model of dimension $2r+1$ in $\mathbb R^{4r+3}$ and take the boundary of a smooth regular neighborhood. The neighborhood is homotopy equivalent to the polyhedron and has handles of index at most $2r+1$. The dual handles relative to the boundary have index at least $2r+2$, so inclusion of the boundary induces isomorphisms through $\pi_{2r}$. Naturality transports the bracket. [Wall, Thickenings](https://doi.org/10.1016/0040-9383%2866%2990005-X)

## The exact extension theorem

Let $P$ be an anchored binary matrix mask. Thus $P$ prescribes entries equal to zero or one, including a specified $2$ by $2$ identity block. For every subset $E$ of the prescribed positions outside the anchor, let $P_E$ retain only the anchor and $E$. A completion over $R$ means specifying all entries subject to the retained observations and all $3$ by $3$ minors vanishing.

**Theorem.** There is one finite $(r-1)$-connected marked polyhedral pair $(X_P,A)$, with $\dim X_P=2r$ after adding a harmless cell if needed, and one distinguished open $2r$-simplex for each optional observation. Delete the distinguished open simplices for observations outside $E$ to obtain $X_{P,E}$. For a fixed marking map $f_R:A\to Y_R$, the homotopy classes relative to $A$ of extensions over $X_{P,E}$ are in bijection with the completions of $P_E$ over $R$. This holds for every $E$ and every such $R$, with the same pair and deletion list. If the mask has at most eight observations per row and column, each unknown row or column sphere occurs in at most ten attaching constraints.

The anchor gives a unique factorization of a completion. In block form write the matrix as
$$
 \begin{pmatrix} I_2 & B\\ C & D\end{pmatrix}.
$$
The anchored minors require $D=CB$, by expanding the determinant on the two anchor indices and the corresponding nonanchor entries. Conversely this factorization implies that all $3$ by $3$ minors vanish by the Cauchy–Binet identity over $R$. Thus completions are in bijection with vectors $u_i\in R^2$ for rows and $v_j\in R^2$ for columns, two of each pinned to the standard basis, and satisfying $u_i\cdot v_j=P_{ij}$ at the retained entries. This is the exact identity-block chart used in the rank-two completion proof. [Binary rank-two geometric universality](https://github.com/Dugongue/MathProofs/tree/main/RankTwoGeometricUniversality)

Take $A$ to be the wedge of four $r$-spheres and one $(2r-1)$-sphere. The map $f_R$ sends the four $r$-sphere generators $a_1,a_2,b_1,b_2$ to the two respective standard bases of $R^2\oplus R^2$, and sends the last generator $\zeta$ to $1$ in the output $R$. Add one $r$-sphere $x_i$ for each nonanchor row and one $r$-sphere $y_j$ for each nonanchor column, all wedged at the marked base point. Use $a_i,b_j$ in place of the row and column symbols at the anchor indices. Attach two $2r$-cells per row along $[a_l,x_i]$ for $l=1,2$, and two per column along $[y_j,b_l]$. These force the value of each row into $R^2\oplus 0$ and each column into $0\oplus R^2$. For each observation $(i,j)$ outside the anchor attach one $2r$-cell along
$$
 [x_i,y_j]-P_{ij}\zeta .
$$
The formula for $Y_R$ identifies its obstruction with the required dot-product equation. The construction using binary masks has finitely many attaching templates for fixed $r$, so its simplicial size is linear in the numbers of rows, columns, and observations. A harmless cell, when needed for the dimension convention, is one attached along the constant based map. Its filling is unique up to relative homotopy because $\pi_{2r}(Y_R)=0$.

Fix an admissible choice of row and column classes. Choose representatives on the wedge, with the prescribed $f_R$ on $A$. Every retained attaching map is null in the target, so its disk can be filled. Two representatives of the same row and column classes are homotopic on the wedge relative to $A$. The homotopy extension property extends this homotopy to the full source starting from the first extension. After this, the two extensions agree on the wedge. Their fillings of each disk differ by a sphere class in $\pi_{2r}(Y_R)=0$, so they are homotopic holding the wedge fixed. Conversely any relative homotopy preserves every row and column class. This proves the asserted bijection on homotopy classes, without retaining or dividing by any family of filling choices.

For the deletion assertion, triangulate each observing disk with a selected top simplex completely in its interior, leaving its boundary in the attaching mapping cylinder. The closed disk minus the interior of that simplex strongly deformation retracts to its outer boundary. A convex disk and a convex interior simplex give this retraction by radial projection from an interior point of the removed simplex. Hence the corresponding deletion removes precisely its obstruction and retains the subgroup of the wedge on which other equations are imposed. The construction commutes with all the designated deletions.

There is an equivalent retraction statement. Glue $X_{P,E}$ to $Y_R$ along $f_R$, using a mapping cylinder to model the gluing by a polyhedral pair if necessary. Extensions of $f_R$ correspond to retractions of the glued space to its marked copy of $Y_R$, and homotopies relative to the target correspond to homotopies relative to $A$. For a polyhedral double-mapping-cylinder model, adjoining the chosen cylinder maps gives the same statement on homotopy classes: collapse the cylinder using the cofibration $A\subset X_{P,E}$, or use the homotopy extension property to turn its specified homotopy into a strict extension.

## All affine point counts in one family of extension problems

There is also an arithmetic version in which the source has the same fixed marking, and the equations are Whitehead relations made from sums of attaching maps. It avoids inverses in the scalar chart. If $Z$ is any affine scheme of finite type over $\mathbb Z$, then there is one finite $(r-1)$-connected pair $(X_Z,A)$ of dimension at most $2r$ for which
$$
  [X_Z,Y_R]_{f_R}\ \cong\ Z(R)
$$
as sets, for every commutative ring $R$ of finitely generated additive group. The domain construction uses a circuit for the defining equations of $Z$ and one bounded-size block per ordinary gate. In particular, it realizes integral points and all finite-field point counts on the same marked source.

For each wire $t$, add spheres $U_t,V_t$ and enforce
$$
U_t=t_L a_1,\qquad V_t=t_R b_1
$$
by three bracket constraints for each sphere. In detail, first kill the two coordinates of $U_t$ in the second block with $[a_1,U_t]$ and $[a_2,U_t]$; then kill its second coordinate in the first block with $[U_t,b_2]$. For $V_t$, use $[V_t,b_1]$, $[V_t,b_2]$, and $[a_2,V_t]$ in the same way. Attach along $[U_t,b_1]-[a_1,V_t]$ to set $t_L=t_R$. For a value $t$, write the common scalar as $t$. The new single attaching relation for each gate is one of
$$
\begin{array}{ll}
 u+v=w & [U_u,b_1]+[U_v,b_1]-[U_w,b_1],\\
 uv=w & [U_u,V_v]-[U_w,b_1],\\
 t=c & [U_t,b_1]-c\zeta .
\end{array}
$$
Use constants $0,1,-1$ and ordinary addition and multiplication, building other integer constants by repeated doubling and addition in the circuit. The parameter count is linear in the number of gates, including that circuit for integer coefficients. The extra wire variables are uniquely determined by the original solution. The wedge-extension and uniqueness proof above applies without changing $Y_R$ or the marking. This applies the coefficient-only pairing mechanism of the Manin project to exact counts of relative classes. [Manin, Sections 7–8](https://arxiv.org/html/2007.10632#S7) · [Earlier Manin single-bracket construction](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md)

Use $x(x-1)=0$ on each input wire of a Boolean circuit and the gates $xy$ and $1-x$. Over $\mathbb Z$ and every field, the input values are exactly zero or one, all gate wires are forced, and the single final value-1 constraint accepts precisely the satisfying inputs. This gives a parsimonious polynomial-time reduction from Boolean witness counting into relative extension-class counting for $r=2$, with a fixed simply connected integral target and fixed marking, and for each fixed finite field including characteristics two, three and five. Perfect matchings and specified-weight binary codewords are instances. For finite fields the restricted compiled class of instances belongs to #P by guessing the unique wire assignment. The equivalence with retraction classes holds over the glued source. The same proof handles the closed smooth target version.

For integral witnesses there is also a smaller fixed target and marking. Let $Y_*=S^2\cup_\gamma D^5$, where $\gamma$ represents the generator of $\pi_4(S^2)=\mathbb Z/2$. Then $\pi_2(Y_*)=\mathbb Z\iota$, $\pi_3(Y_*)=\mathbb Z\eta$, and $\pi_4(Y_*)=0$. Choose the sign of $\eta$ so that $[\iota,\iota]=2\eta$. Use one marked $2$-sphere $a$ with value $\iota$, and one free $2$-sphere $s_t$ per wire. The attaching maps for multiplication, addition and constants are $[s_u,s_v]-[s_w,a]$, $[s_u,a]+[s_v,a]-[s_w,a]$, and $[s_t,a]-c[a,a]$, respectively. Each obstruction is twice the intended integral residual in $\mathbb Z\eta$. The vanishing tests are therefore exactly the gate equations, and the fillers are unique up to homotopy relative to their boundary. This gives the parsimonious Boolean construction and the exact integral-point compiler with a fixed $5$-dimensional target and a single marked sphere. [Hatcher, Algebraic Topology, §4.B](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf)
For an arithmetic example, apply the direct construction to $y^2=x^3+x$ and $xyw=1$. The latter equation chooses one value of $w$ whenever $x,y$ are units. This realizes the affine chart of the earlier anchored $40$ by $38$ completion mask. The deletion-preserving mask construction gives a second marked source with the same counts. [Combinatorial point counts](https://github.com/Dugongue/MathProofs/blob/main/CombinatorialProofTransfers/PointCounts.md) These exact extension counts over $\mathbb F_{5^k}$ are
$$
5^k-3-(1+2i)^k-(1-2i)^k.
$$
Indeed the smooth projective curve $y^2=x^3+x$ has the three affine points $(0,0),(2,0),(3,0)$ and its point at infinity over $\mathbb F_5$. All four are rational over $\mathbb F_5$ and are exactly the points removed from the projective curve by requiring $xy\ne0$. Its Frobenius characteristic polynomial is $T^2-2T+5$. The point-count formula and the removal of the four points give the stated number. [Schoof, elliptic curves over finite fields](https://doi.org/10.1090/S0025-5718-1985-0777280-6)

These extension counts for one marked source are never eventually polynomial on residue classes of the field order, even along powers of $5$. For any modulus, the residues of $5^k$ are eventually periodic. A polynomial description on a fixed infinite progression of $k$ would have to be $T+c$, since the error from $5^k$ is bounded by a constant times $5^{k/2}$. Put $\alpha=1+2i$ and $\beta=1-2i$. For such a progression $k=k_0+dj$, subtracting consecutive equations for the constant sequence $\alpha^k+\beta^k$ would give a linear combination of $(\alpha^d)^j$ and $(\beta^d)^j$ identically zero, with both coefficients nonzero. The two bases are distinct: $\alpha/\beta=(-3+4i)/5$ cannot be a root of unity since its rational trace is $-6/5$ and thus is not an algebraic integer. Taking $j=0,1$ gives a contradiction.
The full topology and counting assertions above have written proofs. Lean independently checks the pure-slot chart, scalar addition and multiplication, and the Boolean guard in the accompanying arithmetic file. Čadek and collaborators established fixed-dimensional extension hardness by choosing sphere-degree variables and encoding quadratic equations in Whitehead obstructions. The exact count here uses a fixed target with $\pi_{2r}=0$, an anchored matrix chart, and a source that preserves a designated family of observation deletions. [Čadek–Krčál–Matoušek–Vokřínek–Wagner](https://arxiv.org/abs/1302.2370)
