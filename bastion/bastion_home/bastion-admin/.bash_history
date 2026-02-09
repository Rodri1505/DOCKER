exit
ssh-copy-id -p 2222 bastion-admin@localhost
exit
ls
cd .ssh
ls
cat authorized_keys 
exit
exit
cat .ssh/authorized_keys
ls
ls .ssh/
ls -l .ssh/
ls -a .ssh/
sudo vi /etc/ssh/sshd_config
sudo nano /etc/ssh/sshd_config
vi /etc/ssh/sshd_config
nano /etc/ssh/sshd_config
sudo apt install vi
sudo apt install vim
vim /etc/ssh/sshd_config
sudo vim /etc/ssh/sshd_config
sudo systemctl restart ssh
sudo systemctl restart sshd
exit
vim /etc/ssh/sshd_config
sudo vim /etc/ssh/sshd_config
exit
sudo vim /etc/ssh/sshd_config
exit
exit
sudo adduser admin-web
sudo adduser admin-db
sudo mkdir /home/admin-web/.ssh
sudo mkdir /home/admin-db/.ssh
shssssexi
sudo nano /home/admin-web/.ssh/authorized_keys
sudo apt install nano
sudo nano /home/admin-web/.ssh/authorized_keys
sudo nano /home/admin-db/.ssh/authorized_keys
sudo chmod 700 /home/admin-web/.ssh
sudo chmod 600 /home/admin-web/.ssh/authorized_keys
sudo chown -R admin-web:admin-web /home/admin-web
sudo chmod 700 /home/admin-db/.ssh
sudo chmod 600 /home/admin-db/.ssh/authorized_keys
sudo chown -R admin-web:admin-db /home/admin-db
ssh -p 2222 -i ~/.ssh/id_admin_web admin-web@localhost
exit
sudo chown -R admin-db:admin-db /home/admin-db
exit
ssh -p 2222 admin-web@localhost
exit
exit
chmod 700 /home/bastion-admin
chown -R bastion-admin:bastion-admin /home/bastion-admin
chmod 700 /home/bastion-admin/.ssh
chmod 600 /home/bastion-admin/.ssh/authorized_keys
service ssh restart
exit
exit
