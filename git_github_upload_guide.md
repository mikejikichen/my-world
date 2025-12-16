# Git与GitHub文档上传详细指南

## 1. Git简介

Git是一个分布式版本控制系统，用于跟踪文件的变化。GitHub是基于Git的代码托管平台，用于存储和分享代码。

## 2. 安装Git

### Windows系统
1. 访问[Git官网](https://git-scm.com/)
2. 下载最新版本的Git for Windows
3. 运行安装程序，按照默认设置完成安装

### 验证安装
```bash
git --version
```

## 3. 配置Git

### 设置用户名和邮箱
```bash
git config --global user.name "你的用户名"
git config --global user.email "你的邮箱"
```

### 查看配置
```bash
git config --global --list
```

## 4. 创建本地Git仓库

### 在现有目录初始化Git仓库
```bash
cd 你的项目目录
git init
```

## 5. 添加和提交文件

### 查看文件状态
```bash
git status
```

### 添加文件到暂存区
```bash
git add 文件名       # 添加单个文件
git add .          # 添加所有文件
```

### 提交文件到本地仓库
```bash
git commit -m "提交信息"
```

## 6. 创建GitHub仓库

1. 登录[GitHub](https://github.com/)
2. 点击右上角的"+"号，选择"New repository"
3. 输入仓库名称和描述
4. 选择仓库类型（公开/私有）
5. 点击"Create repository"

## 7. 连接远程仓库

### 添加远程仓库
```bash
git remote add origin https://github.com/你的用户名/你的仓库名.git
```

### 查看远程仓库
```bash
git remote -v
```

## 8. 推送代码到GitHub

### 推送到远程仓库
```bash
git push -u origin master  # Git 2.28之前的版本
git push -u origin main    # Git 2.28及之后的版本
```

### 查看分支
```bash
git branch
```

## 9. 常见问题解决

### 推送失败：src refspec main does not match any
```bash
git branch -M master main  # 将master分支重命名为main
git push -u origin main
```

### 身份验证问题
GitHub现在使用个人访问令牌（Personal Access Token）进行身份验证，而不是密码。

1. 登录GitHub
2. 点击右上角头像 → Settings → Developer settings → Personal access tokens → Generate new token
3. 设置令牌权限，至少需要repo权限
4. 保存令牌，在推送时使用令牌作为密码

## 10. 后续操作

### 拉取最新代码
```bash
git pull origin main
```

### 查看提交历史
```bash
git log
```

### 创建新分支
```bash
git checkout -b 新分支名
```

## 11. 总结

通过以上步骤，你可以：
1. 安装并配置Git
2. 创建本地Git仓库
3. 添加和提交文件
4. 连接GitHub远程仓库
5. 推送代码到GitHub

现在你可以开始使用Git和GitHub管理你的项目文件了！