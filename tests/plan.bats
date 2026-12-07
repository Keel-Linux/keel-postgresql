#!/usr/bin/env bats
# The package plan of the layer (plan/main). Decision 0101, point 2: keel
# writes the configuration of Patroni from the spec, and the postgresql
# layer installs Patroni. apt does not install python3-etcd with patroni,
# and without it Patroni has no etcd store and does not start (handbook
# evidence of 2026-12-07). So the plan names both packages.

bats_require_minimum_version 1.5.0

PLAN=plan/main

# planned NAME: the plan holds NAME as a line of its own
planned() {
    grep -qxF -- "$1" "$PLAN"
}

@test "plan: it installs the server and its client" {
    planned postgresql
    planned postgresql-client
}

@test "plan: it installs Patroni for a database that Patroni elects (0101)" {
    planned patroni
}

@test "plan: it installs python3-etcd, which apt does not install with patroni" {
    planned python3-etcd
}
