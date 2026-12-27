public import Byte
internal import Synchronization

extension Terminal {
    public final class Lines: Sendable {
        private let written: @Sendable ([Byte]) -> Bool
        private let dropped = Atomic<UInt64>(0)

        public init<Failure: Swift.Error>(_ write: @escaping @Sendable ([Byte]) throws(Failure) -> Void) {
            self.written = { bytes in
                do throws(Failure) {
                    try write(bytes)
                    return true
                } catch {
                    return false
                }
            }
        }
    }
}

extension Terminal.Lines {
    public var lost: UInt64 { dropped.load(ordering: .relaxed) }

    public func say(_ line: String) {
        if !written([Byte](utf8: line + "\n")) {
            dropped.wrappingAdd(1, ordering: .relaxed)
        }
    }
}
