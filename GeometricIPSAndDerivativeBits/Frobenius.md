# Geometric IPS without a degree cap in positive characteristic

Use [Huang's Boolean cube system](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/grochow-1404.3820-geometric-ips/COUNTEREXAMPLE.md) with $y_i=x_i^2-x_i$ and $z=1+\sum y_i x_i$. Over every field of fixed characteristic $p>0$ there is a geometric certificate of size $O(n^2\log p)$ with binary arithmetic gates and field constants. This result allows exponential degree and concerns formal polynomial identities.

## 1. The basic construction

For elements $v_j$ in a commutative algebra start with $L_0(T)=T$ and put
$$
 L_j(T)=L_{j-1}(T)^p-L_{j-1}(v_j)^{p-1}L_{j-1}(T).
$$
These monic additive polynomials kill all elements through index $j$ and their prime-field span. Write $L_n(T)=\sum_{k=0}^n a_k T^{p^k}$.

In odd characteristic take $v_j=y_j(x_j-1/2)$, so $v_j^2=d_j=y_j^2(y_j+1/4)$. Although $v_j$ itself is hidden, the coefficients in the update can be calculated from $y$. Given $L_{j-1}(T)=\sum b_k T^{p^k}$ one uses
$$
 L_{j-1}(v_j)^{p-1}
 =d_j^{(p-1)/2}\left(\sum_k b_k d_j^{(p^k-1)/2}\right)^{p-1}.
$$
The powers in the sum are generated successively by raising to $p$ and multiplying by $d_j^{(p-1)/2}$. Updating all coefficients costs $O(j\log p)$ operations. Now $Q=L_n(z-1-\sum y_i/2)$ vanishes after substitution and $Q(0,0)=-1$.

For characteristic two use $v_i=y_i$. Since $x_i^{2^k}=x_i+\sum_{j<k}y_i^{2^j}$, the polynomial
$$
 Q=L_n(z-1)-\sum_{i,k}a_k y_i^{2^k}\sum_{j<k}y_i^{2^j}
$$
vanishes after substitution by $L_n(y_i)=0$. Its value at the origin is one. Store successive powers and prefix sums for quadratic size. It is monic of $z$-degree $2^n$, the minimum in Huang's degree argument. In both cases $1-Q/Q(0,0)$ is the required certificate.

## 2. A class of higher interactions

Suppose instead $z=g(x)$ has a representation
$$
 b(y)+\sum_{\varnothing\ne S} a_S(y)\prod_{i\in S}x_i ,
 \qquad b(0)\ne0,\qquad a_S(0)=0 .
$$
Assume polynomially many sets in the downward closure of the displayed supports and polynomial-size circuits for the coefficients. There is a polynomial-size geometric proof for every fixed positive characteristic.

For odd characteristic expand after writing $x_i=(x_i-1/2)+1/2$, absorbing the constant part into $b$. Each nonconstant summand now has square computable from $y$. Apply the preceding odd-characteristic construction with one $v$ per such summand to $z-b(y)$. At $y=0$ every square vanishes, so the additive polynomial specializes to a pure Frobenius power and the value at the origin is nonzero.

For characteristic two initialize $T=z-b(y)$, represented after substitution by the nonconstant sum. At each positive maximal support size $s$ construct $L$ killing the coefficients of all size-$s$ monomials and replace $T$ by $L(T)$. In a Frobenius power each monomial expands as
$$
 \prod_{i\in S}\left(x_i+\sum_{j<k}y_i^{2^j}\right)
$$
for exponent $2^k$. The coefficients of size $s$ therefore vanish. All new supports are subsets of old ones and their coefficients, including the constant, still vanish at $y=0$. The update requires polynomially many arithmetic gates by enumerating subsets in the downward closure and sharing previously computed coefficients. At most $n$ stages leave a scalar polynomial of $y$. Subtract it. The resulting annihilator has nonzero value at the origin since each additive update there is a pure Frobenius power. Normalize as above.

In particular a bounded-degree $g$ constant and nonzero on the Boolean cube has the required representation by reduction using $x_i^2=x_i+y_i$. At $y=0$ uniqueness of the multilinear Boolean representative gives the coefficient conditions.

## 3. Fixed finite fields

Over a fixed finite field of order $q$, take any fixed number of bounded-degree extra equations $g_1,\ldots,g_c$ with no simultaneous Boolean zero. Apply Section 2 to
$$
 g=1-\prod_{j=1}^c(1-g_j^{q-1}).
$$
It is one on the cube. In the certificate replace the extra output by this same polynomial in the $c$ output placeholders. Zero placeholders produce zero there and the formal certificate identity is preserved. This use of finite-field evaluation only establishes the Boolean coefficient condition. It never replaces a formal IPS identity by an identity of functions.
