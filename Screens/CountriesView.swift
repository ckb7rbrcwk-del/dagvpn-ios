
import SwiftUI

struct ServerResponse: Decodable {
    let count: Int
    let servers: [VPNServer]
}

struct VPNServer: Decodable, Identifiable {
    let id: String
    let country: String
    let city: String
    let status: String
}

struct CountriesView: View {
    @State private var servers: [VPNServer] = []
    @State private var selectedServer = ""
    @State private var isLoading = true
    @State private var errorMessage = ""

    private let apiURL = "https://dagvpn-api.muradsamadov1122.workers.dev/api/servers"

    var body: some View {
        NavigationStack {
            List {
                if isLoading {
                    ProgressView("Загрузка стран...")
                } else if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                } else {
                    ForEach(servers) { server in
                        Button {
                            selectedServer = server.id
                        } label: {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(server.country)
                                        .foregroundColor(.primary)
                                    Text(server.city)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Text(server.status == "active" ? "Доступен" : "Скоро")
                                    .font(.caption)
                                    .foregroundColor(server.status == "active" ? .green : .orange)

                                if selectedServer == server.id {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("VPN Locations")
            .task {
                await loadServers()
            }
        }
    }

    private func loadServers() async {
        guard let url = URL(string: apiURL) else {
            errorMessage = "Неверный адрес API"
            isLoading = false
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(ServerResponse.self, from: data)
            servers = response.servers
            isLoading = false
        } catch {
            errorMessage = "Не удалось загрузить страны"
            isLoading = false
        }
    }
}

