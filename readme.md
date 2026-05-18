# Virtual Environment Cleanup Script

This script searches your system for Python virtual environments and interactively prompts you to delete them.

## Overview

The script scans the entire filesystem for common Python virtual environment indicators:

```shell
pyvenv.cfg
activate scripts
```

When a virtual environment is detected, the script:
```
1. Identifies the root directory of the environment
2. Ensures each environment is only processed once
3. Prompts the user for confirmation
4. Optionally deletes the environment directory
```

## Requirements

Bash (version 4+ for associative arrays)
sudo privileges (required for scanning and deletion in protected directories)
Standard Unix utilities: find, basename, dirname, rm
Usage

Make the script executable:
```shell
chmod +x cleanup-venvs.sh

# Run the script:

./cleanup-venvs.sh
```
You will be prompted for your password due to the use of sudo.

## How It Works

The script performs a system-wide search:
```shell
sudo find / -type f \( -name "pyvenv.cfg" -o -name "activate" \)
```

For each match:

If pyvenv.cfg is found, the parent directory is treated as the virtual environment root.
If activate is found, the script assumes a standard structure and resolves the parent directory two levels up.
A Bash associative array is used to avoid processing the same environment multiple times.

## Safety Features
Interactive confirmation before deletion
Deduplication of detected environments
Uses rm -rf --one-file-system to avoid crossing filesystem boundaries unintentionally
Reads user input from /dev/tty to ensure prompts work even in piped or redirected contexts

## Important Notes
This script can delete files permanently. There is no recycle bin or undo.
Running it with sudo gives it access to system-wide directories.
Be cautious when confirming deletions, especially in shared or production environments.
```shell
Example Output
Found venv:
  /home/user/projects/myenv
Delete this venv? [y/N]
```
## Limitations
May detect non-virtual-environment directories that contain similar files.
Performance may be slow on large filesystems due to full system scan.
Assumes standard Python virtual environment layout.

## License
MIT -  Please enhance!

# Use at your own risk.
