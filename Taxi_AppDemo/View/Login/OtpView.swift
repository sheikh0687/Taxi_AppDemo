//
//  OtpView.swift
//  Taxi_AppDemo
//
//  Created by Techimmense Software Solutions on 26/09/25.
//

import SwiftUI

struct OtpView: View {
    
    @Environment(\.presentationMode) var mode: Binding<PresentationMode>
    
    var body: some View {
        VStack {
            HStack {
                Button {
                    mode.wrappedValue.dismiss()
                } label: {
                    Image("back")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                }
                Spacer()
            }// HSTACK
            .padding(.top, .topInsets + 8)
            .padding(.horizontal, 20)
            
            VStack(alignment: .leading,spacing: 0, content: {
                Text("Otp Verification")
                    .font(.customfont(.extraBold, fontSize: 25))
                    .padding(.bottom, 30)
                
                NavigationLink {
                    
                } label: {
                    Text("SUBMIT")
                        .font(.customfont(.regular, fontSize: 16))
                        .foregroundColor(Color.white)
                }
                .frame(maxWidth: .infinity, minHeight: 45, alignment: .center)
                .background(Color.primaryApp)
                .cornerRadius(25)
            })
            
        }// VSTACK
        .foregroundColor(Color.primaryText)
        .padding(.horizontal, 20)
    }
}

#Preview {
    OtpView()
}
