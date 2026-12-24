# Multiclass sample compression and diamond-free families

These four proofs give partial answers to two independent questions.

## How much does the label alphabet cost?

[Attias, Hanneke and Ramaswami, Open Problem 3.3](https://arxiv.org/pdf/2410.13012#page=6) asks whether every universal upper bound $f$ on binary compression at VC dimension $d$ transfers to multiclass compression at graph dimension $d$ with only a constant factor.

* [From short lists to exact multiclass compression](Labels.md) proves a transfer for polynomially many labels per input and for certain infinite alphabets described by polynomial equations. The key is that an example in a retained sequence can represent a digit in a dictionary of other retained examples. This uses the explicit sequence convention permitting order and repetition. With $k=f(d)\ge1$ and a finite label alphabet $Y$, the resulting bound is

$$
O\!\left(k+\frac{k\log |Y|}{\log(2+k)}\right).
$$

* [Compression with ambiguous observations of a group](GroupLists.md) treats labels projecting to a group coset with at most $q$ original labels per projected value. At most $2d$ examples suffice for lists of size at most $64q^3$, independently of the groups. This gives the desired transfer for polynomial $q$. A separate Mal'tsev closure hypothesis gives a proper stable scheme of size at most $d$ without any binary assumption.

The general transfer for arbitrary classes over unrestricted alphabets remains open here.

## How large can a family with no weak diamond be?

Write $M_n=\binom n{\lfloor n/2\rfloor}$. The forbidden pattern is a pair of strict endpoints with two distinct members of the family strictly between them. This includes the case where the intermediate sets are comparable.

* [A two-sided chain inequality](DiamondUpper.md) gives an unrestricted upper bound. Exposing a maximal chain from both ends forces some chains through middle members to miss both endpoints. Quantifying this loss improves the bound of [Grósz, Methuku and Tompkins](https://arxiv.org/abs/1601.06332).
* [Optimal selection by size and rank](Diamond.md) considers all rules that take entire size and rank classes after observing independent uniform vector labels over a fixed finite field. The construction of [Tompkins](https://arxiv.org/abs/2607.09497) is asymptotically optimal for this random model, even if the rule can use arbitrarily many layers. The best constant requires the field of order four.

Together with the known lower construction, the unrestricted bounds are

$$
2+\frac{29}{135}\prod_{i\ge1}(1-4^{-i})
\ \le\ \liminf_{n\to\infty}\frac{\operatorname{La}(n,Q_2)}{M_n}
\ \le\ \limsup_{n\to\infty}\frac{\operatorname{La}(n,Q_2)}{M_n}
\ <\ 2.2035 .
$$

The left side is approximately $2.147908$. Neither equality of the two limits nor the sharp unrestricted coefficient is asserted.
