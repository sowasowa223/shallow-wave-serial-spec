# Controlled Spec: 2 段の強安定性保存ルンゲ–クッタ法による時間更新（部品仕様）

日本語 · [English](controlled_spec.md)

## 0. メタ情報
- `spec_id`: `ssprk2`
- `spec_version`: `0.2.0`
- `status`: `controlled_draft`
- `spec_kind`: `component`
- `domain`: `dynamics`
- `family`: `shallow_water`

## 1. 責務と範囲
この `component` は、状態 `Q = (h, u, v)` に対して 2 次の SSP ルンゲ–クッタ法（Shu–Osher 形式のホイン法）の 2 回の状態更新を行う。これは 2 段の時間部品であり、その段の手順（§3）では、呼び出し側が行う 2 回の右辺評価と、この部品の 2 つの演算とが交互に行われる。右辺の評価も境界の適用も行わない。

## 2. 入出力の取り決め
`ssprk2__stage1` は `euler__advance` と同じ引数をもち、中間状態 `Y` を `h_new`, `u_new`, `v_new` に返す。`ssprk2__stage2` は `nx`, `ny`, `dt`、旧状態 `h`, `u`, `v`、中間状態 `h_y`, `u_y`, `v_y`、その右辺 `rh_y`, `ru_y`, `rv_y` を受け取り、`h_new`, `u_new`, `v_new` および `guard_pass` を返す。すべての場は `nx` × `ny` である。

**公開シグネチャ。** §5.1 に列挙したとおり、その順序で厳密に定める。出力は入力とは別の配列である。

## 3. 演算の定義
`Qⁿ` から `Qⁿ⁺¹` への 1 ステップの段の手順：
1. 呼び出し側が `R⁰ = R(Qⁿ)` を評価する。
2. `ssprk2__stage1(Qⁿ, R⁰)` が $Y = Q^{n} + \Delta t\,R^{0}$ を返す。
3. 呼び出し側が `R¹ = R(Y)` を評価する。このとき、すべての空間項（境界の隣接点を含む）を `Y` から計算し直す。
4. `ssprk2__stage2(Qⁿ, Y, R¹)` が、各セルで各変数について次を返す。
$$
q^{n+1}=\tfrac12\,q^{n}+\tfrac12\left(y+\Delta t\,r^{1}\right)
$$

試験方程式 `R(Q) = λQ` に対して、1 ステップで `Q` は `1 + z + z²/2`（`z = λΔt`）倍される。

## 4. 失敗条件と制約
両演算とも、`guard_pass` を偽とする不正な入力：`nx<1`、`ny<1`、`dt<=0`。

## 5. 公開 API と互換性
公開演算は `ssprk2__stage1` と `ssprk2__stage2` である。§5.1 または段の手順の変更はすべて新しい `MINOR` 版として公開する。

### 5.1 正準インターフェースブロック
```yaml
module_parameters:
- {name: dp, value: float64}
types: []
procedures:
- kind: subroutine
  name: ssprk2__stage1
  args:
  - {name: nx, rank: 0, intent: in, spec: {type: integer}}
  - {name: ny, rank: 0, intent: in, spec: {type: integer}}
  - {name: dt, rank: 0, intent: in, spec: {type: real, kind: dp}}
  - {name: h, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rh, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: ru, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rv, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: h_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: guard_pass, rank: 0, intent: out, spec: {type: logical}}
- kind: subroutine
  name: ssprk2__stage2
  args:
  - {name: nx, rank: 0, intent: in, spec: {type: integer}}
  - {name: ny, rank: 0, intent: in, spec: {type: integer}}
  - {name: dt, rank: 0, intent: in, spec: {type: real, kind: dp}}
  - {name: h, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: h_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rh_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: ru_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: rv_y, rank: 2, intent: in, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: h_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: u_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: v_new, rank: 2, intent: out, spec: {type: real, kind: dp}, dims: [nx, ny]}
  - {name: guard_pass, rank: 0, intent: out, spec: {type: logical}}
```

## 6. 禁止事項
この部品の内部で右辺・空間演算子・境界を評価することを禁止する。`R¹` の代わりに `R⁰` を再利用することを禁止する。これ以外の段の重みや第 3 段を禁止する。

## 7. 追跡可能性
選択されたプロファイルがこの部品を用いる場合、実行プログラムは出力に `time_id=ssprk2` と `time_version`（この版）を記録する（問題 `pulse` §7）。

## 8. 試験の参照
このディレクトリの `tests.md`、`test_profile_version` `0.2.0`。
