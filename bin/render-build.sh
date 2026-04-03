#!/usr/bin/env bash

set -o errexit

./bin/bundle install
./bin/rails assets:precompile
./bin/rails assets:clean
