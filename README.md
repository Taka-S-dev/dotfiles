# dotfiles

自分の PC の設定とスクリプト。

## ahk/obsidian.ahk

AutoHotkey v2 のスクリプト。どのアプリからでも Obsidian を呼び出す。

- Ctrl+Alt+O：リンクの検索窓を開く（`obsidian://path-links-find`）
- Ctrl+Alt+N：Obsidian のノート検索（Ctrl+O）を開く

### 新しい PC で使う

1. `ahk/local.example.ini` を `ahk/local.ini` にコピーし、`vault=` に Vault の名前を書く（空なら Obsidian が選ぶ）
2. `Win+R` → `shell:startup` を開き、`ahk/obsidian.ahk` へのショートカットを置く

`local.ini` は PC ごとの値なので Git に入れない。
