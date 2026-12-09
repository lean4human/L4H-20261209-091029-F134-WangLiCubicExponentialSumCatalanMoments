# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wang Li’s conjecture on Catalan moments of cubic exponential sums

## Original statement

    For an odd prime $p$, define the complete cubic exponential sum and its $2k$-th moment by
    $$
    S_p(m)=\sum_{a=0}^{p-1}\exp\!\left(2\pi i\frac{ma^3+a}{p}\right),
    \qquad
    M_k(p)=\sum_{m=0}^{p-1}|S_p(m)|^{2k}.
    $$
    
    Prove that for every fixed positive integer $k$, as $p$ tends to infinity through the odd primes,
    $$
    M_k(p)=\frac{1}{k+1}\binom{2k}{k}p^{k+1}
      +O_k\!\left(p^{k+\frac12}\right).
    $$

## Source or original work

    Wenpeng Zhang, Some interesting number theory problems, arXiv:2506.17235v1 (2025), DOI 10.48550/arXiv.2506.17235. §2, unnumbered Conjecture, printed and PDF p. 5, immediately after “Recently, my PhD student Wang Li proposed the following”. Equation (3) is on p. 4. Zhang attributes the conjecture to his doctoral student Wang Li.

## Definitions and assumptions

    Here $k$ is a positive integer and both sums include the zero residue. For each $k$ there must be a real $C_k\ge 0$ and an integer $P_k\ge 0$ such that for every odd prime $p\ge P_k$,
    $$
    \left|M_k(p)-\frac{1}{k+1}\binom{2k}{k}p^{k+1}\right|
     \le C_k p^k\sqrt p .
    $$
