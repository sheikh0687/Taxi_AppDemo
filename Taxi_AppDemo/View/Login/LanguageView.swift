//
//  LanguageView.swift
//  Taxi_AppDemo
//
//  Created by Techimmense Software Solutions on 26/09/25.
//

import SwiftUI

struct LanguageView: View {
    
    @State private var arrayOfLanguage = ["Arabic", "English", "Korean", "Chinese", "Hindi"]
    @State private var selectIndexx = 0
    @State private var showWelcome = false
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Change Language")
                        .font(.customfont(.extraBold, fontSize: 24))
                    
                    ForEach(0..<arrayOfLanguage.count, id: \.self) { index in
                        
                        Button {
                            selectIndexx = index
                        } label: {
                            HStack {
                              Text(arrayOfLanguage[index])
                                    .font(.customfont(.regular, fontSize: 16))
                                    .foregroundColor( selectIndexx == index ? Color.primaryApp : Color.primaryText)
                                    
                                Spacer()
                                
                                if selectIndexx == index {
                                    Image("check_tick")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 24, height: 24)
                                }
                            }
                            .frame(maxWidth: .infinity, minHeight: 40, alignment: .leading)
                        }
                    }
                }
                .foregroundColor(Color.primaryText)
                .padding(.top,.topInsets + 46)
                .padding(.horizontal, 20)
            } // SCROLLVIEW
        } // ZSTACK
        .background(
            NavigationLink(destination: WelcomeView(),isActive: $showWelcome, label: {
                EmptyView()
            })
        )
        .navigationTitle("")
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden()
        .ignoresSafeArea()
    }
}

#Preview {
    LanguageView()
}
