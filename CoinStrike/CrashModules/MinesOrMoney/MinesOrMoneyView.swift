import SwiftUI

struct MinesOrMoneyView: View {
    @StateObject var viewModel =  MinesOrMoneyViewModel()
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject private var soundManager = SoundManager.shared
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                Image("bgMines")
                    .resizable()
                
                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 45/255, green: 45/255, blue: 184/255),
                                                  Color(red: 20/255, green: 20/255, blue: 83/255)], startPoint: .leading, endPoint: .trailing))
                    .frame(height: 120)
            }
            .ignoresSafeArea()
            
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
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 23) {
                        HStack(spacing: 50) {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 3/255, green: 3/255, blue: 68/255),
                                                              Color(red: 9/255, green: 9/255, blue: 116/255)], startPoint: .top, endPoint: .bottom))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white, lineWidth: 5)
                                        .overlay {
                                            VStack {
                                                Text("\(viewModel.currentWin)")
                                                    .foregroundStyle(.white)
                                                    .font(.custom("BebasNeue-Regular", size: 16))
                                                
                                                Text("Current win")
                                                    .foregroundStyle(.white)
                                                    .font(.system(size: 17))
                                            }
                                        }
                                }
                                .frame(width: 120, height: 80)
                                .cornerRadius(20)
                            
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 3/255, green: 3/255, blue: 68/255),
                                                              Color(red: 9/255, green: 9/255, blue: 116/255)], startPoint: .top, endPoint: .bottom))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white, lineWidth: 5)
                                    VStack {
                                        Text("x \(viewModel.currentMultiplier, specifier: "%.2f")")
                                            .foregroundStyle(.white)
                                            .font(.custom("BebasNeue-Regular", size: 16))
                                        
                                        Text("Multiplier")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 17))
                                    }
                                }
                                .frame(width: 120, height: 80)
                                .cornerRadius(20)
                        }
                        .padding(.top)
                        
                        Text("Click tiles to reveal coins,\navoid the mines!")
                            .foregroundStyle(.white)
                            .font(.system(size: 17))
                            .multilineTextAlignment(.center)
                        
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 3/255, green: 3/255, blue: 68/255),
                                                          Color(red: 9/255, green: 9/255, blue: 116/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 237/255, green: 222/255, blue: 124/255), lineWidth: 5)
                                    .overlay {
                                        LazyVGrid(columns: [
                                            GridItem(.flexible(minimum: 40, maximum: 50)),
                                            GridItem(.flexible(minimum: 40, maximum: 50)),
                                            GridItem(.flexible(minimum: 40, maximum: 50)),
                                            GridItem(.flexible(minimum: 40, maximum: 50)),
                                            GridItem(.flexible(minimum: 40, maximum: 50))
                                        ], spacing: 10) {
                                            ForEach(0..<25, id: \.self) { index in
                                                Button(action: {
                                                    viewModel.selectCard(at: index)
                                                }) {
                                                    Group {
                                                        if viewModel.cards[index].isOpen, let symbol = viewModel.cards[index].symbol {
                                                            Image(symbol.imageName)
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 35, height: 35)
                                                        } else {
                                                            Text("?")
                                                                .font(.custom("PaytoneOne-Regular", size: 24))
                                                                .foregroundStyle(Color(red: 191/255, green: 190/255, blue: 190/255))
                                                        }
                                                    }
                                                    .frame(width: 45, height: 45)
                                                    .background(
                                                        RoundedRectangle(cornerRadius: 10)
                                                            .fill(
                                                                LinearGradient(
                                                                    colors: viewModel.cards[index].symbol?.backgroundColors ?? [
                                                                        Color(red: 133/255, green: 133/255, blue: 133/255)
                                                                    ],
                                                                    startPoint: .top,
                                                                    endPoint: .bottom
                                                                )
                                                            )
                                                    )
                                                    .scaleEffect(viewModel.isAnimating ? 1.1 : 1.0)
                                                    .animation(.easeInOut(duration: 0.2), value: viewModel.isAnimating)
                                                }
                                                .disabled(!viewModel.gameStarted || viewModel.isAnimating || viewModel.openedCount >= 8 || viewModel.cards[index].isOpen)
                                                .opacity(viewModel.isAnimating || !viewModel.gameStarted || viewModel.openedCount >= 8 ? 0.7 : 1.0)
                                            }
                                        }
                                    }
                            }
                            .frame(width: 350, height: 300)
                            .cornerRadius(20)
                        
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
                                                        .font(.custom("BebasNeue-Regular", size: 18))
                                                    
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
                                .frame(width: 200, height: 80)
                                .cornerRadius(20)
                                .shadow(color: .white.opacity(0.5), radius: 5)
                            
                            Button(action: {
                                if viewModel.gameStarted {
                                    viewModel.withdraw()
                                } else {
                                    viewModel.startGame()
                                }
                            }) {
                                Rectangle()
                                    .fill(LinearGradient(colors: [Color(red: 240/255, green: 147/255, blue: 251/255),
                                                                  Color(red: 246/255, green: 87/255, blue: 108/255)],
                                                           startPoint: .leading, endPoint: .trailing))
                                    .overlay {
                                        Text(viewModel.gameStarted ? "WITHDRAW" : "BET")
                                            .font(.custom("BebasNeue-Regular", size: 28))
                                            .foregroundStyle(.white)
                                    }
                                    .frame(width: 120, height: 60)
                                    .cornerRadius(20)
                                    .shadow(color: .white.opacity(0.5), radius: 5)
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    MinesOrMoneyView()
}

