# Anchors of the invertible cut

This file treats tensors whose balanced flattening is invertible. These are not covered by the algorithm. We show two things.
- Their natural anchors reduce to the same polynomial functions on $\mathfrak z(n,n)=\mathfrak{sl}_n\otimes\mathfrak{sl}_n$ that are studied in [Joint mixing of the two anchors](JointAnchorMixing.md).
- For $n=2$ these anchors are all scalar.

Results are labelled I1.1, I1.2, and so on.

The contraction $C$ and the test "the common centraliser of $\operatorname{Tr}(C^2)$ and $\operatorname{Tr}(C^3)$ is scalar" are the order-four case of the construction in *Invariants versus Canonical Forms* (Hexagon 2612.00981), §10.4, Theorem II.4. There the test is proved to be a sufficient condition, in the worst case, for recovering the mode maps of a tensor with invertible balanced flattening. Theorem I2.3 below shows that for $n=2$ the test never succeeds.

## I1. The reciprocal contraction

Let $T\in V_1\otimes V_2\otimes V_3\otimes V_4$ with $\dim V_i=n$, and suppose $F=F_T\in\mathrm{GL}_{n^2}(k)$. Put $G=F^{-1}$. Define $C\in\mathrm{End}(V_1\otimes V_3)$ by
$$C_{(a_1a_3),(b_1b_3)}=\sum_{a_2,a_4}F_{(a_1a_2),(a_3a_4)}\,G_{(b_3a_4),(b_1a_2)}.$$

Write $F$ in $n\times n$ blocks $F_{ij}$, $i,j\in[n]$, where $(F_{ij})_{a_2a_4}=F_{(ia_2),(ja_4)}$. Similarly write $(G_{lk})_{a_4a_2}=G_{(la_4),(ka_2)}$. Then
$$C_{(i,j),(k,l)}=\operatorname{tr}(F_{ij}G_{lk}).\tag{1.1}$$

**Lemma I1.1 (equivariance).** If $T'=g\cdot T$, then $C'=(g_1\otimes g_3)\,C\,(g_1\otimes g_3)^{-1}$.

*Proof.* We have
$$F'=(g_1\otimes g_2)F(g_3\otimes g_4)^{\mathsf T},\qquad G'=(g_3\otimes g_4)^{-\mathsf T}G(g_1\otimes g_2)^{-1}.$$
In the defining sum, the factors $g_2$ and $g_2^{-1}$ meet on the summed index $a_2$ and cancel, and likewise $g_4$ and $g_4^{-1}$ on $a_4$. What remains is the stated conjugation. ∎

**Lemma I1.2.** $\operatorname{Tr}_{V_3}C=\operatorname{Tr}_{V_1}C=n\,I_n$.

*Proof.* By (1.1),
$$(\operatorname{Tr}_{V_3}C)_{ik}=\sum_j\operatorname{tr}(F_{ij}G_{jk})=\operatorname{tr}\bigl((FG)_{ik}\bigr)=n\,\delta_{ik},$$
because $FG=I$. The other partial trace follows in the same way from $GF=I$. ∎

**Theorem I1.3 (reduction).** Put $Z=C-I$ and $A_r=\operatorname{Tr}_{V_3}(Z^r)$. Then:
1. $Z\in\mathfrak z(n,n)=\mathfrak{sl}_n\otimes\mathfrak{sl}_n$.
2. The anchors $E_r:=\operatorname{Tr}_{V_3}(C^r)$ satisfy $E_2=nI+A_2$ and $E_3=nI+3A_2+A_3$.
3. $\{E_2,E_3\}$ and $\{A_2,A_3\}$ generate the same unital algebra and have the same common centraliser.

*Proof.* (1) By Lemma I1.2 both partial traces of $Z$ vanish. Then apply Lemma P2.1 of [the singular-cut projection](SingularCutProjection.md).

(2) Expand $(I+Z)^r$. The partial trace maps $I$ to $nI$ and $Z$ to $0$.

(3) The two sets have the same unital linear span. ∎

So the corresponding algebraic question for the invertible cut is the same as in the singular case: is the pair $(A_2,A_3)$ rigid? The difference is the law of $Z$. The singular cut produces the uniform law on $\mathfrak z(\rho,\sigma)$ (Theorem P2.3), whereas the law of $C-I$ for uniform invertible $F$ is not known to be close to uniform. Theorem M4.1 does not apply to it.

---

## I2. The case $n=2$

For $2\times2$ matrices the adjugate $\operatorname{adj}X=\operatorname{tr}(X)I-X$ is linear. It is also an anti-automorphism of $M_2(k)$:
- $\operatorname{adj}(XY)=\operatorname{adj}(Y)\operatorname{adj}(X)$;
- $\operatorname{adj}(x)=-x$ for $x\in\mathfrak{sl}_2$.

Both hold in every characteristic. Let $\tau=\operatorname{adj}\otimes\operatorname{adj}$, an anti-automorphism of $M_2\otimes M_2$.

**Lemma I2.1.** $\tau$ fixes every element of $\mathfrak{sl}_2\otimes\mathfrak{sl}_2$, and it fixes $I$.

*Proof.* $\tau(x\otimes y)=(-x)\otimes(-y)=x\otimes y$. ∎

**Lemma I2.2.** If $\tau(M)=M$, then $\operatorname{Tr}_{V_3}M$ and $\operatorname{Tr}_{V_1}M$ are scalar.

*Proof.* Let $\nu(X)=\operatorname{tr}(X)I$, so that $\operatorname{adj}=\nu-\mathrm{id}$. Put
$$\mu=\operatorname{Tr}_{V_3}M,\qquad\lambda=\operatorname{Tr}_{V_1}M,\qquad s=\operatorname{tr}M.$$
Then $(\nu\otimes\mathrm{id})M=I\otimes\lambda$, $(\mathrm{id}\otimes\nu)M=\mu\otimes I$ and $(\nu\otimes\nu)M=s\,I\otimes I$. Expanding $\tau=(\nu-\mathrm{id})\otimes(\nu-\mathrm{id})$, the equation $\tau(M)=M$ becomes
$$\mu\otimes I=s\,I\otimes I-I\otimes\lambda.$$
Now $(M_2\otimes I)\cap(I\otimes M_2)=k\,I\otimes I$: compare entries. Hence $\mu\in kI$, and by symmetry $\lambda\in kI$. ∎

**Theorem I2.3.** Let $n=2$ and let $q$ be arbitrary. For every $F\in\mathrm{GL}_4(\mathbb F_q)$ and every polynomial $f$, the matrices $\operatorname{Tr}_{V_3}f(C)$ and $\operatorname{Tr}_{V_1}f(C)$ are scalar. In particular every anchor $E_r$ is scalar.

*Proof.* By Theorem I1.3(1) and Lemma I2.1, $\tau(C)=C$. An anti-automorphism fixes the powers of a fixed element, so $\tau(f(C))=f(C)$. Apply Lemma I2.2. ∎

**Proposition I2.4 (closed forms).** Let $Z\in\mathfrak z(2,2)$ have blocks $Z_{11}=\alpha$, $Z_{12}=\beta$, $Z_{21}=\gamma$ and $Z_{22}=-\alpha$, all in $\mathfrak{sl}_2$. Then
$$A_2=\bigl(\operatorname{tr}(\beta\gamma)-2\det\alpha\bigr)I,\qquad A_3=3\,\Delta(\alpha,\beta,\gamma)\,I,$$
where $\Delta$ is the determinant of the coordinates of $(\alpha,\beta,\gamma)$ in the basis $h=E_{11}-E_{22}$, $e=E_{12}$, $f=E_{21}$.

*Proof.* We have $A_2=2\alpha^2+\beta\gamma+\gamma\beta$. For $x,y\in\mathfrak{sl}_2$, direct computation in coordinates gives
$$xy+yx=\operatorname{tr}(xy)\,I\qquad\text{and}\qquad x^2=-\det(x)\,I.$$

The eight closed walks of length $3$ give
$$A_3=\alpha[\beta,\gamma]+\beta[\gamma,\alpha]+\gamma[\alpha,\beta].$$
This expression is trilinear and alternating: it vanishes whenever two arguments are equal. Since $\Lambda^3\mathfrak{sl}_2$ is one-dimensional, $A_3=\Delta(\alpha,\beta,\gamma)\cdot A_3(h,e,f)$. It remains to compute $A_3(h,e,f)$.
- If $p\ne2$: $A_3(h,e,f)=h^2+2ef+2fe=3I$.
- If $p=2$: $h=I$, $[e,f]=I$ and $[f,h]=[h,e]=0$, so $A_3(h,e,f)=I=3I$. ∎

So in characteristic $3$ even $A_3\equiv0$ on $\mathfrak z(2,2)$.

## References

- *Invariants versus Canonical Forms*, Hexagon 2612.00981, §10.4.
