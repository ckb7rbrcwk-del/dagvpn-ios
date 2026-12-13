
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

            ProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }

            SettingsView()
                .tabItem {
                    Label("Настройки", systemImage: "gearshape.fill")
                }
        }
        .tint(Color(red: 0, green: 0.75, blue: 0.65))
        .preferredColorScheme(.dark)
    }
}
