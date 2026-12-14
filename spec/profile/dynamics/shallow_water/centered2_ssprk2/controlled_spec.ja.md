# centered2_ssprk2

`spec_kind=profile` · `spec_version=0.1.0` · `status=controlled_draft`

## 1. 対象部品と互換性

[deps.yaml](deps.yaml) · [primitive_rhs](../../../../component/dynamics/shallow_water/primitive_rhs/controlled_spec.ja.md) · [periodic](../../../../component/dynamics/shallow_water/periodic/controlled_spec.ja.md) · [centered2](../../../../component/dynamics/shallow_water/centered2/controlled_spec.ja.md) · [ssprk2](../../../../component/dynamics/shallow_water/ssprk2/controlled_spec.ja.md)

## 2. 適用条件

2次元・一様直交格子・平坦底・両方向周期・逐次実行。予報変数は水位偏差と水平速度。

## 3. 計算順と制約

時間積分器 `ssprk2` が各段の状態を右辺評価器に渡す。評価のたびに周期境界を適用し、 `centered2` で全格子の右辺を計算する。全段完了後に診断量を計算する。

## 4. 解決失敗時

未知のID、未対応の版、未実装の選択は初期化時にエラーとする。代替への自動切替は禁止。

## 5. 追跡可能性

NetCDFの大域属性に選択した profile_id、profile_version、space_id、time_id を記録する。
