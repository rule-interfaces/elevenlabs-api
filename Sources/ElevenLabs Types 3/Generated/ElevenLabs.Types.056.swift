public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariableResponse: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var type: ElevenLabs.EnvironmentVariableResponse.TypeValue
        public var id: String
        public var workspaceId: String
        public var values: ElevenLabs.EnvironmentVariableResponse.Values
        public var createdByUserId: String?

        public init(
            label: String,
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            type: ElevenLabs.EnvironmentVariableResponse.TypeValue,
            id: String,
            workspaceId: String,
            values: ElevenLabs.EnvironmentVariableResponse.Values,
            createdByUserId: String? = nil
        ) {
            self.label = label
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.type = type
            self.id = id
            self.workspaceId = workspaceId
            self.values = values
            self.createdByUserId = createdByUserId
        }
    }
}

extension ElevenLabs.EnvironmentVariableResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "secret": .secret
            case "auth_connection": .authConnection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .secret: "secret"
        case .authConnection: "auth_connection"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.EnvironmentVariableResponse.Values {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try JSON.Dictionary(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object2(try JSON.Dictionary(ElevenLabs.EnvironmentVariableSecretValue.coder).parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object3(try JSON.Dictionary(ElevenLabs.EnvironmentVariableAuthConnectionValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(String.coder).json(value)
                case .object2(let value): try JSON.Dictionary(ElevenLabs.EnvironmentVariableSecretValue.coder).json(value)
                case .object3(let value): try JSON.Dictionary(ElevenLabs.EnvironmentVariableAuthConnectionValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.EnvironmentVariableResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case secret
        case authConnection
        case other(String)
    }
}

extension ElevenLabs.EnvironmentVariableResponse {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case object([String: String])
        indirect case object2([String: ElevenLabs.EnvironmentVariableSecretValue])
        indirect case object3([String: ElevenLabs.EnvironmentVariableAuthConnectionValue])
        case other(JSON)
    }
}
