# upwind1

`spec_kind=component` · `spec_version=0.1.0`

移流のみを1次風上差分に置き換える。各点で u≥0 なら Gx=(q中心−q西)/Δx、それ以外は (q東−q中心)/Δx。Gy も v の符号と南北の値から同様に計算する。A(q)=−u Gx−v Gy。圧力勾配・発散・拡散は primitive_rhs の式を使用する。
