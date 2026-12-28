public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VeoImageReference: Hashable, Sendable, JSON.Coded {
        public var image: ElevenLabs.ImageReference
        public var role: ElevenLabs.VeoImageReference.Role

        public init(image: ElevenLabs.ImageReference, role: ElevenLabs.VeoImageReference.Role) {
            self.image = image
            self.role = role
        }
    }
}

extension ElevenLabs.VeoImageReference.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subject": .subject
            case "style": .style
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "subject"
        case .style: "style"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VeoImageReference {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case style
        case other(String)
    }
}
