###
 # @Description: 测试 shell 脚本
 # @Author: YinWQ
 # @Date: 2025-10-20 14:31:20
 # @LastEditors: YinWQ
 # @LastEditTime: 2025-10-20 14:50:11
### 

#!/bin/bash

# 定义变量
# name="YinWQ"
read -p "请输入登录系统的名称：" name
echo "Hello, $name! Welcome to the shell scripting demo."

# 输入以及输出
read -p "请输入你的年龄: " age
echo "你输入的年龄是: $age"

# 条件判断
if [ $name == "YinWQ" ]; then
    echo "你好，管理员 $name!, 你的年龄是 $age 岁。"
else
    echo "你好，访客!"
fi

# 循环示例
for i in {1..5}; do 
  echo "这是第 $i 次循环"
done

# 函数示例
function greet {
    echo "欢迎使用 shell 脚本，$1!"
}
greet $name

# 文件操作
if [ -f "myfile.txt" ]; then
    echo "File exists."
    cat myfile.txt;
else
    echo "File does not exist."
fi

