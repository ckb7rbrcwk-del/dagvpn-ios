
import SwiftUI

struct SettingsView: View {
    @State private var killSwitch = true
    @State private var autoConnect = true
    @State private var dnsProtection = true

    var body: some View {
        NavigationStack {
            Form {
                Section("Connection") {
                    Toggle("Kill Switch", isOn: $killSwitch)
                    Toggle("Auto Connect", isOn: $autoConnect)
                    Toggle("DNS Protection", isOn: $dnsProtection)
                }

                Section("About DAGVPN") {
                    LabeledContent("Version", value: "1.0.0")
                    LabeledContent("Protocol", value: "WireGuard")
                    LabeledContent("Developer", value: "DAGVPN")
                }
            }
            .navigationTitle("Settings")
        }
    }
}
