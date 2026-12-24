#!/usr/bin/env bash
# 用法：bash build.sh [master|phd|bachelor]（默认 master）
set -euo pipefail

degree="${1:-master}"
case "$degree" in
  master|phd|bachelor) ;;
  *)
    echo "未知学位类型：$degree。可选值：master, phd, bachelor" >&2
    exit 1
    ;;
esac

jobname="tjumain-${degree}"
tex_cmd=(
  xelatex
  -interaction=nonstopmode
  -halt-on-error
  -jobname="$jobname"
  "\\def\\thesisdegree{${degree}}\\input{tjumain}"
)

"${tex_cmd[@]}"
biber "$jobname"
"${tex_cmd[@]}"
"${tex_cmd[@]}"

echo "编译完成：${jobname}.pdf"
