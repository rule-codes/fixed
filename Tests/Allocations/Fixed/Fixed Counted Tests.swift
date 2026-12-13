#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Buffer
    import Buffer_Linear
    import Fixed
    import Index
    import Memory
    import Storage
    import Testing

    extension Allocations {
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let count: Index::Index<Swift.Int>.Count = 3
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let first: Index::Index<Swift.Int> = 0
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let last: Index::Index<Swift.Int> = 2
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let offset: Index::Index<Swift.Int>.Offset = 1
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let fixed = Fixed::Fixed<Swift.Int>(repeating: 7, count: 3)

        static func store() -> Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<Swift.Int>>.Linear.Bounded {
            Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<Swift.Int>>.Linear.Bounded(
                capacity: 2,
                initializingWith: { (output: inout Swift.OutputSpan<Swift.Int>) in
                    output.append(1)
                    output.append(2)
                }
            )
        }

        @Test
        func `__Fixed.init(store:) by hand`() {
            var first: Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<Swift.Int>>.Linear.Bounded? = Self.store()
            var second: Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<Swift.Int>>.Linear.Bounded? = Self.store()
            Self.record("__Fixed.init(store:)", expected: 0) {
                if let store = first.take() {
                    Benchmark.consume(Fixed::Fixed<Swift.Int>(store: store).count)
                } else if let store = second.take() {
                    Benchmark.consume(Fixed::Fixed<Swift.Int>(store: store).count)
                }
            }
        }

        @Test
        func `__Fixed.init(repeating:count:) by hand`() {
            Self.record("__Fixed.init(repeating:count:)", expected: 1) {
                Benchmark.consume(Fixed::Fixed<Swift.Int>(repeating: 7, count: Self.count))
            }
        }

        @Test
        func `__Fixed.init(count:initializingWith:) by hand`() {
            Self.record("__Fixed.init(count:initializingWith:)", expected: 1) {
                do { Benchmark.consume(try Fixed::Fixed<Swift.Int>(count: Self.count) { _ in 7 }) } catch {}
            }
        }

        @Test
        func `__Fixed.init(__unchecked:count:initializingWith:) by hand`() {
            Self.record("__Fixed.init(__unchecked:count:initializingWith:)", expected: 1) {
                // swift-linter:disable:next unchecked call site
                // REASON: this test counts the public `__unchecked:` initializer itself, so it must call it.
                Benchmark.consume(Fixed::Fixed<Swift.Int>(__unchecked: (), count: Self.count) { _ in 7 })
            }
        }

        @Test
        func `__Fixed.init(capacity:initializingWith:) by hand`() {
            Self.record("__Fixed.init(capacity:initializingWith:)", expected: 1) {
                Benchmark.consume(
                    Fixed::Fixed<Swift.Int>(capacity: Self.count) { (output: inout Swift.OutputSpan<Swift.Int>) in
                        output.append(1)
                        output.append(2)
                        output.append(3)
                    }
                )
            }
        }

        @Test
        func `__Fixed.startIndex by hand`() {
            Self.record("__Fixed.startIndex", expected: 0) { Benchmark.consume(Self.fixed.startIndex) }
        }

        @Test
        func `__Fixed.endIndex by hand`() {
            Self.record("__Fixed.endIndex", expected: 0) { Benchmark.consume(Self.fixed.endIndex) }
        }

        @Test
        func `__Fixed.index(after:) by hand`() {
            Self.record("__Fixed.index(after:)", expected: 0) { Benchmark.consume(Self.fixed.index(after: Self.first)) }
        }

        @Test
        func `__Fixed.index(before:) by hand`() {
            Self.record("__Fixed.index(before:)", expected: 0) { Benchmark.consume(Self.fixed.index(before: Self.last)) }
        }

        @Test
        func `__Fixed.count by hand`() {
            Self.record("__Fixed.count", expected: 0) { Benchmark.consume(Self.fixed.count) }
        }

        @Test
        func `__Fixed.isEmpty by hand`() {
            Self.record("__Fixed.isEmpty", expected: 0) { Benchmark.consume(Self.fixed.isEmpty) }
        }

        @Test
        func `__Fixed.capacity by hand`() {
            Self.record("__Fixed.capacity", expected: 0) { Benchmark.consume(Self.fixed.capacity) }
        }

        @Test
        func `__Fixed.freeCapacity by hand`() {
            Self.record("__Fixed.freeCapacity", expected: 0) { Benchmark.consume(Self.fixed.freeCapacity) }
        }

        @Test
        func `__Fixed.subscript(_:) by hand`() {
            Self.record("__Fixed.subscript(_:)", expected: 0) { Benchmark.consume(Self.fixed[Self.last]) }
        }

        @Test
        func `__Fixed.withElement(at:_:) by hand`() {
            Self.record("__Fixed.withElement(at:_:)", expected: 0) {
                Benchmark.consume(Self.fixed.withElement(at: Self.last) { $0 })
            }
        }

        @Test
        func `__Fixed.element(at:) by hand`() {
            Self.record("__Fixed.element(at:)", expected: 0) { Benchmark.consume(Self.fixed.element(at: Self.last)) }
        }

        @Test
        func `__Fixed.element(at:offsetBy:) by hand`() {
            Self.record("__Fixed.element(at:offsetBy:)", expected: 0) {
                Benchmark.consume(Self.fixed.element(at: Self.first, offsetBy: Self.offset))
            }
        }

        @Test
        func `__Fixed.swap(at:with:) by hand`() {
            var fixed = Fixed::Fixed<Swift.Int>(repeating: 7, count: 3)
            Self.record("__Fixed.swap(at:with:)", expected: 0) { fixed.swap(at: Self.first, with: Self.last) }
            Benchmark.consume(fixed.count)
        }

        @Test
        func `__Fixed.span() by hand`() {
            Self.record("__Fixed.span()", expected: 0) { Benchmark.consume(Self.fixed.span().count) }
        }

        @Test
        func `__Fixed.mutableSpan() by hand`() {
            var fixed = Fixed::Fixed<Swift.Int>(repeating: 7, count: 3)
            Self.record("__Fixed.mutableSpan()", expected: 0) {
                var span = fixed.mutableSpan()
                span[0] = 1
            }
            Benchmark.consume(fixed.count)
        }
    }
#endif
