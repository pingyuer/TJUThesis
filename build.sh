#!/usr/bin/env bash
# 用法：bash build.sh [master|phd|bachelor] [academic|professional][,print]
# 示例：
#   bash build.sh                 # 硕士（学术学位） -> tjumain-master.pdf
#   bash build.sh bachelor        # 本科 -> tjumain-bachelor.pdf
#   bash build.sh master professional
#   bash build.sh master professional,print
set -euo pipefail
cd "$(dirname "$0")"

degree="${1:-master}"
options="${2:-academic}"
case "$degree" in
  master|phd|bachelor) ;;
  *)
    echo "未知学位类型：$degree。可选值：master, phd, bachelor" >&2
    exit 1
    ;;
esac

IFS=',' read -r -a option_list <<< "$options"
for opt in "${option_list[@]}"; do
  case "$opt" in
    academic|professional|print) ;;
    *)
      echo "未知选项：$opt。可选值：academic, professional, print（可用逗号组合）" >&2
      exit 1
      ;;
  esac
done

if [ "$options" = "academic" ]; then
  jobname="tjumain-${degree}"
else
  jobname="tjumain-${degree}-${options//,/-}"
fi

tex_cmd=(
  xelatex
  -interaction=nonstopmode
  -halt-on-error
  -jobname="$jobname"
  "\\def\\thesisdegree{${degree}}\\def\\thesisoptions{${options}}\\input{tjumain}"
)

"${tex_cmd[@]}"
biber "$jobname"
"${tex_cmd[@]}"
"${tex_cmd[@]}"

echo "编译完成：${jobname}.pdf"
