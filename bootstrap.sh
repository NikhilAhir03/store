#!/usr/bin/env bash
# One-time setup: creates the Rails app around the files already in this
# repository, then commits the result. It removes itself when it is done.
set -euo pipefail
APP_NAME=store
RAILS_NEW_OPTIONS=""
COMMIT_MESSAGE="Create the store app with products"

APP_NAME="${APP_NAME:?}"
gem install rails --no-document
rails new "/tmp/gen/$APP_NAME" --skip-docker --skip-kamal --skip-thruster --skip-ci $RAILS_NEW_OPTIONS
rsync -a --ignore-existing --exclude .git "/tmp/gen/$APP_NAME/" ./
bundle install

bin/rails generate model Product name:string --skip
bin/rails generate controller Products index --skip-routes --skip

bin/rails db:migrate
bin/rubocop -A || true
bin/rails db:test:prepare
bin/rails test

rm -f bootstrap.sh
git config user.name "NikhilAhir03"
git config user.email "nikhilgoziya25@gmail.com"
git add -A
git commit -m "$COMMIT_MESSAGE"
git push
