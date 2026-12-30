# Removing instance-dependent linear advice and polynomially many errors

For an explicitly encoded Boolean circuit $C$ on $m$ inputs, write

$$
P_C(v)=\bigoplus_{w\in\{0,1\}^{m-|v|}} C(vw)
$$

for every binary prefix $v$ of length at most $m$. The empty prefix asks for the full accepting parity. The circuit description includes its input list.

A feature vector $f(C,v)\in\mathbb F_2^{d(C)}$ has **unique certificates** if a uniform polynomial-time verifier with polynomial certificate length on $(C,v,f,\text{certificate})$ accepts exactly one pair of vector and certificate for each valid $(C,v)$. The dimension is polynomially bounded and polynomial-time computable. These conditions hold on every valid node, including nodes where a subsequent prediction is incorrect.

**Theorem.** The [unrestricted lattice parity assertion](Halving.md) is equivalent to the following prediction property.

There is a fixed such feature verifier and a polynomial $K$ such that for every circuit $C$ some vector $w_C\in\mathbb F_2^{d(C)}$ satisfies

$$
P_C(v)=w_C\cdot f(C,v)
$$

at all but at most $K(|C|)$ nodes of its entire prefix tree.

The weights need only exist. They may depend on the whole circuit, and there is no promise of a procedure for finding or certifying them. The theorem is unchanged if the predictor is a polynomial in the features of degree at most a fixed positive constant, with coefficients depending arbitrarily on the circuit. Include a constant feature and all monomials through that degree to reduce to the linear case. Compute the expanded vector from one certified original vector, retaining the original pair in the certificate.

If lattice parity is in $\mathsf{UP}$ then $\oplus\mathsf P=\mathsf{UP}$, a class closed under complement. The single exact feature $P_C(v)$ has unique certificates for its value, so the property holds. We prove the converse.

## Removing errors without knowing the weights

Add $t$ ignored input bits before the inputs of $C$, giving a circuit $D$. For every $t$-bit $u$ and every original prefix $v$ we have $P_D(uv)=P_C(v)$. Take $t=O(\log(|C|+2))$ large enough that

$$
2^t>(K(|D|)+1)(d(D)+1).
$$

This is possible since the description of $D$ is polynomial in $|C|+t$ and the bounds are fixed polynomials. Increasing $t$ until the inequality holds works uniformly. We will use the same $D$ for every node of the original tree. We never use the parity at the root of $D$.

For fixed $v$, take all $2^t$ rows

$$
(f(D,uv),1).
$$

Compute a basis of their span by a deterministic left-to-right scan and remove the selected rows. Repeat for $K(|D|)+1$ rounds, always considering the remaining rows. There is still a row left, since each basis removes at most $d(D)+1$ rows. The bases have disjoint index sets. At least one basis contains no prediction error for the fixed hidden weight $w_D$.

The surviving row lies in the span of every removed basis, in particular the error-free one. The linear form with coefficients $(w_D,P_C(v))$ vanishes on that basis and hence on the surviving row. Take the first surviving row and drop its final coordinate, obtaining $g(v)$. We have proved

$$
w_D\cdot g(v)=P_C(v)\qquad\text{at every original node }v.
$$

This argument does not need to identify the error-free basis. Computing $g$ uses polynomially many uniquely certified vector requests in deterministic order.

## Determining the root without learning the weights

Maintain a nonempty affine solution space of candidate weights, initially all of $\mathbb F_2^{d(D)}$. Every equation inserted below holds for $w_D$. At each round test by linear elimination whether $w\cdot g(\varnothing)$ is forced. If it is, return that bit. Otherwise select two feasible weights predicting opposite root bits, using fixed elimination and tie-breaking rules.

At a node $v$ of disagreement, if it is internal, use the necessary equation

$$
w\cdot(g(v)+g(v0)+g(v1))=0.
$$

If either selected weight violates this equation, insert it and restart. If both satisfy it, they disagree on a child. Descend to the first such child. At a leaf insert $w\cdot g(v)=C(v)$ and restart, since one selected weight violates this equality.

Each restart strictly lowers the affine dimension while retaining $w_D$. There are at most $d(D)$ restarts and each descent uses at most $m$ edges. Thus the deterministic procedure returns the correct root bit in polynomial time given the feature replies.

Finally guess and check the unique reply and certificate for every request as it occurs. The whole procedure has exactly one verified transcript. Accepting that transcript precisely when the root bit is one puts circuit parity in $\mathsf{UP}$. By the parsimonious reductions this proves the assertion.

## A second criterion allowing abstentions

There is another equivalent condition. Suppose the predictors are indexed by $1,\ldots,s(C)$ for a positive polynomially bounded, polynomial-time computable $s(C)$. A single uniform polynomial-time verifier with polynomial certificate lengths takes the index and node and certifies a unique pair of reply and certificate. The allowed replies are $0,1$ or abstain at every node. At each node require that some predictor gives the correct bit there and makes at most $K(|C|)$ wrong nonabstaining replies in the entire tree. The predictor witnessing this condition may vary with the node, and other predictors can give arbitrary replies.

Keep all predictors initially active and retire one once it has been caught in $K(|C|)+1$ errors. At a node save all active nonabstaining replies. If they agree return their common answer. Otherwise evaluate the two children recursively and take their XOR, or evaluate the circuit directly at a leaf. Charge every saved incorrect reply to its predictor, counting only the first $K(|C|)+1$ charges per predictor.

The procedure visits each reached node only once. Inductively every charged error is genuine, so every predictor with at most $K(|C|)$ errors stays active. Consequently there is always a correct reply and every unanimous answer is correct. The same conclusion at conflicts follows from the recursive answers. Every conflict either incurs a counted charge at that node or has a descendant where a previously active wrong predictor reached its charge limit. Thus each conflict lies on a root-to-charge path. With $s$ predictors the number of conflicts is at most $(m+1)s(K(|C|)+1)$, and only conflicts spawn further calls. The computation is polynomial and again has one certified transcript. Conversely a single exact signed predictor supplies the condition under lattice parity in $\mathsf{UP}$.
