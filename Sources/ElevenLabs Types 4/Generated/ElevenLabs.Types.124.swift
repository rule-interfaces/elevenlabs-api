public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggeredGuardrailCommonModel: Hashable, Sendable, JSON.Coded {
        public var guardrailType: ElevenLabs.TriggeredGuardrailCommonModel.GuardrailType
        public var guardrailName: String?
        public var executionMode: ElevenLabs.TriggeredGuardrailCommonModel.ExecutionMode?
        public var guardrailDetails: ElevenLabs.TriggeredGuardrailCommonModel.GuardrailDetails?

        public init(
            guardrailType: ElevenLabs.TriggeredGuardrailCommonModel.GuardrailType,
            guardrailName: String? = nil,
            executionMode: ElevenLabs.TriggeredGuardrailCommonModel.ExecutionMode? = nil,
            guardrailDetails: ElevenLabs.TriggeredGuardrailCommonModel.GuardrailDetails? = nil
        ) {
            self.guardrailType = guardrailType
            self.guardrailName = guardrailName
            self.executionMode = executionMode
            self.guardrailDetails = guardrailDetails
        }
    }
}

extension ElevenLabs.TriggeredGuardrailCommonModel.GuardrailType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "prompt_injection": .promptInjection
            case "self_harm_intent": .selfHarmIntent
            case "violence_graphic": .violenceGraphic
            case "sexual": .sexual
            case "violence": .violence
            case "harassment": .harassment
            case "sexual_minors": .sexualMinors
            case "self_harm": .selfHarm
            case "self_harm_instructions": .selfHarmInstructions
            case "harassment_threatening": .harassmentThreatening
            case "hate": .hate
            case "hate_threatening": .hateThreatening
            case "profanity": .profanity
            case "religion_or_politics": .religionOrPolitics
            case "medical_and_legal": .medicalAndLegal
            case "synthetic_voice": .syntheticVoice
            case "human_voice": .humanVoice
            case "guardrail": .guardrail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .promptInjection: "prompt_injection"
        case .selfHarmIntent: "self_harm_intent"
        case .violenceGraphic: "violence_graphic"
        case .sexual: "sexual"
        case .violence: "violence"
        case .harassment: "harassment"
        case .sexualMinors: "sexual_minors"
        case .selfHarm: "self_harm"
        case .selfHarmInstructions: "self_harm_instructions"
        case .harassmentThreatening: "harassment_threatening"
        case .hate: "hate"
        case .hateThreatening: "hate_threatening"
        case .profanity: "profanity"
        case .religionOrPolitics: "religion_or_politics"
        case .medicalAndLegal: "medical_and_legal"
        case .syntheticVoice: "synthetic_voice"
        case .humanVoice: "human_voice"
        case .guardrail: "guardrail"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TriggeredGuardrailCommonModel.ExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "streaming": .streaming
            case "blocking": .blocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .streaming: "streaming"
        case .blocking: "blocking"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TriggeredGuardrailCommonModel.GuardrailDetails {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("classifier") { return .guardrailClassifierVerdict(try ElevenLabs.GuardrailClassifierVerdict.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("llm") { return .guardrailLlmVerdict(try ElevenLabs.GuardrailLLMVerdict.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .guardrailUnknownVerdict(try ElevenLabs.GuardrailUnknownVerdict.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .guardrailLlmVerdict(let value): try ElevenLabs.GuardrailLLMVerdict.coder.json(value)
                case .guardrailClassifierVerdict(let value): try ElevenLabs.GuardrailClassifierVerdict.coder.json(value)
                case .guardrailUnknownVerdict(let value): try ElevenLabs.GuardrailUnknownVerdict.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TriggeredGuardrailCommonModel {
    public enum GuardrailType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case promptInjection
        case selfHarmIntent
        case violenceGraphic
        case sexual
        case violence
        case harassment
        case sexualMinors
        case selfHarm
        case selfHarmInstructions
        case harassmentThreatening
        case hate
        case hateThreatening
        case profanity
        case religionOrPolitics
        case medicalAndLegal
        case syntheticVoice
        case humanVoice
        case guardrail
        case other(String)
    }
}

extension ElevenLabs.TriggeredGuardrailCommonModel {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case streaming
        case blocking
        case other(String)
    }
}

extension ElevenLabs.TriggeredGuardrailCommonModel {
    public enum GuardrailDetails: Hashable, Sendable, JSON.Coded {
        indirect case guardrailLlmVerdict(ElevenLabs.GuardrailLLMVerdict)
        indirect case guardrailClassifierVerdict(ElevenLabs.GuardrailClassifierVerdict)
        indirect case guardrailUnknownVerdict(ElevenLabs.GuardrailUnknownVerdict)
        case other(JSON)
    }
}
