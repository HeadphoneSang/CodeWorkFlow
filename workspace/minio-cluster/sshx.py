"""SSH password exec helper using paramiko. Usage: python sshx.py <host> <port> <user> <pass> <'cmd'>"""
import sys, io, paramiko
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8', errors='replace')
host, port, user, pw, cmd = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4], sys.argv[5]
c = paramiko.SSHClient()
c.set_missing_host_key_policy(paramiko.AutoAddPolicy())
c.connect(host, port=port, username=user, password=pw, timeout=15, banner_timeout=15, auth_timeout=15)
stdin, stdout, stderr = c.exec_command(cmd, timeout=30)
out = stdout.read().decode('utf-8', 'replace')
err = stderr.read().decode('utf-8', 'replace')
print("STDOUT:", out)
if err.strip():
    print("STDERR:", err)
print("RC:", stdout.channel.recv_exit_status())
c.close()
