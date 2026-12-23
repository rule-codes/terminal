#if Input
    import ASCII
    import Byte
    import Cursor

    extension Terminal.Input.Parser {

        public enum Error: Swift::Error, Equatable {

            case emptyInput

            case incompleteSequence

            case unrecognizedSequence

            case invalidUTF8
        }
    }
#endif
