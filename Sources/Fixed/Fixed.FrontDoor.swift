public import Buffer
public import Buffer_Linear
public import Memory
public import Memory_Allocator
public import Storage

public typealias Fixed<E: ~Copyable> =
    __Fixed<Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<E>>.Linear.Bounded>
