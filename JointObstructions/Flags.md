# Joint descent for flags of point subgroups

Fix a prime $p$, write $R=\mathbb Z_p$, and let $G$ be finite with $d=v_p(|G|)$. Consider finitely generated $R[G]$-modules $M$ with a finite chain of $G$-stable submodules $N_1\subseteq\cdots\subseteq N_a$. Assume

$$
p^t T=0,\qquad T=M_{\rm tors},\qquad
p^m(M/N_i)_{\rm tors}=0\quad\text{for every }i,
$$

with $m,t\ge0$. Write $Y_i$ for the preimage of $(M/N_i)_{\rm tors}$ in $M$, so $p^mY_i\subseteq N_i\subseteq Y_i$. A reduction of depth $k$ consists of $M/p^kM$ with its action and the labeled images of $T$ and all $N_i$. A single isomorphism must match **all** marks.

## Precision theorem

Set $b=\max(1,t,m)$. Isomorphism of reductions implies simultaneous integral isomorphism at the following depths.

1. For an arbitrary chain take $k=m+d+b$.
2. If the images of all $Y_i$ are marked too, take $k=d+b$.
3. For a single $N$ without the extra saturation mark take $k=m+d+\max(1,t)$.

None of these bounds depends on the length of the flag or the ranks. The cost of handling multiple marks is real. For trivial $G$, torsion-free $M$ and $m\ge1$, the respective uniform bounds $2m,m,m+1$ are all sharp.

**Proof.** Compare two configurations, using primes for the second. Lift a finite isomorphism to an $R$-linear isomorphism $f$ by taking the given map on torsion and lifting a free basis. The torsion images are faithful since $k\ge t$, and the map on free quotients is invertible modulo $p$. Each $gfg^{-1}-f$ lands in $p^kM'$.

Let $l=k-m$ in cases 1 and 3, and $l=k$ in case 2. In the former cases $p^mf(Y_i)\subseteq N_i'+p^kM'$, so reduction in the free quotient $M'/Y_i'$ and cancellation show

$$
f(Y_i)\subseteq Y_i'+p^lM'.
$$

In case 2 this holds directly. It holds for the inverse as well. Thus corresponding saturated flags have equal free ranks, by reduction modulo $p$ on free quotients.

Split the free quotients into successive blocks adapted to the saturated flags, and lift these splittings to the original modules. This is possible since successive quotients of saturated submodules are free. Keep $T$ as the first summand. Zero every block of $f$ going from an earlier free block into a later one. Each such block is divisible by $p^l$. The resulting map $u$ is still an isomorphism since $l\ge1$ and torsion is unchanged. It carries each $Y_i$ onto $Y_i'$ by triangularity and invertibility of the diagonal blocks. It agrees with $f$ modulo $p^l$.

In cases 1 and 2, $l\ge b$. Hence $uN_i\subseteq N_i'$ since

$$
Y_i'\cap (N_i'+p^l M')=N_i'+p^lY_i'=N_i'.
$$

Here saturation gives $Y_i'\cap p^lM'=p^lY_i'$. The inverse gives equality.

In case 3 the only correction on $Y$ is projection away from the chosen complement of $Y'$ in $M'$. On $N$ that complement component was already in $p^kM'$ because $fN\subseteq N'+p^kM'$. Thus $u$ agrees with $f$ on $N$ modulo $p^k$, and $uN\subseteq N'$ by the same intersection identity at $k$. This inclusion is equality because $Y/N$ and $Y'/N'$ have the same order. Indeed these are the torsion parts of the two quotients, and reduction of the quotients at $k>m$ determines their free ranks by multiplication by $p^{k-1}$ and then their torsion orders.

It remains to impose equivariance. Put $h=l-d\ge\max(1,t)$. Multiplication by $|G|$ identifies $p^hM'$ with $p^lM'$ since the former is torsion-free. Define $w:M\to p^hM'$ by

$$
|G|w=\sum_{g\in G}(gug^{-1}-u).
$$

The sum indeed lands in $p^lM'$. The map $u+w$ is equivariant because its conjugation differences are killed by $|G|$ and land in the torsion-free $p^hM'$. It is invertible by its reduction modulo $p$ and its unchanged action on torsion. For $x\in N_i$ the right side lies in $N_i'$, so $w(x)\in Y_i'$. In cases 1 and 2, $h\ge m$ gives $w(x)\in p^hY_i'\subseteq N_i'$. In case 3 each conjugation difference on $N$ lands in $p^kM'$ by the stronger agreement there. Therefore $w(N)\subseteq p^{k-d}M'$ by unique division inside $p^hM'$. Now $k-d\ge m$ again gives $w(N)\subseteq N'$. All inclusions are equalities for $u+w$ on the marks because $1+u^{-1}w$ preserves each $N_i$ in both directions by the convergent inverse series. This proves the theorem.

**Sharpness.** In $R^2$ take $N_2=Re_1+p^mRe_2$. Compare the smaller marks $p^mRe_1$ and $p^mR(e_1+p^{m-1}e_2)$. Both are inside $N_2$ and the reductions agree at $2m-1$. Only the first saturation is contained in $N_2$. For the second bound take the single full-rank marks $p^{m-1}R$ and $p^mR$ inside $R$. Even with saturations marked they agree at depth $m-1$. For the third bound compare $0$ and $p^mR$ inside $R$ at depth $m$. These examples concern modules, with depth zero meaning the zero reduction.

## A mixed obstruction for arbitrary arrangements

Drop the chain condition. For two configurations with $k\ge\max(1,t)$ and a specified simultaneous isomorphism at depth $k$, lift it linearly to $f$ as above. Define

$$
E=\operatorname{Hom}_R(M,M'),\qquad
B=\left(\prod_{g\in G}E\right)\oplus\bigoplus_i\operatorname{Hom}_R(N_i,M'/N_i'),
$$

with no invariance imposed on the product. Use the two-term complex

$$
D:E\longrightarrow B,\qquad
D(v)=\big((gvg^{-1}-v)_g,(\pi_i' v|_{N_i})_i\big),
$$

where $\pi_i'$ is the quotient. For $1\le j\le k$, the single class of $D(f)$ in

$$
B/D\big(\operatorname{Hom}_R(M,p^j M')\big)
$$

vanishes exactly when an equivariant map preserving all marks by inclusion exists agreeing with the finite map modulo $p^j$. This follows by subtracting a correction. The class is independent of the lift. Such a corrected map is invertible by surjectivity modulo $p$ and the equal point-module ranks and torsion orders. When $k>m$, the corresponding quotients $M/N_i$ and $M'/N_i'$ also have equal ranks and torsion orders by the reduction argument above. A surjection between such modules is an isomorphism, giving equality of the marks.

For a useful sufficient bound, suppose $p^c$ kills the torsion of $\operatorname{coker} D$ and $k>m$. Then

$$
D(f)\in p^k B.
$$

Indeed each coordinate has image in $p^k$ times its target. Those target submodules are torsion-free since $k\ge t,m$, so a coordinate vanishes on torsion in its domain and one can divide its values on a free basis. Writing $D(f)=p^k z$ gives $p^cz\in D(E)$. If $k>c$ one can therefore correct $f$ by an element of $p^{k-c}E$. The bound involves **both** configurations. It is a comparison criterion, not a claim that $c$ can be read off from one truncated input.

There is no uniform depth even for four labeled primitive lines with trivial action and pairwise unimodular sums. Take $p\ge5$ and the lines of slopes $\infty,0,1,2$ in $R^2$, changing the last slope to $2+p^k$ in the second configuration. The reductions agree, but a map preserving the first three lines is scalar. Every three corresponding lines are simultaneously equivalent since two give a basis and both coordinates of the third are units in it. Thus all proper subfamilies pass. In fact the mixed cokernel here has torsion exponent exactly $p^k$. The first three incidence conditions on the four matrix entries read off the off-diagonal entries and the difference of diagonal entries up to invertible row operations. On their scalar kernel the last condition multiplies by $-p^k$ using the quotient coordinate $y-(2+p^k)x$. This proves the assertion and realizes equality in the threshold $k=c$ where the correction can fail.

## Selmer input and simultaneous descent

Let $L/K$ be finite Galois with group $G$, let $A/K$ be an abelian variety, and use $M=A(L)\otimes R$, $N_i=\Lambda_i\otimes R$ for a flag of stable point subgroups. Assume the bounds above and that $p^s$ kills the primary Tate–Shafarevich group at $p$. Put $r=\max(s,t,1)$. The ordinary Selmer groups at powers $p^k,p^{k+r}$ with their two coefficient maps recover the required marked reduction if the Kummer images at level $k$ of the listed subgroups are supplied. Case 2 also requires images of their saturations. Indeed the Kummer sequences show that descent from the higher level has image $M/p^kM$, since it reduces points and multiplies the Tate–Shafarevich term by $p^r$. On this image ascent sends $x$ to $p^rx$ modulo $p^{k+r}M$. Its kernel is exactly the torsion image by cancellation in the free quotient.

For every $H\le G$ this recovers all $M^H/N_i^H$ inside $(M/N_i)^H$ together, up to simultaneous isomorphism. Flatness identifies the former with the completed quotients of actual points over $L^H$ by the actual intersections. The cokernels are the kernels of $H^1(H,N_i)\to H^1(H,M)$ by the invariants sequence. All transitions among marks and all subgroup inclusions, conjugations and traces are retained. No individual point coordinates are asserted to be recovered.

The arithmetic motivation is OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, December 25, 2026, on finite Selmer comparison with point classes. The argument here uses ordinary Kummer exactness and the averaging method of integral representation theory. A synthetic realization must preserve the displayed maps and marks. The four-line example concerns unrestricted module configurations and asserts no realization by a particular abelian variety.
