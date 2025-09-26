//
//  WelcomeView.swift
//  Taxi_AppDemo
//
//  Created by Techimmense Software Solutions on 26/09/25.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        ZStack {
            Image("welcome_bg")
                .resizable()
                .scaledToFill()
                .frame(width: .screenWidth, height: .screenHeight)
                .overlay( Rectangle().fill(Color.black.opacity(0.9)))
            
            VStack(alignment: .center, spacing: 15) {
                Image("app_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: .screenWidth * 0.3)
                
                Spacer()
                
                NavigationLink {
                    MobileNumberView()
                } label: {
                    Text("SIGN IN")
                        .font(.customfont(.regular, fontSize: 16))
                        .foregroundColor(Color.white)
                }
                .frame(maxWidth: .infinity, minHeight: 45, alignment: .center)
                .background(Color.primaryApp)
                .cornerRadius(25)
                
                Button {
                    
                } label: {
                    Text("SIGN IN")
                        .font(.customfont(.regular, fontSize: 16))
                        .foregroundColor(Color.white)
                }
            } // VSTACK
            .foregroundColor(Color.primaryText)
            .padding(.top, .topInsets + 8)
            .padding(.horizontal, 20)
            .padding(.bottom, .bottomInsets + 8)
            
        } // ZSTACK
        .navigationTitle("")
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden()
        .ignoresSafeArea()
    }
}

#Preview {
    WelcomeView()
}
