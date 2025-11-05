sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# NetBird:
sudo ufw allow 33073/tcp
sudo ufw allow 10000/tcp
sudo ufw allow 33080/tcp
sudo ufw allow 33080/udp
sudo ufw allow 3478/udp
sudo ufw allow 49152:65535/udp

sudo ufw enable
sudo ufw status verbose
