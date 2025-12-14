import SwiftUI

struct RocketRoyaleView: View {
    @StateObject var viewModel =  RocketRoyaleViewModel()
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject private var soundManager = SoundManager.shared
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ZStack(alignment: .top) {
                Image("bgRocket")
                    .resizable()
                
                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 45/255, green: 45/255, blue: 184/255),
                                                  Color(red: 20/255, green: 20/255, blue: 83/255)], startPoint: .leading, endPoint: .trailing))
                    .frame(height: 120)
            }
            .ignoresSafeArea()
            
            Image("rocket")
                .resizable()
                .frame(width: UIScreen.main.bounds.width > 700 ? 500 : 350 ,height: 600)
                .ignoresSafeArea()
                .rotationEffect(.degrees(viewModel.isFlying ? -15 : 0))
                .scaleEffect(viewModel.isFlying ? 1.1 : 1.0)
                .offset(x: viewModel.isFlying ? -50 : 0, y: viewModel.isFlying ? -30 : 0)
                .animation(.easeInOut(duration: 0.3), value: viewModel.isFlying)
            
            VStack {
                HStack(spacing: 35) {
                    Button(action: {
                        NotificationCenter.default.post(name: Notification.Name("RefreshData"), object: nil)
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Circle()
                            .stroke(.white, lineWidth: 1.5)
                            .overlay {
                                Image(systemName: "arrow.left")
                                    .font(.custom("BebasNeue-Regular", size: 14))
                                    .foregroundStyle(.white)
                            }
                            .frame(width: 34, height: 34)
                    }
                    
                    Spacer()
                    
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
                                Text("\(viewModel.coin)")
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
                
                Text("x \(viewModel.multiplier, specifier: "%.2f")")
                    .font(.custom("BebasNeue-Regular", size: 62))
                    .foregroundStyle(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                             Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing))
                    .padding(.top)
                
                if viewModel.showResult {
                    Text(viewModel.gameResult == .win ? "YOU WIN!" : "YOU LOSE!")
                        .font(.custom("BebasNeue-Regular", size: 48))
                        .foregroundStyle(viewModel.gameResult == .win ? Color(red: 33/255, green: 163/255, blue: 250/255) : Color(red: 208/255, green: 16/255, blue: 17/255))
                        .padding()
                        .cornerRadius(20)
                        .scaleEffect(1.2)
                        .animation(.easeInOut(duration: 0.5).repeatCount(3), value: viewModel.showResult)
                }
                
                Spacer()
                
                VStack(spacing: 23) {
                    HStack(spacing: 20) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 3/255, green: 3/255, blue: 68/255),
                                                          Color(red: 9/255, green: 9/255, blue: 116/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                    Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 0)
                                    .overlay {
                                        HStack(alignment: .bottom, spacing: 20) {
                                            Button(action: {
                                                if viewModel.bet >= 100 {
                                                    viewModel.bet -= 50
                                                }
                                            }) {
                                                ZStack {
                                                    Circle()
                                                        .stroke(Color(red: 242/255, green: 103/255, blue: 0/255), lineWidth: 3)
                                                    
                                                    Circle()
                                                        .fill(.white)
                                                        .overlay {
                                                            Text("-")
                                                                .font(.custom("BebasNeue-Regular", size: 32))
                                                                .foregroundStyle(Color(red: 244/255, green: 163/255, blue: 54/255))
                                                                .offset(y: 3)
                                                        }
                                                }
                                                .frame(width: 24, height: 24)
                                            }
                                            
                                            VStack(spacing: 5) {
                                                Text("Select Bet")
                                                    .foregroundStyle(.white)
                                                    .font(.custom("BebasNeue-Regular", size: 20))
                                                
                                                Rectangle()
                                                    .fill(.white)
                                                    .overlay {
                                                        Text("\(viewModel.bet)")
                                                            .foregroundStyle(.black)
                                                            .font(.custom("BebasNeue-Regular", size: 22))
                                                            .offset(y: 1)
                                                    }
                                                    .frame(width: 80, height: 25)
                                                    .cornerRadius(20)
                                            }
                                            
                                            Button(action: {
                                                if (viewModel.bet + 50) <= viewModel.coin {
                                                    viewModel.bet += 50
                                                }
                                            }) {
                                                ZStack {
                                                    Circle()
                                                        .stroke(Color(red: 242/255, green: 103/255, blue: 0/255), lineWidth: 3)
                                                    
                                                    Circle()
                                                        .fill(.white)
                                                        .overlay {
                                                            Text("+")
                                                                .font(.custom("BebasNeue-Regular", size: 32))
                                                                .foregroundStyle(Color(red: 244/255, green: 163/255, blue: 54/255))
                                                                .offset(y: 3)
                                                        }
                                                }
                                                .frame(width: 24, height: 24)
                                            }
                                        }
                                    }
                            }
                            .frame(width: 210, height: 80)
                            .cornerRadius(20)
                            .shadow(color: .white.opacity(0.5), radius: 5)
                        
                        Button(action: {
                            if viewModel.isFlying {
                                viewModel.withdraw()
                            } else {
                                if viewModel.bet <= viewModel.coin {
                                    viewModel.startGame()
                                }
                            }
                        }) {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 223/255, green: 130/255, blue: 6/255),
                                                              Color(red: 255/255, green: 192/255, blue: 108/255)],
                                                     startPoint: .leading, endPoint: .trailing))
                                .overlay {
                                    Text(viewModel.isFlying ? "WITHDRAW" : "Bet")
                                        .font(.custom("BebasNeue-Regular", size: 28))
                                        .foregroundStyle(.white)
                                }
                                .frame(width: 120, height: 60)
                                .cornerRadius(20)
                                .shadow(color: .white.opacity(0.5), radius: 5)
                        }
                    }
                    .padding(.bottom)
                }
            }
        }
    }
}

#Preview {
    RocketRoyaleView()
}

