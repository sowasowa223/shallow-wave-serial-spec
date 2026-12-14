# Periodic surface pulse

`spec_id=pulse` · `spec_version=0.1.0`

Default selection is [centered2_euler](../../../profile/dynamics/shallow_water/centered2_euler/controlled_spec.md) ([deps.yaml](deps.yaml)).

| Quantity | Baseline value |
|---|---|
| Nx × Ny | 42 × 42 |
| Δx, Δy | 100000 m |
| Δt, Nsteps | 1200 s, 600 |
| H, g, ν | 0.6 m, 9.80665 m/s², 0.0002 m²/s |
| f | 2 × 7.29 × 10⁻⁵ × sin(π/6) s⁻¹ |

Coordinates are x=iΔx, y=jΔy with zero-based indices and no duplicated periodic endpoint. Initial velocities vanish. Initialize displacement about (2000000,2000000) m using

```text
r(z) = |z - 2000000 m| / (400000 m)
B(z) = cos²(r(z))   if r(z)<1,   0 otherwise
h(x,y,0) = 0.01 m × B(x) × B(y)
```

Write double-precision OUTPUT.nc after each complete step. External field dimension order is (record,ny,nx), x,y are in m and time(record) in s. Store h [m], u,v [m/s] and s=Dx(v)−Dy(u) [s⁻¹]. The first record is at t=Δt. All profiles diagnose vorticity with centered differences. Require at least three points per direction, positive Δx,Δy,Δt,H,g, nonnegative ν and a positive integer step count.
