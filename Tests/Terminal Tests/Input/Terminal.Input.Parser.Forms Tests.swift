#if Input
    import Terminal
    import Testing

    enum `Terminal.Input.Parser.Forms Tests` {}

    extension `Terminal.Input.Parser.Forms Tests` {
        @Suite
        struct `Each form a terminal sends is read as its event` {}

        @Suite
        struct `Input that is no known form is refused` {}

        fileprivate static func control(_ sequence: String) throws(Parser.Error) -> Event {
            try parse([0x1B, 0x5B] + Array(sequence.utf8))
        }
    }

    extension `Terminal.Input.Parser.Forms Tests`.`Each form a terminal sends is read as its event` {
        @Test(arguments: [
            ("1", Key.Code.home), ("2", .insert), ("3", .delete), ("4", .end), ("5", .pageUp), ("6", .pageDown),
            ("11", .function(1)), ("12", .function(2)), ("13", .function(3)), ("14", .function(4)),
            ("15", .function(5)), ("17", .function(6)), ("18", .function(7)), ("19", .function(8)),
            ("20", .function(9)), ("21", .function(10)), ("23", .function(11)), ("24", .function(12)),
        ])
        func `The number before a tilde names the key`(number: String, code: Key.Code) throws {
            let event = try `Terminal.Input.Parser.Forms Tests`.control(number + "~")
            #expect(event == .key(Key(code: code)))
        }

        @Test(arguments: [("A", Key.Code.up), ("B", .down), ("C", .right), ("D", .left), ("H", .home), ("F", .end)])
        func `A cursor key takes its modifiers from the second parameter`(final: String, code: Key.Code) throws {
            let plain = try `Terminal.Input.Parser.Forms Tests`.control("1;1" + final)
            let shifted = try `Terminal.Input.Parser.Forms Tests`.control("1;2" + final)
            #expect(plain == .key(Key(code: code)))
            #expect(shifted == .key(Key(code: code, modifiers: .shift)))
        }

        @Test
        func `Parameters after the third change nothing`() throws {
            let key = try `Terminal.Input.Parser.Forms Tests`.control("1;5;2;3;4A")
            let mouse = try `Terminal.Input.Parser.Forms Tests`.control("<0;10;20;30;40M")
            #expect(key == .key(Key(code: .up, modifiers: .control)))
            #expect(mouse == .mouse(Mouse(kind: .press(.left), column: 10, row: 20)))
        }

        @Test(arguments: [
            ("1", Key.Kind?.some(.press)), ("2", .repeat), ("3", .release), ("03", .release), ("4", nil),
        ])
        func `The number after a colon names the kind of a key event`(number: String, kind: Key.Kind?) throws {
            let event = try `Terminal.Input.Parser.Forms Tests`.control("97;1:" + number + "u")
            #expect(event == .key(Key(code: .character("a"), text: "a", kind: kind)))
        }

        @Test(arguments: [
            ("127", Key.Code.backspace), ("57344", .kitty(57_344)), ("57503", .kitty(57_503)),
            ("55296", .kitty(0xD800)), ("1114112", .kitty(0x11_0000)),
        ])
        func `A codepoint that is no character gives a key without text`(number: String, code: Key.Code) throws {
            let event = try `Terminal.Input.Parser.Forms Tests`.control(number + "u")
            #expect(event == .key(Key(code: code)))
        }

        @Test
        func `A key event keeps its modifiers when a kind follows them`() throws {
            let event = try `Terminal.Input.Parser.Forms Tests`.control("97;5:3u")
            #expect(event == .key(Key(code: .character("a"), modifiers: .control, text: "a", kind: .release)))
        }

        @Test(arguments: [
            (0, Mouse.Button.left), (1, .middle), (2, .right), (128, .backward), (129, .forward),
        ])
        func `Each mouse button is pressed, dragged and released`(bits: Int, button: Mouse.Button) throws {
            let press = try `Terminal.Input.Parser.Forms Tests`.control("<\(bits);3;7M")
            let drag = try `Terminal.Input.Parser.Forms Tests`.control("<\(bits + 32);3;7M")
            let release = try `Terminal.Input.Parser.Forms Tests`.control("<\(bits);3;7m")
            #expect(press == .mouse(Mouse(kind: .press(button), column: 3, row: 7)))
            #expect(drag == .mouse(Mouse(kind: .drag(button), column: 3, row: 7)))
            #expect(release == .mouse(Mouse(kind: .release(button), column: 3, row: 7)))
        }

        @Test(arguments: [
            (64, Mouse.Kind.scrollUp), (65, .scrollDown), (66, .scrollLeft), (67, .scrollRight),
        ])
        func `Each wheel direction is a scroll`(bits: Int, kind: Mouse.Kind) throws {
            let event = try `Terminal.Input.Parser.Forms Tests`.control("<\(bits);3;7M")
            #expect(event == .mouse(Mouse(kind: kind, column: 3, row: 7)))
        }

        @Test(arguments: [
            (4, Key.Modifiers.shift), (8, .alt), (16, .control), (28, Key.Modifiers([.shift, .alt, .control])),
        ])
        func `A mouse event carries its modifiers`(bits: Int, modifiers: Key.Modifiers) throws {
            let event = try `Terminal.Input.Parser.Forms Tests`.control("<\(bits);3;7M")
            #expect(event == .mouse(Mouse(kind: .press(.left), column: 3, row: 7, modifiers: modifiers)))
        }
    }

    extension `Terminal.Input.Parser.Forms Tests`.`Input that is no known form is refused` {
        @Test(arguments: [
            [UInt8]([0x1B, 0xC3]),
            [0x1B, 0x01],
            [0x1B, 0x5B, 0xC3],
            [0x1B, 0x5B, 0x58],
            [0x1B, 0x5B, 0x7E],
            [0x1B, 0x4F, 0xC3],
            [0x1B, 0x4F, 0x58],
        ])
        func `An escape sequence with an unknown byte is unrecognized`(bytes: [UInt8]) {
            #expect(throws: Parser.Error.unrecognizedSequence) { try parse(bytes) }
        }

        @Test(arguments: ["<0;10M", "<130;1;1M", "7~", "200;1~"])
        func `A control sequence with parameters of no known meaning is unrecognized`(sequence: String) {
            #expect(throws: Parser.Error.unrecognizedSequence) {
                try `Terminal.Input.Parser.Forms Tests`.control(sequence)
            }
        }

        @Test(arguments: [
            [UInt8]([0x80]),
            [0xBF],
            [0xF8],
            [0xED, 0xA0, 0x80],
            [0xF4, 0x90, 0x80, 0x80],
            [0xE2, 0x82, 0x41],
        ])
        func `Bytes that spell no scalar are invalid UTF-8`(bytes: [UInt8]) {
            #expect(throws: Parser.Error.invalidUTF8) { try parse(bytes) }
        }
    }

#endif
