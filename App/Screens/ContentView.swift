
import SwiftUI

struct ContentView: View {
    @State private var selectedCountry = "France"
    @State private var selectedTab = 0

    private let accent = Color(red: 0, green: 0.75, blue: 0.65)

    private let countries = [
        "France — Paris",
        "Germany — Frankfurt",
        "Netherlands — Amsterdam",
        "United States — New York",
        "United Kingdom — London",
        "Japan — Tokyo",
        "Turkey — Istanbul",
        "Poland — Warsaw",
        "Spain — Madrid",
        "Italy — Milan"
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
            Color.black.ignoresSafeArea()

            VStack(spacing: 25) {
                Text("DAGVPN")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(accent)

                Text("YOUR NETWORK. YOUR CONTROL.")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.gray)

                Spacer()

                Image(systemName: "lock.shield.fill")
                    .font(.system(size: 65))
                    .foregroundColor(accent)

                Text("VPN пока не подключён")
                    .font(.title2.bold())
                    .foregroundColor(.white)

                Text("Серверы и VPN-модуль ещё находятся в настройке.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)

                Button {
                    selectedTab = 1
                } label: {
                    Text("Выбрать страну")
                        .font(.headline)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(accent)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Text("Выбранная страна: \(selectedCountry)")
                    .foregroundColor(.white)

                Spacer()

                Text("DAGVPN • Premium VPN")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(25)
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
                                    Image(systemName: "checkmark.circle.fill")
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

private struct ProfileView: View {
    private let accent = Color(red: 0, green: 0.75, blue: 0.65)

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 22) {
                        Text("DAGVPN")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(accent)

                        VStack(alignment: .leading, spacing: 14) {
                            Text("МОЯ ПОДПИСКА")
                                .font(.caption)
                                .foregroundColor(.gray)

                            Text("Нет активной подписки")
                                .font(.title3.bold())
                                .foregroundColor(.white)

                            Divider()

                            infoRow("Тариф", "Не оформлен")
                            infoRow("Осталось", "—")
                            infoRow("Аккаунт", "Не авторизован")
                        }
                        .padding()
                        .background(Color(red: 0.07, green: 0.12, blue: 0.11))
                        .clipShape(RoundedRectangle(cornerRadius: 18))

                        VStack(alignment: .leading, spacing: 10) {
                            Label(
                                "Демонстрационный режим",
                                systemImage: "info.circle.fill"
                            )
                            .foregroundColor(accent)
                            .font(.headline)

                            Text("Telegram-авторизация, оплата и выдача VPN-ключей будут добавлены после подключения серверной части.")
                                .foregroundColor(.gray)
                                .font(.subheadline)
                        }
                        .padding()
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                        Text("DAGVPN • Premium VPN")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity)
                    }
                    .padding()
                }
            }
            .navigationTitle("Профиль")
        }
        .tint(accent)
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)

            Spacer()

            Text(value)
                .foregroundColor(.white)
        }
    }
}
