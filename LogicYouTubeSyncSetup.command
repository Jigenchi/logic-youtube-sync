#!/bin/bash
# Logic YouTube Sync セットアップ
# ダブルクリックで実行されます

clear
echo "================================================"
echo "  Logic YouTube Sync セットアップ"
echo "================================================"
echo ""

# 1. BlackHole確認
echo "[1/5] BlackHoleを確認しています..."
if ls /Library/Audio/Plug-Ins/HAL/ 2>/dev/null | grep -qi blackhole; then
  echo "  BlackHoleはインストール済みです。"
  BH_OK=1
else
  echo "  BlackHoleが見つかりません。"
  echo "  公式サイトを開きます。64chをダウンロードしてインストールしてください。"
  echo "  インストールが終わったら、この画面に戻ってEnterキーを押してください。"
  open "https://existential.audio/blackhole/"
  read -p "  Enterキーで次へ進みます: "
  if ls /Library/Audio/Plug-Ins/HAL/ 2>/dev/null | grep -qi blackhole; then
    echo "  BlackHoleを確認しました。"
    BH_OK=1
  else
    echo "  まだ見つかりません。インストール後にこのセットアップを再実行してください。"
    BH_OK=0
  fi
fi
echo ""

# 2. IACドライバ確認
echo "[2/5] IACドライバを確認しています..."
if system_profiler SPMIDIDataType 2>/dev/null | grep -qi "IAC"; then
  echo "  IACドライバが有効です。"
else
  echo "  IACドライバが有効になっていない可能性があります。"
  echo "  Audio MIDI設定を開きます。ウィンドウ > MIDIスタジオを表示 から"
  echo "  IACドライバをダブルクリックし、「装置はオンラインです」にチェックを入れてください。"
  open -a "Audio MIDI Setup"
  read -p "  設定が終わったらEnterキーで次へ進みます: "
fi
echo ""

# 3. Mac出力切替の案内
echo "[3/5] Macのサウンド出力をBlackHoleに切り替えます。"
echo "  システム設定のサウンドを開きます。"
echo "  出力で「BlackHole 64ch」を選んでください。"
open "x-apple.systempreferences:com.apple.Sound-Settings.extension"
read -p "  選び終わったらEnterキーで次へ進みます: "
echo ""

# 4. Aggregate Device案内
echo "[4/5] Aggregate Deviceを作ります。"
echo "  Audio MIDI設定を開きます。"
echo "  左下の「＋」→「Aggregate Deviceを作成」を選び、"
echo "  オーディオインターフェースを先に、BlackHole 64chを後にチェックしてください。"
echo "  （この順番で Input 1-2＝マイク、Input 3-4＝YouTube になります）"
open -a "Audio MIDI Setup"
read -p "  作り終わったらEnterキーで次へ進みます: "
echo ""

# 5. 拡張機能
echo "[5/5] Chrome拡張機能を入れます。"
echo "  Chrome Web Storeのページを開きます。"
echo "  「Chromeに追加」を押してください。"
echo "  ※公開前は、ZIPを展開して拡張機能管理画面から読み込んでください。"
read -p "  Enterキーでページを開きます: "
open "https://chromewebstore.google.com/"
echo ""

echo "================================================"
echo "  セットアップ完了"
echo "================================================"
echo ""
echo "最後にLogic Proで設定してください。"
echo "  設定 > オーディオ：入力＝Aggregate Device、出力＝オーディオインターフェース"
echo "  プロジェクト設定 > 同期 > MIDI：送信先＝IACドライバ バス1、「クロック」にチェック"
echo "  YouTube用トラック：入力＝Input 3-4、Iボタンをオレンジ"
echo "  ボーカル用トラック：入力＝Input 1、Iボタンをオレンジ"
echo ""
echo "ChromeでYouTube動画を開き、拡張機能の「連動ON」を押して、"
echo "Logicでスペースキーを押すと連動します。"
echo ""
read -p "Enterキーで閉じます: "
