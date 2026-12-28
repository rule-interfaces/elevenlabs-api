public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PodcastBulletinMode: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.PodcastBulletinMode.TypeValue
        public var bulletin: ElevenLabs.PodcastBulletinModeData

        public init(bulletin: ElevenLabs.PodcastBulletinModeData) {
            self.bulletin = bulletin
            self.type = .bulletin
        }

        private init(type: ElevenLabs.PodcastBulletinMode.TypeValue, bulletin: ElevenLabs.PodcastBulletinModeData) {
            self.type = type
            self.bulletin = bulletin
        }
    }
}

extension ElevenLabs.PodcastBulletinMode.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PodcastBulletinMode {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bulletin
    }
}
