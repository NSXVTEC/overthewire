# LEVEL 13
# OBJECTIVE: retrieve the password by finding an ssh key file and using it to connect to the bandit14 level
# the password is in a file (/etc/bandit_pass/bandit14) that can only be read by user bandit14

# SSH Keys
# 1. public ssh key: is safely copied onto any remote server, cloud provider, or platform to 
# 2. private ssh key: secret cryptographic file that stays on your device
#   --> proves your identity whe connecting to a remote server or other service
# How they work:
# --> when connecting to a server using secure shell protocol, the private key serves as individual authentication
# 1. the server finds the public key and uses it to solve a random math problem
# 2. your computer uses the private key to solve a puzzle as well
# 3. compare: only the matching private key could have solved that specific puzzle

# COMMANDS
# Method 1
# chmod 600 sshkey.private
# ssh -i sskkey.private bandit14@bandit.labs.overthewire.org -p 2220
# cat /etc/bandit_pass/bandit14

# Method 2
# scp -P 2220 bandit13@bandit.labs.overthewire.org:sshkey.private .
# ( for powershell, may need to use icacls to change inheritance permissions to only this user,
# the key cannot be used if multiple users have the same permissions for the key file)
# chmod 600 sshkey.private
# ssh -i sshkey.private bandit14@bandit.labs.overthewire.org -p 2220
# cat /etc/bandit_pass/bandit14

# NOTES
# chmod
# --> "change mode" 
# controls who can read, write, or execute files and directories using 3 bits
# bit0: owner (user), bit1: group, bit2: others
# 2^0 + 2^1 + 2^2 = 1 + 2 + 4 = 7
# 7: read (2^2) + write (2^1) + execute (2^0)
# 6: read (2^2) +  write (2^1)
# example: chmod 600 "file"
# --> user can read (2^2) + write (2^1) = 6
# group has 0 permissions
# others have 0 permissions
