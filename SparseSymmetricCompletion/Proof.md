# Affine schemes as sparse symmetric tensor completions of rank two

**Theorem.** For any affine scheme of finite type over $\mathbb Z$ there is a finite partially specified symmetric three-tensor whose completion scheme cut out by the order-three minors of the first flattening is isomorphic to the given scheme over $\mathbb Z$. All prescriptions are zeros and ones on triples of **distinct** indices. Each index occurs in at most 24 prescribed unordered triples. The construction has linear size in an arithmetic circuit presentation, counting wires and constant bits.

Over every commutative ring with identity the same completions are precisely those expressible as $u^{\otimes 3}+v^{\otimes 3}$. They contain a unit order-two flattening minor, so over nonzero rings their symmetric and ordinary tensor ranks are both exactly two. The bijection counts tensors, without counting their decompositions.

## A frame without repeated indices

Write $T(i,j,k)$ for the entries, symmetric under all permutations. Use four disjoint pairs of indices, each pair labelled 1 and 2. For every choice of three different pairs prescribe the whole two-by-two-by-two box to be the diagonal tensor, with entry one when the labels all agree and zero otherwise.

The flattening has rows indexed by individual indices and columns indexed by pairs of indices. Any two frame pairs give two columns by taking matching labels across the pairs. On the rows of a third frame pair these columns give the identity. Hence every row is a linear combination of those two rows with coefficients read from the two columns. Indeed expanding a bordered order-three minor gives exactly this assertion in each column, also valid over rings with zero divisors. In particular, any two frame pairs have identical corresponding rows by using the other two pairs for columns.

Consequently the frame acts as a single standard basis. Each index $i$ has a unique coordinate pair $(u_i,v_i)$ read from matching columns, and row expansion in all three positions gives

$$
T(i,j,k)=u_i u_j u_k+v_i v_j v_k.
$$

Conversely this formula with standard basis frame pairs satisfies the frame prescriptions and all required minors by multilinearity. More frame pairs can be appended in a chain. For each new pair prescribe the diagonal box with the preceding two pairs. Reading the two matching columns forces the new rows to have standard basis coordinates. This also proves uniqueness for entries with repeated indices, though none was prescribed.

## Arithmetic

A fresh index can have either coordinate pinned to zero or one by a single prescription using two matching frame labels. Use fresh indices of coordinates $(1,1)$ whenever the symbol $E$ occurs. For each scalar $x$ create two indices $P_x=(x,1)$ and $N_x=(1,-x)$ by pinning the displayed ones and imposing $T(P_x,N_x,E)=0$. The latter equation forces the indicated sign, including in characteristic two. Pinning the first coordinate of $P_x$ gives constants zero and one.

The following prescriptions implement equations exactly.

| Equation | Prescription |
|---|---|
| $x=y$ | $T(P_x,N_y,E)=0$ |
| $x=y+1$ | $T(P_x,N_y,E)=1$ |
| $xy=z$ | $T(P_x,P_y,N_z)=0$ |

Use separate scalar copies for each gate port, tied along a path of equality prescriptions for each wire value. This even handles squaring with distinct indices.

For addition, impose both instances of
$$
(t a+1)(t b+1)=t^2(ab+1)+1
$$
with $(t,a,b)=(z,x,y)$ and $(z+1,x+1,y)$. The differences of the two sides are $z(x+y-z)$ and $(z+1)(x+y-z)$. Subtracting yields the desired relation $x+y=z$, and that relation implies both instances. All intermediate values are uniquely determined by multiplication and successor. This shifted use of the classical Robinson identity requires no cancellation hypothesis.

Present the scheme by integral polynomial equations, introducing gate values, moving negative terms to the other side or implementing negation by addition to zero. Build constants by binary doubling and successor. Each original variable has a representative scalar even if unused. Every auxiliary coordinate and every tensor entry is now uniquely given by polynomial expressions in the original variables. The inverse simply reads their representative coordinates. The maps work over every ring and commute with base change, proving the scheme assertion.

## Incidence count and consequences

Allocate two fresh consecutive appended frame pairs per coordinate prescription. An initial frame index occurs in twelve initial triples and at most eight extension triples. An appended frame index occurs in at most twelve extension triples and one coordinate prescription. Each scalar index participates in its sign relation, at most two path equalities, at most one gate and at most two coordinate pins. Each $E$ has two pins and one use. These bounds imply the stated limit and linear size.

In particular, by the Davis–Putnam–Robinson–Matiyasevich theorem, integer completion is computably enumerable complete even with these restrictions. To pass from natural to integer witnesses one may substitute sums of four squares by Lagrange's theorem. Over every fixed finite field, counting distinct such completions is #P-complete under parsimonious reductions. Encode a Boolean circuit by $x^2=x$ on inputs, multiplication for AND, $x+y=1$ for NOT and output one. Each accepting input gives exactly one tensor. Conversely a full tensor can be guessed in a unique fixed encoding and checked by the prescriptions and minors in polynomial time.

This is a mathematical proof without formal verification.
