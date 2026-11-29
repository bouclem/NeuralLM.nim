## Tensor - the core n-dimensional array type of NeuralLM.nim.
##
## Version 0.0.1: a simple dense tensor over float32, stored contiguously
## in row-major order.

type
  Tensor* = object
    shape*: seq[int]    ## size of each dimension
    data*: seq[float32] ## contiguous row-major storage

func size*(t: Tensor): int =
  ## Total number of elements in the tensor.
  t.data.len

func ndim*(t: Tensor): int =
  ## Number of dimensions (rank) of the tensor.
  t.shape.len

proc newTensor*(shape: openArray[int]): Tensor =
  ## Create a new zero-filled tensor with the given shape.
  var total = 1
  for dim in shape:
    doAssert dim > 0, "tensor dimensions must be positive"
    total *= dim
  result.shape = @shape
  result.data = newSeq[float32](total)

proc zeros*(shape: openArray[int]): Tensor =
  ## Create a tensor of the given shape filled with zeros.
  newTensor(shape)

proc ones*(shape: openArray[int]): Tensor =
  ## Create a tensor of the given shape filled with ones.
  result = newTensor(shape)
  for i in 0 ..< result.data.len:
    result.data[i] = 1.0'f32

proc flatIndex*(t: Tensor, indices: varargs[int]): int =
  ## Compute the flat storage offset for multi-dimensional indices.
  doAssert indices.len == t.shape.len, "wrong number of indices"
  result = 0
  for i in 0 ..< indices.len:
    doAssert indices[i] >= 0 and indices[i] < t.shape[i], "index out of bounds"
    result = result * t.shape[i] + indices[i]

proc `[]`*(t: Tensor, indices: varargs[int]): float32 =
  ## Read the element at the given multi-dimensional indices.
  t.data[t.flatIndex(indices)]

proc `[]=`*(t: var Tensor, indices: varargs[int], value: float32) =
  ## Write the element at the given multi-dimensional indices.
  t.data[t.flatIndex(indices)] = value

proc `$`*(t: Tensor): string =
  ## Short human-readable summary of the tensor.
  result = "Tensor(shape: ["
  for i, dim in t.shape:
    if i > 0: result.add ", "
    result.add $dim
  result.add "], dtype: float32, size: " & $t.size & ")"
