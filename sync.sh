#!/usr/bin/env bash

portage_sync_dir="./etc/portage"
world_sync_dir="./var/lib/portage"
# delete previous files first (can't use --delete with a file list)
rm -rf "$portage_sync_dir" "$world_sync_dir"
mkdir -p "$portage_sync_dir" "$world_sync_dir"

rsync -avh \
  --files-from=portagelist.db \
  /etc/portage "$portage_sync_dir"
rsync -avh \
  /var/lib/portage/world "$world_sync_dir"
