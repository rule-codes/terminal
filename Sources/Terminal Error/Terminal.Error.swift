#if Error
    extension Terminal {

        public struct Error: Swift::Error {

            public let operation: Operation

            public let underlying: Underlying

            public init(operation: Operation, underlying: Underlying) {
                self.operation = operation
                self.underlying = underlying
            }
        }
    }
#endif

#if Error
    extension Terminal.Error: Swift::CustomStringConvertible {

        public var description: Swift::String {
            var result = "Terminal."
            result.reserveCapacity(64)
            result += operation.description
            result += ": "
            switch underlying {
            case .kernel(let error), .platform(let error):
                result += error.description

            case .unsupported:
                result += "not supported on this platform"
            }
            return result
        }
    }

    extension Terminal.Error: Swift::Equatable {}
    extension Terminal.Error: Swift::Hashable {}
#endif
