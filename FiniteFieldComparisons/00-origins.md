# The binary-field consequence and its assumptions

[Project index](README.md)

Page 25 of [Anonymous, version 3](https://hexagonmath.org/pdf/2612.02168v3#page=25) discusses **constructing a change of variables that satisfies many determinant requirements simultaneously**. It matters because even an efficient exact count need not by itself supply a procedure that produces a solution efficiently.

## Three separate claims

1. [David Ganz, Theorem 9.1 and Sections 9.1–9.4](https://hexagonmath.org/pdf/2612.01549v1#page=30) treats characteristic two. With an arbitrary number of determinant prescriptions, the manuscript gives feasibility, exact counts and a compact coset description. It gives direct construction for a fixed number of prescriptions. In general it reduces construction in both directions to extracting a root with a binary-encoded exponent.
2. [Kaiyi Zhang, binary-fields manuscript v1.2](https://hexagonmath.org/pdf/2612.02048v1) is the relevant Zhang paper. The statements used are Theorem 1.1, Theorem 11.1 and Corollary 11.2. The corollary about a primitive element must be read together with the claimed table preparation. A claim about checking a prepared table alone would not suffice.
3. [Anonymous, Candidate Theorem](https://hexagonmath.org/pdf/2612.02168v3#page=1) concerns odd characteristic and includes exact orders. Its complexity depends polynomially on the numerical characteristic. The original binary consequence already follows conditionally from Ganz and Zhang. Extending it to odd fields requires a separate comparison argument, developed in 01.

In symbols, if a primitive element $\gamma$ and logarithms are available, the equation $z^D=a$ is equivalent to $Dx\equiv\log_\gamma a\bmod(q-1)$ for $z=\gamma^x$. This is the elementary implication used in the original paragraph. The project draws no conclusion about unrestricted large prime fields or practical running times.

## How the proof changed

- The initial signed determinant idea was to append $(q-1)S/2$ to the integer exponent matrix $M$ in logarithm coordinates. That is a useful conditional description. The Smith reduction in 01 separates the binary signs before taking logarithms, so the feasibility and counting claims no longer depend on those assumptions.
- An orthogonal reflection contributes a sign only after taking the norm to the base field. An even extension degree kills it. A unitary determinant has norm one through the fixed field. Radical corrections are unipotent and have determinant one.
- The auxiliary line carrying vector and covector markings needs care. One can constrain its scalar to one, or allow both signs, normalize every determinant, and divide the extended count by two. Note 01 uses the second convention. The same correction cannot simply be copied to characteristic two.
- The number of prescribed spaces refers to the **selected** vertices. The multiplication constructions need free intermediate lines. A fixed number of arbitrary binary Laurent exponent rows is different from a fixed number of individual prescriptions.
- Odd quadratic forms can be polarized without information loss. In characteristic two the quadratic refinements matter, which is why the project invokes Ganz directly there.

The supporting matrix-algebra ingredient is [Ivanyos and Qiao, Theorems 7 and 18](https://arxiv.org/pdf/1708.03495). The small-characteristic primitive-candidate input used in 01 is [Shoup](https://shoup.net/papers/primroots.pdf). No external manuscript is bundled or claimed as a result of this project.
