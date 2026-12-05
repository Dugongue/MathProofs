# Selecting a weight face by linear constraints

Keep all row slots in the external power $P_n^{\otimes k}$, and let $D=k(n-1)$. Fix the $e_1$ charts and write $R$ for the polynomial ring in the non-anchor row coordinates. Let $A=R/I$ be a finite homogeneous evaluation algebra admitting a functional in degree $D$ for the external permanent. The permanent weight is $\beta=(1,\ldots,1)$ on the $D$ non-anchor labels, indexed by copy and label.

For each weight $\alpha$ of total degree $D$, let $V_\alpha\subseteq A_D$ be the image of the polynomial weight space. These images may intersect. Let $E_{\mathrm{vis}}\subseteq A_D$ be the span of the actual row words of degree $D$, and let $\ell:E_{\mathrm{vis}}\to K$ be their prescribed evaluation from the target tensor. The existence of the given evaluation algebra ensures that $\ell$ is well defined.

**Theorem.** Fix a real linear form $u$ on the weight lattice and a real linear subspace $L\subseteq\ker u$. Put

$$
V_{\mathrm{excluded}}=
\sum_{u(\alpha)<u(\beta)} V_\alpha
+\sum_{\substack{u(\alpha)=u(\beta)\\ \alpha-\beta\notin L}} V_\alpha .
$$

There is a degree-$D$ evaluating functional on the same algebra whose weights lie in $u(\alpha)\ge u(\beta)$ and whose weights at equality lie in $\beta+L$ exactly when

$$
E_{\mathrm{vis}}\cap V_{\mathrm{excluded}}\subseteq\ker\ell .
$$

In particular the minimum possible dimension of the permanent weight face on this algebra is the smallest $\dim L$ for which this test succeeds for some $u,L$.

**Proof.** The requested functional must extend $\ell$ and kill $V_{\mathrm{excluded}}$. The intersection condition is precisely what makes this definition consistent on the sum of the two subspaces. Extend the resulting functional to all of $A_D$ and set it to zero in other degrees. A polynomial weight is absent exactly when the functional annihilates its entire image space, which proves the first assertion. If the test succeeds, the face exposed at $u=u(\beta)$ is contained in $\beta+L$. Conversely, any functional with smallest face $F$ admits a linear form exposing $F$, and then $L$ may be taken as the direction of $F$. The functional meets the intersection condition for these choices. $\square$

The criterion is finite. One can enumerate the sign patterns of $u(\alpha)-u(\beta)$ on the finite set of weights, then take candidates for $L$ spanned by subsets of differences in the zero class. The feasibility step is linear algebra over the ground field. This procedure doesn't require the images $V_\alpha$ to be disjoint.

## A minimum homogeneous punctual algebra has a fixed top functional

Suppose $A$ minimizes length among homogeneous evaluation schemes in the anchor chart whose functional is concentrated in degree $D$. Its associative radical

$$
\{a\in A: \ \phi(ab)=0\text{ for every }b\in A\}
$$

is a homogeneous ideal. Quotienting by it preserves all visible evaluations and stays in the same class. Thus minimality makes the pairing nondegenerate. As $A$ is generated in positive degree from $A_0=K$ and the functional is supported in degree $D$, the pairing makes $A_D$ dual to $A_0$ and annihilates every higher degree. Hence $A_D$ is one-dimensional, and any visible permutation word spans it. Every other evaluating functional on the same scheme has exactly the same restriction to this degree.

Changing the anchor linear form by adding a linear combination of non-anchor covectors changes the normalized variables by factors congruent to one modulo the maximal ideal. Since all degrees above $D$ vanish, degree-$D$ products in the new charts have the same evaluations. The top part of the tensor in the resulting bases is still the permanent. Thus for a minimum homogeneous punctual scheme, with the label directions fixed, changing an anchor chart or an evaluating functional leaves the weight face fixed. The linear test can be useful for nonminimal algebras, where it can also suggest a smaller radical quotient.
