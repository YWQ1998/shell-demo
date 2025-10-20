###
 # @Description: 读取文件夹内容并压缩打包
 # @Author: YinWQ
 # @Date: 2025-10-20 14:54:33
 # @LastEditors: YinWQ
 # @LastEditTime: 2025-10-20 15:55:58
### 

#!/bin/bash
# 检查是否输入了文件夹名称
if [ $# -eq 0 ]; then
    echo "错误: 请指定要压缩的文件夹名称（如: $0 foldername）"
    exit 1
fi

# 获取脚本所在目录
script_dir=$(cd "$(dirname "$0")" && pwd)
target_folder="$script_dir/$1"

echo "读取的文件夹地址是: $target_folder"
# 遍历所有子文件夹
for item in "$target_folder"/*; do
    if [ -e "$item" ]; then
        # 创建压缩文件
        item_name=$(basename "$item")
        output_file="$target_folder/${item_name}.tar.gz"
        output_file_yellow="$target_folder/${item_name}-yellow.tar.gz"
        tar -czf "$output_file" -C "$target_folder" "$item_name"
        tar -czf "$output_file_yellow" -C "$target_folder" "$item_name"
        echo "$item_name 打包完成"
    fi
done

