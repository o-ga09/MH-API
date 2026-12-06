# MH-API (モンスターハンター API)

APIのエンドポイントは、こちら
https://api.mh-api.com/v1

[![lint and test](https://github.com/o-ga09/MH-API/actions/workflows/lint_and_test.yml/badge.svg)](https://github.com/o-ga09/MH-API/actions/workflows/lint_and_test.yml)

English version is [here](./README_EN.md)

MH-API は、モンスターハンターシリーズに関する攻略情報等を提供するオープンソースのプロジェクトです。このプロジェクトでは、モンスターハンターシリーズのプレイヤーがゲームの攻略情報等にアクセスし、二次創作やツール等の制作を簡単にできるようにするための API を開発しています。

## はじめに

この README.md は、MH-API プロジェクトのガイドラインと使い方について説明します。以下のガイドラインに従ってプロジェクトに参加していただくことを歓迎します。

本プロジェクトにおける行動規範は[こちら](./CODE_OF_CONDUCT_JA.md)

## Getting Started

MH-API プロジェクトに参加するためには、以下の手順に従ってください。

### 事前準備

- コントリビュートガイドを確認する。[コントリビュートガイドはこちら](./CONTRIBUTING_JA.md)

### 環境構築

1. リポジトリのディレクトリに移動

   ```bash
   cd MH-API
   ```

2. エディタでディレクトリを開く
3. 新規ブランチを作成する

   ```bash
       git checkout -b "[new branch]"
   ```

4. 動作確認する

   ```bash
        # dockerを立ち上げる
        make compose-start

        # DBをマイグレーションする
        make migrate-up

        # Seedデータを入れる
        make seed

        # {"message": "ok"}とレスポンスが返ること
        curl http://localhost:8080/v1/health
   ```

5. テストを実行する

   ```bash
       # 全てのテストがokとなること
       make test
   ```

## コミュニティとコミュニケーション

本コミュニティでは[こちら](./CODE_OF_CONDUCT_JA.md)の行動規範に従ってください。

MH-API プロジェクトに参加するには、以下のコミュニケーションチャンネルを利用できます。

- Slack チャンネル: [slack.mhapi.org](https://mh-api.slack.com) に参加して、他のコントリビューターやメンバーと交流しましょう。

- Issue トラッカー: [MH-API Issue トラッカー](https://github.com/o-ga09/MH-API/issues) を使用して、バグ報告や新しい機能の提案を行ってください。

## ライセンス

MH-API プロジェクトは、[MIT ライセンス](https://opensource.org/licenses/MIT)のもとで公開されています。詳細なライセンス情報については、プロジェクト内の LICENSE ファイルをご確認ください。

## 貢献ガイドライン

MH-API プロジェクトへの貢献に関するガイドラインについては、[CONTRIBUTING.md](./CONTRIBUTING_JA.md)を参照してください。プロジェクトにコードやドキュメントの貢献をする前に、ガイドラインをお読みください。

## リリース管理

本プロジェクトでは [tagpr](https://github.com/Songmu/tagpr) を使用してリリースを自動化しています。PR をマージするだけでタグ付けと GitHub Releases が自動作成されます。

詳細は [リリース管理ガイド](./doc/RELEASE.md) を参照してください。

## サポート

MH-API プロジェクトに関するサポートが必要な場合は、[mhapiadm@gmail.com](mailto:mhapiadm@gmail.com)までお問い合わせください。

## API Spec

[API doc](https://o-ga09.github.io/MH-API/spec.html)

## MonHun AI Agent 🤖

**NEW!** ADK Go（Agent Development Kit for Go）を使用したモンスターハンター攻略情報専用のAIエージェントを提供しています。

### 特徴

- Gemini APIを使用した自然言語での対話
- モンスター、武器、アイテム、スキル情報へのアクセス
- RESTful APIとして利用可能
- Cloud Run対応

詳細は [AGENT.md](./doc/AGENT.md) を参照してください。

### クイックスタート

```bash
# 環境変数を設定
export GEMINI_API_KEY=your_api_key_here
export DATABASE_URL=mh-api:P@ssw0rd@tcp(127.0.0.1:3306)/mh-api?charset=utf8&parseTime=True&loc=Local

# エージェントを起動
make run-agent
```

## 謝辞

このプロジェクトは、オープンソースコミュニティの貢献者や MH-API ユーザーのご協力によって成り立っています。多くの人々に感謝の意を表します。

<!-- プロジェクトの詳細や最新情報については、[MH-API公式ウェブサイト](https://mhapi.org)をご覧ください。 -->

このプロジェクトは、株式会社カプコンの商標および登録商標であるモンスターハンターシリーズ ™ を利用しています。モンスターハンターシリーズ ™ は株式会社カプコンの知的財産です。ここにカプコン様へ感謝の意を表します。

なお、このプロジェクトは非公式のものであり、株式会社カプコンとは関係ありません。

### データの出典

モンスターハンターワイルズのデータの一部（スキル、アイテム、防具、武器など）は、[MHDB Wilds](https://docs.wilds.mhdb.io) プロジェクトが公開している [LartTyler/mhdb-wilds-data](https://github.com/LartTyler/mhdb-wilds-data)（GPL-3.0）の抽出結果を参照して登録しています。作者の LartTyler 氏および MHDB Wilds の貢献者の皆様に感謝いたします。

これらのデータの著作権は株式会社カプコンに帰属します。このリポジトリには、出典データ（JSON）そのものを含めていません。

**Happy coding!**

### References

<https://opensource.guide/ja/starting-a-project/>

this project has started from 2023/5/21
