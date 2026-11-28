# Compositions with at most one even part or a single run of ones

Gregory L. Simay conjectured the equality in [OEIS A208354](https://oeis.org/A208354) in 2018.

An unfinished composition has a current part and r remaining units. Either extend the current part or finish it and start a new part of size one. Let o₀, e₀, o₁, e₁ count completions, with current part odd or even and an allowance of zero or one even parts. At the next r these four numbers become respectively e₀+o₀, o₀, e₁+o₁, and o₁+o₀. The case of an even current part and zero allowance has no finish-and-restart contribution. The initial four numbers at r=0 are 1, 0, 1, 1.

Let Sᵢ and Bᵢ count completions when the current part is one or bigger than one and the scan state is i, with i=0 before a run, i=1 in a run, and i=2 after a run. The next values are S₀′=B₀+S₁, B₀′=B₀+S₀, S₁′=B₁+S₁, B₁′=B₁+S₂, S₂′=B₂, and B₂′=B₂+S₂. Initially only S₂ is zero.

The five identities o₀=B₂, e₀=S₂, B₁=B₂, o₁=S₀, and e₁+o₁=B₀+S₁ hold initially and are preserved by these recurrences. For example S₀′=B₀+S₁=e₁+o₁=o₁′, and B₀′+S₁′=(B₀+S₁)+S₀+B₁=(e₁+o₁)+(o₁+o₀)=o₁′+e₁′. Thus the counts beginning with a part of size one agree for every r. For n=0 both count the one empty composition.
