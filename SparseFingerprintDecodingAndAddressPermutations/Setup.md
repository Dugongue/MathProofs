# Evaluation fingerprints and the addressed checker

Let $d$ be large, $N=2^d$, and $s=d^2$. Work over $\mathbb F_2$. Let $S_d$ consist of the $N$-bit truth tables of formal multilinear polynomials computed by division-free arithmetic circuits of at most $s$ binary addition and multiplication gates on $d$ inputs. Gates can be reused. Only the output has to be formally multilinear.

A valid fingerprint $H$ is a linear map of rank $h=\Theta(d^2\log d)$, injective on $S_d$. Section 1 specifies a family of such maps by irreducible polynomials. For each $x$ and address $i\in\lbrace 0,1\rbrace^d$, define $B_H(x,i)$ to be one if the fingerprint $Hx$ is unoccupied, and otherwise

$$
B_H(x,i)=x_i+Y_i(Hx),\qquad
 Y(b)=\text{the unique member of } S_d\text{ with fingerprint } b.
$$

Thus $x\notin S_d$ if and only if some address returns one. The address certifies a mismatch when the fingerprint is occupied. At an unoccupied fingerprint every address certifies nonmembership. The specified response at every address matters.

Let $M(H)$ be the minimum number of two-input ANDs in a Boolean circuit computing $B_H$ on all these inputs. XOR, constants, and fan-out are free. The lower bound allows arbitrary nonlinear intermediate gates and cancellations. Write $r=N-h$.

| Claim | AND gates |
|---|---|
| Unconditional, for every valid fingerprint of the specified width | [Original address rule](Addresses.md) gives $M(H)\ge N+2-\lfloor\log_2 \lvert S_d\rvert\rfloor$ |
| If NP is contained in P/poly, for every valid fingerprint from Section 1 | $M(H)\le r+d^{O(1)}$ |
| Sufficient for NP outside P/poly, hence P different from NP | For each constant $k$, infinitely many $d$ admit a valid fingerprint from Section 1 with $M(H)>r+d^k$ |

The exponent in the conditional upper bound is independent of the fingerprint. A single sequence of valid fingerprints would therefore suffice for the separation criterion. The unconditional estimate using the circuit count leaves open whether the original cost exceeds $N$. In particular, P versus NP remains open.

## 1. One fingerprint can be read from either description

A circuit has an encoding of at most

$$
L=s(1+2\lceil\log_2(s+d+2)\rceil)+\lceil\log_2(s+d+2)\rceil
$$

bits, padding unused gates and specifying an output. Put $h=2L+2d+4$ and consider sufficiently large $d$ so $h<N$. Write $P_x$ for the unique multilinear polynomial matching the table $x$. Its coefficient vector in squarefree monomials is an invertible binary linear transform of the table, by subset summation in characteristic two.

For an element $a$ of degree $h$ over $\mathbb F_2$ in $K=\mathbb F_{2^h}$ use

$$
Hx=P_x(a,a^2,a^4,\ldots,a^{2^{d-1}}).
$$

Use the power basis of $a$ to read this as $h$ bits. On monomial coefficient vectors the columns are $1,a,\ldots,a^{N-1}$, so the rank is $h$. Equivalently we reduce the binary coefficient polynomial modulo the minimal polynomial $p$ of $a$.

Any two distinct valid tables give different univariate polynomials of degree below $N$ before evaluation, by binary exponent encoding. Each pair rules out fewer than $N$ field elements. Taking the union over all pairs rules out at most $2^{2L}N$ elements. At most $h2^{h/2}$ elements have degree less than $h$, by the union over proper subfields. The sum is less than $2^h$ for large $d$. This proves existence. We fix a modulus $p$ that gives an injective map on $S_d$. It can be supplied as nonuniform advice.

Formal multilinearity lets us evaluate the short circuit directly at this extension-field point. For an unrestricted Boolean description, the same substitution can give the wrong answer, even for a single squaring gate.

## 2. The conditional upper bound

On input $(1^d,p,b,i)$ ask if there is a circuit of the stated size with formally multilinear output, specified fingerprint $b$, and specified bit at $i$. This belongs to the second level of the polynomial hierarchy on inputs of length polynomial in $d$. Here is an explicit check of the only subtle predicate.

The circuit degree is at most $2^s$. A polynomial $P$ is multilinear exactly when for each variable $X_j$ the following is a formal identity

$$
P=(1+X_j)P|_{X_j=0}+X_jP|_{X_j=1}.
$$

A failed identity has a witness over a field with $2^{s+2}$ elements, since the degree in each variable is less than the field size. This follows by successive univariate interpolation. Guess the variable, an irreducible modulus of degree $s+2$ and the input point. Irreducibility can be checked by modular squaring and polynomial gcds against $X^{2^j}-X$ for $1\le j\le\lfloor(s+2)/2\rfloor$. All evaluations take polynomial time in $d$. Thus formal multilinearity is in coNP. The fingerprint and the requested Boolean value are directly evaluable.

If NP is contained in P/poly, coNP also has polynomial circuits. Hardwire a circuit for the inner predicate into the input of the NP circuit-satisfiability problem and apply the same assumption again. Equivalently, give the guessed-description verifier its polynomial advice as ordinary input and then fix that advice. Both possible bit queries have circuits of size $d^{O(1)}$, with one exponent independent of $p$. Their OR tests occupancy. On occupied fingerprints the positive-bit query is the answer. Under P = NP the same short queries are in P.

Computing $Hx$ is free in the AND measure. A binary multiplexer tree reads $x_i$ using $N-1$ ANDs, since a switch uses $u+c(u+v)$. For occupancy bit $o$ and positive-bit query result $y$, the output is $1+o(1+x_i+y)$. The remaining work costs $d^{O(1)}$ ANDs. This gives $N-1+d^{O(1)}=r+d^{O(1)}$. The contrapositive gives the sufficient condition in the table. This argument accounts for the cost of the short computation. Allowing an arbitrary oracle for it makes the proposed lower bound false.

## 3. Removing the table access cost

**Lemma.** Suppose $H$ is any surjective binary linear map from $N$ bits onto $h<N$ bits, the occupied set is nonempty, and one representative $Y(b)$ is specified per occupied value. A circuit with $q$ ANDs giving the specified mismatches on occupied fibers yields, for each fixed address $i$, a circuit of at most $q-r+1$ ANDs extending $Y_i$ from the occupied fingerprints to all $h$-bit strings. No guarantee on the original circuit at unoccupied fingerprints is needed.

**Proof.** Choose a linear right inverse $R$ of $H$ and a matrix $U$ whose $r$ columns form a basis for its kernel. Substitute $x=Rb+Uz$, where $z$ consists of $r$ independent data bits. On every occupied $b$ the output as a function of $z$ at address $i$ has slope given by row $i$ of $U$. These rows span the dual of the data space.

Order the AND gates topologically. Each gate input is an affine form in raw inputs and earlier AND outputs. At the earliest AND with a raw data bit in an input, set that input to zero by solving for one of its data bits. The eliminated bit is an affine combination of the remaining data, $b$, the address, constants and earlier AND outputs. Those earlier outputs are independent of the remaining data. Substitute throughout, remove the AND, and retain the formula for reconstructing the eliminated bit. This substitution leaves the fingerprint unchanged because $HU=0$. It works for every $b$ and every address.

At every step the original data are an affine function of the remaining data, with an injective linear part independent of $b$ and the address. The offset can depend on both. Indeed, writing the original data as $z=Tz^{\prime}+v(b,i)$ with $T$ of full column rank, the new slopes are the rows of $UT$. Since $U$ is injective, $UT$ has full column rank as well. Thus the slopes still span the full dual of the remaining data space at every occupied $b$. If two or more data bits remain, some AND input must still involve data. Otherwise only the final affine output can see data, with a single fixed slope at every address. We can therefore remove $r-1$ ANDs.

Set the one surviving data bit to zero. Reconstruct the original $x$ in reverse elimination order by XORs of available signals, including any earlier AND outputs used in the substitutions. No new products are needed. The original mismatch XOR this reconstructed $x_i$ gives $Y_i(b)$ for every occupied $b$. The final address is fixed, so this last step needs no multiplexer. This proves the lemma. $\square$

In particular, if $D_i$ is the minimum AND cost of any extension of the indicated bit, then

$$
M(H)\ge N-h-1+\max_i D_i.
$$

This argument charges the table only once even if its bits are mixed with the fingerprint arbitrarily throughout the computation. The same surviving gates work before the address is fixed. The final XOR selecting the reconstructed coordinate can depend on the fixed address. The lemma does not give cheap joint random access to the reconstructed vector.


## Background

The sparse-language fingerprint strategy draws on [Chen, Jin and Williams, Hardness Magnification for all Sparse NP Languages](https://eccc.weizmann.ac.il/report/2019/118/). Their strategy motivates the short query. The formal multilinear description is what permits computing this particular fingerprint in time polynomial in $d$. The [locality analysis by Chen and collaborators](https://arxiv.org/abs/1911.08297) explains why substituting oracle gates can invalidate a magnified target. The distinction between formal and functional computation is discussed by [Forbes, Kumar and Saptharishi](https://arxiv.org/abs/1605.04207) and in [*VP ≠ VNP over every field*](https://hexagonmath.org/pdf/2611.00954v1).

