# Gluck surgery on a sphere in a four-dimensional handlebody

**Status.** The assertion that every smooth 2-knot in the standard four-sphere has standard Gluck twist remains open in the literature located. Problem 4.9 of the 2026 Kirby list asks exactly this question. Gluck's construction always gives a smooth homotopy sphere, and Freedman's theorem identifies its homeomorphism type. Gabai, Naylor and Schwartz prove standardness for certain **doubles**. Their conclusion does not identify an arbitrary individual twist. [Kirby list, Problem 4.9 and remarks](https://bpb-us-e2.wpmucdn.com/websites.umass.edu/dist/b/22144/files/2026/04/K3-problem-list-watermarked.pdf) · [Gabai, Naylor and Schwartz](https://arxiv.org/abs/2307.06388)

The following informal argument describes what happens when one inserts a sphere pattern into a neighborhood of several other spheres. It gives a sharp boundary-relative criterion. Kim proved the one-companion parity formula for closed ambient manifolds and gave a framed-axis proof. The argument below uses spin structures to keep track of every handle and of the boundary identification. No priority claim is made for this formulation. [Kim, Theorems 1.2–1.3](https://arxiv.org/pdf/2009.07353)

## A relative formula

Use the standard decomposition $S^4=V\cup H$, where $V$ is the boundary connected sum of $r\ge1$ copies of $S^2\times D^2$ and $H$ is the complementary four-dimensional 1-handlebody. Obtain it by summing the standard genus-one decompositions along balls meeting the common boundary. Let $C_1,\ldots,C_r$ be the disjoint zero sections in $V$. They form a split unlink in the model $S^4$. For a smooth sphere $P\subset\operatorname{int}V$, write $V_P$ for its Gluck surgery inside $V$ and $\Sigma_P$ for its Gluck surgery in the model $S^4$. Use the given orientation and the boundary marking inherited from $V$. The normal Euler number is zero since $P$ lies in $S^4$.

Take the coefficients $\epsilon_j$ in $[P]=\sum_j\epsilon_j[C_j]$ in $H_2(V;\mathbb F_2)$ and write $C_\epsilon$ for the sublink with $\epsilon_j=1$. A subscript denoting a link means simultaneous Gluck surgery on its components. Surgery on the empty sublink is the identity. Then

$$
 V_P\ \cong_{\partial}\ V_{C_\epsilon}\mathbin{\#}\Sigma_P .
$$

The connected sum takes place in an interior ball and the diffeomorphism is the identity in the given boundary coordinates. In particular,

$$
 V_P\cong_{\partial}V
 \quad\Longleftrightarrow\quad
 \Sigma_P\cong S^4\quad\text{and}\quad [P]=0\text{ in }H_2(V;\mathbb F_2).
$$

### 1. The change of spin structure

The two fillings of the exterior of $P$ in $S^4$ have unique spin structures because both are homotopy four-spheres. Their restrictions to the common exterior differ by the mod-two meridional class. To see this, use the fixed north pole of the rotation in the Gluck boundary map. Along the meridian through that pole the derivative rotates its tangent two-plane once. This loop of oriented frames represents the generator of $\pi_1(SO(3))$ and reverses the spin lift. The cap $S^2\times D^2$ has just one spin structure, so its two boundary identifications induce distinct structures along the meridian. Alexander duality gives $H^1(S^4\setminus P;\mathbb F_2)=\mathbb F_2$, proving the assertion on the entire exterior.

Restrict to the marked $H$. Its $j$th core loop links $C_j$ once and the other zero sections zero times. The difference of the two induced spin structures on $H$, evaluated on that loop, is its mod-two linking number with $P$, namely $\epsilon_j$. For simultaneous surgery on a sublink of the split cores the same argument gives one change on each selected meridian. Alexander duality for a link identifies these meridians as a basis, so the contributions add. The resulting spin difference on $H$ is again $\epsilon$. This calculation takes place in the model sphere even when the eventual ambient manifold has nonzero second Stiefel–Whitney class.

### 2. Recovering a marked complement

In a simply connected smooth spin four-manifold $M$, two orientation-preserving parametrized embeddings of this 1-handlebody $H$ are ambiently isotopic if they induce the same spin structure on the domain. Here is the argument for the parametrization. Shrink each embedded 0-handle to a small coordinate ball, and match the parametrizations there by moving the centers and oriented frames. Present the remaining cores as $r$ arcs with distinct fixed ends and with fixed endpoint collars on that ball. The complement of the ball is simply connected by van Kampen, so corresponding arcs are homotopic with those collars fixed. A generic one-parameter homotopy of the arcs is an isotopy through disjoint embedded arcs. A same-time double point has three parameters (two points on the arcs and the time) and four coincidence conditions. Tangent degeneracies are likewise avoided. Isotopy extension matches all cores together.

With those cores and their endpoint collars fixed, the two normal framings on each interval differ by an element of $\pi_1(SO(3))=\mathbb Z/2$. Close the interval by a fixed path through the matched ball. The nonzero difference changes the spin lift around precisely that generator of $H$. Equal pulled-back spin structures make each difference zero. Homotope the framings relative to the ends. Tubular-neighborhood uniqueness and isotopy extension now match the thickened handles as parametrized embeddings. Shrinking the handles before this argument is an isotopy of embeddings, so it loses no boundary marking. This uses general position for **arcs** in four dimensions. It does not require embedded Whitney disks for intersecting surfaces.

Consequently, if two capped manifolds of this kind are orientation-preservingly diffeomorphic homotopy spheres and have identical induced spin structures on the marked $H$, there is a diffeomorphism equal to the prescribed identification on $H$. Indeed, transport one embedding by the closed diffeomorphism. The spin structure on the target is unique. Apply the preceding isotopy there, then restrict to the complements.

### 3. Comparing the two caps

Capping $V_P$ with the marked $H$ gives $\Sigma_P$. Capping $V_{C_\epsilon}$ gives $S^4$, since the selected spheres are split unknots. For a single unknot the Gluck boundary rotation extends over its exterior $D^3\times S^1$ by rotating the entire $D^3$ in each slice. For the split link one can perform each local standard surgery in its summand. Equivalently the result is a connected sum of its standard closed twists. Thus capping $V_{C_\epsilon}\#\Sigma_P$ gives $S^4\#\Sigma_P\cong\Sigma_P$. The interior connected sum preserves the spin restriction on $H$, since the summing ball misses $H$ and there is a unique spin extension over the punctured homotopy sphere. Both capped sides now have the same marked spin structure by step 1. Step 2 gives the relative diffeomorphism.

The forward implication of the criterion follows by extending a boundary-fixed diffeomorphism by the identity on $H$. It gives a standard closed sphere and equal spin restrictions. The reverse implication follows from the formula with the empty sublink.

## Concrete consequence and scope

Let $i:V\hookrightarrow X$ be any orientation-preserving embedding in an oriented smooth four-manifold. Gluing the relative formula to the identity on the exterior gives

$$
 X_{i(P)}\ \cong\ X_{i(C_\epsilon)}\mathbin{\#}\Sigma_P .
$$

For example, choose a pattern $P$ whose model in $S^4$ is ribbon, or whose model admits a single orientable 1-handle stabilization to the unknotted torus. Suppose every coefficient of $[P]$ in $V$ is even. Then surgery on $i(P)$ restores $X$ by a diffeomorphism fixed outside $i(V)$, with no condition on how the core spheres are knotted or linked in $X$. The ribbon case follows from 0-concordance. For the torus case, Iwase's theorem realizes the twist as a multiplicity-one log transform of that torus, and the Montesinos–Larson theorem makes the result standard. [Naylor and Schwartz, Theorems 1.8 and 1.9](https://arxiv.org/pdf/2009.05703)

The parity hypothesis has content even when the model knot is the unknot. For $V=S^2\times D^2$ and its zero section, the closed twist is standard but step 1 changes the spin structure on the complementary $S^1\times D^3$. Consequently the local surgery cannot be undone *relative to the given boundary*. This also explains why choosing $V$ to be a tubular neighborhood of an arbitrary knot does not prove #6. Its model pattern is the zero section, and the surviving odd core is precisely the original knot. Conversely, putting an arbitrary knot inside a small ball in $V$ makes its parity zero, but retains its entire closed twist as the connected-sum factor.

I also considered the unit sphere obtained by summing the knot with a projective line in $\mathbb{CP}^2$. Melvin's criterion identifies standardness with a diffeomorphism of that pair to the standard pair. The projective line meeting the unit sphere once has square $+1$. The intersection form on $\mathbb{CP}^2$ supplies no nonzero square-zero class for a transverse sphere with trivial normal bundle, as required by the smooth four-dimensional light bulb theorem. Thus that theorem does not supply the general pair diffeomorphism. The unrestricted smooth problem remains unresolved here. [Kirby list, remark 3 to Problem 4.9](https://bpb-us-e2.wpmucdn.com/websites.umass.edu/dist/b/22144/files/2026/04/K3-problem-list-watermarked.pdf) · [Gabai, the four-dimensional light bulb theorem](https://arxiv.org/abs/1705.09989)

This is an informal proof based on smooth isotopy extension, framed tubular neighborhoods and the cited surgery results. It has no Lean verification.

