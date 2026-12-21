#!/data/data/com.termux/files/usr/bin/bash

# Setting variables of my directories
printf '%s\n' "Setting directories..."
SOURCE="$HOME/Documents/ObsidianVault"
BACKUP_DIR="$HOME/Documents/BKP"
shopt -s nullglob
sleep 0.3

# Checking if they actually exist
printf '%s\n' "Checking their existence..."
if [[ ! -d "$SOURCE" || ! -d "$BACKUP_DIR" ]]; then
    echo "W: Missing directories"
    exit 1
fi
sleep 0.2

# Setting a name of the back, it will be the date and time
BACKUP_NAME=$(date +"%d-%B_%H-%M-%S")
printf '%s\n' "Setting the name to: $BACKUP_NAME"
sleep 0.1
DESTINATION="$BACKUP_DIR/$BACKUP_NAME"
printf '%s\n' "Backup path:" "$DESTINATION"
sleep 0.3

# Backing up the whole directory
printf '%s\n' "Backing up..."
if rsync -a --info=progress2 "$SOURCE" "$DESTINATION/"; then
    printf '%s\n' "Done"
else
    printf '%s\n' "Something wrong happened... aborting"
    exit 1
fi

# Next, checking how many stuff in the directory.
BACKUPS=("$BACKUP_DIR/"*)
printf '%s: %d\n' "amount of back ups is" ${#BACKUPS[@]}

if [[ ${#BACKUPS[@]} -gt 4 ]]; then
    mapfile -t ToBeRemoved < <(
        find "$BACKUP_DIR" -mindepth 1 -maxdepth 1 -type d -printf '%T@ %p\n' |
        sort -n |
        cut -d ' ' -f 2-
        )

    DELETE_COUNT=$(( ${#BACKUPS[@]} - 4 ))
    # Setting the number of files we wanna delete
    printf 'Deleting %d of the older backups...\n' "$DELETE_COUNT"
    for (( INDEX=0; INDEX < DELETE_COUNT; INDEX++ )); do
        printf 'Would move: %s\n' "${ToBeRemoved[INDEX]}"
        # rm -fr "${ToBeRemoved[INDEX]}"
    done
fi
