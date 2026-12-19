# dotfiles

自分の PC の設定とスクリプト。

## ahk/obsidian.ahk

AutoHotkey v2 のスクリプト。どのアプリからでも Obsidian を呼び出す。

- Ctrl+Alt+O：リンクの検索窓を開く（`obsidian://path-links-find`）。Obsidian が起動していなければ起動する
- Ctrl+Alt+N：Obsidian のノート検索（Ctrl+O）を開く。Obsidian が起動していなければ何もしない

### 新しい PC で使う

1. `ahk/local.example.ini` を `ahk/local.ini` にコピーし、`vault=` に Vault の名前を書く（空なら Obsidian が選ぶ）
2. 起動のしかたを下の 2 つから選ぶ

`local.ini` は PC ごとの値なので Git に入れない。この PC での実際の場所や決まりは `SETUP.local.md` などの `*.local.md` に書く（これも Git に入れない）。

#### 単体で起動する

`Win+R` → `shell:startup` を開き、`ahk/obsidian.ahk` へのショートカットを置く。

#### 普段使っているメインのスクリプトから読み込む

タスクトレイのアイコンを 1 つにしたいとき。メインのスクリプトが Git で管理されていても、この設定はコミットしない。

1. メインのスクリプトのフォルダに、Git の対象外のフォルダ `local\` を作る（`.gitignore` で外れているか確かめる）
2. `local\local.ahk` を作り、この PC の dotfiles の場所を書く

   ```ahk
   #Include "C:\path\to\dotfiles\ahk\obsidian.ahk"
   ```

3. メインのスクリプトの末尾に 1 行足す。`*i` は、ファイルがなければ黙って飛ばす指定。`*i` のときはパスを引用符で囲まない（囲むとファイルが見つからず、黙って飛ばされる）

   ```ahk
   #Include *i local\local.ahk
   ```

4. 足した 1 行を Git に見せないようにする

   ```bash
   git update-index --skip-worktree Main.ahk
   ```

5. `shell:startup` には、メインのスクリプトだけを置く（obsidian.ahk を別に置くと、同じホットキーが二重になる）

メインのスクリプトのリポジトリで `git pull` が Main.ahk のせいで止まったときは、印を外して退避してから取り込み、戻してから印を付け直す。

```bash
git update-index --no-skip-worktree Main.ahk
git stash
git pull
git stash pop
git update-index --skip-worktree Main.ahk
```
