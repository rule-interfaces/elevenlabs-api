public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSecretDependenciesResponseModel: Hashable, Sendable, JSON.Coded {
        public var dependencies: ElevenLabs.GetSecretDependenciesResponseModel.Dependencies
        public var nextCursor: String?

        public init(dependencies: ElevenLabs.GetSecretDependenciesResponseModel.Dependencies, nextCursor: String? = nil) {
            self.dependencies = dependencies
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("available") { return .dependentAvailableToolIdentifier(try ElevenLabs.DependentAvailableToolIdentifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .dependentUnknownToolIdentifier(try ElevenLabs.DependentUnknownToolIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dependentAvailableToolIdentifier(let value): try ElevenLabs.DependentAvailableToolIdentifier.coder.json(value)
                case .dependentUnknownToolIdentifier(let value): try ElevenLabs.DependentUnknownToolIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList2 {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("available") { return .dependentAvailableAgentIdentifier(try ElevenLabs.DependentAvailableAgentIdentifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .dependentUnknownAgentIdentifier(try ElevenLabs.DependentUnknownAgentIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dependentAvailableAgentIdentifier(let value): try ElevenLabs.DependentAvailableAgentIdentifier.coder.json(value)
                case .dependentUnknownAgentIdentifier(let value): try ElevenLabs.DependentUnknownAgentIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetSecretDependenciesResponseModel.Dependencies {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .anyList(try JSON.Array(ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .anyList2(try JSON.Array(ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList2.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .dependentPhoneNumberIdentifierList(try JSON.Array(ElevenLabs.DependentPhoneNumberIdentifier.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyList(let value): try JSON.Array(ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList.coder).json(value)
                case .anyList2(let value): try JSON.Array(ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList2.coder).json(value)
                case .dependentPhoneNumberIdentifierList(let value): try JSON.Array(ElevenLabs.DependentPhoneNumberIdentifier.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetSecretDependenciesResponseModel.Dependencies {
    public enum AnyList: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableToolIdentifier(ElevenLabs.DependentAvailableToolIdentifier)
        indirect case dependentUnknownToolIdentifier(ElevenLabs.DependentUnknownToolIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.GetSecretDependenciesResponseModel.Dependencies {
    public enum AnyList2: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableAgentIdentifier(ElevenLabs.DependentAvailableAgentIdentifier)
        indirect case dependentUnknownAgentIdentifier(ElevenLabs.DependentUnknownAgentIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.GetSecretDependenciesResponseModel {
    public enum Dependencies: Hashable, Sendable, JSON.Coded {
        indirect case anyList([ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList])
        indirect case anyList2([ElevenLabs.GetSecretDependenciesResponseModel.Dependencies.AnyList2])
        indirect case dependentPhoneNumberIdentifierList([ElevenLabs.DependentPhoneNumberIdentifier])
        case other(JSON)
    }
}
