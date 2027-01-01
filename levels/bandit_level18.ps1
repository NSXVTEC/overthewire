# LEVEL 18
# OBJECTIVE: the password for the next level is located in a file named readme
# located in the home directory. However, someone has modified .bashrc to log you out immediately upon signing in!

# NOTES
# .bashrc
# --> a hidden startup script in the home directory
# Bash runs it automatically whenever you open a new interactive non-login shell

# instead of trying to login to the server with the password,
# connect with ssh. Pass various flags in the command to skip startup scripts such as .bashrc

# COMMANDS
# ssh -t -p 2220 bandit18@bandit.labs.overthewire.org "bash --noprofile --norc"
# cat readme

# -t : Forces pseudo-terminal allocation
# --noprofile : Skips system-wide (/etc/profile) and user-level (~/.bash_profile, ~/.profile) login scripts
# --norc : Skips ~/.bashrc
