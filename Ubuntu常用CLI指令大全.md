# Ubuntu 常用 CLI 指令大全

> 适用于 Ubuntu / Debian 系发行版，WSL、虚拟机、云服务器通用。
> 查看任何命令的详细用法：`man 命令`（英文）或 `命令 --help`（简略）。

---

## 一、基础操作

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `pwd` | 显示当前所在目录 | `pwd` |
| `cd` | 切换目录 | `cd /etc` `cd ~`（回家目录） `cd ..`（上级） `cd -`（上次目录） |
| `ls` | 列出目录内容 | `ls -la`（含隐藏文件+详细信息） `ls -lh`（人类可读大小） `ls -lS`（按大小排序） |
| `mkdir` | 创建目录 | `mkdir -p a/b/c`（递归创建多级目录） |
| `touch` | 创建空文件 / 更新时间戳 | `touch file.txt` |
| `cp` | 复制 | `cp -r 目录 目标` `cp -i 文件 目标`（覆盖前询问） |
| `mv` | 移动 / 重命名 | `mv 旧名 新名` `mv 文件 /目标路径/` |
| `rm` | 删除 | `rm 文件` `rm -rf 目录`（⚠️ 递归强制删除，慎用） |
| `ln` | 创建链接 | `ln -s 目标 链接名`（软链接，最常用） |
| `echo` | 输出文本 | `echo "hello"` `echo $PATH`（查看环境变量） |
| `cat` | 查看文件内容 | `cat file.txt` `cat -n file.txt`（带行号） |
| `file` | 查看文件类型 | `file 文件名` |
| `stat` | 查看文件详细信息 | `stat file.txt` |

**通配符**：`*`（任意多个字符）`?`（单个字符）`[abc]`（匹配 a/b/c 之一）

```bash
rm *.log          # 删除所有 .log 文件
ls file?.txt      # 匹配 file1.txt、fileA.txt 等
```

---

## 二、文件查看与搜索

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `less` | 分页查看文件（推荐替代 more） | `less 大文件.txt`，按 `q` 退出，`/关键词` 搜索，`G` 到末尾 |
| `head` | 查看前 N 行 | `head -20 file.txt`（默认 10 行） |
| `tail` | 查看后 N 行 / 实时跟踪 | `tail -20 file.txt` `tail -f /var/log/syslog`（实时日志） |
| `grep` | 搜索文本 | `grep -r "关键词" 目录/`（递归搜索） `grep -n "关键词" 文件`（带行号） `grep -v "排除词" 文件` `grep -i "忽略大小写"` |
| `find` | 按条件查找文件 | `find / -name "*.log"`（全盘找 .log） `find . -type f -size +100M`（大于100M的文件） `find . -mtime -7`（7天内修改过的） |
| `locate` | 快速查找（需先 `updatedb`） | `locate 文件名` |
| `which` | 查找命令所在路径 | `which python3` |
| `whereis` | 查找命令、源码、手册 | `whereis ls` |
| `wc` | 统计行数/字数 | `wc -l file.txt`（行数） `ls \| wc -l`（统计文件个数） |

```bash
# 实战组合：找到含 error 的日志文件
find /var/log -name "*.log" -exec grep -l "error" {} \;

# 实战组合：查看占用磁盘最大的 10 个文件
du -ah / | sort -rh | head -10
```

---

## 三、权限管理

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `sudo` | 以管理员权限执行 | `sudo apt update` |
| `su` | 切换用户 | `su -`（切换到 root） `su 用户名` |
| `chmod` | 修改文件权限 | `chmod 755 文件` `chmod +x 脚本.sh`（加执行权限） `chmod -R 777 目录`（⚠️ 所有人可读写） |
| `chown` | 修改文件所有者 | `chown -R 用户:组 目录` |
| `passwd` | 修改密码 | `passwd`（改自己的） `sudo passwd 用户名` |

**权限数字含义**：`r`(读)=4 `w`(写)=2 `x`(执行)=1，依次为用户/组/其他人。
`755` = 用户可读写执行，组和其他人可读执行。

---

## 四、用户与组管理

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `whoami` | 当前用户名 | `whoami` |
| `id` | 查看用户 ID 和所属组 | `id` |
| `who` / `w` | 查看当前登录用户 | `w` |
| `useradd` | 添加用户 | `sudo useradd -m -s /bin/bash 用户名` |
| `usermod` | 修改用户 | `sudo usermod -aG sudo 用户名`（加入 sudo 组） |
| `userdel` | 删除用户 | `sudo userdel -r 用户名`（连同家目录删除） |
| `groupadd` | 添加用户组 | `sudo groupadd 组名` |
| `groups` | 查看用户所属组 | `groups 用户名` |

---

## 五、进程管理

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `ps` | 查看进程 | `ps aux`（所有进程） `ps aux \| grep nginx` |
| `top` / `htop` | 实时查看进程和资源 | `top`（按 `q` 退出） `htop`（需安装，更直观） |
| `kill` | 结束进程 | `kill PID`（优雅结束） `kill -9 PID`（强制结束） |
| `killall` | 按名称结束进程 | `killall firefox` |
| `pkill` | 按名称匹配结束 | `pkill -f "python 脚本.py"` |
| `jobs` | 查看后台任务 | `jobs -l` |
| `bg` / `fg` | 后台/前台运行 | `fg %1`（把任务1切回前台） |
| `nohup` | 挂起后台运行（关终端不中断） | `nohup 命令 > 输出.log 2>&1 &` |
| `&` | 末尾加 & 后台运行 | `python app.py &` |
| `pgrep` | 按名称查 PID | `pgrep -f nginx` |

```bash
# 实战：找到占用 8080 端口的进程并杀掉
sudo lsof -i :8080          # 查看谁占用端口（或 ss -tlnp | grep 8080）
sudo kill -9 $(sudo lsof -t -i:8080)   # 直接杀掉
```

---

## 六、系统信息

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `uname` | 系统信息 | `uname -a`（全部） `uname -r`（内核版本） |
| `lsb_release` | 发行版信息 | `lsb_release -a` |
| `df` | 磁盘空间 | `df -h`（人类可读） |
| `du` | 目录/文件大小 | `du -sh 目录/`（总计） `du -h --max-depth=1 /` |
| `free` | 内存使用 | `free -h` |
| `uptime` | 运行时间和负载 | `uptime` |
| `lscpu` | CPU 信息 | `lscpu` |
| `lsmem` | 内存硬件信息 | `lsmem` |
| `lsblk` | 磁盘和分区 | `lsblk` |
| `lspci` | PCI 设备 | `lspci \| grep -i vga`（显卡） |
| `lsusb` | USB 设备 | `lsusb` |
| `dmidecode` | 硬件信息 | `sudo dmidecode -t memory`（内存条） |
| `hostname` | 主机名 | `hostname` `sudo hostnamectl set-hostname 新名` |
| `neofetch` | 系统信息美化显示 | `sudo apt install neofetch && neofetch` |

---

## 七、网络

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `ip` | 网络配置（现代，替代 ifconfig） | `ip addr`（查看 IP） `ip route`（路由） |
| `ifconfig` | 旧版网络配置 | `ifconfig`（可能需装 net-tools） |
| `ping` | 测试连通性 | `ping -c 4 baidu.com`（发4个包） |
| `curl` | HTTP 请求测试/下载 | `curl -I 网址`（看响应头） `curl -O 下载地址` `curl -X POST -d "a=1" 网址` |
| `wget` | 下载文件 | `wget 下载地址` `wget -c 地址`（断点续传） `wget -r`（递归下载） |
| `ssh` | 远程登录 | `ssh 用户名@服务器IP` `ssh -p 端口 用户名@IP` |
| `scp` | 远程拷贝文件 | `scp 本地文件 用户@IP:/远程路径` `scp -r 目录 用户@IP:/路径` `scp 用户@IP:/远程文件 .`（下载） |
| `rsync` | 同步文件（增量、断点） | `rsync -avz 源目录/ 用户@IP:/目标目录/` |
| `ss` | 查看端口和连接（现代） | `ss -tlnp`（监听中的 TCP 端口） |
| `netstat` | 旧版端口查看 | `netstat -tlnp`（可能需装 net-tools） |
| `lsof` | 查看文件/端口占用 | `lsof -i :端口` |
| `nc` | 网络瑞士军刀 | `nc -zv IP 端口`（测试端口是否通） |
| `traceroute` | 路由追踪 | `traceroute baidu.com` |
| `nslookup` / `dig` | DNS 查询 | `nslookup baidu.com` `dig baidu.com` |
| `ufw` | Ubuntu 防火墙 | `sudo ufw status` `sudo ufw allow 22` `sudo ufw enable` |
| `ssh-keygen` | 生成 SSH 密钥 | `ssh-keygen -t ed25519 -C "注释"` |
| `ssh-copy-id` | 免密登录 | `ssh-copy-id 用户@服务器IP` |

---

## 八、压缩与归档

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `tar` | 打包/解包（最常用） | `tar -czvf 压缩包.tar.gz 目录`（打包压缩） `tar -xzvf 压缩包.tar.gz`（解压） `tar -xzvf 包.tar.gz -C 目标目录` |
| `gzip` / `gunzip` | 单文件压缩 | `gzip 文件` `gunzip 文件.gz` |
| `zip` / `unzip` | zip 格式 | `zip -r 包.zip 目录` `unzip 包.zip -d 目标目录` |
| `7z` | 7z 格式（高压缩率） | `sudo apt install p7zip-full` `7z x 包.7z` |
| `xz` | 高压缩单文件 | `tar -cJvf 包.tar.xz 目录` `tar -xJvf 包.tar.xz` |

> 记忆技巧：tar 参数 `c`=创建 `x`=解压 `z`=gzip `j`=bzip2 `J`=xz `v`=显示过程 `f`=指定文件

---

## 九、磁盘管理

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `mount` / `umount` | 挂载/卸载 | `sudo mount /dev/sdb1 /mnt` `sudo umount /mnt` |
| `fdisk` | 分区工具 | `sudo fdisk -l`（列出所有磁盘和分区） |
| `mkfs` | 格式化 | `sudo mkfs.ext4 /dev/sdb1` |
| `fsck` | 检查和修复文件系统 | `sudo fsck /dev/sdb1`（需先卸载） |
| `dd` | 磁盘克隆/写镜像 | `sudo dd if=镜像.iso of=/dev/sdb bs=4M status=progress`（⚠️ 慎用，写错盘会毁数据） |
| `blkid` | 查看分区 UUID | `sudo blkid` |

---

## 十、软件包管理（apt / dpkg / snap）

| 命令 | 说明 |
|---|---|
| `sudo apt update` | 更新软件源索引（装软件前必做） |
| `sudo apt upgrade` | 升级所有已安装的软件 |
| `sudo apt install 包名` | 安装软件，如 `sudo apt install vim git curl` |
| `sudo apt remove 包名` | 卸载软件（保留配置） |
| `sudo apt purge 包名` | 彻底卸载（含配置文件） |
| `sudo apt autoremove` | 自动清理不再需要的依赖 |
| `sudo apt search 关键词` | 搜索软件包 |
| `apt show 包名` | 查看软件包信息 |
| `apt list --installed` | 列出已安装的包 |
| `sudo dpkg -i 包.deb` | 安装本地 .deb 包 |
| `dpkg -l` | 列出所有已安装包 |
| `sudo add-apt-repository ppa:xxx/xxx` | 添加 PPA 源 |
| `sudo snap install 包名` | 安装 snap 软件（Ubuntu 商店类） |

**换国内源（加速）**：编辑 `/etc/apt/sources.list`，替换为清华或阿里云镜像后执行 `sudo apt update`。

**常用软件一键装**：
```bash
sudo apt update
sudo apt install -y vim git curl wget htop tree unzip net-tools openssh-server
```

---

## 十一、服务管理（systemctl）

| 命令 | 说明 |
|---|---|
| `systemctl status 服务名` | 查看服务状态，如 `systemctl status ssh` |
| `sudo systemctl start 服务名` | 启动服务 |
| `sudo systemctl stop 服务名` | 停止服务 |
| `sudo systemctl restart 服务名` | 重启服务 |
| `sudo systemctl enable 服务名` | 设置开机自启 |
| `sudo systemctl disable 服务名` | 取消开机自启 |
| `sudo systemctl reload 服务名` | 重载配置（不中断服务） |
| `systemctl list-units --type=service` | 列出所有服务 |
| `journalctl -u 服务名 -f` | 实时查看服务日志 |
| `journalctl -xe` | 查看最近系统日志 |

> 旧命令 `service xxx start/stop/restart` 也可用，但 systemctl 是主流。

---

## 十二、文本处理三剑客 + 常用工具

| 命令 | 说明 | 常用示例 |
|---|---|---|
| `sort` | 排序 | `sort 文件` `sort -n`（数字） `sort -u`（去重） |
| `uniq` | 去重（配合 sort） | `sort 文件 \| uniq -c`（统计重复次数） |
| `cut` | 按列截取 | `cut -d: -f1 /etc/passwd`（按:分隔取第1列） |
| `tr` | 字符替换/删除 | `echo "ABC" \| tr 'A-Z' 'a-z'`（转小写） |
| `diff` | 比较文件差异 | `diff 文件1 文件2` |
| `tee` | 输出到屏幕并写文件 | `ls \| tee 列表.txt` |
| `xargs` | 把管道结果转成参数 | `find . -name "*.tmp" \| xargs rm` |
| `sed` | 流编辑器（查找替换） | `sed 's/旧/新/g' 文件`（替换全部） `sed -i 's/旧/新/g' 文件`（直接改文件） `sed -n '10,20p' 文件`（看10-20行） |
| `awk` | 文本分析处理 | `awk '{print $1}' 文件`（第1列） `awk -F: '{print $1, $3}' /etc/passwd`（指定分隔符） `df -h \| awk '{print $5}'`（取磁盘使用率列） |

```bash
# 实战：统计日志里出现次数最多的 IP
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -10

# 实战：批量把文件里的 http 换成 https
sed -i 's/http:/https:/g' *.conf
```

---

## 十三、终端实用技巧

| 命令/按键 | 说明 |
|---|---|
| `history` | 查看命令历史 `history \| grep 关键词` |
| `!!` | 重复上一条命令 |
| `!编号` | 执行历史中第 N 条命令 |
| `Ctrl + R` | 反向搜索历史命令（再按一次继续搜） |
| `Ctrl + C` | 中断当前命令 |
| `Ctrl + Z` | 挂起当前命令（配合 bg/fg） |
| `Ctrl + L` | 清屏（同 `clear`） |
| `Ctrl + A` / `Ctrl + E` | 光标到行首 / 行尾 |
| `Ctrl + U` | 删除光标前整行 |
| `Tab` | 自动补全命令/路径（按两次列出所有可能） |
| `alias` | 命令别名 `alias ll='ls -la'`（写入 ~/.bashrc 永久生效） |
| `watch` | 周期性执行命令 `watch -n 2 'ls -l'`（每2秒执行） |
| `date` | 显示日期时间 `date "+%Y-%m-%d %H:%M:%S"` |
| `cal` | 日历 `cal 2026` |
| `tree` | 树状显示目录结构 `tree -L 2` |
| `time` | 统计命令耗时 `time 命令` |
| `xargs` | 见上文 |
| `man` / `tldr` | 帮助手册 `tldr tar`（简洁示例，需安装 tldr） |

**重定向与管道**：
```bash
命令 > 文件       # 覆盖写入
命令 >> 文件      # 追加写入
命令 2> 文件      # 错误输出写入
命令 2>&1         # 错误合并到标准输出
命令1 | 命令2     # 管道：前一个输出作为后一个输入
命令 < 文件       # 从文件读取输入
命令1 && 命令2    # 前者成功才执行后者
命令1 || 命令2    # 前者失败才执行后者
命令1 ; 命令2     # 顺序执行，互不影响
```

**环境变量**：
```bash
export PATH=$PATH:/新路径    # 临时添加
echo 'export PATH=$PATH:/新路径' >> ~/.bashrc   # 永久添加
source ~/.bashrc             # 立即生效
env                          # 查看所有环境变量
```

---

## 十四、定时任务（cron）

```bash
crontab -e      # 编辑当前用户的定时任务
crontab -l      # 列出定时任务
```

格式：`分 时 日 月 周 命令`，例如：

```bash
0 2 * * * /home/user/backup.sh          # 每天凌晨2点执行备份
*/5 * * * * curl -s http://example.com   # 每5分钟请求一次
0 9 * * 1-5 echo "工作日9点"              # 周一到周五 9:00
@reboot /path/to/script.sh               # 开机自动执行
```

---

## 十五、系统操作

| 命令 | 说明 |
|---|---|
| `sudo reboot` | 重启 |
| `sudo shutdown -h now` | 立即关机 |
| `sudo shutdown -h +10` | 10分钟后关机 |
| `sudo shutdown -c` | 取消关机 |
| `exit` / `logout` | 退出终端 |
| `clear` | 清屏 |
| `sync` | 把缓存写入磁盘（关机前建议） |

---

## 十六、Git 常用（附）

| 命令 | 说明 |
|---|---|
| `git clone 仓库地址` | 克隆仓库 |
| `git status` | 查看状态 |
| `git add .` | 暂存所有修改 |
| `git commit -m "说明"` | 提交 |
| `git push` / `git pull` | 推送 / 拉取 |
| `git log --oneline` | 查看提交记录 |
| `git diff` | 查看未暂存的修改 |
| `git checkout -b 分支名` | 创建并切换分支 |
| `git stash` / `git stash pop` | 暂存现场 / 恢复现场 |
| `git remote -v` | 查看远程仓库 |

---

## 快速上手路径建议

1. **新手先熟练**：`cd ls pwd mkdir cp mv rm cat grep find chmod sudo`
2. **进阶必学**：`管道 | 重定向 > tar ps top systemctl apt`
3. **日志排查**：`tail -f`、`grep -r`、`journalctl`
4. **远程操作**：`ssh scp rsync`
5. **自动化**：`sed awk cron bash 脚本`

> ⚠️ 危险命令警告：`rm -rf`（尤其 `rm -rf /` 或 `rm -rf .`）、`dd` 写盘、`chmod -R 777`、`mkfs` 格式化——执行前务必确认目标路径！
