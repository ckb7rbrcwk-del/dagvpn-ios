
import SwiftUI

struct WhitelistView: View {
    @State private var domain = ""
    @State private var domains: [String] = []

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("DAGVPN Whitelist")
                    .font(.title2.bold())

                TextField("Enter domain (example.com)", text: $domain)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()

                Button("Add Domain") {
                    let value = domain
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .lowercased()

                    guard !value.isEmpty,
                          !domains.contains(value) else {
                        return
                    }

                    domains.append(value)
                    domain = ""
                }
                .buttonStyle(.borderedProminent)

                List {
                    ForEach(domains, id: \.self) { item in
                        Text(item)
                    }
                    .onDelete { offsets in
                        domains.remove(atOffsets: offsets)
                    }
                }

                Text("Domain rules are not active until connected to the VPN engine.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .navigationTitle("Whitelist")
        }
    }
}
