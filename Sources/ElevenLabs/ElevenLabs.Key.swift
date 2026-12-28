public import ElevenLabs_Types_1

extension ElevenLabs {
    public struct Key: Sendable, Hashable {
        package let text: String

        public init(_ text: String) throws(ElevenLabs.Key.Error) {
            guard !text.isEmpty else { throw .empty }
            self.text = text
        }
    }
}

extension ElevenLabs.Key: CustomStringConvertible, CustomDebugStringConvertible, CustomReflectable {
    public var description: String { "ElevenLabs.Key(redacted)" }

    public var debugDescription: String { description }

    public var customMirror: Mirror { Mirror(self, children: [], displayStyle: .struct) }
}
