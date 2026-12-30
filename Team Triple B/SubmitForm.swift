import SwiftUI
import AVFAudio

struct SubmitForm: View {
    @State private var name = ""
    @State private var age = 13
    @State private var selectedLandmark: BelleIsleLandmark?
    @State private var isRecording = false
    @State private var hasRecording = false
    @State private var showingThankYou = false
    @State private var recordingError: String?

    @State private var recorder: AVAudioRecorder?

    private let ages = Array(13...100)
    @State private var selectedPrompt = "What is a special memory you have at this place?"
    private let prompts = [
        "What is a special memory you have at this place?",
        "What do you like most about this landmark?",
        "How has this place changed over time?",
        "What would you tell someone visiting here for the first time?",
        "Why is this place important to you?"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Text("Share Your Voice")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 12)
                    Text("This section is not fully setup, submission are voided")
                        .font(.largeTitle)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 12)

                    VStack(alignment: .leading, spacing: 8) {
                        fieldTitle("Name")
                        TextField("First name or initials", text: $name)
                            .textContentType(.givenName)
                            .textInputAutocapitalization(.words)
                            .padding(14)
                            .background(.background, in: RoundedRectangle(cornerRadius: 12))
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        fieldTitle("Age")
                        Picker("Age", selection: $age) {
                            ForEach(ages, id: \.self) { value in
                                Text("\(value)").tag(value)
                            }
                        }
                        .pickerStyle(.wheel)
                        .frame(height: 120)
                        .clipped()
                        .background(.background, in: RoundedRectangle(cornerRadius: 12))
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        fieldTitle("Landmark")
                        Menu {
                            ForEach(BelleIsleLandmark.allCases) { landmark in
                                Button(landmark.rawValue) {
                                    selectedLandmark = landmark
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedLandmark?.rawValue ?? "Choose a landmark")
                                    .foregroundStyle(selectedLandmark == nil ? .secondary : .primary)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.secondary)
                            }
                            .padding(14)
                            .background(.background, in: RoundedRectangle(cornerRadius: 12))
                        }
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        fieldTitle("Prompt")
                        Menu {
                            ForEach(prompts, id: \.self) { prompt in
                                Button(prompt) {
                                    selectedPrompt = prompt
                                }
                            }
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                Text(selectedPrompt)
                                    .font(.body)
                                    .multilineTextAlignment(.leading)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                Image(systemName: "chevron.down")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.secondary)
                                    .padding(.top, 2)
                            }
                            .frame(minHeight: 48)
                            .padding(14)
                            .background(.background, in: RoundedRectangle(cornerRadius: 12))
                        }
                    }

                    VStack(spacing: 12) {
                        Button {
                            Task { await toggleRecording() }
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: isRecording ? "stop.circle.fill" : "mic.circle.fill")
                                    .font(.title2)
                                Text(recordButtonTitle)
                                    .font(.headline)
                            }
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(isRecording ? Color.red : Color.teal, in: RoundedRectangle(cornerRadius: 14))
                        }

                        if let recordingError {
                            Text(recordingError)
                                .font(.footnote)
                                .foregroundStyle(.red)
                                .multilineTextAlignment(.center)
                        }

                        Button {
                            showingThankYou = true
                        } label: {
                            Text("Submit")
                                .font(.headline)
                                .foregroundStyle(.teal)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 15)
                                .background(.teal.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
                        }
                        .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || selectedLandmark == nil || !hasRecording)
                        .opacity(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || selectedLandmark == nil || !hasRecording ? 0.5 : 1)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 125)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
            .sheet(isPresented: $showingThankYou) {
                ThankYouSheet()
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
            }
        }
    }

    private var recordButtonTitle: String {
        if isRecording { return "Stop Recording" }
        return hasRecording ? "Record Again" : "Record Your Voice"
    }

    private func fieldTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(.primary)
    }

    @MainActor
    private func toggleRecording() async {
        recordingError = nil

        if isRecording {
            recorder?.stop()
            isRecording = false
            hasRecording = true
            return
        }

        guard await AVAudioApplication.requestRecordPermission() else {
            recordingError = "Microphone access is needed to record your voice."
            return
        }

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.record, mode: .default)
            try session.setActive(true)

            let url = FileManager.default.temporaryDirectory
                .appendingPathComponent("belle-isle-voice-\(UUID().uuidString).m4a")
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 44100,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]

            let newRecorder = try AVAudioRecorder(url: url, settings: settings)
            guard newRecorder.record() else {
                recordingError = "Could not start recording. Please try again."
                return
            }
            recorder = newRecorder
            isRecording = true
            hasRecording = false
        } catch {
            recordingError = "Could not start recording. Please try again."
        }
    }
}

private struct ThankYouSheet: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 48))
                .foregroundStyle(.teal)
            Text("Thank you!")
                .font(.title.bold())
            Text("This process is not fully set up currently so your submission has been voided.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    SubmitForm()
}
