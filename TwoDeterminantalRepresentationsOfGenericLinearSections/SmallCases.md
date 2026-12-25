# Determinantal quartic surfaces: parity and the Picard-rank-two case

Notation is that of [Proof.md](Proof.md). Here $r=3$ and $n=4$: $A=(A_0,\dots,A_3)\in\mathrm{Mat}_4(k)^4$ (for instance the slices of a tensor $T\in k^{4\times4\times4}$), and $X=X_A\subset\mathbb P^3$ is a quartic surface.

**Genericity of smoothness.** The arguments for (C1) and (C2) in §2 of [Proof.md](Proof.md) do not use $r\ge4$. For $r=3$, (C1) says $\Sigma_2(A)=\emptyset$, and then (C2) says that $X_A$ is smooth (Lemma 3.1 there). So $X_A$ is a smooth quartic surface for all $A$ in a nonempty open subset of $\mathrm{Mat}_4^4$. Below we only assume that $X_A$ is smooth over $\bar k$. Then $X$ is a K3 surface: $K_X=\mathcal O_X$ by adjunction and $\chi(\mathcal O_X)=\chi(\mathcal O_{\mathbb P^3})-\chi(\mathcal O_{\mathbb P^3}(-4))=1-(-1)=2$.

For a field $k$ we write $\mathrm{Pic}(X_k)$ for the group of line bundles on $X$ defined over $k$; it injects into $\mathrm{Pic}(X_{\bar k})$, which is a finitely generated free abelian group (for a K3 surface $\mathrm{Pic}^0$ is trivial and Pic is torsion-free), with even intersection form ($D^2=2\chi(\mathcal O(D))-4$ by Riemann–Roch).

> **Proposition 1.** Let $X=X_A$ be a smooth quartic surface, $A\in\mathrm{Mat}_4(k)^4$. Let $\eta\in\mathrm{Pic}(X_k)$ be the class of $\mathcal F_{M_A^{\mathsf T}}$ and $h$ the hyperplane class.
> 1. $[M]\mapsto[\mathcal F_M]$ is an injection of $R_k(X)$ into the finite set $\{D\in\mathrm{Pic}(X_k): D\cdot h=6,\ D^2=4\}$.
> 2. Transposition is a fixed-point-free involution of $R_k(X)$; hence $|R_k(X)|$ is even, and $[M_A]\neq[M_A^{\mathsf T}]$.
> 3. $h,\eta$ span a primitive sublattice $\Lambda=\mathbb Zh\oplus\mathbb Z\eta$ of $\mathrm{Pic}(X_{\bar k})$ with Gram matrix $\begin{pmatrix}4&6\\6&4\end{pmatrix}$, and the only classes $D\in\Lambda$ with $D\cdot h=6$, $D^2=4$ are $\eta$ and $3h-\eta$.
> 4. If $\mathrm{Pic}(X_k)$ has rank $2$, then $R_k(X)=\{[M_A],[M_A^{\mathsf T}]\}$.

*Proof.* (1) Since $X$ is smooth, every reflexive rank-one sheaf is invertible, so by Propositions 1.1, 1.2 and 1.4 of [Proof.md](Proof.md) each representation gives a line bundle $\mathcal O_X(D)$ defined over $k$, and distinct classes give non-isomorphic line bundles. Its Hilbert polynomial is $4\binom{t+2}{2}=2t^2+6t+4$, while Riemann–Roch on the K3 surface gives $\chi(\mathcal O_X(D+th))=2+\frac12(D+th)^2=2t^2+(D\cdot h)t+2+\frac12D^2$. Hence $D\cdot h=6$ and $D^2=4$. Finiteness: $D'=4D-6h$ satisfies $D'\cdot h=0$ and $D'^2=16\cdot4-48\cdot6+36\cdot4=-80$; by the Hodge index theorem $h^\perp$ is negative definite, so there are finitely many such $D'$, and $D$ is determined by $D'$.

(2) By Proposition 1.3 of [Proof.md](Proof.md) transposition acts by $D\mapsto3h-D$. A fixed point would satisfy $2D=3h$, hence $4D^2=9h^2=36$, $D^2=9\ne4$.

(3) $h^2=4$, and $\eta\cdot h=6$, $\eta^2=4$ by (1). If $\eta$ were a rational multiple $\alpha h$, then $4\alpha=6$ and $4\alpha^2=4$, which is impossible; so $\Lambda$ has rank $2$ and discriminant $16-36=-20$. An overlattice of index $d$ has discriminant $-20/d^2\in\mathbb Z$, so $d\in\{1,2\}$; an index-two overlattice would contain one of $h/2$, $\eta/2$, $(h+\eta)/2$, of squares $1,1,5$, all odd, contradicting evenness of $\mathrm{Pic}(X_{\bar k})$. So $\Lambda$ is primitive. For $D=ah+b\eta$: $D\cdot h=4a+6b=6$ gives $a=\frac{3(1-b)}2$, and then $D^2=4a^2+12ab+4b^2=9(1-b)^2+18b(1-b)+4b^2=9-5b^2$, which equals $4$ iff $b=\pm1$; this gives $\eta$ and $3h-\eta$.

(4) $\mathrm{Pic}(X_k)\supseteq\Lambda$ (both $h$ and $\eta$ are defined over $k$). If $\mathrm{Pic}(X_k)$ has rank $2$, then $\Lambda$ has finite index in it, and since $\Lambda$ is primitive in $\mathrm{Pic}(X_{\bar k})\supseteq\mathrm{Pic}(X_k)$, $\mathrm{Pic}(X_k)=\Lambda$. By (1) and (3), $R_k(X)\subseteq\{\eta,3h-\eta\}$, and both occur. ∎

**Remark 2 (over $\mathbb C$).** For a very general $4$-tuple $A$ over $\mathbb C$ one has $\mathrm{Pic}(X_A)=\mathbb Zh\oplus\mathbb Z\eta$: this is a Noether–Lefschetz statement for determinantal quartics, proved by A. F. Lopez (*Noether–Lefschetz theory and the Picard group of projective surfaces*, Mem. Amer. Math. Soc. 438, 1991) and used by Bhargava–Ho–Kumar (*Orbit parametrizations for K3 surfaces*, Forum Math. Sigma 4, 2016, §4). With Proposition 1(4) this gives exactly two representations for very general complex quartic determinantal surfaces. "Very general" cannot be weakened to "general": the Noether–Lefschetz locus, where the Picard rank jumps, is dense.

**Remark 3 (over finite fields).** Over $\mathbb F_q$, Proposition 1 says that the number of representations is even and equals $2$ whenever the Picard group over $\mathbb F_q$ has rank $2$. We do not determine how often the rank over $\mathbb F_q$ is $2$, nor how often a larger Picard group actually contains further classes with $D\cdot h=6$, $D^2=4$ that have linear resolutions.
