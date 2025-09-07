read -p "Enter username : " username

if grep -q "$username" /etc/passwd
then
    read -sp "Enter your password : " password

    if grep -q "$password" /etc/shadow
    then
            echo -e "\n Login success"
    else
            echo -e "\n Please enter your correct password"
    fi
else
        echo -e " \n Please enter your correct username"
fi
