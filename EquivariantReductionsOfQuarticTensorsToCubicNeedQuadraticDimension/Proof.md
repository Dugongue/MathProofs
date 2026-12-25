# Equivariant reductions from $d$-tensors to degree-three problems need dimension $n^{\lceil d/3\rceil}$

## 1. Setting

Let $q$ be a power of the prime $p$, $n\ge2$, $d\ge1$, and $G=\mathrm{GL}(n,q)^d$. Let $V_\ell=\mathbb F_q^n$ be the natural module of the $\ell$-th factor and $M=V_1\otimes\dots\otimes V_d$, the space of $d$-tensors, on which $G$ acts factorwise; $d$-tensor isomorphism asks whether two elements of $M$ lie in one $G$-orbit. Write $\mathrm{SL}_\ell\le G$ for the copy of $\mathrm{SL}(n,q)$ in the $\ell$-th factor; it is a normal subgroup of $G$.

**Degree-at-most-three targets.** Let $Z=\bigoplus_{a}W_{a,1}\otimes\dots\otimes W_{a,k_a}$ with all $k_a\le3$, where the *slots* $W_{a,j}$ are finite-dimensional $\mathbb F_q[G]$-modules (so $G$ may act on them through any homomorphism into a linear group), and let $Y=N/P$ be a subquotient of $Z$ by $G$-submodules $P\le N\le Z$. This covers, for example: $3$-tensor isomorphism of format $a\times b\times c$ under any subgroup of $\mathrm{GL}_a\times\mathrm{GL}_b\times\mathrm{GL}_c$ (including partitioned formats, where slots split into blocks); cubic forms in $N$ variables ($S^3W^*$ is a quotient of $W^{*\otimes3}$); $N$-dimensional algebras ($W^*\otimes W^*\otimes W$); and alternating bilinear maps $\Lambda^2W^*\otimes U$, which encode $p$-groups of class two and exponent $p$.

**Functorial affine reductions.** A *functorial affine reduction* from $M$ to $Y$ is an affine map $r:M\to Y$ with $r(g\cdot T)=g\cdot r(T)$ for all $g\in G$, $T\in M$, such that $r(T)=r(0)$ implies $T=0$. The last condition holds whenever $r$ reflects isomorphism for any target equivalence relation coarser than equality, because the orbit of $0$ is $\{0\}$. Linear-algebraic gadget reductions between tensor problems are typically of this form.

Let $F$ be an algebraic closure of $\mathbb F_q$ and write $\bar U=U\otimes_{\mathbb F_q}F$.

## 2. Representation-theoretic facts

**Lemma 2.1 (products of groups).** Let $H_1,H_2$ be finite groups.
(a) If $S_i$ is a simple $F[H_i]$-module, then $S_1\otimes S_2$ is a simple $F[H_1\times H_2]$-module.
(b) Every simple $F[H_1\times H_2]$-module is of this form.

*Proof.* (a) By Burnside's theorem ($F$ algebraically closed), $F[H_i]$ maps onto $\mathrm{End}_F(S_i)$, so $F[H_1\times H_2]=F[H_1]\otimes F[H_2]$ maps onto $\mathrm{End}(S_1)\otimes\mathrm{End}(S_2)=\mathrm{End}(S_1\otimes S_2)$.
(b) Let $S$ be simple and $X$ a simple $H_1$-submodule of $S$. Then $T=\mathrm{Hom}_{H_1}(X,S)$ is an $H_2$-module via $(hf)(x)=h\,f(x)$, and evaluation $X\otimes T\to S$ is a nonzero $H_1\times H_2$-map, hence onto. As an $H_1$-module $X\otimes T\cong X^{\oplus\dim T}$, and since $\mathrm{End}_{H_1}(X)=F$ (Schur) its submodules are $X\otimes T'$ for subspaces $T'\le T$. The kernel of evaluation is such a submodule with $T'=\{f: f(X)=0\}=0$. So $S\cong X\otimes T$, and $T$ is simple because $X\otimes T'$ is a submodule for every submodule $T'$. ∎

**Lemma 2.2 (Clifford).** If $N\trianglelefteq H$ and $S$ is a simple $F[H]$-module, then $S|_N$ is semisimple and its simple constituents are $H$-conjugate [Cl]; see [CR, Theorem 11.1].

**Lemma 2.3 (Steinberg).** Every nontrivial simple $F[\mathrm{SL}(n,q)]$-module has dimension at least $n$.

*Proof.* By Steinberg's restriction theorem [St, §7] (see [Hu, §2.11]), the simple $F[\mathrm{SL}(n,q)]$-modules are the restrictions of the simple rational modules $L(\lambda)$ of the algebraic group $\mathrm{SL}_n$ over $F$ with $q$-restricted highest weight $\lambda$, and $\lambda=0$ gives the trivial module. The set of weights of $L(\lambda)$ is stable under the Weyl group $S_n$ and contains $\lambda$. For $\lambda\ne0$, viewed as a non-constant integer vector modulo the all-ones vector, the stabilizer of $\lambda$ in $S_n$ is a proper Young subgroup, so the orbit $S_n\lambda$ has at least $n$ elements, and $\dim L(\lambda)\ge n$. ∎

For a simple $F[G]$-module $S$ let $\mathrm{supp}(S)=\{\ell:\mathrm{SL}_\ell\text{ acts nontrivially on }S\}$.

**Lemma 2.4.** If $S$ is a simple $F[G]$-module then $\dim S\ge n^{|\mathrm{supp}(S)|}$.

*Proof.* By Lemma 2.1, $S=S^{(1)}\otimes\dots\otimes S^{(d)}$ with $S^{(\ell)}$ a simple $F[\mathrm{GL}(n,q)]$-module for the $\ell$-th factor, and $\mathrm{SL}_\ell$ acts on $S$ through $S^{(\ell)}$ only. For $\ell\in\mathrm{supp}(S)$, $\mathrm{SL}(n,q)$ acts nontrivially on $S^{(\ell)}$; by Lemma 2.2 the restriction is semisimple, so some simple constituent is nontrivial, and by Lemma 2.3 $\dim S^{(\ell)}\ge n$. ∎

**Lemma 2.5.** $\bar M$ is a simple $F[G]$-module and $\mathrm{supp}(\bar M)=\{1,\dots,d\}$.

*Proof.* The $F$-span of $\mathrm{GL}(n,q)$ inside $F^{n\times n}$ is a subalgebra (the group is closed under products) containing the permutation matrices and the matrices $I+E_{ij}$ ($i\ne j$), hence all $E_{ij}$ with $i\neq j$ and all $E_{ii}=E_{ij}E_{ji}$; so it is all of $F^{n\times n}$ and $\bar V_\ell$ is simple. Lemma 2.1(a) gives simplicity of $\bar M$. Each $\mathrm{SL}_\ell$ acts nontrivially because $\mathrm{SL}(n,q)\ne1$ acts faithfully on $\bar V_\ell$. ∎

## 3. The barrier

**Theorem 3.1.** Let $M'$ be an $\mathbb F_q[G]$-module such that $\bar M'$ is simple with $\mathrm{supp}(\bar M')=\{1,\dots,d\}$, and let $r:M'\to Y$ be affine, $G$-equivariant, with $r(T)=r(0)\Rightarrow T=0$, where $Y$ is a degree-at-most-three target. Then some slot $W_{a,j}$ has $\dim_{\mathbb F_q}W_{a,j}\ge n^{\lceil d/3\rceil}$. In particular this holds for every functorial affine reduction from $d$-tensor isomorphism ($M'=M$, Lemma 2.5).

*Proof.* Write $r=L+c$ with $L$ linear. Taking $T=0$ in $r(gT)=g\,r(T)$ gives $c=gc$ for all $g$, and then $L(gT)=gL(T)$. If $L(T)=0$ then $r(T)=r(0)$, so $T=0$. Thus $L$ is an injective $G$-map $M'\to Y$, and $\bar L:\bar M'\to\bar Y$ is injective.

So $\bar M'$ is isomorphic to a submodule of $\bar N/\bar P$, hence is a composition factor of $\bar N$, hence of $\bar Z$, hence (Jordan–Hölder) of some $\bar W_{a,1}\otimes\dots\otimes\bar W_{a,k_a}$. Refining composition series of the factors shows that every composition factor of this tensor product is a composition factor of some $S_1\otimes\dots\otimes S_{k_a}$ with $S_j$ a composition factor of $\bar W_{a,j}$. Fix such $S_1,\dots,S_{k_a}$ having $\bar M'$ as a composition factor of their tensor product.

If some $\mathrm{SL}_\ell$ acted trivially on every $S_j$, it would act trivially on $S_1\otimes\dots\otimes S_{k_a}$ and on all its subquotients, in particular on $\bar M'$, contradicting $\ell\in\mathrm{supp}(\bar M')$. Hence $\mathrm{supp}(S_1)\cup\dots\cup\mathrm{supp}(S_{k_a})=\{1,\dots,d\}$, and since $k_a\le3$ some $j$ has $|\mathrm{supp}(S_j)|\ge\lceil d/3\rceil$. By Lemma 2.4,
$$\dim_{\mathbb F_q}W_{a,j}=\dim_F\bar W_{a,j}\ge\dim S_j\ge n^{\lceil d/3\rceil}.\qquad ∎$$

**Corollary 3.2 (forms).** Let $d\ge1$, $k\ge d$, and let $\mathrm{GL}(k,q)$ act on homogeneous polynomials of degree $d$ in $k$ variables (as formal polynomials). Every affine, $\mathrm{GL}(k,q)$-equivariant map $r$ from degree-$d$ forms to a degree-at-most-three target with $r(f)=r(0)\Rightarrow f=0$ has a slot of dimension at least $\lfloor k/d\rfloor^{\lceil d/3\rceil}$. For quartic and quintic forms this is $\lfloor k/4\rfloor^2$, respectively $\lfloor k/5\rfloor^2$.

*Proof.* Let $m=\lfloor k/d\rfloor$; if $m\le1$ there is nothing to prove. Split $d m$ of the variables into $d$ blocks of $m$ and embed $G_m=\mathrm{GL}(m,q)^d$ block-diagonally in $\mathrm{GL}(k,q)$ (identity on the remaining variables). The linear forms in the variables of block $\ell$ form a $G_m$-module $U_\ell$ on which only the $\ell$-th factor acts, through a simple module of dimension $m$ on which $\mathrm{SL}(m,q)$ acts faithfully. The multiplication map $U_1\otimes\dots\otimes U_d\to\{\text{forms of degree } d\}$ is $G_m$-equivariant and injective, since products of one variable from each block are distinct monomials. Restricting $r$ to its image and the slots to $G_m$, Theorem 3.1 applies to $M'=U_1\otimes\dots\otimes U_d$ (simple with full support by Lemma 2.1(a)) with $n$ replaced by $m$. ∎

**Remark 3.3 (targets over extension fields).** Suppose the target modules are $\mathbb F_{q^f}[G]$-modules, slot dimensions are measured over $\mathbb F_{q^f}$, and $r$ is $\mathbb F_q$-affine. The $\mathbb F_q$-linear injection $L$ extends to an $\mathbb F_{q^f}$-linear $G$-map $M\otimes\mathbb F_{q^f}\to Y$, which is nonzero on the simple module $M\otimes\mathbb F_{q^f}$ (Lemma 2.5 over $\mathbb F_{q^f}$) and hence injective. The proof then applies verbatim, so the bound $n^{\lceil d/3\rceil}$ holds over $\mathbb F_{q^f}$ as well.

**Remark 3.4 (tightness for $d=4$).** The flattening $V_1\otimes V_2\otimes V_3\otimes V_4=V_1\otimes V_2\otimes(V_3\otimes V_4)$ is a linear functorial reduction to $3$-tensors of format $n\times n\times n^2$ under the image of $G$ in $\mathrm{GL}_n\times\mathrm{GL}_n\times\mathrm{GL}_{n^2}$, with one slot of dimension $n^2$. Similarly $V_1\otimes(V_2\otimes V_3)\otimes(V_4\otimes V_5)$ and $(V_1\otimes V_2)\otimes(V_3\otimes V_4)\otimes(V_5\otimes V_6)$ have largest slot $n^2$. So for $d=4,5,6$ the bound of Theorem 3.1 is attained.

**Remark 3.5 (comparison with counting).** Counting orbits only shows that a reduction from $d$-tensors to $3$-tensors whose isomorphism classes are counted by $q^{O(D^3)}$, $D$ the total dimension, needs $D\gtrsim n^{d/3}$. Theorem 3.1 gives the stronger $n^{\lceil d/3\rceil}$ for functorial affine reductions; for $d=4$ this is $n^2$ instead of $n^{4/3}$. Consequently, composing any functorial affine reduction with an algorithm for a degree-three problem whose time bound is $q^{O(\text{sum of slot dimensions})}$ yields for $4$-tensor isomorphism or quartic form equivalence a time bound no better than $q^{O(n^2)}$, which is the order of the trivial bound.

## References

* [Cl] A. H. Clifford, Representations induced in an invariant subgroup, Ann. of Math. 38 (1937) 533–550.
* [CR] C. W. Curtis, I. Reiner, Methods of Representation Theory, Vol. I, Wiley 1981.
* [Hu] J. E. Humphreys, Modular Representations of Finite Groups of Lie Type, London Math. Soc. Lecture Note Series 326, Cambridge 2006.
* [St] R. Steinberg, Representations of algebraic groups, Nagoya Math. J. 22 (1963) 33–56.
