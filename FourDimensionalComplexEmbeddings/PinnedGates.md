# A fixed multiplication gadget with a shared nonzero linking scale

Use the capped, designated-pair anchor in [LinkGadgets.md](LinkGadgets.md), with constituent spheres \(S_A,S_B\). The cap is the disk spanning the cycle through their two common points. In the explicit embedding, in a neighborhood of the second common point \(q\), the spheres are the two coordinate planes of \(\mathbb C^2\), and the cap is the positive real quadrant. The signed local link coefficient at that point is denoted \(\lambda\). It is odd in every PL embedding of the fixed anchor, and we choose orientations giving \(\lambda=1\) in the explicit embedding.

**Theorem.** For each positive integer \(N\), there is a finite simplicial two-complex consisting of the anchor and \(N\) marked torus-and-annulus pieces. In every PL embedding, the linking readings \(x_i,y_i,z_i\in\mathbb Z\) in these pieces satisfy
\[
x_i y_i=\lambda z_i \qquad (1\le i\le N)
\]
for the same odd nonzero integer \(\lambda\). With \(\lambda=1\), every choice of the \(2N\) integers \(x_i,y_i\) is attained simultaneously by PL embeddings. The construction uses only the abstract attachment pattern. The theorem provides independent multiplication gates at a common scale.

## The finite attachment and extraction

Choose \(N\) small disjoint meridian circles \(a_i\) on \(S_A\), each encircling \(q\) in a single disk chart. Each bounds a disk in \(S_A\) with interior containing \(q\) and avoiding the other common point with \(S_B\). Their orientations are chosen consistently. After a PL subdivision these are marked subcomplex circles. For each \(i\), add a torus \(T_i\) with marked basis circles \(\gamma_i,\eta_i\). Attach an annulus by identifying one end with \(a_i\) and the other with \(\gamma_i\). The new pieces meet the anchor and one another only in the attachments. A circle \(a_i\) can cross the boundary of the cap transversely within \(S_A\), and this point is already part of the specified attachment. All subdivisions can be fixed before choosing any winding data.

Let \(\alpha_A,\alpha_B\) be the linking cohomology classes in the complement of the two spheres. Because a positively oriented meridian \(a_i\) bounds the indicated disk on \(S_A\), its linking with \(S_B\) is the local linking coefficient \(\lambda\), with valid coherent orientation choices. The annulus misses \(S_B\); hence \(\alpha_B(\gamma_i)=\lambda\). Set
\[
x_i=\alpha_A(\gamma_i),\qquad z_i=\alpha_A(\eta_i),\qquad
y_i=\alpha_B(\eta_i).
\]
The torus misses the cap, so its linking with the cap boundary is zero. The linking-cup identity in the anchor theorem gives
\(\det\!\begin{pmatrix}x_i&z_i\\ \lambda&y_i\end{pmatrix}=0\).
All the assertions used here hold for every PL embedding of the abstract complex.

## Simultaneous witnesses with arbitrary signed inputs

Work in the explicit coordinate neighborhood of \(q\). Give the circles \(a_i\) different positive \(z_2\) radii, leaving disjoint small bands in \(\lvert z_2\rvert\). First consider one circle and write \(x=x_i\), \(y=y_i\). Choose such a circle as \(a(s)=(0,r e^{2\pi i s})\) in smooth local coordinates. Its annulus can be modeled by
\[
 (s,t)\longmapsto
 (t\epsilon e^{2\pi i(xs+\delta)},r e^{2\pi i s}),
 \qquad 0\le t\le1,\quad \delta\notin\mathbb Z .
\]
The projection to \(z_2\) fixes \(s\), and each \(z_1\) fiber is a single interval. The only point of the \(z_2\) circle on the positive real axis occurs at \(s=0\), where the ray in \(z_1\) is off the positive real axis. Thus the annulus misses the cap and both spheres off its attached end. Its free boundary \(\gamma\) has winding \((x,1)\). One may fix the meridian as a PL polygon in the \(z_2\) plane. For an exact PL annulus choose closely spaced parameters including its unique positive-real intersection and every vertex. Choose upper vertices with the indicated complex phases, lower vertices at \(z_1=0\), and triangulate the resulting strips. The \(z_2\) projection is still the same boundary polygon at each radial level. In each fiber the two successive segments in the \(z_1\) plane have directions among a pair of adjacent upper phases lying in a common open half-plane. Projection onto an interior such direction is strictly increasing along nondegenerate segments. This verifies injectivity and preserves the avoidance of the cap, including in the exceptional fiber above the positive ray.

Take a small product tube \(S^1\times D^3\) about \(\gamma\). Choose the trivialization so the attached annulus meets the tube only in its one-sided collar along one normal axis. This is the elementary PL regular-neighborhood model for a collared locally flat circle: take product normal 3-balls along graph segments, match them at vertices, and use an oriented framing of the two complementary normal directions around the circle. Equivalently round the polygon temporarily and use a normal framing extending the nonzero collar direction, which exists because every oriented 2-plane bundle on a circle is trivial. The tube can avoid the anchor and all other pieces. Choose a small normal polygonal circle \(P(t)\) in the complementary plane, parametrized by \(\mathbb R/\mathbb Z\) with \(P(0)=0\). Place the torus by
\[
(s,t)\longmapsto (s+yt,\ P(t))
\]
in these product coordinates. It is an embedding because \(P\) determines \(t\), after which the first coordinate determines \(s\). It is PL after subdividing the circle-coordinate seams. It meets the annulus precisely in \(\gamma\). The first marked circle is \(\gamma\) itself, and the second winds \(y\) times around the core. Their readings are \((x,1)\) and \((xy,y)\). This construction works for all integer \(x,y\). The \(N\) disjoint radial bands allow all choices simultaneously. Choose a point of \(S^4\) off the entire configuration to obtain the claimed embeddings in \(\mathbb R^4\). [PL regular neighborhoods](https://doi.org/10.1007/978-3-642-81735-9)

The shared scale comes from a single sphere pair. The construction realizes multiple independent products. The full embedding problem still requires an attachment scheme that forces variables in different gates to coincide and admits simultaneous PL witnesses.
