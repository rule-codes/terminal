#if Error
    extension Terminal.Error {

        public enum Operation: Sendable, Hashable {

            case querySize

            case enterRaw

            case exitRaw

            case enableVT
        }
    }
#endif

#if Error
    extension Terminal.Error.Operation: Swift::CustomStringConvertible {

        public var description: Swift::String {
            switch self {
            case .querySize: return "querySize"
            case .enterRaw: return "enterRaw"
            case .exitRaw: return "exitRaw"
            case .enableVT: return "enableVT"
            }
        }
    }
#endif
