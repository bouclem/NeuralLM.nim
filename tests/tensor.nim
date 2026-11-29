## Category: tensor
## Tests for the core Tensor type - shape, storage, indexing, constructors.

import unittest
import neurallm_nim

suite "tensor":
  test "newTensor creates zero-filled tensor with correct shape":
    let t = newTensor([2, 3])
    check t.shape == @[2, 3]
    check t.ndim == 2
    check t.size == 6
    for v in t.data:
      check v == 0.0'f32

  test "ones fills tensor with ones":
    let t = ones([2, 2])
    check t.size == 4
    for v in t.data:
      check v == 1.0'f32

  test "zeros is equivalent to newTensor":
    let t = zeros([4])
    check t.size == 4
    for v in t.data:
      check v == 0.0'f32

  test "indexing reads and writes elements row-major":
    var t = newTensor([2, 3])
    t[1, 2] = 7.5'f32
    check t[1, 2] == 7.5'f32
    check t[0, 0] == 0.0'f32
    # row-major: [1, 2] is flat index 1 * 3 + 2 = 5
    check t.data[5] == 7.5'f32

  test "string summary mentions shape and dtype":
    let t = newTensor([2, 3])
    check $t == "Tensor(shape: [2, 3], dtype: float32, size: 6)"
