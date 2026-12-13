
import SwiftUI

struct ContentView: View {
    @State private var selectedCountry = "France"
    @State private var isConnected = false
    @State private var selectedTab = 0

    private let accent = Color(red: 0, green: 0.75, blue: 0.65)

    private let countries = [
        "France", "Germany", "Netherlands",
        "United States", "United Kingdom",
        "Japan", "Turkey", "Poland"
    ]

    var body: some View {
        TabView(selection: $selectedTab) {
            homeView
                .tabItem {
                    Label("Главная", systemImage: "house.fill")
                }
                .tag(0)

            countriesView
                .tabItem {
                    Label("Страны", systemImage: "globe")
                }
                .tag(1)

            ProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }
                .tag(2)
        }
        .tint(accent)
        .preferredColorScheme(.dark)
    }

    private var homeView: some View {
        ZStack {
            Color(red: 0.04, green: 0.07, blue: 0.09)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("DAGVPN")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(accent)

                Text("YOUR NETWORK. YOUR CONTROL.")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.gray)

                Spacer()

                Text(isConnected ? "Connected" : "Disconnected")
                    .font(.title2.bold())
                    .foregroundColor(isConnected ? accent : .gray)

                Button {
                    isConnected.toggle()
                } label: {
                    Image(systemName: "power")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 115, height: 115)
                        .background(isConnected ? Color.red : accent)
                        .clipShape(Circle())
                }

                Text("Текущая страна: \(selectedCountry)")
                    .foregroundColor(.white)

                Button("Выбрать страну") {
                    selectedTab = 1
                }
                .foregroundColor(accent)

                Spacer()

                Text("DAGVPN • Premium VPN")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
        }
    }

    private var countriesView: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                List {
                    ForEach(countries, id: \.self) { country in
                        Button {
                            selectedCountry = country
                            selectedTab = 0
                        } label: {
                            HStack {
                                Text(country)
                                    .foregroundColor(.white)

                                Spacer()

                                if selectedCountry == country {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(accent)
                                }
                            }
                        }
                        .listRowBackground(Color.white.opacity(0.06))
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Страны")
        }
    }
}
