# LEVEL 14
# OBJECTIVE: submit the password of the current level to port 30000 on localhost

# localhost is a standard hostname referring machine you are currently using
# acts as an internal communication channel that lets a computer talk to itself over a network protocol
# without sending data out to the internet or a local router.
# Uses a loopback interface
# --> localhost is translated into a loopback IP address (127.0.0.1, for IPv4)
# --> data sent to localhost is routed directly back to your computer

# COMMANDS
# cat /etc/bandit_pass/bandit14 | nc localhost 30000

# NOTES
# nc: "netcat" reads and writes data across TCP or UDP network connections
# equivalent of the cat command, but instead of reading and writing local files,
# it sends data directly between two network sockets
# connects to specified port first, then sends and recieves data over that open connection
