#if Input
    extension Terminal.Input.Key {

        public struct Modifiers: OptionSet, Sendable, Equatable, Hashable {
            public let rawValue: UInt8

            public init(rawValue: UInt8) {
                self.rawValue = rawValue
            }
        }
    }

    extension Terminal.Input.Key.Modifiers {
        public static let shift = Self(rawValue: 1 << 0)

        public static let alt = Self(rawValue: 1 << 1)

        public static let control = Self(rawValue: 1 << 2)

        public static let `super` = Self(rawValue: 1 << 3)

        public static let hyper = Self(rawValue: 1 << 4)

        public static let meta = Self(rawValue: 1 << 5)

        // swift-linter:disable:next compound identifier
        // REASON: the name of the modifier bit `caps_lock` in the kitty keyboard protocol, which this parser reads
        // (https://sw.kovidgoyal.net/kitty/keyboard-protocol/#modifiers), and of the Caps Lock key.
        public static let capsLock = Self(rawValue: 1 << 6)

        // swift-linter:disable:next compound identifier
        // REASON: the name of the modifier bit `num_lock` in the kitty keyboard protocol, which this parser reads
        // (https://sw.kovidgoyal.net/kitty/keyboard-protocol/#modifiers), and of the Num Lock key.
        public static let numLock = Self(rawValue: 1 << 7)
    }
#endif
