# EngineWorkspace

Aeris Engine の統合開発環境です。ATMERA を基本描画として内包し、ゲーム機能と描画機能の責務を分けます。

## Visual Studio 2022

`Aeris.sln` を開き、`Release|x64` または `Debug|x64` でビルドします。起動プロファイル `Aeris Editor` でエディターを起動します。ビルド時に EngineEditor が RenderingLibrary の ATMERA 基本 SDK v0.1.4 を検証して取り込みます。初回のビルドには GitHub CLI とネットワーク接続が必要です。以降は検証済みのローカルキャッシュを使います。`Tools/Test.ps1 -Configuration Release` でシーンと追加パッケージの検証を実行できます。

Scene で `Add Cube` を押すと ATMERA D3D11/D3D12 のどちらでもキューブをプレビューできます。`Save Scene` は選択したプロジェクトの `Scenes/Main.scene.json` に保存します。Package Manager の追加機能はプロジェクトごとの `Packages/` に導入します。現在の実装と次の段階は [ロードマップ](Docs/ROADMAP.md) を参照してください。

## リポジトリ構成

| Path | Repository | 責務 |
| --- | --- | --- |
| Runtime/GameEngine | GameEngine | シーンとゲーム機能 |
| Editor | EngineEditor | Unity を参考にした編集 UI と ATMERA プレビュー |
| Hub | EngineHub | プロジェクト単位のパッケージ管理 |
| Tools/DevelopmentTools | DevelopmentTools | 共通開発ツール |

ATMERA の描画プラグインは RenderingWorkspace で開発し RenderingLibrary から配布します。Aeris は ATMERA に依存できますが、ATMERA は Aeris に依存しません。ビルド構成と製品境界は [最初の実装](Docs/AERIS_MVP.md) に記載しています。
