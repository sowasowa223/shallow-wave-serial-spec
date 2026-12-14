# Controlled Spec: centered2_ssprk2(プロファイルの仕様)

日本語 · [English](controlled_spec.md)

## 0. メタ情報
- `spec_id`: `centered2_ssprk2`
- `spec_version`: `0.2.0`
- `status`: `controlled_draft`
- `spec_kind`: `profile`
- `domain`: `dynamics`
- `family`: `shallow_water`

## 1. 選択する部品と互換性の範囲
[deps.yaml](deps.yaml) は、この一覧の機械可読な形式である。

| 役割 | `component` | 制約 |
|---|---|---|
| 右辺 | [primitive_rhs](../../../../component/dynamics/shallow_water/primitive_rhs/controlled_spec.ja.md) | `>=0.2.0 <0.3.0` |
| 境界 | [periodic](../../../../component/dynamics/shallow_water/periodic/controlled_spec.ja.md) | `>=0.2.0 <0.3.0` |
| 空間(移流) | [centered2](../../../../component/dynamics/shallow_water/centered2/controlled_spec.ja.md) | `>=0.2.0 <0.3.0` |
| 時間 | [ssprk2](../../../../component/dynamics/shallow_water/ssprk2/controlled_spec.ja.md) | `>=0.2.0 <0.3.0` |

## 2. 適用条件
採用は明示的である:`problem` がその実行時の設定でこのプロファイルを指名する。自動的な選択はない。予報変数が水面変位と水平速度である、2 次元、一様なデカルト格子、平坦な底、二重周期、逐次の問題(`problem` `pulse`)にのみ採用する。

## 3. 数値的な制約と順序
- 移流:`centered2__advect`。`h`、`u`、`v` のそれぞれに、同じ段の状態の速度を用いて適用する。
- 時間積分:1 ステップあたり右辺を二度評価し、その間に `ssprk2__stage1` と `ssprk2__stage2` を挟む(`ssprk2` §3)。二度目の評価は、すべての空間項を中間状態から計算し直す。
- 境界:初期化時に一度だけ計算する `periodic__neighbors` の隣接表。
- 時間について 2 次精度である。中心差分の移流と組み合わせても依然として散逸的ではないが、1 ステップあたりの増大は `(c dt k)²` ではなく `(c dt k)⁴` の程度である。

## 4. フォールバック規則
未知のプロファイル ID、実行ファイルが実装していないプロファイルの版、または実行ファイルが実装していないプロファイルを選択することは、初期化時に、いかなる出力の作成よりも前に検出されるエラーである。他のプロファイルや版による自動的な代替は禁止する。

## 5. 追跡可能性
実行ファイルは、`profile_id`、`profile_version`、および選択されたすべての部品の ID と版を、NetCDF の大域属性として記録する(問題 `pulse` §7)。
