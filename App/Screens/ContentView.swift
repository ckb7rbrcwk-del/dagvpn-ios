
import SwiftUI

struct ContentView: View {
    @State private var selectedCountry = "France — Paris"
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
    @Environment(\.openURL) private var openURL

    private let accent = Color(red: 0, green: 0.75, blue: 0.65)

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        header

                        accountCard

                        subscriptionCard

                        vpnKeyCard

                        supportButton

                        Text("DAGVPN • YOUR NETWORK. YOUR CONTROL.")
                            .font(.caption2)
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 10)
                    }
                    .padding()
                }
            }
            .navigationTitle("Личный кабинет")
        }
        .tint(accent)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("DAGVPN")
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(accent)

            Text("Управляйте своим аккаунтом и подпиской")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
    }

    private var accountCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("АККАУНТ", systemImage: "person.crop.circle")
                .font(.caption.bold())
                .foregroundColor(accent)

            Text("Telegram не подключён")
                .font(.title3.bold())
                .foregroundColor(.white)

            Text("Подключите Telegram, чтобы связать личный кабинет с вашим аккаунтом DAGVPN.")
                .font(.subheadline)
                .foregroundColor(.gray)

            Button {
                openTelegram()
            } label: {
                Label("Открыть Telegram", systemImage: "paperplane.fill")
                    .font(.headline)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(accent)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var subscriptionCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            Label("МОЯ ПОДПИСКА", systemImage: "crown.fill")
                .font(.caption.bold())
                .foregroundColor(accent)

            Text("Нет активной подписки")
                .font(.title3.bold())
                .foregroundColor(.white)

            Divider().overlay(Color.gray.opacity(0.4))

            infoRow("Тариф", "Не оформлен")
            infoRow("Действует до", "—")
            infoRow("Осталось дней", "—")
        }
        .padding()
        .background(Color(red: 0.07, green: 0.12, blue: 0.11))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var vpnKeyCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("МОЙ VPN-КЛЮЧ", systemImage: "key.fill")
                .font(.caption.bold())
                .foregroundColor(accent)

            Text("Ключ пока не выдан")
                .font(.headline)
                .foregroundColor(.white)

            Text("После подключения аккаунта и оформления подписки здесь появится ваша конфигурация VPN.")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var supportButton: some View {
        Button {
            if let url = URL(string: "https://t.me/DAGVPN105") {
                openURL(url)
            }
        } label: {
            Label("Поддержка DAGVPN", systemImage: "headset")
                .font(.headline)
                .foregroundColor(accent)
                .frame(maxWidth: .infinity)
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(accent, lineWidth: 1)
                }
        }
    }

    private func infoRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)

            Spacer()

            Text(value)
                .foregroundColor(.white)
        }
        .font(.subheadline)
    }

    private func openTelegram() {
        if let url = URL(string: "https://t.me/DAGVPN_Official_Bot?start=link_account") {
            openURL(url)
        }
    }
}
