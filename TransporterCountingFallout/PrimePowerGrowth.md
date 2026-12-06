# Exact eventual formulas for determinant-one counts modulo prime powers

**Theorem.** Fix a strict diagram of based free $\mathbb Z_p$-modules with integral arrow matrices. At level $e$, let $A_e$ be the number of its automorphisms modulo $p^e$ with determinant one at every vertex. Then for all sufficiently large $e$,
$$
 A_e=C p^{(d-r)e},
$$
where $d$ is the dimension of its characteristic-zero endomorphism algebra and $r$ the rank of the vector of vertex traces on that algebra. The threshold and constant are determined by Smith and finite determinant-image data. In particular the generating function over $e$ is rational with at most one pole. The statement includes $p=2$ and does not require that all modular automorphisms lift.

## The nonliftable tail

Let $E$ be the kernel of the arrow commutator map on the ambient free lattice of all vertex matrix tuples. It is saturated. Smith form of that map exhibits a complementary basis $w_i$ with nonzero diagonal entries of valuations $s_i$. Put $S=\max_i s_i$, or zero with no such entries. Then for $e>S$ the endomorphism ring modulo $p^e$, as an additive group, consists of reductions of $E$ and independent coordinates $p^{e-s_i}w_i$. Its residue units are exactly $(E/pE)^\times$, and
$$
 |E_e^\times|=|(E/pE)^\times|\,p^{d(e-1)+\sum_i s_i}.
$$
Write $K_e=E_e\cap p^{e-S}\prod_vM_{n_v}(\mathbb Z/p^e)$. Every unit modulo $p^e$ is a reduction of a true $E$-unit times some $1+k$ with $k\in K_e$: keep its $E$-coordinate, which is residue-invertible, and multiply out the remaining tail. When $e>2S$ the ideal $K_e$ is square-zero and the determinant of $1+k$ is $1+\operatorname{tr} k$ at each vertex. This term represents precisely the possible additional determinant contributions, including when centralizer reduction fails to be onto.

## The true image and its completion

Let $H=\det(E^\times)$ in $(\mathbb Z_p^\times)^v$, and take $a=1$ for odd $p$ and $a=2$ for $p=2$. Put $H_a=H\cap(1+p^a\mathbb Z_p)^v$, $\Lambda=\log H_a$, $W=\operatorname{tr}(E)\otimes\mathbb Q_p$, and $L=W\cap\mathbb Z_p^v$. The log and exponential series on the depth-$a$ neighbourhood of the matrix order give $\log\det=\operatorname{tr}\log$ and $p^a\operatorname{tr}(E)\subseteq\Lambda$. For a general $E$-unit whose determinant lies in the depth-$a$ subgroup, some finite power belongs to $1+p^aE$, since $(E/p^aE)^\times$ is finite. Its determinant logarithm therefore lies in $W$, and so does the original logarithm. Thus $\Lambda$ is a full lattice in $L$. It is computed from the image of the actual finite order $E/p^A E$ for a depth $A$ with $p^A L\subseteq p^a\operatorname{tr}(E)$, using [finite principal-image counting](PrimaryRings.md). The shallow index $[H:H_a]$ is read from the determinant image at depth $a$.

Let $T$ be the lattice spanned by $p^{S-s_i}\operatorname{tr}(w_i)$ in $\mathbb Z_p^v$. For $e>2S$ and $e-S\ge a$, the logarithm of the deep determinant image modulo $p^e$ is
$$
 (\Lambda+p^{e-S}T)\bmod p^e
$$
because $\log(1+t)\equiv t\bmod p^e$ for $t\in p^{e-S}\mathbb Z_p$. Indeed each later term has valuation at least $2(e-S)-1\ge e$, including at two. The contribution from deep $E$ coordinates was already in $\Lambda$. For sufficiently large $e$, $p^{e-S}L\subseteq\Lambda$. Hence the determinant image has order
$$
 [H:H_a]\;\frac{p^{re}}{[L : \Lambda]}\;
  \left|\operatorname{im}\bigl(T\to(\mathbb Z_p^v/L)/p^S(\mathbb Z_p^v/L)\bigr)\right|.
$$
The last factor comes from projecting away the saturated trace space. Divide the unit order above by this image order. Both the eventual formula and a threshold are explicit, and finitely many earlier values are computable by [the finite-ring algorithm](PrimaryRings.md).

For a complete mixed-characteristic DVR with residue size $q$ this proof uses its uniformizer in the Smith tail and takes $a>v_\pi(p)/(p-1)$. Increase the cutoff so that $e\ge2S+v_\pi(p)$ for the logarithmic tail congruence. Use the lattice index $[L : \Lambda]$ directly, since $\Lambda$ need only be a $\mathbb Z_p$-submodule of finite index. The formula then has $q$ in place of $p$. If an ordinary transporter has a fixed $p$-adic reference isomorphism, the same computations count its determinant fibres after translating by that reference. A fixed target in the true $p$-adic image has the identity-fibre size at every level; if outside, compactness and the vanishing Smith tails force eventual emptiness.

## A fixed rational determinant target

For $\mathbb Z_p$ and a rational vector of $p$-units, even eventual emptiness has an effective test. Check its shallow value in $H/H_a$. If it is present, take a rational determinant representative there by lifting a unit of $E/p^aE$ using the integral basis of the saturated order. Divide the requested target by this representative, giving $\gamma\in(1+p^a\mathbb Z_p)^v$. The rational trace-space condition $\log\gamma\in W$ is equivalent to $\prod_i\gamma_i^{c_i}=1$ for the integer rows $c$ spanning the rational annihilator of $W$, since log is injective on the depth-$a$ group. If an equality fails, the logarithm of its left side has valuation $v_p(\prod_i\gamma_i^{c_i}-1)$, so the target is impossible once $e$ exceeds this valuation plus $S$. If all hold, test membership of $\log\gamma$ in $\Lambda$ modulo the finite depth $A$ above. Failure is then permanent as soon as $e-S\ge A$, while success yields the identity-fibre count at every level.
