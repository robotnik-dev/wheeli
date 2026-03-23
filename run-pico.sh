#!/bin/bash

set -e pipefail

cargo --config ./pico/.cargo/config.toml r --bin pico
