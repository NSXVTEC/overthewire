# LEVEL 17
# Objective: there are two files in the home directory: passwords.old and passwords.new
# the password is the only line in passwords.new that is different from passwords.old

# NOTES
# diff
# --> compares files and directories line by line and outputs the exact changes needed to make them identical. 
#     If two files are completely identical, diff produces no output

# diff <options> <file1> <file2>

# < : Indicates a line that exists only in the first file (file1)
# > : Indicates a line that exists only in the second file (file2)
# xcx : Indicates line x in file1 needs to be changed to match line x in file2

# COMMANDS
# diff passwords.new passwords.old

# OUTPUT
# 42c42
# < OQxXZjELndr90zuhOTDYBEomI0SZITXI
# ---
# > pmTDnZLl0kLXTAU71zRbREj4tnzETcSP

# line 42 in passwords.new is different from line 42 in passwords.old
# OQxXZjELndr90zuhOTDYBEomI0SZITXI is the different line in passwords.new
# pmTDnZLl0kLXTAU71zRbREj4tnzETcSP is the different line in passwords.old
