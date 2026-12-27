#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Terminal
    import Testing

    extension Allocations {
        @Test
        func `Terminal.Lines.say(_:)`() {
            let lines = Terminal.Lines { bytes in Benchmark.consume(bytes) }
            let line = "a line longer than a small string holds"
            Self.record("Terminal.Lines.say(_:)", expected: 2) {
                lines.say(line)
            }
        }

        @Test
        func `Terminal.Lines.lost`() {
            let lines = Terminal.Lines { bytes in Benchmark.consume(bytes) }
            Self.record("Terminal.Lines.lost", expected: 0) {
                Benchmark.consume(lines.lost)
            }
        }
    }
#endif
