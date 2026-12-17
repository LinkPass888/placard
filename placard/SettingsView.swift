import SwiftUI
import UIKit

struct PlacardSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var backend: ExploitBackend = SandboxAccess.backend
    @State private var tokenInput = ""
    @State private var tokenPaths: [String] = SandboxTokenStore.activeTokenPaths
    @State private var tokenMessage: String?

    private var availableBackends: [ExploitBackend] {
        let version = ProcessInfo.processInfo.operatingSystemVersion
        return ExploitBackend.allCases.filter { $0.isSupported(on: version) }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Exploit", selection: $backend) {
                        ForEach(availableBackends) { option in
                            Text(option.title).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                    LabeledContent("Supported Systems", value: backend.systemRequirement)
                } header: {
                    Text("Sandbox Exploit")
                } footer: {
                    Text("hotd0g works without an App Group; worse_query requires a provisioning profile that includes one.")
                }

                Section {
                    TextEditor(text: $tokenInput)
                        .font(.caption.monospaced())
                        .frame(minHeight: 88)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .overlay(alignment: .topLeading) {
                            if tokenInput.isEmpty {
                                Text("Paste hotd0g tokens here, one per line")
                                    .font(.caption.monospaced())
                                    .foregroundStyle(.tertiary)
                                    .padding(.top, 8)
                                    .padding(.leading, 5)
                                    .allowsHitTesting(false)
                            }
                        }
                    Button {
                        importTokens(tokenInput)
                    } label: {
                        Label("Import Tokens", systemImage: "square.and.arrow.down")
                    }
                    .disabled(tokenInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    Button {
                        pasteFromClipboard()
                    } label: {
                        Label("Paste from Clipboard", systemImage: "doc.on.clipboard")
                    }
                    if !tokenPaths.isEmpty {
                        Button(role: .destructive) {
                            clearTokens()
                        } label: {
                            Label("Clear Tokens", systemImage: "trash")
                        }
                    }
                } header: {
                    Text("hotd0g Token")
                } footer: {
                    Text("Tokens issued by the blobswap helper app let Placard open the covered paths without the hotd0g XPC chain.")
                }

                if !tokenPaths.isEmpty {
                    Section("Active Tokens") {
                        ForEach(tokenPaths, id: \.self) { path in
                            Text(path)
                                .font(.caption.monospaced())
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section("Credits") {
                    Link(destination: URL(string: "https://github.com/lostfnm/hotd0g")!) {
                        Label("lostfnm / hotd0g", systemImage: "link")
                    }
                    Link(destination: URL(string: "https://github.com/forcequitOS/worse_query")!) {
                        Label("forcequitOS / worse_query", systemImage: "link")
                    }
                    Link(destination: URL(string: "https://github.com/YangJiiii/blobswap")!) {
                        Label("YangJiiii / blobswap", systemImage: "link")
                    }
                    Link(destination: URL(string: "https://github.com/frs0n/placard")!) {
                        Label("frs0n / placard", systemImage: "link")
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .onChange(of: backend) { _, newValue in
                guard newValue != SandboxAccess.backend else { return }
                SandboxAccess.backend = newValue
                SandboxAccess.resetGrantCache()
            }
            .alert("hotd0g Token", isPresented: Binding(
                get: { tokenMessage != nil },
                set: { if !$0 { tokenMessage = nil } }
            )) {
                Button("OK", role: .cancel) { tokenMessage = nil }
            } message: {
                Text(tokenMessage ?? "")
            }
        }
    }

    private func importTokens(_ raw: String) {
        let result = SandboxTokenStore.importTokens(raw)
        tokenPaths = SandboxTokenStore.activeTokenPaths
        if result.consumed > 0 {
            tokenInput = ""
            tokenMessage = String(localized: "Tokens imported.")
        } else {
            tokenMessage = String(localized: "No valid tokens were found.")
        }
    }

    private func pasteFromClipboard() {
        guard let raw = UIPasteboard.general.string?.trimmingCharacters(in: .whitespacesAndNewlines),
              !raw.isEmpty else {
            tokenMessage = String(localized: "Clipboard is empty.")
            return
        }
        tokenInput = raw
        importTokens(raw)
    }

    private func clearTokens() {
        SandboxTokenStore.clearImportedTokens()
        tokenPaths = SandboxTokenStore.activeTokenPaths
        tokenMessage = String(localized: "Tokens cleared.")
    }
}

#Preview {
    PlacardSettingsView()
}
