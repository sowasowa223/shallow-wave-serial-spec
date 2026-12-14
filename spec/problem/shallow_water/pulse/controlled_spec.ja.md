# 周期領域の水位擾乱

`spec_id=pulse` · `spec_version=0.1.0`

既定の選択は [centered2_euler](../../../profile/dynamics/shallow_water/centered2_euler/controlled_spec.ja.md) ([deps.yaml](deps.yaml)).

| 量 | 基準値 |
|---|---|
| Nx × Ny | 42 × 42 |
| Δx, Δy | 100000 m |
| Δt, Nsteps | 1200 s, 600 |
| H, g, ν | 0.6 m, 9.80665 m/s², 0.0002 m²/s |
| f | 2 × 7.29 × 10⁻⁵ × sin(π/6) s⁻¹ |

座標は x=iΔx, y=jΔy、添字は0始まりで周期端点を重複させない。初期速度は0。中心 (2000000,2000000) m からの距離で次の水位偏差を与える。

```text
r(z) = |z - 2000000 m| / (400000 m)
B(z) = cos²(r(z))   if r(z)<1,   0 otherwise
h(x,y,0) = 0.01 m × B(x) × B(y)
```

各完全ステップ後に OUTPUT.nc に倍精度で出力。外部から見た次元は (record,ny,nx)、x,y は m、time(record) は s。h [m]、u,v [m/s]、s=Dx(v)−Dy(u) [s⁻¹] を保存する。先頭レコードは t=Δt。渦度は全プロファイルで中心差分。格子は各方向3点以上、Δx,Δy,Δt,H,g は正、ν≥0、ステップ数は正の整数とする。
