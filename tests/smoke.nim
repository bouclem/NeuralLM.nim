## Category: smoke
## Basic sanity tests - the library compiles and imports correctly.

import unittest
import neurallm_nim

suite "smoke":
  test "library imports":
    check true
