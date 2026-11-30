# Exact universal compatibility for binary settings and one arbitrary setting

## Statement

Fix $r\geq 1$ binary measurements and a further measurement with $n\geq2$ outcomes. For a tuple $M$ in finite complex dimension, call $\eta\in[0,1]^{r+1}$ feasible if a joint POVM has marginals $N_{a|i}\succeq\eta_i M_{a|i}$ for every setting and outcome. This is setting-dependent generalized-noise compatibility. The intersection of the feasible regions over **all** such tuples, in **all** finite dimensions, is exactly
$$
 \boxed{\ \sum_{i=0}^{r}(2\eta_i-1)_+^2\leq1\ }.
$$
Here $i=0$ is the $n$-outcome setting and $s_+=\max(s,0)$. One finite-dimensional projective tuple, constructed below, has exactly this region and can have all its outcomes nonzero. In particular, the optimal universal guarantee when every setting has the same visibility is $(1+1/\sqrt{r+1})/2$, for every $n\geq2$.

This concerns finite-dimensional POVMs of arbitrary rank. The binary case $n=2$ at equal visibilities is the Clifford extremality result in [Designolle, §IV.2](https://arxiv.org/html/2509.10381#S4.SS2). The new scope established here is a mixed number of outcomes and the entire anisotropic region.

## Universal parent

It suffices to prove the statement for projective measurements. Indeed, each of a finite collection of finite-dimensional POVMs has a finite Naimark dilation. Enlarge to a common dimension, identify the embedded space by a unitary for each dilation, and extend each PVM on the unused complement by assigning it to one outcome. Compressing a parent on that common extension preserves normalization, positivity and dominance of the original effects.

Write the binary PVMs as $(I+\sigma_i A_i)/2$, where $A_i=A_i^*$ and $A_i^2=I$. Denote the remaining measurement by $Q_b$. Choose $u>0$, $v_i\geq0$, with $u^2+\sum_i v_i^2=1$, and put
$$
 K_\sigma=2^{-r/2}\Bigl(uI+\sum_{i=1}^r v_i\sigma_i A_i\Bigr),\qquad
 G_{\sigma,b}=K_\sigma Q_bK_\sigma .
$$
Summing over $b,\sigma$ gives $\sum_\sigma K_\sigma^2=I$, since uniform sign averaging cancels all products of distinct signs. Summing over $b$ and all signs except $\sigma_i$ gives the binary marginal $(I+2uv_i\sigma_i A_i)/2$. It dominates $\frac12(1+2uv_i)(I+\sigma_i A_i)/2$, by its two eigenvalues in the eigenspaces of $\sigma_i A_i$. The remaining marginal is
$$
 \sum_\sigma G_{\sigma,b}=u^2 Q_b+\sum_i v_i^2 A_iQ_b A_i\succeq u^2 Q_b .
$$
For a target in the stated region with $\eta_0<1$, set $u^2=\max(1/2,\eta_0)$. The vector with coordinates $v_i=(2\eta_i-1)_+/(2u)$ has squared norm at most $1-u^2$, because $4u^2(1-u^2)=1-(2\eta_0-1)_+^2$. Increase, for example, its first coordinate until the norm condition is an equality. For $\eta_0=1$, all the binary visibilities are at most $1/2$ and $u=1,v=0$ works. The displayed parent proves feasibility.

## One tuple proving sharpness of the entire region

Take $r+1$ pairwise anticommuting self-adjoint unitaries $A_0,\ldots,A_r$ from a finite complex Clifford representation. One explicit source is the tensor-product Pauli construction using $Z^{\otimes (i-1)}\otimes X$ and $Z^{\otimes (i-1)}\otimes Y$ with identities in the remaining factors. Amplify if needed and refine the two eigenspaces of $A_0$ into a total of $n$ nonzero orthogonal summands. Their projections are the outcomes $Q_b$. For $i\geq1$, take the two outcomes $(I\pm A_i)/2$.

Given weights $w_i\geq0$ on the binary settings and $b\geq0$ on $Q$, put $B_\sigma=\frac12\sum_i w_i\sigma_i A_i$, $h=\sum_i w_i^2/4$. Then $B_\sigma^2=hI$ and $Q_b B_\sigma Q_b=0$, because $B_\sigma$ interchanges the eigenspaces of $A_0$. For $t>\sqrt h$, the condition $B_\sigma+bQ_b\preceq tI$ is equivalent to $bQ_b(tI-B_\sigma)^{-1}Q_b\preceq Q_b$. This follows by factoring the positive invertible $tI-B_\sigma$ and comparing the two products of $\sqrt b(tI-B_\sigma)^{-1/2}Q_b$ with its adjoint. Its compressed inverse is $tQ_b/(t^2-h)$. Consequently
$$
 \max_{\sigma,b'}\Bigl\| \sum_i w_i(I+\sigma_i A_i)/2+bQ_{b'}\Bigr\|
 =\frac{\sum_i w_i+b+\sqrt{\sum_i w_i^2+b^2}}2.
$$
For $b=0$ use $B_\sigma^2=hI$ and $\max_\sigma\lambda_{\max}(B_\sigma)=\sqrt h$. This includes zero weights.

For any generalized-noise parent, sum the inequalities $\operatorname{Tr}(M_{a|i}N_{a|i})\geq\eta_i\operatorname{Tr}M_{a|i}$ with setting weights. Evaluating the same expression with parent outcomes gives an upper bound of the selected-sum maximum times $\operatorname{Tr}I$. Divide by the dimension. For the constructed tuple the result is
$$
 \sum_i w_i(2\eta_i-1)+b(2\eta_0-1)\leq\sqrt{\sum_i w_i^2+b^2}
 \qquad (w_i,b\geq0).
$$
Taking the weight vector to be the coordinatewise positive part of $2\eta-1$ proves the required upper bound on that tuple. The universal parent proves the reverse inclusion.

## Verification

Written finite-dimensional operator proof. No Lean formalization or external review claimed. The construction uses the same sharp Clifford tuple as the companion selected-sum comparison, with an independent universal-parent argument for compatibility.
