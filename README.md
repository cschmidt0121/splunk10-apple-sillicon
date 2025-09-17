# Splunk 10 Apple Sillicon
This is a very hacky Dockerfile for running Splunk 10 on Apple Sillicon. Thanks to https://github.com/outcoldman for the initial strategy!

It makes the following changes:

* Forces Splunk to use Mongo 4.2
* Replaces the default symlink with a link to a a passthrough script that filters out incompatible parameters (ocspEnabled & minSnapshotHistoryWindowInSeconds)
* Installs net-snmp libraries and, since Redhat 8 ships the wrong version, symlinks them to the expected one. 
* Uses linux/amd64 platform to ensure compatibility with Apple Silicon via Rosetta

These are obviously some pretty reckless changes so use this at your own risk. It's good enough to bring up the KV store and store/retrieve values, so good enough for my app-testing needs. 

## Example usage

```bash
docker build -t splunk-rosetta .
docker run \
  --platform=linux/amd64 \
  -d \
  -p 8000:8000 \
  -p 8089:8089 \
  -e "SPLUNK_GENERAL_TERMS=--accept-sgt-current-at-splunk-com" \
  -e "SPLUNK_START_ARGS=--accept-license" \
  -e "SPLUNK_PASSWORD=my_excellent_admin_password" \
  --name splunk10 \
  splunk-rosetta
```