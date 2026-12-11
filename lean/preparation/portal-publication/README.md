# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asymmetric representatives of symmetric Bell facets

## Original statement

    For every finite Bell scenario $(N,m,n)$ with $N\ge 2$ parties, $m\ge 1$ settings per party and $n\ge 1$ outcomes per setting, consider a facet of the local Bell polytope that admits a fully party-permutation-invariant coefficient table. Must that facet have an equivalent representative $B_{\gamma,c}(P)\le 0$ whose coefficient table is asymmetric and that satisfies
    $$
    B_{\gamma,c}(P)\le 0
    \quad\text{for every fully party-permutation-invariant quantum correlation }P?
    $$
    The representative must be chosen for the facet and must work for all such correlations together, over all finite local Hilbert-space dimensions. Equivalently, start with any symmetric representative of a facet and ask for one asymmetric representative in its equivalence class with that same property.

## Source or original work

    Hsin-Yu Hsu and coauthors, Trading symmetry for Hilbert-space dimension in Bell-inequality violation, Quantum Science and Technology, volume eleven, issue three, article 035003 (2026). The question appears in the right column of page twelve of the fourth arXiv version, in Section Eight, in the paragraph beginning “Of course, by considering a nontrivial, asymmetric Bell inequality”.

## Definitions and assumptions

    Write $[k]=\{0,\ldots,k-1\}$, and use setting tuples $x\in[m]^N$ and outcome tuples $a\in[n]^N$. A coefficient table $\beta$ and its bound $b$ specify $B_{\beta,b}(P)=\sum_{x,a}\beta(x,a)P(a\mid x)-b$. The Bell polytope is the convex hull of the deterministic tables $D_f(a\mid x)=\prod_{i=1}^{N}\mathbf{1}_{a_i=f_i(x_i)}$, where each $f_i\colon[m]\to[n]$ is arbitrary. A valid inequality defines a facet if its equality face is nonempty and has codimension one in the affine hull of the polytope.
    
    Representatives may relabel parties, settings independently at each party, and outcomes independently at each party and setting. After such a relabeling, their affine Bell expressions must agree up to a positive factor on the affine hull of the local polytope. Agreement there can be checked on every deterministic table and includes rewritings by normalization and no-signaling identities. A table is fully party-permutation-invariant if all simultaneous permutations of the party coordinates of $x$ and $a$ leave it unchanged. A coefficient table is asymmetric if some such permutation changes it.
    
    A quantum correlation has the form $P(a\mid x)=\operatorname{tr}\!\left(\rho\bigotimes_{i=1}^{N}M^{(i)}_{a_i\mid x_i}\right)$. Here $\rho$ is a positive semidefinite trace-one state on a tensor product of finite-dimensional complex Hilbert spaces, and the positive semidefinite operators $M^{(i)}_{a_i\mid x_i}$ sum to the identity over outcomes for each party and setting. The invariance condition applies to $P$.
