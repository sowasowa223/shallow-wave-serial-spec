# periodic

`spec_kind=component` · `spec_version=0.1.0`

内部添字は i=0…Nx−1、j=0…Ny−1。隣接値 q(i,j) は q(modulo(i,Nx),modulo(j,Ny)) を参照する。明示的なハロー配列を使う場合は、右辺の段ごと、および更新後の渦度診断前にその状態から1層を充填する。
