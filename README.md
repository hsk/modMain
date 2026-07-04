# gitとmakeをパッケージシステムとして使う例

まず、modMain/src/modA/modA.hpp を作っておき、modMain/src/modA を github/hsk/modA のリポジトリにしておきます。
同様にmodMain/src/modB/modB.hpp を作っておき、modMain/src/modB を github/hsk/modB のリポジトリにしておきます。

cargo.toml なイメージで modMain/.gitmodules に以下のように書きます。

```ini
# .gitmodules
[submodule "src/modA"]
path = src/modA
url = https://github.com/hsk/modA
[submodule "src/modB"]
path = src/modB
url = https://github.com/hsk/modB
```

シェルから以下のようにしても.gitmodulesを作ることができます。

```bash
git submodule add https://github.com/hsk/modA src/modA
git submodule add https://github.com/hsk/modB src/modB
```

Makefile に以下のように書いておきます:

```bash
ini src/modA/modA.hpp src/modB/modB.hpp:
	git submodule init
	git submodule update
```

これでサブモジュールの読み込みは以下のように`make ini`するだけで読み込めます。

```bash
make ini
```

`src/main.cpp` からは `#include "modA/modA.hpp"` `#include "modB/modB.hpp"` として読み込みコンパイルします。

このような構造にすれば、Rust の cargo のようなお手軽さでサブモジュールを扱えます。

ビルドするには

```bash
make
```

実行するには

```bash
make run
```

とします。

依存関係をうまく構成すると、サブモジュールがない場合に自動的にサブモジュールの初期化もしてくれるようにできるので、

```bash
make run
```

だけ実行すれば、勝手にサブモジュールを読み込んでビルドして実行ということもできます。

サブモジュールのアップデートをするには

```bash
make update
```

とメインモジュール側で行います。
