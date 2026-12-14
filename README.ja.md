# 逐次2次元浅水波モデルの仕様

[日本語](README.ja.md) · [English](README.md)

平坦な底面上の周期領域で、水位擾乱と水平速度を1プロセスで時間発展させるFortranモデルの仕様。全格子を1プロセス・1スレッドで扱う。基準解法は既存の浅水波モデルの中心差分と前進Euler法を引き継ぐ。

| 読む順番 | 決めること |
|---|---|
| [pulse](spec/problem/shallow_water/pulse/controlled_spec.ja.md) | 実験条件、初期値、NetCDFの出力 |
| [centered2_euler](spec/profile/dynamics/shallow_water/centered2_euler/controlled_spec.ja.md) · [centered2_ssprk2](spec/profile/dynamics/shallow_water/centered2_ssprk2/controlled_spec.ja.md) · [upwind1_euler](spec/profile/dynamics/shallow_water/upwind1_euler/controlled_spec.ja.md) | 実験で選択する数値解法の組み合わせ |
| [primitive_rhs](spec/component/dynamics/shallow_water/primitive_rhs/controlled_spec.ja.md) · [periodic](spec/component/dynamics/shallow_water/periodic/controlled_spec.ja.md) · [centered2](spec/component/dynamics/shallow_water/centered2/controlled_spec.ja.md) · [upwind1](spec/component/dynamics/shallow_water/upwind1/controlled_spec.ja.md) · [euler](spec/component/dynamics/shallow_water/euler/controlled_spec.ja.md) · [ssprk2](spec/component/dynamics/shallow_water/ssprk2/controlled_spec.ja.md) | 物理方程式、境界、各差分・時間積分の入出力と式 |
| [acceptance](spec/targets/serial/acceptance.ja.md) | 実装後に満たすべき試験 |

実験の [deps.yaml](spec/problem/shallow_water/pulse/deps.yaml)でプロファイルを明示する。各プロファイルの deps.yaml は部品のIDと版を固定する。日英は同一仕様の対訳であり、識別子・数式・設定ファイルを共有する。

拡張するには、共通インターフェースを満たす部品を追加し、その部品を使うプロファイルを登録する。実験側はプロファイルIDだけを変更する。部品の数式を変更する場合は版も更新する。 [仕様カタログ](spec/registry/spec_catalog.yaml)

構成の参考 [spec2science](https://github.com/seiya/spec2science/tree/main/sample/spec/profile/dynamics/shallow_water). この仕様集のYAMLは独自の簡易形式。
