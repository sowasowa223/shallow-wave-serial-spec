# はじめての人向け：仕様から2次元浅水波モデルを作って実行するまで（Linux CLI 版）

このリポジトリには、2次元浅水波モデルの**仕様書だけ**が入っています（Fortran のコードは入っていません）。この手順では、Linux のターミナルで Claude Code（CLI）に仕様書からモデルを作らせ、そのまま手元でビルド・実行して結果を見るところまでを説明します。

前提：次のものが使える Linux 環境（ターミナル）があること。

| もの | 確認コマンド |
|---|---|
| gfortran | `gfortran --version` |
| NetCDF-Fortran | `nf-config --version` |
| make, git | `make --version`, `git --version` |
| Python 3（numpy, pyyaml, xarray, netCDF4, matplotlib） | `python3 -c "import numpy, yaml, xarray, netCDF4, matplotlib"` |
| Claude Code（CLI） | `claude --version` |

Claude Code が入っていない場合は、公式の手順（https://docs.claude.com/en/docs/claude-code ）でインストールしてください。

## 全体の流れ

```text
① リポジトリを自分の GitHub にコピー（fork）して、手元に clone
      ↓
② 手元で Claude Code を起動し、仕様書からモデルを作らせる（コード作成・ビルド・試験）
      ↓
③ 結果を確認して、自分で commit・push（CI が自動で検査）
      ↓
④ ./pulse で実行し、結果（OUTPUT.nc）を図にする
```

## 1. リポジトリを用意する

1. ブラウザで https://github.com/sowasowa223/shallow-wave-serial-spec を開き、右上の **Fork** → **Create fork** を押す。`あなたのユーザー名/shallow-wave-serial-spec` ができる。
2. 手元に clone して、作業用ブランチを作る。

```bash
git clone https://github.com/あなたのユーザー名/shallow-wave-serial-spec.git
```

```bash
cd shallow-wave-serial-spec
```

```bash
git checkout -b implementation
```

3. 仕様が壊れていないことを確認する（`0 error(s)` と出れば OK）。

```bash
python3 -I tools/check_specs.py
```

## 2. Claude Code にモデルを作らせる

リポジトリのフォルダで Claude Code を起動します。

```bash
claude
```

起動したら、次のように依頼します。

```text
IMPLEMENTATION_PROMPT.ja.md に従って実装してください。
終わったら、ビルドと実行のコマンド、試験結果、期待値との最大誤差を報告してください。
```

Claude は次のことを行います。

- `CLAUDE.md`（自動で読み込まれる）と仕様書（`spec/`）を読む
- Fortran のコード（`src/`）、試験コード（`tests/`）、`Makefile` を作る
- `make all` でビルドし（中で gfortran が使われる）、`make test` で全試験を実行して、期待値（`spec/problem/shallow_water/pulse/golden/`）と比べる

途中で、Claude がファイルの作成やコマンドの実行の許可を求めてきます。内容を見て許可してください。

**Claude が「仕様のここが決まっていない」と報告してきた場合**：仕様の穴です。実装側で済ませず、どうするかを決めて「仕様を〜のように直して、版を上げてから実装し直して」と指示してください（`CLAUDE.md` の取り決め）。

## 3. 確認して GitHub に保存する

1. Claude の報告（全試験の合否、期待値との最大誤差、実行できなかった項目）を読む。
2. 自分でも試験を実行して確認する。

```bash
make all && make test
```

3. commit して push する（Claude に「commit して push して」と頼んでもよい）。

```bash
git add -A
```

```bash
git commit -m "Implement serial shallow-wave model from spec"
```

```bash
git push -u origin implementation
```

4. GitHub でプルリクエストを作り、CI（自動検査）がすべて緑の ✓ になったら `main` にマージする。
   - CI は push のたびに GitHub が自動で実行する検査です。まっさらな環境でビルドと全試験をやり直します。リポジトリを書き換えることはありません。
   - 赤の ✗ のときは、Claude に「GitHub の CI が失敗した。原因を調べて直して」と頼む。

## 4. 実行する

```bash
./pulse
```

- 引数なしで、基準実験（42×42 格子、600 ステップ、Δt = 1200 s）が実行されます。`./pulse spec/problem/shallow_water/pulse/pulse.nml` と同じです。
- 結果は `OUTPUT.nc`（NetCDF）に、1 ステップごとに書き出されます。
- 逐次版なので、`mpirun` は使いません。

※ 細かいビルド・実行方法は、Claude が実装時に README に書いた手順を優先してください。

## 5. 結果を図にする

```bash
python3 -c "import xarray as xr, matplotlib.pyplot as plt; d=xr.open_dataset('OUTPUT.nc'); d.h.isel(time=-1).plot(); plt.savefig('h_last.png')"
```

`h_last.png` に最後の時刻の水位偏差 `h` が描かれます。`OUTPUT.nc` には `h`（水位偏差 m）、`u`・`v`（速度 m/s）、`s`（相対渦度 1/s）が入っています。中身の一覧は `ncdump -h OUTPUT.nc` で確認できます。

## 6. 条件を変えて実行する

設定ファイル（namelist）を作り、変えたい項目だけ書きます。書かなかった項目は既定値になります。

```bash
cat > fine.nml <<'EOF'
&pulse_config
  nx = 84
  ny = 84
  dx = 50000.0
  dy = 50000.0
  output_path = 'fine.nc'
/
EOF
```

```bash
./pulse fine.nml
```

主な項目（全項目と制約は `spec/problem/shallow_water/pulse/controlled_spec.md` §5）：

| 項目 | 意味 | 既定値 |
|---|---|---|
| `profile_id` | 計算方法（`centered2_euler` など） | `'centered2_euler'` |
| `nx`, `ny` | 格子点数（3 以上） | 42, 42 |
| `dx`, `dy` | 格子間隔 [m] | 100000.0 |
| `dt`, `nsteps` | 時間刻み [s]、ステップ数 | 1200.0, 600 |
| `x_c`, `y_c`, `radius`, `amplitude` | 初期の山の中心 [m]、半径 [m]、高さ [m] | 2000000.0, 2000000.0, 400000.0, 0.1 |
| `output_path` | 出力ファイル名 | `'OUTPUT.nc'` |

条件がおかしいときは、計算を始める前に `pulse: error: <理由>` と表示して止まります（例：`invalid_parameter`、`profile_not_implemented`）。

## 7. 困ったとき

| 症状 | 対処 |
|---|---|
| `make all` で `netcdf.mod` が見つからない | `nf-config --fflags` と `nf-config --flibs` が正しく出るか確認し、Claude に出力を見せて `Makefile` を直させる |
| `./pulse` で共有ライブラリが見つからない | `nf-config --flibs` が示すディレクトリを `LD_LIBRARY_PATH` に加える |
| `git push` で認証エラー | GitHub の Personal Access Token、または SSH 鍵を設定する |
| CI が赤 ✗ | Actions タブで失敗した行を確認し、Claude に貼って直させる |
| `profile_not_implemented` | そのプロファイルはまだ実装されていない。Claude に追加実装を頼む |

## 8. 仕様を変えたい・機能を追加したいとき

コードを直接直すのではなく、まず仕様を直します（仕様駆動）。

1. Claude に「仕様の〜を〜に変えて、版を上げ、期待値を作り直して」と頼む（`CLAUDE.md` の手順で、英語版・日本語版・期待値・チェックがそろって更新されます）。
2. 仕様の変更を commit したあと、「新しい仕様に合わせて実装を直して」と頼む。

仕様の読み方は `README.ja.md` と `spec/CONVENTIONS.ja.md` を参照してください。
