# Aeris Engine ロードマップ

- **最小エディター: 実装済み。** GameEngine のシーンモデルで Cube を配置、選択、Transform 編集、JSON 保存・再読込できる。EngineEditor の Scene プレビューは同梱する ATMERA 基本 SDK を使用し、D3D11/D3D12 を切り替えられる。EngineHub は Bloom / Module Framework の公開パッケージを選択したプロジェクト内へ取得し、ZIP とファイルを検証する。
- **ゲーム実行: 次の段階。** 保存した同じシーンをエディター外のゲームプレイヤーで読み込み、D3D11/D3D12 のどちらでも描画する。バックエンド選択をプロジェクト設定に保存する。
- **Aeris プラグイン: 次の段階。** 機能別パッケージの公開契約と実行時ロードを実装する。描画拡張は ATMERA 側に置き、Aeris プラグインから ATMERA 拡張への依存だけを許す。

Visual Studio 2022 MSBuild の Debug|x64 / Release|x64 ビルド、`Tools/Test.ps1` の両構成、D3D11/D3D12 のキューブ実画面表示を確認済み。Aeris プラグインの実行時ロードとゲームプレイヤーは未実装。

CMake は使用しない。`Aeris.sln` を Visual Studio 2022 で開いて開発する。
