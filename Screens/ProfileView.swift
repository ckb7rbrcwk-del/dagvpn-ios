
import SwiftUI

struct ProfileView: View {
    private let accent = Color(red: 0, green: 0.75, blue: 0.65)
    private let backgroundColor = Color.black

    var body: some View {
        NavigationStack {
            ZStack {
                backgroundColor.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 22) {
                        HStack {
                            Text("DAGVPN")
                                .font(.system(size: 27, weight: .bold))
                                .foregroundColor(accent)

                            Spacer()

                            Image(systemName: "person.crop.circle.fill")
                                .font(.system(size: 30))
                                .foregroundColor(accent)
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            Text("МОЯ ПОДПИСКА")
                                .font(.caption)
                                .foregroundColor(.gray)

                            Text("Активна")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(accent)

                            Text("Управляйте своей подпиской DAGVPN")
                                .foregroundColor(.white)

                            Divider().overlay(Color.gray)

                            HStack {
                                Text("Тариф")
                                Spacer()
                                Text("Не оформлен")
                            }

                            HStack {
                                Text("Осталось")
                                Spacer()
                                Text("—")
                            }
                        }
                        .foregroundColor(.white)
                        .padding()
                        .background(Color(red: 0.07, green: 0.12, blue: 0.11))
                        .cornerRadius(18)

                        VStack(spacing: 14) {
                            profileButton("Продлить подписку", icon: "arrow.clockwise")
                            profileButton("Мои VPN-ключи", icon: "key.fill")
                            profileButton("Выбрать страну", icon: "globe")
                            profileButton("История покупок", icon: "clock.fill")
                            profileButton("Реферальная программа", icon: "gift.fill")
                            profileButton("Поддержка", icon: "headset")
                        }

                        Text("DAGVPN • Premium VPN")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.top, 10)
                    }
                    .padding()
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private func profileButton(_ title: String, icon: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(accent)
                .frame(width: 28)

            Text(title)
                .foregroundColor(.white)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white.opacity(0.07))
        .cornerRadius(14)
    }
}
