# Equality and the smallest dimension

**Theorem.** Let $\mathsf A=(A_{a|x})_{a=1,\ldots,4;\,x=1,2,3}$ be a triple of POVMs on a nonzero finite-dimensional complex Hilbert space $H$. Write $c=\cos(\pi/9)$ and $\eta_\star=(1+c)/3$. Then $\eta^{\mathrm g}(\mathsf A)=\eta_\star$ if and only if the effects of $\mathsf A$ have a nonzero common reducing subspace on which they form an algebraic four-outcome 3-UM. Every triple in dimension $d\leq7$ has $\eta^{\mathrm g}>\eta_\star$, and the bound is attained in every dimension $d\geq8$.

## Identities from the marginal certificate

Use the universal certificate and its parent $G_{abe}=\sum_{i,j} Z_{ij}p_i^*p_j$. Here $Z$ is positive definite. Among the amplitudes for a selected outcome triple $(a,b,e)$ is
$$
 f_a=(c^2-\tfrac14)P_a+c(P_aQ_b+P_aR_e)+P_aQ_bR_e+P_aR_eQ_b.
$$
The other settings have the relabeled amplitudes.

Fix $P=P_a$. The marginal word basis uses this outcome and retains three outcomes each of $Q$ and $R$. Write $B$ for the certificate's $170\times106$ rational contact basis and $W\succ0$ for its $106\times106$ free principal matrix. For the basis words $w_i$, set $L_j=\sum_i B_{ij}w_i$. The certificate gives
$$
 T_a=\sum_{b,e}G_{abe}-\eta_\star P=\sum_{i,j}W_{ij}L_i^*L_j.
$$
The coefficient vectors of the following sixteen polynomials are in the column space of $B$:
$$
 I-P,\qquad 4P Q_b P-P,\qquad 4P R_e P-P,\qquad
 8P Q_b R_e+8P R_e Q_b-P.
$$
The multiplicities are $1,3,3,9$, with $b,e$ ranging over the retained outcomes. The companion checker verifies these memberships over $\mathbb Q$. With columns counted from zero, the first vector is $-B_{\cdot,0}$. The pair vectors are $4B_{\cdot,j}-B_{\cdot,0}$ for $j=13,14,15$ for $Q$ and $j=16,20,24$ for $R$. The triple vectors are $8B_{\cdot,j}-B_{\cdot,0}$, with row index $b$ and column index $e$ in
$$
 (j_{be})=\begin{pmatrix}17&21&25\\18&22&26\\19&23&27\end{pmatrix}.
$$
Because $W\succ0$, every $L_j$ annihilates $\ker T_a$, and so do the displayed polynomials. Relabeling the outcomes and settings gives the analogous identities for every marginal. [Pinned universal certificate](https://github.com/Dugongue/MathProofs/tree/0b06963d7327763d8f9e40bfe9bf0b2761188441/DesignolleExtensions/PriorSharpTriple)

## A dual witness at equality gives a reducing subspace

Assume $\eta^{\mathrm g}(\mathsf A)=\eta_\star$. The dual of the visibility SDP has objective $\operatorname{tr}Y$ and constraints
$$
 M_{a|x}\succeq0,\qquad D_{abe}=Y-M_{a|1}-M_{b|2}-M_{e|3}\succeq0,\qquad
 \sum_{x,a}\operatorname{tr}(M_{a|x}A_{a|x})=1,
$$
where $Y$ is Hermitian. With visibility a free scalar, the primal point $\eta=0$, $G_{abe}=I/64$ is strictly feasible for its semidefinite constraints. Finite-dimensional SDP strong duality gives an optimal dual witness with $\operatorname{tr}Y=\eta_\star$.

Take a common finite-dimensional PVM dilation of $\mathsf A$, with isometry $V:H\to K$ and PVMs $P,Q,R$. Lift the dual matrices to $K$ by $X\mapsto VXV^*$ and retain their names. This preserves positive semidefinite slacks and gives $\sum_{x,a}\operatorname{tr}(M_{a|x}P_{a|x})=1$, where $P_{a|x}$ denotes the projection at setting $x$. Apply the universal certificate to the PVMs. Its normalized parent and marginal residuals satisfy
$$
 \sum_{a,b,e}\operatorname{tr}(G_{abe}D_{abe})
 +\sum_{x,a}\operatorname{tr}(T_{a|x}M_{a|x})
 =\operatorname{tr}Y-\eta_\star=0.
$$
Every summand is nonnegative. For positive semidefinite $S,T$, $\operatorname{tr}(ST)=\|S^{1/2}T^{1/2}\|_{\mathrm{HS}}^2$, so zero trace puts the range of $T$ in the kernel of $S$. Thus $T_{a|x}M_{a|x}=0$ and $G_{abe}D_{abe}=0$. The polynomial $I-P_a$ gives $P_aM_{a|1}=M_{a|1}$, with corresponding identities at the other settings. The positive definiteness of $Z$ gives $p_iD_{abe}=0$ for every parent amplitude, in particular $f_aD_{abe}=0$.

Put $S_x=\sum_a M_{a|x}$, and define
$$
 \kappa=16c^2+8c-2,\qquad \mu=4c^2+5c+1.
$$
For fixed $a$, completeness gives $\sum_{b,e}f_a=\kappa P_a$. For fixed $b$, using $Q_bM_{b|2}=M_{b|2}$ gives $\sum_e f_aM_{b|2}=\mu P_aM_{b|2}$. Interchanging $Q,R$ yields the corresponding identity for $M_{e|3}$. Summing $f_aD_{abe}=0$ over $b,e$ therefore gives
$$
 \kappa P_aY=\kappa M_{a|1}+\mu P_a(S_2+S_3).
$$
Sum over $a$ and relabel settings to obtain $\kappa Y=\kappa S_x+\mu\sum_{y\ne x}S_y$ for each $x$. As $\kappa-\mu=3(4c^2+c-1)>0$, subtraction shows $S_1=S_2=S_3=\rho Y$, where $\rho=\kappa/(\kappa+2\mu)>0$. Substitution gives $M_{a|x}=\rho P_{a|x}Y$ for every $x$ and $a$. Each $M_{a|x}$ is Hermitian, so $Y$ commutes with all the $P_{a|x}$.

The space $K_0=\operatorname{ran}Y$ is nonzero because $\operatorname{tr}Y=\eta_\star>0$, lies in $V(H)$, and reduces all the projections. The range of $M_{a|x}=\rho P_{a|x}Y$ is $P_{a|x}K_0$. On $K_0$, the pair polynomials therefore give $P_aQ_bP_a=P_a/4$ and $P_aR_eP_a=P_a/4$ for retained outcomes. Completeness gives the fourth outcome. The triple polynomial gives, on $K_0$,
$$
 P_a(Q_bR_e+R_eQ_b)P_a=P_a/8
$$
for retained outcomes. The final $P_a$ occurs because the polynomial annihilates $P_aK_0$. For fixed $e$, the sum of the left side over all $b$ is $2P_aR_eP_a=P_a/2$, extending the identity to the fourth $b$. Summing over $e$ for any $b$ then gives the fourth $e$ by $2P_aQ_bP_a=P_a/2$. Relabeling settings yields all three defining identities of an algebraic 3-UM. As $K_0\subseteq V(H)$ reduces the dilating projections, $V^*K_0$ reduces the original effects and their restrictions form this 3-UM.

## Converse and dimensions

Taking traces of the pair relations in both orders gives equal outcome ranks, so $\dim K_0=4r$ for a positive integer $r$. Rank one is excluded by Theorem 4 of Designolle and Farkas. Thus $\dim H\geq\dim K_0\geq8$. [Designolle and Farkas, Theorem 4](https://arxiv.org/html/2609.20728v1#S3.SS2)

Conversely, compressing a parent to a common reducing subspace carrying a 3-UM gives a normalized parent with the same visibility for that tuple. The latter has visibility $\eta_\star$ by Section IV.3 of Designolle and Farkas, which gives the upper bound for the original tuple. Combine this with the universal lower bound. Their rank-two construction attains the bound in dimension eight. Adjoining a deterministic block gives a four-outcome triple in any dimension $d\geq8$ with the same sharp reducing subspace. [Designolle and Farkas, Sections III.3 and IV.3](https://arxiv.org/html/2609.20728v1)

The minimum in each dimension $d\leq7$ is also strictly above $\eta_\star$. Rescale the dual to impose $\operatorname{tr}Y=1$ and maximize $\sum_{x,a}\operatorname{tr}(M_{a|x}A_{a|x})$, keeping all its semidefinite constraints. Rescaling in both directions shows that the resulting value is the reciprocal of visibility. The trace-normalized feasible set is independent of the tuple and compact because $0\preceq M_{a|x}\preceq Y$ and $\operatorname{tr}Y=1$. Its objective is continuous in the tuple, uniformly on this compact set. Visibility is therefore continuous and attains its minimum on the compact set of triples in dimension $d$. The equality theorem makes that minimum strict for $d\leq7$.

The sixteen column identities are checked by exact rational arithmetic against the pinned certificate. The remainder of this extension is a mathematical proof.
