# upwind1

`spec_kind=component` · `spec_version=0.1.0`

Replace advection only by first-order upwinding. At each cell use Gx=(center−west)/Δx if u≥0, otherwise (east−center)/Δx. Form Gy analogously using v and south/north neighbors. A(q)=−u Gx−v Gy. Gradient, divergence and diffusion retain the primitive_rhs formulas.
