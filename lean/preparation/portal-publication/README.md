# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp Rényi lower bounds for quantum information combining outside orders two to three

## Original statement

    For every real order $\alpha\in(0,2)\cup(3,\infty)$, take any two independent equiprobable binary classical–quantum inputs as defined below. Write $H_i=\widetilde H_\alpha^\downarrow(X_i\mid B_i)_{\rho^{(i)}}$ and $H_{\mathrm{out}}=\widetilde H_\alpha^\downarrow(X_1\oplus X_2\mid B_1B_2)_\tau$, and let $L=\log 2$. The conjecture asserts that both implications hold.
    
    $$
    \begin{aligned}
    H_1+H_2\le L\quad &\Longrightarrow\quad
    H_{\mathrm{out}}\ge h_\alpha\bigl(h_\alpha^{-1}(H_1)\ast h_\alpha^{-1}(H_2)\bigr),\\
    H_1+H_2\ge L\quad &\Longrightarrow\quad
    H_{\mathrm{out}}\ge H_1+H_2-L+
    h_\alpha\bigl(h_\alpha^{-1}(L-H_1)\ast h_\alpha^{-1}(L-H_2)\bigr).
    \end{aligned}
    $$
    
    For each order in this range and each pair of input entropy values in $[0,L]^2$ satisfying the first guard, two binary symmetric channels attain equality at those values. For every pair satisfying the second guard, two pure-state channels attain equality at those values. Both guards include $H_1+H_2=L$.

## Source or original work

    Christoph Hirche, Xinyue Guan, and Marco Tomamichel. Chain Rules for Rényi Information Combining. 2023 IEEE International Symposium on Information Theory. DOI 10.1109/ISIT54713.2023.10206941. arXiv version 1. Page 7, Section Five, subsection B, Conjecture Five dot 5, the lower bounds in Equation Five dot 15 and the tightness sentence.

## Definitions and assumptions

    For each $i\in\{1,2\}$, the quantum register $B_i$ has arbitrary finite dimension, and $\sigma_0^{(i)},\sigma_1^{(i)}$ are any positive semidefinite complex matrices of trace one on $B_i$. The two inputs are in the product of the states
    
    $$
    \rho^{(i)}_{X_i B_i}=\tfrac12\sum_{x=0}^1 |x\rangle\langle x|\otimes\sigma_x^{(i)}.
    $$
    
    Let $Z=X_1\oplus X_2$ be addition modulo two. The CNOT followed by tracing out $X_2$ gives the output blocks and the output state
    
    $$
    C_z=\tfrac14\sum_{x=0}^1\sigma_x^{(1)}\otimes\sigma_{x\oplus z}^{(2)}
    \qquad(z\in\{0,1\}),\qquad
    \tau_{ZB_1B_2}=\sum_{z=0}^1 |z\rangle\langle z|\otimes C_z .
    $$
    
    For a classical–quantum state $\eta_{XB}$ with marginal $\eta_B$ and $\alpha\ne 1$, the down-arrow sandwiched conditional Rényi entropy is
    
    $$
    \widetilde H_\alpha^\downarrow(X\mid B)_\eta=
    \frac{1}{1-\alpha}\log\operatorname{Tr}
    \left[\bigl((I_X\otimes\eta_B^{(1-\alpha)/(2\alpha)})\eta_{XB}
    (I_X\otimes\eta_B^{(1-\alpha)/(2\alpha)})\bigr)^\alpha\right].
    $$
    
    Use spectral matrix powers with negative powers taken on the support and set to zero on the kernel. Use natural logarithms. At $\alpha=1$ use the continuous limit $S(\eta_{XB})-S(\eta_B)$, where $S(\omega)=-\operatorname{Tr}(\omega\log\omega)$ with $0\log 0=0$. For $p\in[0,1]$, $h_\alpha(p)=(1-\alpha)^{-1}\log(p^\alpha+(1-p)^\alpha)$ at $\alpha\ne 1$, with Shannon binary entropy at order one. Its inverse $h_\alpha^{-1}$ takes values in $[0,1/2]$, and $p\ast q=p(1-q)+(1-p)q$.
    
    A binary symmetric channel can be represented by the output states $\operatorname{diag}(1-p,p)$ and $\operatorname{diag}(p,1-p)$ for $p\in[0,1/2]$. For a pure-state channel, take the projectors onto $|0\rangle$ and $c|0\rangle+\sqrt{1-c^2}|1\rangle$ for $c\in[0,1]$. Each input channel has its own parameter.
