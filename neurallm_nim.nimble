# Package

version       = "0.1.0"
author        = "Sqersters"
description   = "A neural network / language model library written fully from scratch in Nim"
license       = "BSD-3-Clause"
srcDir        = "src"

# Dependencies

requires "nim >= 2.4.2"

# Tasks

task test, "Run the test suite":
  exec "nim c -r --path:src tests/all.nim"
