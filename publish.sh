#!/bin/bash

VERSION=0.0.1

# Publish the gem to RubyGems
cd build
gem push shodan-$VERSION.gem
