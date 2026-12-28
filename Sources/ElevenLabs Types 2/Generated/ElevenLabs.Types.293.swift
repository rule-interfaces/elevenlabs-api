public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisCharging: Hashable, Sendable, JSON.Coded {
        public var total: ElevenLabs.AnalysisRunningTotal
        public var lastRun: ElevenLabs.AnalysisRunSnapshot

        public init(total: ElevenLabs.AnalysisRunningTotal, lastRun: ElevenLabs.AnalysisRunSnapshot) {
            self.total = total
            self.lastRun = lastRun
        }
    }
}
