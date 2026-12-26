import Byte
import Synchronization
import Terminal
import Testing

@Suite struct `Terminal.Lines Tests` {
    enum Full: Swift.Error { case full }

    @Test func `each line is written whole, with its end, and none is counted as lost`() {
        // SAFETY: the writing closure is Sendable and synchronous, so no actor can own what it took.
        let taken = Mutex<[[Byte]]>([])
        let lines = Terminal.Lines { bytes in taken.withLock { $0.append(bytes) } }
        lines.say("first")
        lines.say("second")
        #expect(taken.withLock { $0 } == [[Byte](utf8: "first\n"), [Byte](utf8: "second\n")])
        #expect(lines.lost == 0)
    }

    @Test func `a line the reader did not take is dropped and counted, and the next one is still written`() {
        // SAFETY: the writing closure is Sendable and synchronous, so no actor can own what it took.
        let taken = Mutex<[[Byte]]>([])
        let lines = Terminal.Lines { (bytes: [Byte]) throws(Full) in
            guard bytes.count < 8 else { throw .full }
            taken.withLock { $0.append(bytes) }
        }
        lines.say("a line that is too long")
        lines.say("short")
        #expect(taken.withLock { $0 } == [[Byte](utf8: "short\n")])
        #expect(lines.lost == 1)
    }
}
