#!/bin/bash
set -eo pipefail

TARGET=aarch64-unknown-linux-gnu

cross build --target $TARGET --bin zero

sshpass -p $PI_PW scp ./target/$TARGET/debug/zero wheeli@$PI_IP:/home/wheeli

sshpass -p $PI_PW ssh wheeli@$PI_IP './wheeli'
