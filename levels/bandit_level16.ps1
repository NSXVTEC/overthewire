# LEVEL 16
# OBJECTIVE: retrieve the credentials for the next level by submitting the password
# of the current level to a port on localhost in the range 31000 - 32000
# First, find out which of these ports have a server listening on them, then
# find out which of those speak SSL/TLS and which don't
# There is only one server that will give you the credentials

# NOTES
# nmap
# -->  Nmap (“Network Mapper”) is an open source tool for network exploration and security auditing. It was designed to rapidly scan large
#      networks, although it works fine against single hosts. Nmap uses raw IP packets in novel ways to determine what hosts are available on the
#      network, what services (application name and version) those hosts are offering, what operating systems (and OS versions) they are running,
#      what type of packet filters/firewalls are in use, and dozens of other characteristics. While Nmap is commonly used for security audits, many
#      systems and network administrators find it useful for routine tasks such as network inventory, managing service upgrade schedules, and
#      monitoring host or service uptime.

# -p <range>
# -T4 (faster execution)
# -sV (service/version detection; probo open ports to determine service/version info)

# COMMANDS
# nmap -p 31000-32000 -T4 localhost
# nmap -sV -p 31046, 31518, 31691, 31790, 31960 -T4 localhost
# cat /etc/bandit_pass/bandit16 | openssl s_client -connect localhost:31790 -quiet
