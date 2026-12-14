# primitive_rhs

`spec_kind=component` · `spec_version=0.1.0`

Use collocated double-precision fields. h is displacement from rest, H is constant reference depth, and u,v are horizontal velocities. The RHS accepts stage state Q=(h,u,v) and stage time, leaves its input intact and returns same-shaped time derivatives.

```text
R_h = A(h) - H (Dx(u) + Dy(v)) + ν L(h)
R_u = A(u) - g Dx(h) + f v + ν L(u)
R_v = A(v) - g Dy(h) - f u + ν L(v)
```

A is advection from the selected spatial component. Dx,Dy use (east−west)/(2Δx) and (north−south)/(2Δy). L sums (positive neighbor−2 center+negative neighbor)/Δ² over both directions. All terms use the same stage state. The divergence coefficient in the displacement equation is H.
