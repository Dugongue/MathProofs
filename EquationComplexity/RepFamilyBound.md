# An explicit exponent for simultaneous family comparison

In the setting of [the family theorem](../PoweringAndDeterminantMultiplicities/RepFamilies.md), take fixed integers $a\ge2$, $b\ge1$. In particular the number of essential variables is at most $r=m^a$, and the Hilbert function of the restricted cone satisfies
$$
                   H_{X_r}(j)\le\exp(m^b)(1+j)^{m^b}.
$$
Then in every coefficient degree and partition the multiplicities on $X$ are bounded by those on the Waring secant of order
$$
                \left\lceil C_{a,b} m^{a+2+\max(2a,b)}\right\rceil .
$$
The case $a=1$ may use the same bound with $a$ replaced by two if the Hilbert hypothesis is imposed after that enlargement. The bound for $a=2,b=4$ is of order $m^8$.

**Proof.** We detail the changes to [the simultaneous-height argument](../QuantitativeOrbitMultiplicities/RepShared.md) and [the family proof](../PoweringAndDeterminantMultiplicities/RepFamilies.md). Write $u=\max(2a,b)$, $v=a+2+u$ and $q=\max(5,u+1)$. Use $q$ low directions and let $S=\sum_{i>q}\lambda_i$. For $S\le C_0m^v$ use the derivative argument, since the low space has dimension $O(m^{q-1})$. For larger $S$ the family proof gives a splitting $\lambda=\beta+\eta$ with
$$
                  M_X(\lambda)\le D_\beta S^{A m^b}
$$
whenever the left side is positive, with $A$ depending only on $a,b$. Indeed the generator-degree factor there is a fixed polynomial in $m$, so taking logarithms in the Hilbert bound gives this estimate. There are at least $S/r$ columns above height $q$.

In the common test space include all degree-$m$ monomials on the first $q+1$ directions and use the extra terms $x_j M_j$, $j>q+1$, with distinct non-pure $M_j$ in those directions. There are enough since $q>a$. Along with all pure and binary terms this costs
$$
                       O(m^q+r m^q+r^2m)=O(m^v)
$$
powers by spanning and first derivatives. Take $m$ sufficiently large that the Fermat invariant construction from [the unpadded proof](../PoweringAndDeterminantMultiplicities/RepUnpadded.md) applies at all heights through $r$.

The residue width for a group union $\rho$ at height $h$ is now $O(m|\rho|+m^{a+2})$. Indeed the directed cycle construction in Section 1 of [the simultaneous-height argument](../QuantitativeOrbitMultiplicities/RepShared.md) costs $O(|\rho|+hm+m^2)$ denominator powers and $h\le m^a$. The choice of the extra monomials still gives the necessary injectivity.

Use $K=A' m^b$ menus, $A'$ a sufficiently large fixed integer. Take $R=\lfloor\sqrt m\rfloor$ complementary pairs per menu now involving all $q+1$ directions. There are $\Omega(m^q)$ disjoint pairs by using a fixed sum of nearly equal exponents totaling $2m$ and varying the first $q$ exponents near $m/(q+1)$ within $m/(10(q+1)^2)$. In particular there are enough since $q>b$. The mixed components do not affect the binary leading matrices. As before, distributing menus in batches of $m$ gives width $O(m^2 K_h+m^3\log m)$ per height before repetitions, since at most $q+1$ projectors are needed and $\log(2h)=O_a(\log m)$.

For $l=\lfloor S/(C_0m^v)\rfloor$, the disjoint menus give $\binom{l+R-1}{l}^K>S^{A m^b}$ independent functions over the low coefficient field. Indeed $\log S\le(v+1)\log m+\log(l+1)$ for large $m$, while the logarithm of the binomial coefficient is at least $(0.49\log m+\log(l+1))/2$. Choose $A'$ accordingly before fixing $C_0$.

To check capacity, the residue has at most $2mr^2$ boxes, grouped into items of area at most $mr$. The total charge proportional to $m$ times this area is $O(m^{2a+2})$. The total menu charge is $O(l m^{b+2})$. A single item costs at most $O((1+l)m^{a+2})$, and the same bound suffices for overhead at each height because $a\ge2$. Hence including the rounding loss at all heights costs at most $O((1+l)m^{u+2})$. After residue removal there remain at least
$$
                     S/r-2mr\ge l C_0m^{u+2}-2mr
$$
columns above height $q$, sufficient for large $C_0$. Apply the allocation and completion argument of Section 3 there. This proves the claim, with the finite smaller range of $m$ covered by increasing the constant and using spanning in $r$ variables.
