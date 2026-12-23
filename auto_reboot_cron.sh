
#!/bin/bash
# 设置每月1号凌晨04:40自动重启

CRON_JOB="40 4 1 * * /sbin/reboot"

echo "======================================"
echo " 检查每月1号定时重启任务"
echo "======================================"

# 检查当前用户的 crontab 是否已经存在该任务
if crontab -l 2>/dev/null | grep -Fxq "$CRON_JOB"; then
    echo "[INFO] 定时重启任务已经存在，无需重复添加。"
    echo "[INFO] 脚本退出。"
    exit 0
fi

echo "[INFO] 未发现定时任务，开始添加..."

# 添加定时任务，保留原有 crontab 内容
(crontab -l 2>/dev/null; echo "$CRON_JOB") | crontab -

if [ $? -ne 0 ]; then
    echo "[ERROR] 添加 crontab 任务失败！"
    exit 1
fi

echo "[INFO] 定时任务添加成功。"

# 启用 cron 服务
systemctl enable cron

if [ $? -ne 0 ]; then
    echo "[ERROR] cron 服务启用失败！"
    exit 1
fi

# 重启 cron 服务
systemctl restart cron

if [ $? -ne 0 ]; then
    echo "[ERROR] cron 服务重启失败！"
    exit 1
fi

# 查看 cron 服务状态
systemctl status cron --no-pager

# 显示最终定时任务
echo ""
echo "======================================"
echo " 当前 Crontab 定时任务"
echo "======================================"

crontab -l

echo ""
echo "[SUCCESS] 定时重启任务配置完成！"
