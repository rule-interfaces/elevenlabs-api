import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEnginePublicJwk: Hashable, Sendable, JSON.Coded {
        public var kid: String
        @Absent(ElevenLabs.SpeechEnginePublicJwk.Kty.akp)
        public let kty: ElevenLabs.SpeechEnginePublicJwk.Kty
        @Absent(ElevenLabs.SpeechEnginePublicJwk.Alg.mlDsa44)
        public let alg: ElevenLabs.SpeechEnginePublicJwk.Alg
        @Absent(ElevenLabs.SpeechEnginePublicJwk.Use.sig)
        public let use: ElevenLabs.SpeechEnginePublicJwk.Use
        public var pub: String

        public init(kid: String, pub: String) {
            self.kid = kid
            self.pub = pub
            self.kty = .akp
            self.alg = .mlDsa44
            self.use = .sig
        }

        private init(kid: String, kty: ElevenLabs.SpeechEnginePublicJwk.Kty, alg: ElevenLabs.SpeechEnginePublicJwk.Alg, use: ElevenLabs.SpeechEnginePublicJwk.Use, pub: String) {
            self.kid = kid
            self.kty = kty
            self.alg = alg
            self.use = use
            self.pub = pub
        }
    }
}

extension ElevenLabs.SpeechEnginePublicJwk.Kty {
    public var description: String { rawValue }
}

extension ElevenLabs.SpeechEnginePublicJwk.Alg {
    public var description: String { rawValue }
}

extension ElevenLabs.SpeechEnginePublicJwk.Use {
    public var description: String { rawValue }
}

extension ElevenLabs.SpeechEnginePublicJwk {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case akp = "AKP"
    }
}

extension ElevenLabs.SpeechEnginePublicJwk {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mlDsa44 = "ML-DSA-44"
    }
}

extension ElevenLabs.SpeechEnginePublicJwk {
    public enum Use: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sig
    }
}
