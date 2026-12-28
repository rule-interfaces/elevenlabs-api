#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ElevenLabs_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabsContracts3.V1.History.Audio.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.History.Audio.Get.route) }
            Self.record("ElevenLabsContracts3.V1.History.Download.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.History.Download.Create.route) }
            Self.record("ElevenLabsContracts3.V1.History.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.History.List.route) }
            Self.record("ElevenLabsContracts3.V1.History.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.History.Get.route) }
            Self.record("ElevenLabsContracts3.V1.History.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.History.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.SoundGeneration.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.SoundGeneration.Create.route) }
            Self.record("ElevenLabsContracts3.V1.AudioIsolation.History.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioIsolation.History.List.route) }
            Self.record("ElevenLabsContracts3.V1.AudioIsolation.History.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioIsolation.History.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.AudioIsolation.Stream.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioIsolation.Stream.Create.route) }
            Self.record("ElevenLabsContracts3.V1.AudioIsolation.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioIsolation.Create.route) }
            Self.record("ElevenLabsContracts3.V1.AudioEffects.Catalog.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioEffects.Catalog.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Samples.Audio.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Samples.Audio.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Samples.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Samples.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.Voice.Add.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.Voice.Add.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.Voice.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.Voice.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.List.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Collections.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Collections.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Settings.Default.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Settings.Default.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Settings.Edit.Create.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Settings.Edit.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Settings.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Settings.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Accents.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Accents.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Add.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Add.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Add.Share.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Add.Share.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio.Get.route", expected: 5) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Samples.SeparateSpeakers.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Samples.SeparateSpeakers.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Train.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Train.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Pvc.Verification.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Pvc.Verification.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.List.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.Edit.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.Edit.route) }
            Self.record("ElevenLabsContracts3.V1.Voices.ReplicateToIsolatedEnvironment.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Voices.ReplicateToIsolatedEnvironment.route) }
            Self.record("ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Create.route)
            }
            Self.record("ElevenLabsContracts3.V1.TextToSpeech.Stream.Run.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToSpeech.Stream.Run.route) }
            Self.record("ElevenLabsContracts3.V1.TextToSpeech.Convert.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.TextToSpeech.Convert.route) }
            Self.record("ElevenLabsContracts3.V1.TextToSpeech.WithTimestamps.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToSpeech.WithTimestamps.route) }
            Self.record("ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("ElevenLabsContracts3.V1.TextToDialogue.Stream.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToDialogue.Stream.Create.route) }
            Self.record("ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Create.route) }
            Self.record("ElevenLabsContracts3.V1.TextToDialogue.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToDialogue.Create.route) }
            Self.record("ElevenLabsContracts3.V1.VoiceChanger.Convert.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.VoiceChanger.Convert.route) }
            Self.record("ElevenLabsContracts3.V1.VoiceChanger.Stream.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.VoiceChanger.Stream.route) }
            Self.record("ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Create.route) }
            Self.record("ElevenLabsContracts3.V1.TextToVoice.Design.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.TextToVoice.Design.Create.route) }
            Self.record("ElevenLabsContracts3.V1.TextToVoice.Stream.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToVoice.Stream.Get.route) }
            Self.record("ElevenLabsContracts3.V1.TextToVoice.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.TextToVoice.Create.route) }
            Self.record("ElevenLabsContracts3.V1.TextToVoice.Remix.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.TextToVoice.Remix.route) }
            Self.record("ElevenLabsContracts3.V1.User.Subscription.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.User.Subscription.Get.route) }
            Self.record("ElevenLabsContracts3.V1.User.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.User.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Podcasts.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Podcasts.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.List.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.List.route)
            }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Get.route)
            }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Stream.route", expected: 5) {
                Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Stream.route)
            }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Convert.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Convert.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.List.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Chapters.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Chapters.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Snapshots.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Snapshots.List.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Stream.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Stream.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Archive.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Archive.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.MutedTracks.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.MutedTracks.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.PronunciationDictionaries.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.PronunciationDictionaries.route)
            }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.List.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Update.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Content.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Content.route) }
            Self.record("ElevenLabsContracts3.V1.Studio.Projects.Convert.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Studio.Projects.Convert.route) }
            Self.record("ElevenLabsContracts3.V1.AudioNative.Settings.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.AudioNative.Settings.Get.route) }
            Self.record("ElevenLabsContracts3.V1.AudioNative.Content.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioNative.Content.Create.route) }
            Self.record("ElevenLabsContracts3.V1.AudioNative.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.AudioNative.Create.route) }
            Self.record("ElevenLabsContracts3.V1.AudioNative.ContentProjectId.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.AudioNative.ContentProjectId.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Update.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Update.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments.Update.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments.Update.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Create.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Create.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Get.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.List.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.List.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Language.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Language.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Update.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Delete.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Delete.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Create.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Create.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Update.route", expected: 3) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Update.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.List.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Project.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Project.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices.Get.route", expected: 4) {
                Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices.Get.route)
            }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Segment.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Segment.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Update.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Update.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Delete.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Delete.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Render.Create.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Render.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Get.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Language.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Language.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.MigrateSegments.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.MigrateSegments.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Transcribe.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Transcribe.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Translate.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Translate.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Resource.Dub.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Resource.Dub.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Audio.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Audio.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Transcript.Get.route", expected: 4) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Transcript.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Transcripts.Format.Get.route", expected: 5) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Transcripts.Format.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.List.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.List.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Create.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Create.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Get.route", expected: 3) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Get.route) }
            Self.record("ElevenLabsContracts3.V1.Dubbing.Delete.route", expected: 2) { Benchmark.consume(ElevenLabsContracts3.V1.Dubbing.Delete.route) }
        }
    }
#endif
