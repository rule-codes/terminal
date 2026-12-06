extension Terminal {

    public enum Stream: Int32, Sendable, Hashable, CaseIterable {

        case stdin = 0

        case stdout = 1

        case stderr = 2
    }
}

extension Int32 {

    /// The C file descriptor `stream` stands for.
    @inlinable
    public init(_ stream: Terminal.Stream) {
        self = stream.rawValue
    }
}
