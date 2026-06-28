#!/bin/bash

# Pablo Fernández
# Instalación de Apache

# sudo passwd root
# sudo -i
#
# Make the file executable with: chmod +x maintenance.sh
# Run it with: ./maintenance.sh

#!/bin/bash

# sudo passwd root
# sudo -i
#
# Make the file executable with: chmod +x maintenance.sh
# Run it with: ./maintenance.sh

echo -e "\n$(date "+%d-%m-%Y --- %T") --- Starting work\n"

echo "************************************************************************"
echo "* SYSTEM UPGRADING *"
echo "************************************************************************"

apt-get update
apt-get upgrade -y

echo "************************************************************************"
echo "* END OF THE SYSTEM UPGRADING *"
echo "************************************************************************"

read -p "Press the [Enter] key to continue to Apache system installation..."

echo "************************************************************************"
echo "* INSTALLING THE APACHE2 SYSTEM *"
echo "************************************************************************"

apt install apache2 -y # instalar Apache
service apache2 start # iniciar el servicio Apache
#service apache2 status #verificar el status del servicio Apache

echo "************************************************************************"
echo "* END OF THE APACHE2 SYSTEM INSTALLATION *"
echo "************************************************************************"

read -p "Press the [Enter] key to continue to firewall configuration..."

echo "************************************************************************"
echo "* FIREWALL CONFIGURATION *"
echo "************************************************************************"

sudo ufw enable
sudo ufw allow http
sudo ufw status

echo "************************************************************************"
echo "* END OF THE FIREWALL CONFIGURATION *"
echo "************************************************************************"

read -p "Press the [Enter] key to continue to install PHP and Requirements..."

echo "************************************************************************"
echo "* PHP and Requirements INSTALLATION *"
echo "************************************************************************"

echo -e "\n\nInstalling PHP and Requirements\n"
sudo apt-get install libapache2-mod-php7.0 php7.0 php7.0-common php7.0-curl php7.0-mysql -y

echo "************************************************************************"
echo "* END OF THE PHP and Requirements *"
echo "************************************************************************"

read -p "Press the [Enter] key to continue to install MySQL..."

echo "************************************************************************"
echo "* MySQL INSTALLATION *"
echo "************************************************************************"

echo -e "\n\nInstalling MySQL\n"
sudo apt-get install mysql-server mysql-client -y

echo "************************************************************************"
echo "* END OF THE MySQL *"
echo "************************************************************************"

read -p "Press the [Enter] key to continue to Setting Permissions & Enabling Modules..."

echo "************************************************************************"
echo "* Setting Permissions and Enabling Modules *"
echo "************************************************************************"

echo -e "\n\nPermissions for /var/www\n"
sudo chown -R www-data:www-data /var/www
echo -e "\n\nPermissions have been set\n"

echo -e "\n\nEnabling Modules\n"
sudo a2enmod rewrite
sudo phpenmod mcrypt

echo -e "\n\nRestarting Apache\n"
sudo service apache2 restart

echo -e "\n\nLAMP Installation Completed"

echo "************************************************************************"
echo "* END OF Setting Permissions and Enabling Modules *"
echo "************************************************************************"

echo -e "\n$(date "+%T") \t Script Terminated"
ip a s
echo "************************************************************************"
echo "* Once these lines have been copied and executed in the console *"
echo "************************************************************************"
echo "*1.- In console. Create a new file named info.php inside your custom web root "
echo "*sudo nano /var/www/html/info.php"
echo "*2.- This will open a blank file. Add the following text, which is valid PHP"
echo "*<?php"
echo "*phpinfo();"
echo "*?>"
echo "*3.- When you are finished, save and close the file."
echo "*4.- To test this script, go to your web browser and access your server's domain"
echo "*http://<server_domain_or_IP>/info.php"
echo "************************************************************************"

exit 0
