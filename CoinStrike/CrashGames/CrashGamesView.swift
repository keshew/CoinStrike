import SwiftUI

struct CrashGamesView: View {
    @StateObject var crashGamesModel =  CrashGamesViewModel()
    var games = [Games(image: "crash1", name: "Coin Strike"), Games(image: "crash2", name: "Mines or Money"),Games(image: "slot4", name: "BlastPoint X"),
                 Games(image: "slot5", name: "Boost Breaker"),Games(image: "slot4", name: "Turbo Climb"),Games(image: "slot5", name: "Infinity Ascent"),
                 Games(image: "slot4", name: "Astro Crash"),Games(image: "slot5", name: "Quantum Coins"),Games(image: "slot4", name: "HighLine Boom")]
    @State var showAlert = false
    @State var isSlot1 = false
    @State var isSlot2 = false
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
                    VStack(spacing: 23) {
                        Text("Crash Games")
                            .font(.custom("BebasNeue-Regular", size: 32))
                            .foregroundStyle(.white)
                        
                        ForEach(0..<9, id: \.self) { index in
                            let game = games[index]
                            
                            if index <= 1 {
                                VStack {
                                    Button(action: {
                                        switch index  {
                                        case 0: isSlot1 = true
                                        case 1: isSlot2 = true
                                        default:
                                            isSlot1 = true
                                        }
                                    }) {
                                        Image(game.image)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 300, height: 200)
                                    }
                                    
                                    Text(game.name)
                                        .font(.custom("BebasNeue-Regular", size: 24))
                                        .foregroundStyle(.white)
                                }
                            } else {
                                VStack {
                                    Button(action: {
                                        showAlert = true
                                    }) {
                                        Image(game.image)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 300, height: 200)
                                    }
                                    .alert("Not enough coins", isPresented: $showAlert) {
                                        Button("OK") {}
                                    }
                                    
                                    HStack {
                                        Image("locked")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 20, height: 24)
                                        
                                        Text(game.name)
                                            .font(.custom("BebasNeue-Regular", size: 24))
                                            .foregroundStyle(.white)
                                        
                                        Spacer()
                                        
                                        HStack {
                                            Text("1.000.000")
                                                .font(.custom("BebasNeue-Regular", size: 14))
                                                .foregroundStyle(.white)
                                            
                                            Image("coins")
                                                .resizable()
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: 18, height: 18)
                                        }
                                    }
                                    .padding(.horizontal)
                                }
                                .frame(width: 300)
                            }
                        }
                        
                        Color.clear.frame(height: 80)
                    }
                }
            }
        }
        .fullScreenCover(isPresented: $isSlot1) {
            RocketRoyaleView()
        }
        .fullScreenCover(isPresented: $isSlot2) {
            MinesOrMoneyView()
        }
        .onAppear {
            NotificationCenter.default.addObserver(forName: Notification.Name("RefreshData"), object: nil, queue: .main) { _ in
                coin = UserDefaultsManager.shared.coins
            }
        }
    }
}

#Preview {
    CrashGamesView()
}

