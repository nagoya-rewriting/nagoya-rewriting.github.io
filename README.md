# www.nagoya.rewriting.jp 編集ガイド

名古屋大学 酒井研・西田研の Web サイト <https://www.nagoya.rewriting.jp/> のソースです。

## 仕組み

- `public/` の中身がそのままサイトになります（例: `public/index.html` → `https://www.nagoya.rewriting.jp/`）。
- `main` ブランチにコミットすると、GitHub Actions が自動で公開します。反映まで 1〜2 分です。
- 静的な HTML・画像・PDF だけで動いています。PHP・SSI・`.htaccess` は動きません（Jekyll も通しません）。

## ファイルと URL の対応

- 日本語版は `X.html`、英語版は `X-en.html` です（例: `staff.html` と `staff-en.html`）。片方を直したら、もう片方も確認してください。
- 画像などはサイトのルートからの絶対パス（例: `/img/back.gif`）で書いて構いません。

## 編集のしかた

### 小さな修正: GitHub の画面で

1. <https://github.com/nagoya-rewriting/nagoya-rewriting.github.io> で `public/` 以下の目的のファイルを開く
2. 右上の鉛筆アイコン（Edit this file）で編集する
3. 「Commit changes...」で `main` に直接コミットする

### まとまった修正: 手元で

```sh
git clone git@github.com:nagoya-rewriting/nagoya-rewriting.github.io.git
cd nagoya-rewriting.github.io
python3 -m http.server -d public 8000    # http://localhost:8000/ で表示を確認できる
# public/ 以下を編集して確認したら
git add -A
git commit -m "変更内容"
git push
```

## 反映の確認

- リポジトリの **Actions** タブで「Deploy to GitHub Pages」が緑になれば公開されています。
- 古い表示のままなら、ブラウザで再読み込みしてください（キャッシュ）。

## 注意

- **このリポジトリは公開（Public）です。** コミットしたものは履歴ごと誰でも見られ、後で消しても履歴に残ります。
  成績・個人情報・未公開の原稿・パスワードなどは置かないでください。
- 1 ファイル 100 MB まで、サイト全体で 1 GB までです（2026-12 時点で約 190 MB）。動画や大きなデータは別の場所に置いてリンクしてください。
- 文字コードは UTF-8 で保存してください。
- ページ末尾の「last modified」は自動では変わりません。必要なら手で直してください。
- `CNAME` ファイルは置かないでください（独自ドメインはリポジトリの Settings → Pages で設定しています）。
- 旧サーバー（`www.trs.css.i.nagoya-u.ac.jp`）へのリンクは、旧サーバーの廃止で切れます。新しくは書かないでください。

## よくある作業

| 作業 | ファイル |
|---|---|
| 構成員の追加・削除 | `public/person/index.html` と `public/person/index-en.html` |
| 卒業生の追加 | `public/person/obindex.html`（卒業年度の見出し `<h2>` を先頭側に足し、その下に名前を書く） |
| トップページ・スタッフ・アクセス | `public/index.html`・`staff.html`・`access.html`（と各 `-en.html`） |

`public/event/`（研究会・ワークショップ）は過去の記録として凍結しているので、内容は直しません。

## 困ったとき

- 間違えてコミットしたら、GitHub のファイルの History から前の版を確認し、`git revert` などで戻してください。
- 編集の権限やリポジトリの設定は、Organization `nagoya-rewriting` の Owner に相談してください。
