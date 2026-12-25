# Face holonomies classify non-abelian CFI structures

## 1. The construction

Let $\Gamma$ be a finite group with centre $Z=Z(\Gamma)$. Let $B$ be a finite connected simple graph with vertex set $V$, edge set $E$ and minimum degree at least $3$. Fix:

* an orientation of every edge, with *tail* and *head*; for $v\in e$ put $\varepsilon(v,e)=+1$ if $v$ is the tail of $e$ and $-1$ if it is the head;
* a *rotation system*: for every vertex $v$ of degree $d_v$ a linear order $e_1(v),\dots,e_{d_v}(v)$ of the edges at $v$ (a cyclic order together with a first edge). Indices at $v$ are read modulo $d_v$.

For $t\in\Gamma^V$ the coloured graph $X=X_\Gamma(B,\rho,t)$ has

* *edge vertices* $x(e,g)$ for $e\in E$, $g\in\Gamma$, coloured $e$;
* *gadget vertices* $y(v,z)$ for $v\in V$ and $z=(z_1,\dots,z_{d_v})\in\Gamma^{d_v}$ with $z_1z_2\cdots z_{d_v}=t_v$ (ordered product), coloured $v$;
* an edge between $y(v,z)$ and $x\big(e_i(v),\,z_i^{\varepsilon(v,e_i(v))}\big)$ for every $i$.

Isomorphisms are colour-preserving. For abelian $\Gamma$ this is the CFI construction over $\Gamma$; for $\Gamma=\mathbb Z/2$ it is the classical Cai–Fürer–Immerman graph (in a standard variant), and the twist vector $t$ plays the role of the twisted edges.

**Faces.** A *dart* is an edge with a direction of traversal. The *corner* $\kappa(v,i)$ is the pair of consecutive edges $e_i(v),e_{i+1}(v)$ at $v$ ($1\le i\le d_v$); the corner $\kappa(v,d_v)$, between the last and the first edge, is the *twist corner* of $v$. The successor of a dart arriving at $v$ along $e_i(v)$ is the dart leaving $v$ along $e_{i+1}(v)$, and we say the pair passes through $\kappa(v,i)$. The cycles of this successor permutation are the *faces*; every dart and every corner lies on exactly one face. Let $F$ be the number of faces. These are the faces of the cellular embedding of $B$ in a closed orientable surface determined by the rotation system, whose genus $g$ satisfies $|V|-|E|+F=2-2g$ [MT, §3.2].

**Face holonomy.** For every face $f$ fix a *base corner* $\kappa_f$ on $f$. Traverse $f$ starting just after $\kappa_f$ and ending at $\kappa_f$; let $w_1,\dots,w_r$ be the vertices whose twist corners are met, in this order (so $w_r$ is the vertex of $\kappa_f$ if $\kappa_f$ is a twist corner). Define
$$T_f(t)=t_{w_r}t_{w_{r-1}}\cdots t_{w_1}\in\Gamma\qquad(T_f(t)=1\text{ if }r=0).$$
Since every vertex has exactly one twist corner, every vertex occurs in exactly one of these lists.

## 2. An isotopy lemma

**Lemma 2.1.** Let $d\ge3$, $t,t'\in\Gamma$, and let $\rho_1,\dots,\rho_d$ be bijections of $\Gamma$ such that $z_1\cdots z_d=t$ implies $\rho_1(z_1)\cdots\rho_d(z_d)=t'$. Then there are $\varphi\in\mathrm{Aut}(\Gamma)$ and $a_0,\dots,a_d\in\Gamma$ with
$$\rho_i(z)=a_{i-1}^{-1}\varphi(z)a_i\quad(1\le i\le d),\qquad t'=a_0^{-1}\varphi(t)a_d.$$

*Proof.* *Reduction to $t=t'=1$.* Put $\tilde\rho_i=\rho_i$ for $i<d$ and $\tilde\rho_d(z)=\rho_d(zt)\,t'^{-1}$. If $z_1\cdots z_d=1$ then $z_1\cdots z_{d-1}(z_dt)=t$, so $\tilde\rho_1(z_1)\cdots\tilde\rho_d(z_d)=1$. Suppose the lemma holds for $\tilde\rho$ with $t=t'=1$, giving $\varphi,\tilde a_0,\dots,\tilde a_d$; applying the hypothesis to $(1,\dots,1)$ gives $\tilde a_0^{-1}\tilde a_d=1$. Then $\rho_d(w)=\tilde\rho_d(wt^{-1})t'=\tilde a_{d-1}^{-1}\varphi(w)a_d$ with $a_d:=\varphi(t)^{-1}\tilde a_dt'$, and with $a_i=\tilde a_i$ for $i<d$ we get $a_0^{-1}\varphi(t)a_d=\tilde a_0^{-1}\tilde a_dt'=t'$.

*Affineness.* Assume $t=t'=1$. Then $\rho_1(z_1)\cdots\rho_{d-1}(z_{d-1})=\sigma(z_1\cdots z_{d-1})$ for all $z_1,\dots,z_{d-1}$, where $\sigma(u)=\rho_d(u^{-1})^{-1}$. For $1\le i\le d-2$, setting all $z_k$ with $k\notin\{i,i+1\}$ equal to $1$ and comparing $(z_i,z_{i+1})=(x,y)$ with $(xy,1)$ gives
$$\rho_i(x)\rho_{i+1}(y)=\rho_i(xy)\rho_{i+1}(1).\tag{$*$}$$
With $x=1$: $\rho_{i+1}(y)=\rho_i(1)^{-1}\rho_i(y)\rho_{i+1}(1)$; substituting back, $\rho_i(x)\rho_i(1)^{-1}\rho_i(y)=\rho_i(xy)$. Hence $\varphi_i(x):=\rho_i(1)^{-1}\rho_i(x)$ is a bijective homomorphism, i.e. $\varphi_i\in\mathrm{Aut}(\Gamma)$, and
$$\rho_i(z)=\rho_i(1)\varphi_i(z),\qquad \rho_{i+1}(z)=\varphi_i(z)\rho_{i+1}(1)\qquad(1\le i\le d-2).$$
For $2\le i\le d-2$ both formulas apply to $\rho_i$ and give $\varphi_i=\mathrm{Inn}(\rho_i(1)^{-1})\circ\varphi_{i-1}$. So with $\varphi=\varphi_1$, every $\varphi_i$ is $\varphi$ followed by an inner automorphism, and $\rho_1,\dots,\rho_{d-1}$ all have the form $z\mapsto L_i\varphi(z)R_i$. Finally $\sigma(u)=\rho_1(u)\rho_2(1)\cdots\rho_{d-1}(1)=\rho_1(1)\varphi(u)K$ for a constant $K$, so $\rho_d(w)=\sigma(w^{-1})^{-1}=K^{-1}\varphi(w)\rho_1(1)^{-1}$ has the same form.

*Gluing.* So $\rho_i(z)=L_i\varphi(z)R_i$ for $1\le i\le d$. For $1\le i\le d-1$ take $z_i=x$, $z_{i+1}=x^{-1}$ and all other $z_k=1$. The product of the $\rho_k(z_k)$ is $1$ for every $x$, so $\varphi(x)\,c_i\,\varphi(x)^{-1}$ does not depend on $x$, where $c_i=R_iL_{i+1}$; taking $x=1$ and using surjectivity of $\varphi$, $c_i\in Z$. Put $a_0=L_1^{-1}$ and $a_i=c_1c_2\cdots c_{i-1}R_i$ for $1\le i\le d$. Then $a_0^{-1}\varphi(z)a_1=\rho_1(z)$, and for $i\ge2$, using $L_i=R_{i-1}^{-1}c_{i-1}$ and centrality,
$$a_{i-1}^{-1}\varphi(z)a_i=R_{i-1}^{-1}(c_1\cdots c_{i-2})^{-1}\varphi(z)\,c_1\cdots c_{i-1}R_i=R_{i-1}^{-1}c_{i-1}\varphi(z)R_i=\rho_i(z).$$
Applying the hypothesis to $(1,\dots,1)$ gives $a_0^{-1}a_d=1=t'$. ∎

This is a $d$-ary form of Albert's theorem that isotopies between groups are compositions of an isomorphism with translations [Al].

**Lemma 2.2.** Let $\varphi,\varphi'\in\mathrm{Aut}(\Gamma)$, $a,b,a',b'\in\Gamma$, $P(z)=a^{-1}\varphi(z)b$ and $Q(z)=a'^{-1}\varphi'(z)b'$.
(a) If $Q(z)=P(z^{-1})^{-1}$ for all $z$, then $\varphi'\in\mathrm{Inn}(\Gamma)\varphi$.
(b) If $\varphi'=\varphi$, then $Q(z)=P(z^{-1})^{-1}$ for all $z$ iff there is $c\in Z$ with $a'=cb$ and $b'=ca$.

*Proof.* $P(z^{-1})^{-1}=b^{-1}\varphi(z)a$. (a) The identity $a'^{-1}\varphi'(z)b'=b^{-1}\varphi(z)a$ at $z=1$ gives $b'a^{-1}=a'b^{-1}=:h$, and then $\varphi'(z)=h\varphi(z)h^{-1}$. (b) With $\varphi'=\varphi$ the identity says $(ba'^{-1})\varphi(z)=\varphi(z)(ab'^{-1})$ for all $z$; at $z=1$ the two elements agree, and then the element commutes with $\varphi(\Gamma)=\Gamma$. Writing it as $c^{-1}$ gives $a'=cb$, $b'=ca$; the converse is a direct computation. ∎

## 3. The classification

**Lemma 3.1.** Colour-preserving isomorphisms $X_\Gamma(B,\rho,t)\to X_\Gamma(B,\rho,t')$ correspond bijectively to families $(\pi_e)_{e\in E}$ of bijections of $\Gamma$ such that, for every vertex $v$ with $d=d_v$ and the maps
$$\rho^v_i(z)=\pi_{e_i(v)}\big(z^{\varepsilon}\big)^{\varepsilon},\qquad \varepsilon=\varepsilon(v,e_i(v)),$$
$z_1\cdots z_d=t_v$ implies $\rho^v_1(z_1)\cdots\rho^v_d(z_d)=t'_v$.

*Proof.* A colour-preserving isomorphism permutes each class $\{x(e,g):g\in\Gamma\}$, say by $x(e,g)\mapsto x(e,\pi_e(g))$, and each class of gadget vertices. The gadget vertex $y(v,z)$ is determined by its neighbours, one in each class $e_i(v)$; the image of its neighbour $x(e_i,z_i^{\varepsilon})$ is $x(e_i,\pi_{e_i}(z_i^\varepsilon))=x(e_i,\rho^v_i(z_i)^{\varepsilon})$, so the image of $y(v,z)$ must be $y(v,(\rho^v_i(z_i))_i)$, which requires the stated condition. Conversely, given such $(\pi_e)$, the map $y(v,z)\mapsto y(v,(\rho^v_i(z_i))_i)$ is injective on the $|\Gamma|^{d_v-1}$ gadget vertices of $v$ in $X(t)$, hence bijective onto those of $X(t')$, and together with the $\pi_e$ it preserves adjacency in both directions. ∎

**Theorem 3.2 (holonomy classification).** $X_\Gamma(B,\rho,t)\cong X_\Gamma(B,\rho,t')$ if and only if there exist $\varphi\in\mathrm{Aut}(\Gamma)$, elements $a_f\in\Gamma$ and central elements $C_f\in Z$ for the faces $f$, with $\prod_fC_f=1$, such that
$$T_f(t')=C_f\,a_f^{-1}\,\varphi\big(T_f(t)\big)\,a_f\qquad\text{for every face } f.$$

*Proof.* **Corner values.** Suppose we are given $\varphi\in\mathrm{Aut}(\Gamma)$ and, for each vertex $v$, elements $a^v_0,\dots,a^v_{d_v}$, and put $\rho^v_i(z)=(a^v_{i-1})^{-1}\varphi(z)a^v_i$. We attach them to corners: $a^v_i$ to $\kappa(v,i)$ for $1\le i<d_v$, and to the twist corner $\kappa(v,d_v)$ the pair consisting of the *incoming* value $a^v_{d_v}$ and the *outgoing* value $a^v_0$. At a non-twist corner the incoming and outgoing values are both $a^v_i$.

Consider an edge $e$ with tail $v$, head $w$, $e=e_i(v)=e_j(w)$. The dart from $v$ to $w$ leaves through $\kappa(v,i-1)$, with outgoing value $a^v_{i-1}$ (for $i=1$ this is the outgoing value $a^v_0$ of the twist corner), and arrives at $\kappa(w,j)$, with incoming value $a^w_j$ (for $j=d_w$ the incoming value of the twist corner). The dart from $w$ to $v$ leaves through $\kappa(w,j-1)$ with outgoing value $a^w_{j-1}$ and arrives at $\kappa(v,i)$ with incoming value $a^v_i$. By Lemma 2.2(b) applied to $P=\rho^v_i$ and $Q=\rho^w_j$, the condition
$$\rho^w_j(z)=\rho^v_i(z^{-1})^{-1}\ \text{for all } z\tag{E}$$
holds iff there is $c_e\in Z$ with $a^w_j=c_ea^v_{i-1}$ and $a^w_{j-1}=c_ea^v_i$; that is, iff along every dart the incoming value equals $c_e$ times the outgoing value when the dart follows the orientation of $e$, and $c_e^{-1}$ times it otherwise.

**(⇒).** Let $(\pi_e)$ be an isomorphism as in Lemma 3.1. For each $v$, Lemma 2.1 (applicable as $d_v\ge3$) gives $\varphi_v$ and $a^v_0,\dots,a^v_{d_v}$ with $\rho^v_i(z)=(a^v_{i-1})^{-1}\varphi_v(z)a^v_i$ and $t'_v=(a^v_0)^{-1}\varphi_v(t_v)a^v_{d_v}$. For an edge $e$ as above, $\rho^v_i(z)=\pi_e(z)$ and $\rho^w_j(z)=\pi_e(z^{-1})^{-1}$, so (E) holds, and Lemma 2.2(a) gives $\varphi_w\in\mathrm{Inn}(\Gamma)\varphi_v$. As $B$ is connected, all $\varphi_v$ lie in one coset $\mathrm{Inn}(\Gamma)\varphi$. Replacing $(\varphi_v,a^v_\bullet)$ by $(\mathrm{Inn}(h_v)\varphi_v,h_va^v_\bullet)$ changes neither the maps $\rho^v_i$ nor the relation for $t'_v$ (direct check), so we may assume $\varphi_v=\varphi$ for all $v$. Now (E) gives central elements $c_e$ as above, and the relation at $v$ reads
$$a^v_0=\varphi(t_v)\,a^v_{d_v}\,t_v'^{-1}:\tag{J}$$
at the twist corner of $v$, the outgoing value is $\varphi(t_v)\cdot(\text{incoming value})\cdot t_v'^{-1}$.

Fix a face $f$ and let $a_f$ be the outgoing value at $\kappa_f$. Follow $f$ once around, starting just after $\kappa_f$. Crossing a dart multiplies the current value on the left by a central element $c_e^{\pm1}$; at a twist corner of $w$ the value $b$ becomes $\varphi(t_w)\,b\,t_w'^{-1}$; at other corners it is unchanged. Since the central factors can be collected in front, after the full circuit, ending with the outgoing value at $\kappa_f$, we obtain
$$a_f=C_f\,\varphi(t_{w_r})\cdots\varphi(t_{w_1})\,a_f\,t_{w_1}'^{-1}\cdots t_{w_r}'^{-1}=C_f\,\varphi(T_f(t))\,a_f\,T_f(t')^{-1},$$
where $C_f\in Z$ is the product of the $c_e^{\pm1}$ over the darts of $f$. This is the asserted relation. Every edge contributes one dart to some face in each direction, so $\prod_fC_f=\prod_ec_ec_e^{-1}=1$.

**(⇐).** Let $\varphi,(a_f),(C_f)$ be given. *Choice of $c_e$.* Let $\partial:Z^E\to Z^F$ send $(c_e)$ to the family whose $f$-component is the product of $c_e^{\pm1}$ over the darts of $f$ (sign $+$ along the orientation). The image of $\partial$ is $\{(C_f):\prod_fC_f=1\}$. Indeed, the image lies in this subgroup by the argument above. Conversely, form the *dual graph* $B^*$ on the faces, with one edge for each $e\in E$ joining the faces containing its two darts. $B^*$ is connected: if the faces split into two nonempty classes with no edge of $B^*$ between them, call an edge of $B$ of the first kind if both of its darts lie in faces of the first class; at every vertex, the dart arriving along $e_i$ and the dart leaving along $e_{i+1}$ lie in the same face, so if $e_i$ is of the first kind so is $e_{i+1}$; hence all edges at a vertex are of the same kind, and by connectivity of $B$ all edges are, a contradiction. Now $\partial$ is the multiplicative boundary map of $B^*$ with coefficients in the abelian group $Z$, and for a connected graph its image is the set of families with product $1$: given such a family, prune a spanning tree from its leaves, at each step choosing the value on the edge to the leaf so that the leaf's component is correct; the last vertex is then correct automatically. Choose $(c_e)$ with $\partial(c)=(C_f)$.

*Propagation.* On each face $f$ start with the outgoing value $a_f$ at $\kappa_f$ and propagate around $f$ by the rules: crossing a dart multiplies by $c_e^{\pm1}$; at a non-twist corner the outgoing value equals the incoming value; at the twist corner of $w$ the outgoing value is $\varphi(t_w)\cdot(\text{incoming})\cdot t_w'^{-1}$. By the computation in (⇒), after one circuit the outgoing value at $\kappa_f$ is $C_f\varphi(T_f(t))a_fT_f(t')^{-1}$, which equals $a_f$ by hypothesis. So every corner receives well-defined incoming and outgoing values. Define $a^v_i$ accordingly (incoming $a^v_{d_v}$ and outgoing $a^v_0$ at the twist corner) and $\rho^v_i(z)=(a^v_{i-1})^{-1}\varphi(z)a^v_i$.

For each edge $e$ with tail $v$, $e=e_i(v)$, define $\pi_e=\rho^v_i$. By construction the dart rules hold, so (E) holds at the head $w$, i.e. $\rho^w_j(z)=\pi_e(z^{-1})^{-1}$, which is the formula of Lemma 3.1 at $w$; at $v$ the formula holds by definition. If $z_1\cdots z_{d_v}=t_v$ then
$$\rho^v_1(z_1)\cdots\rho^v_{d_v}(z_{d_v})=(a^v_0)^{-1}\varphi(t_v)a^v_{d_v}=t'_v$$
by the twist rule. By Lemma 3.1, $(\pi_e)$ is an isomorphism. ∎

## 4. Consequences

**Corollary 4.1 (abelian groups).** If $\Gamma$ is abelian, $X(t)\cong X(t')$ iff $\prod_vt'_v=\varphi\big(\prod_vt_v\big)$ for some $\varphi\in\mathrm{Aut}(\Gamma)$. For $\Gamma=\mathbb Z/2$ this is the classical statement that only the parity of the twists matters.

*Proof.* Here $Z=\Gamma$ and conjugation is trivial. Multiplying the relations of Theorem 3.2 over all faces and using that every vertex occurs in exactly one $T_f$ gives the condition. Conversely, given it, put $a_f=1$ and $C_f=T_f(t')\varphi(T_f(t))^{-1}$; then $\prod_fC_f=1$. ∎

**Corollary 4.2 (centreless groups with only inner automorphisms).** If $Z(\Gamma)=1$ and $\mathrm{Aut}(\Gamma)=\mathrm{Inn}(\Gamma)$ (for example $\Gamma=S_k$ with $k\ge3$, $k\ne6$), then $X(t)\cong X(t')$ iff $T_f(t')$ is conjugate to $T_f(t)$ for every face $f$.

*Proof.* All $C_f=1$, and $\varphi=\mathrm{Inn}(h)$ can be absorbed into $a_f$. ∎

So for such $\Gamma$ a non-central twist cannot be moved from one face to another: twists placed at two vertices whose twist corners lie on different faces never cancel, whereas in the abelian case only the global product of all twists matters.

**Corollary 4.3 (automorphisms).** Let $\mathbf 1$ be the trivial twist. Then
$$\big|\mathrm{Aut}\,X_\Gamma(B,\rho,\mathbf 1)\big|=|\mathrm{Aut}(\Gamma)|\cdot|\Gamma|^{F-1}\cdot|Z|^{2g}.$$

*Proof.* Call *data* a pair $(\varphi,(a^v_i))$ satisfying the twist relations (J) (with $t=t'=\mathbf 1$) and, for some central $(c_e)$, the dart rules. By the proof of Theorem 3.2 every automorphism arises from data, and data determine an automorphism through $\pi_e=\rho^v_i$.

*Counting data.* Data are in bijection with triples $(\varphi,(a_f)_f,(c_e)_e)$ with $\varphi\in\mathrm{Aut}(\Gamma)$, $a_f\in\Gamma$ arbitrary and $(c_e)\in\ker\partial$: given data, $a_f$ is the outgoing value at $\kappa_f$ and $c_e$ is determined by the dart rule; conversely propagation from $(a_f)$ and $(c_e)$ closes up exactly when $C_f=1$ for all $f$, since all holonomies are trivial. As $\partial$ has image of order $|Z|^{F-1}$, $|\ker\partial|=|Z|^{|E|-F+1}$. So there are $|\mathrm{Aut}(\Gamma)|\,|\Gamma|^F\,|Z|^{|E|-F+1}$ data.

*Fibres.* The group $\Omega=\{(h_v)\in\Gamma^V: h_vh_w^{-1}\in Z\text{ for all }v,w\}$, of order $|\Gamma|\,|Z|^{|V|-1}$, acts on data by $(\varphi,a^v_\bullet)\mapsto(\mathrm{Inn}(h_v)\varphi,h_va^v_\bullet)$ (well defined since the $h_v$ define the same inner automorphism; the $c_e$ become $h_wh_v^{-1}c_e$). The action is free and preserves the maps $\rho^v_i$. Conversely, if two data give the same maps $\rho^v_i$, then for each $v$ and $i$, comparing $(a_{i-1})^{-1}\varphi(z)a_i=(a'_{i-1})^{-1}\varphi'(z)a'_i$ at $z=1$ and then for all $z$ shows $a'_i a_i^{-1}=a'_{i-1}a_{i-1}^{-1}=:h$ and $\varphi'=\mathrm{Inn}(h)\varphi$; so $h=h_v$ depends only on $v$, and $h_vh_w^{-1}\in Z$ because all $\mathrm{Inn}(h_v)$ equal $\varphi'\varphi^{-1}$. Hence the fibres are exactly the $\Omega$-orbits, and
$$|\mathrm{Aut}|=\frac{|\mathrm{Aut}(\Gamma)|\,|\Gamma|^F\,|Z|^{|E|-F+1}}{|\Gamma|\,|Z|^{|V|-1}}=|\mathrm{Aut}(\Gamma)|\,|\Gamma|^{F-1}\,|Z|^{|E|-|V|-F+2},$$
and $|E|-|V|-F+2=2g$ by Euler's formula. ∎

For abelian $\Gamma$ this is $|\mathrm{Aut}(\Gamma)|\,|\Gamma|^{|E|-|V|+1}$, the familiar count of the cycle space with coefficients in $\Gamma$.

## References

* [Al] A. A. Albert, Quasigroups I, Trans. Amer. Math. Soc. 54 (1943) 507–519.
* [CFI] J.-Y. Cai, M. Fürer, N. Immerman, An optimal lower bound on the number of variables for graph identification, Combinatorica 12 (1992) 389–410.
* [MT] B. Mohar, C. Thomassen, Graphs on Surfaces, Johns Hopkins University Press 2001.
