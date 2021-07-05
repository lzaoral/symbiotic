#!/bin/sh

# run symbiotic from the scripts/ preferably, so that the tests use
# the current (development) version
export PATH=$PWD/../scripts:$PWD/../install/bin/:$PATH

# sanitizer settings
export ASAN_OPTIONS=detect_leaks=0
export UBSAN_OPTIONS=print_stacktrace=1

# clear the environment
# (We don't want to have ASAN & friends baked in the verified bitcode.)
unset CFLAGS
unset CXXFLAGS
unset CPPFLAGS
unset LDFLAGS

# GitHub Actions define this variable
if [ -n "$CI" ]; then
  ci_args='--color --with-integrity-check'
fi

./test_runner.py "$@" $ci_args ./*.set
./test_runner.py "$@" $ci_args --32 ./*.set
