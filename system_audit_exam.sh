TARGET_DIR=~/exam_results/audit/

mkdir -p "$TARGET_DIR"
touch "$TARGET_DIR/notes.txt"
pwd > "$TARGET_DIR/cwd.txt"

#step 2
getent passwd | awk -F: '{print $1}' > "$TARGET_DIR/users.txt"
grep '/bin/bash' /etc/passwd > "$TARGET_DIR/bash_users.txt"
sed 's|/bin/bash|/usr/bin/zsh|' /etc/passwd | head -n 5 >"$TARGET_DIR/shell_preview.txt"

#step 3
uname -a > "$TARGET_DIR/sysinfo.txt"
arch >> "$TARGET_DIR/sysinfo.txt"
head -n 3 /etc/group > "$TARGET_DIR/group_summary.txt"
tail -n 2 /etc/group >> "$TARGET_DIR/group_summary.txt"

#step 4
find  /etc -type f -name "*.conf" > "$TARGET_DIR/conf_files.txt"
ls -lhs /var/log | head -10 > "$TARGET_DIR/top_logs.txt"

#step 5
cp /etc/hosts "$TARGET_DIR/hosts.bak"
chmod 600 "$TARGET_DIR/hosts.bak"
ls -l "$TARGET_DIR/hosts.bak" > "$TARGET_DIR/hosts_perm.txt"

#step 6
find "$TARGET_DIR" -name "*.txt" ! -name "notes.txt" ! -name "hosts_perm.txt" -delete 

