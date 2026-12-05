#!/usr/bin/env bash
# DOCKUTIL-1: the MySQL data dir (with TLS private keys) must not be tracked, and must be gitignored.
D=zookeeper_mysql_memcache_redis_set/t/data
fail=0
n=$(git ls-files "$D" | wc -l)
if [ "$n" -ne 0 ]; then echo "FAIL: $n files tracked under $D"; git ls-files "$D" | grep -E '\.pem$' | sed 's/^/  key file tracked: /'; fail=1; fi
if ! git check-ignore -q "$D/ibdata1"; then echo "FAIL: $D is not gitignored"; fail=1; fi
exit $fail
