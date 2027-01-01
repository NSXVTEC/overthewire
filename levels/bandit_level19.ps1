# LEVEL 19
# OBJECTIVE: To get the password of the next level you should use the setuid binary in the homedirectory
# Execute it without arguments to find out how to use it
# The password for this level can be found in the usual place (/etc/bandit_pass), after you have used the setuid binary

# NOTES
# setuid
# --> a C system call that lets a program run with the privileges of the file's owner instead of the user who launched it
# in the case of this level, the file with this permission is a binary file

# to see if a file has setuid permissions, use ls -l /path/to/file
# look for an 's' in place of the owner permissions to check

# after, you can use the path to that file with the setuid permissions and pass a command
# passing a command uses the permissions of that file's owner temporarily

# COMMANDS
# ls -l /home/bandit19/bandit20-do
# output: # -rwsr-x--- 1 bandit20 bandit19 14880 Oct 25 13:37 bandit20-do

# /home/bandit19/bandit20-do
# output: Run a command as another user.
          Example: /home/bandit19/bandit20-do whoami

# /home/bandit/bandit20-do cat /etc/bandit_pass/bandit20
# output: password!!
