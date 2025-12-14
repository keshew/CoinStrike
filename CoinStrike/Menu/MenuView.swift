import SwiftUI

struct MenuView: View {
    @StateObject var menuModel =  MenuViewModel()
    @Binding var selectedTab: CustomTabBar.TabType
    @State var coin = UserDefaultsManager.shared.coins
    @ObservedObject private var soundManager = SoundManager.shared
    
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 9/255, green: 9/255, blue: 116/255),
                                        Color(red: 49/255, green: 48/255, blue: 134/255)], startPoint: .top, endPoint: .bottom)
                Image("bgMenu")
                    .resizable()
                
                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 45/255, green: 45/255, blue: 184/255),
                                                  Color(red: 20/255, green: 20/255, blue: 83/255)], startPoint: .leading, endPoint: .trailing))
                    .frame(height: 120)
            }
            .ignoresSafeArea()
            
            VStack {
                HStack(spacing: 35) {
                    Spacer()
                    
                    Text("GAME NAME")
                        .font(.custom("BebasNeue-Regular", size: 32))
                        .foregroundStyle(.white)
                    
                    Button(action: {
                        soundManager.toggleMusic()
                    }) {
                        Circle()
                            .stroke(.white, lineWidth: 1.5)
                            .overlay {
                                Image(systemName: soundManager.isMusicEnabled ? "speaker.wave.3.fill" : "speaker.fill")
                                    .font(.custom("BebasNeue-Regular", size: 14))
                                    .foregroundStyle(.white)
                            }
                            .frame(width: 34, height: 34)
                    }
                    
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(.white)
                            .overlay {
                                Text("\(coin)")
                                    .foregroundStyle(LinearGradient(colors: [Color(red: 248/255, green: 54/255, blue: 1/255),
                                                                  Color(red: 250/255, green: 212/255, blue: 36/255)], startPoint: .leading, endPoint: .trailing))
                                    .font(.custom("BebasNeue-Regular", size: 22))
                                    .offset(x: 8, y: 1)
                            }
                            .frame(width: 80, height: 30)
                            .cornerRadius(20)
                        
                        Image("coins")
                            .resizable()
                            .frame(width: 39, height: 39)
                            .offset(x: -10)
                    }
                }
                .padding(.horizontal)
                .padding(.top, UIScreen.main.bounds.width > 700 ? 50 : 5)
                
                ScrollView(showsIndicators: false) {
                    VStack {
                        Text("Slots Games")
                            .font(.custom("BebasNeue-Regular", size: 32))
                            .foregroundStyle(.white)
                        
                        Button(action: {
                            selectedTab = .Slots
                        }) {
                            Image("slotG")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 300, height: 200)
                        }
                        
                        Text("Crash Games")
                            .font(.custom("BebasNeue-Regular", size: 32))
                            .foregroundStyle(.white)
                        
                        Button(action: {
                            selectedTab = .Crash
                        }) {
                            Image("crashG")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 300, height: 200)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    MenuView(selectedTab: .constant(.Menu))
}

