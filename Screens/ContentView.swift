
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Главная", systemImage: "house.fill")
                }

            CountriesView()
                .tabItem {
                    Label("Страны", systemImage: "globe")
                }

            WhitelistView()
                .tabItem {
                    Label("Белый список", systemImage: "list.bullet")
                }

            SettingsView()
                .tabItem {
                    Label("Настройки", systemImage: "gearshape.fill")
                }
        }
        .tint(.green)
    }
}

struct HomeView: View {
    @State private var isConnected = false

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.07, blue: 0.09)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("DAGVPN")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)

                Text("YOUR NETWORK. YOUR CONTROL.")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.gray)

                Spacer()

                Text(isConnected ? "Connected" : "Disconnected")
                    .font(.title2.bold())
                    .foregroundColor(isConnected ? .green : .gray)

                Button {
                    isConnected.toggle()
                } label: {
                    Image(systemName: "power")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 120, height: 120)
                        .background(isConnected ? Color.red : Color.green)
                        .clipShape(Circle())
                }

                Text("DAGVPN VPN Client")
                    .foregroundColor(.white)

                Text("Выбери страну во вкладке «Страны»")
                    .font(.caption)
                    .foregroundColor(.gray)

                Spacer()

                Text("DAGVPN • Version 1.0")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
        }
    }
}
