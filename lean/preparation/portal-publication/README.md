# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does model-level equivalence imply measure-level ensemble equivalence on binary square matrices?

## Original statement

    For every family of scalar statistics $(c_n)_{n\ge 0}$ on binary $n\times n$ matrices, suppose the divergence between the microcanonical and canonical normalized maximum likelihood laws satisfies
    $$
    \lim_{n\to\infty}\frac{D_{\mathrm{KL}}(\bar P_{\mathrm{mic},n}\Vert\bar P_{\mathrm{can},n})}{n}=0.
    $$
    Does it follow that for every sequence of observed matrices $(G_n^*)$ and every real parameter sequence $(\theta_n)$ satisfying $\mathbb{E}_{P_{\mathrm{can},n}(\cdot;\theta_n)}[c_n]=c_n(G_n^*)$ for all sufficiently large $n$,
    $$
    \lim_{n\to\infty}\frac{D_{\mathrm{KL}}\bigl(P_{\mathrm{mic},n}(\cdot;c_n(G_n^*))\Vert P_{\mathrm{can},n}(\cdot;\theta_n)\bigr)}{n}=0?
    $$

## Source or original work

    Francesca Giuffrida, Tiziano Squartini, Peter Grünwald and Diego Garlaschelli, “Description length of canonical and microcanonical models,” arXiv:2307.05645v4 (8 August 2025), Physical Review Research 7, 043057, DOI 10.1103/1sd2-rxmy. Section IV.C, “Future research: Towards model-level equivalence,” p. 9, equations (69)–(71) and the paragraph immediately following (71), “The reverse implication … will be investigated in future work.”

## Definitions and assumptions

    Let $\mathcal{G}_n=\{0,1\}^{n\times n}$ and $c_n:\mathcal{G}_n\to\mathbb{R}$. For an attained value $a$, let $\Omega_n(a)=|\{G\in\mathcal{G}_n:c_n(G)=a\}|$. The microcanonical law $P_{\mathrm{mic},n}(\cdot;a)$ is uniform on this fiber and zero off it. The canonical law is
    $$
    P_{\mathrm{can},n}(G;\theta)=\frac{e^{-\theta c_n(G)}}{\sum_{H\in\mathcal{G}_n}e^{-\theta c_n(H)}}\qquad(\theta\in\mathbb{R}).
    $$
    The maximized likelihoods are $L_{\mathrm{mic},n}(G)=1/\Omega_n(c_n(G))$ and $L_{\mathrm{can},n}(G)=\sup_{\theta\in\mathbb{R}}P_{\mathrm{can},n}(G;\theta)$. For $M\in\{\mathrm{mic},\mathrm{can}\}$, the normalized maximum likelihood law is $\bar P_{M,n}(G)=L_{M,n}(G)/\sum_{H\in\mathcal{G}_n}L_{M,n}(H)$. The KL divergence is $D_{\mathrm{KL}}(P\Vert Q)=\sum_{G\in\mathcal{G}_n}P(G)\log(P(G)/Q(G))$, with zero summands where $P(G)=0$.
