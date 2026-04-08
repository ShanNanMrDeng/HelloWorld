#!/bin/bash
DATE=$(date +%Y-%m-%d)
NAME="你的名字"
PROJECT=$(basename $(pwd))

echo "========================================"
echo "工作日报 | $DATE"
echo "项目：$PROJECT"
echo "========================================"

echo -e "\n## 一、今日完成工作"
git log --after="$DATE 00:00:00" --before="$DATE 23:59:59" --pretty=format:"- %s" | grep -v "Merge" | grep -v "merge"

echo -e "\n## 二、代码统计"
git log --after="$DATE 00:00:00" --before="$DATE 23:59:59" --pretty=format:"COMMIT" | grep -c COMMIT | while read -r count; do
    git log --after="$DATE 00:00:00" --before="$DATE 23:59:59" --shortstat | awk -v c="$count" '
        /files changed/ { files+=$1; insert+=$4; delet+=$6 }
        END {
            printf "提交次数：%d\n", c
            printf "修改文件：%d 个\n", files+0
            printf "新增代码：%d 行\n", insert+0
            printf "删除代码：%d 行\n", delet+0
        }'
done

echo -e "\n## 三、Bug 修复 & 优化"
git log --after="$DATE 00:00:00" --before="$DATE 23:59:59" --pretty=format:"%s" | grep -iE "bug|fix|修复|解决|优化|调整" | head -5 || echo "- 无"

echo -e "\n## 四、遇到问题 & 解决方案"
echo "- 请在此填写"

echo -e "\n## 五、明日计划"
echo "- 请在此填写"

echo -e "\n## 六、需协助事项"
echo "- 无"
echo ""