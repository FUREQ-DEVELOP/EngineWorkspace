# Aeris Engine — 最初の実装

## 製品境界

| 領域 | 所有する機能 | 依存先 |
| --- | --- | --- |
| ATMERA (RenderingWorkspace / RenderingLibrary) | 描画 ABI、D3D11/D3D12、Bloom など描画拡張 | Aeris に依存しない |
| GameEngine | シーン、ゲームオブジェクト、Transform、ゲーム機能拡張の公開契約 | ATMERA の基本描画 SDK を製品内に含めるが、シーンモデル自体は描画に依存しない |
| EngineEditor | Hierarchy / Scene / Inspector / Project UI、ATMERA を使ったプレビュー | GameEngine、ATMERA |
| EngineHub | プロジェクトごとの追加パッケージ取得と検証 | GameEngine、ATMERA の公開リリース |

ATMERA の基本描画機能は初回起動から Scene プレビューで利用できる。ゲームプレイヤーでの利用は次の段階。パッケージマネージャーで後から導入するのは Bloom などの ATMERA 描画拡張と Aeris の追加機能。Aeris の機能は ATMERA の機能に依存してよいが、ATMERA から Aeris への依存は禁止する。描画プラグインを Aeris のリポジトリに実装しない。

## 最初の到達点

1. Visual Studio 2022 で `Aeris.sln` を開き、Release|x64 でビルド・起動できる。
2. 起動時に基本的な Hierarchy / Scene / Inspector / Project 領域が表示される。Unity の操作構成を参考にし、見た目を複製しない。
3. Cube をシーンに追加し、Hierarchy から選択し、Transform を編集し、シーンをプロジェクト内に保存・再読込できる。
4. Scene プレビューは同梱の ATMERA D3D11 でキューブを描画する。エディターが描画 API の利用者となり、GameEngine に描画コードを置かない。
5. パッケージマネージャーは必要な追加パッケージを選択したプロジェクト内へ取得する。ZIP と内容を検証し、別プロジェクトへ共有しない。

## 配布と制約

エディター配布時は検証済みの ATMERA 基本 SDK とそのライセンスを同梱する。ビルド用スクリプトが RenderingLibrary の公開 Preview を取得する。基本描画はインストール時から存在し、追加 Bloom 等のみ任意導入とする。現在の ATMERA / Aeris のライセンスに従う。CMake は使わない。
