# Backup Script

Bash script to backup a folder as `.tar.gz` and delete old backups.
I made it because in my current job documents are important, and I
wanted to understand how backup + rotation works in Linux.

Personal learning project. Please test before using for real data.

## How to run

First dry-run (nothing is created, only shows what will happen):

```bash
chmod +x backup.sh
./backup.sh ~/my-folder ~/backups --dry-run
```

Real backup:

```bash
./backup.sh ~/my-folder ~/backups
```

Keep only 3 old backups instead of default 5:

```bash
KEEP=3 ./backup.sh ~/my-folder ~/backups
```

## Run daily with cron

```bash
crontab -e
# add this line - backup every day at 2 AM
0 2 * * * /home/user/backup.sh /home/user/my-folder /home/user/backups
```

## What I learned

- `set -euo pipefail` stops script if something goes wrong
- `tar -czf` create compressed archive
- `date +%Y%m%d-%H%M%S` for unique backup names
- Rotation logic: list newest first, delete after KEEP number
- Dry-run mode is important. I do not want to delete wrong files.

## Limitations

No encryption, no cloud upload, no email alert if backup fails.
That is next step I want to learn.
