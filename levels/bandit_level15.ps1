# LEVEL 15
# OBJECTIVE: retreive the password by submitting the password of the current level to port
# 30001 using SSL/TLS encyrption

# NOTES
# SSL/TLS encryption
# --> secure socket layer/ transport layer security
# --> cryptographic transmission protocols that scramble data in transit between client and server
#     prevents outsiders from reading or tampering with data

# socat
# --> command that establishes bidirectional byte streams and transfers data between them

# openssl s_client
# --> command used to test SSL/TLS connections, inspect server certificates, and debug handshakes
#     establishes a connection between those addresses

# COMMANDS
# original attempt
# --> printf "password" | socat localhost 30001

# corrected attempt
# --> printf "password\n" | socat - OPENSSL:localhost:30001,verify=0

# alternate method
# cat /etc/bandit_pass/bandit15 | openssl s_client -connect localhost:30001 -quiet


