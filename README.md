# Shell
一键全自动DD系统
```
安装运行库
#Debian/Ubuntu:
apt-get install -y xz-utils openssl gawk file

#RedHat/CentOS:
yum install -y xz openssl gawk file wget curl
如果出现错误，运行以下代码

#Debian/Ubuntu:
apt-get update -y

#RedHat/CentOS:
yum update -y

默认密码为:MoeClub.org
Debian 10一键脚本

BBR一键安装
wget -N "https://github.000060000.xyz/tcp.sh" && chmod +x tcp.sh && ./tcp.sh
```



示例:
```
bash <(wget --no-check-certificate -qO- 'https://raw.githubusercontent.com/MoeClub/Note/master/InstallNET.sh') -d 10 -v 64 -p "自定义root密码"
```

```
开机改密：
echo root:KMN4zuPxwCPc248o91 |sudo chpasswd root
sudo sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/g' /etc/ssh/sshd_config;
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/g' /etc/ssh/sshd_config;
sudo reboot
```
