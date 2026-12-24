# 003-new-cluster-fix LOG

- [2026-12-09][claude-code:ops] 需求 003-new-cluster-fix 占位登记：用户反馈两台新机器双节点 MinIO 集群「互相访问不到对方」，docker-compose.yml 在 /opt/minio-cluster；用户确认替换旧集群
- [2026-12-09][claude-code:ops] 拓扑确认：A(103.236.89.43,内网172.16.0.136) 跑 minio-1:9100/minio-2:9200；B(103.236.89.98,内网172.16.0.125) 跑 minio-3:9300/minio-4:9400；4 节点 8 盘 erasure，compose 与 extra_hosts（内网IP）两侧一致
- [2026-12-09][claude-code:ops] 日志表现：A 报 dial 172.16.0.125:9300 connection refused，B 报 dial 172.16.0.136:9100 connection refused，均 drive not found 等待中
- [2026-12-09][claude-code:ops] 排除本机防火墙：两机 ufw inactive、iptables INPUT ACCEPT、MinIO 端口均 0.0.0.0 监听正常
- [2026-12-09][claude-code:ops] 【根因定位】内网链路本身正常（ping 0 丢包、ARP REACHABLE、22 端口互通），但两机内网访问对方 MinIO 端口 9100-9401 全部 connection refused（含 B 机 80/443/3000 等非 MinIO 端口也 refused）；B 机 tcpdump 证实 A 的 SYN 包从未到达 B 网卡 → 拒绝发生在中间网络设备（云安全组/IDC防火墙按端口白名单 REJECT，仅放行 22）
- [2026-12-09][claude-code:ops] 公网端口放行不对称佐证：A 公网 9200 OPEN/9100 FAIL，B 公网 9300 OPEN/9400 FAIL → 确认是外部防火墙白名单只放行了个别端口
- [2026-12-09][claude-code:ops] 结论与方案：需在云控制台/防火墙管理面放行两机 9100-9401（及控制台端口 9101/9201/9301/9401），等待用户操作控制台
- [2026-12-09][claude-code:ops] 用户已自行调整：A 机拓扑改「本机解析内网 IP + 对端解析公网 IP」，A 机端口改为 9110/9120（minio-1/minio-2），B 机保持 9300/9400（minio-3/minio-4）；集群经公网互访组建成功，两机均 All MinIO sub-systems initialized
- [2026-12-09][claude-code:ops] 【局域网判定】证据链齐：①两机内网同一网段 172.16.0.0/12、网关同为 172.16.0.1；②ping 内网 0 丢包 RTT 0.3ms，ARP 二层直连可达；③A→B 公网 IP ping 也仅 0.379ms（同机房 hairpin，公网实际也走内网）；④两机 MAC 前缀一致 66:e2:86:00（同一虚拟化平台）；⑤网关 MAC 00:52:56（VMware 类）。→ 两机确为同一局域网
- [2026-12-09][claude-code:ops] 内网 MinIO 端口仍 REJECT：tcpdump 证实 SYN 未达对端网卡，中间防火墙只放行 22；用户希望内网组集群，需放行内网方向 9100-9401 后切回内网拓扑（待用户决策）
- [2026-12-09][claude-code:ops] 用户确认无法放行内网端口（仅能 NAT 公网映射）→ 维持公网拓扑为最终方案
- [2026-12-09][claude-code:ops] 验证通过：双向读写一致性（A 写 B 读 / B 写 A 读均成功，内容一致）；健康检查 ready 200；集群 All sub-systems initialized。测试 bucket 已清理
- [2026-12-09][claude-code:ops] 003-new-cluster-fix 置 REVIEW，等待用户 Code Review
- [2026-12-09][claude-code:ops] 用户确认结果；003 置 DONE；沉淀经验 knowledge/lessons/net-lan-and-firewall-port-diagnosis.md（判断局域网 + 中间防火墙拦端口定位方法）
