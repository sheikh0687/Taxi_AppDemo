//
//  OtpView.swift
//  Taxi_AppDemo
//
//  Created by Techimmense Software Solutions on 26/09/25.
//

import SwiftUI
import CountryPicker

struct MobileNumberView: View {
    
    @Environment(\.presentationMode) var mode: Binding<PresentationMode>
    @State private var strMobileNum:String = ""
    @State private var countryObj: Country?
    @State private var showCountryPicker = false
    
    var body: some View {
        ZStack {
            ScrollView {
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
                .padding(.top, .topInsets + 20)
                .padding(.horizontal, 20)
                
                VStack(alignment: .leading, spacing: 0) {
                    Text("Enter mobile number")
                        .font(.customfont(.extraBold, fontSize: 25))
                        .padding(.bottom, 30)
                    
                    HStack {
                        
                        Button {
                            showCountryPicker = true
                        } label: {
                            
                            if let countryObjj = countryObj {
                                Text("\(countryObjj.isoCode.getFlag())")
                                    .font(.customfont(.medium, fontSize: 35))
                                
                                Text("+\(countryObjj.phoneCode)")
                                    .font(.customfont(.medium, fontSize: 16))
                            }
                        }
                        
                        TextField("Enter Mobile Number", text: $strMobileNum)
                            .font(.customfont(.medium, fontSize: 16))
                            .frame(maxWidth: .infinity)
                    }
                    
                    Divider()
                        .padding(.bottom, 15)
                    
                    Text("By continuing, I confirm that i have read & agree to the")
                        .font(.customfont(.regular, fontSize: 11))
                        .foregroundColor(Color.secondaryText)
                        .frame(maxWidth: .infinity, alignment: .center)
                    
                    HStack {
                        Text("Terms and Condition")
                            .font(.customfont(.regular, fontSize: 11))
                            .foregroundColor(Color.primaryText)
                        
                        Text("and")
                            .font(.customfont(.regular, fontSize: 11))
                            .foregroundColor(Color.secondaryText)
                        
                        Text("Privacy Policy")
                            .font(.customfont(.regular, fontSize: 11))
                            .foregroundColor(Color.primaryText)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.bottom, 20)
                    
                    NavigationLink {
                        
                    } label: {
                        Text("Continue")
                            .font(.customfont(.regular, fontSize: 16))
                            .foregroundColor(Color.white)
                    }
                    .frame(maxWidth: .infinity, minHeight: 45, alignment: .center)
                    .background(Color.primaryApp)
                    .cornerRadius(25)
                    
                }// VSTACK
                .foregroundColor(Color.primaryText)
                .padding(.horizontal, 20)
                
            }// SCROLL VIEW
        }// ZSTACK
        .onAppear {
            self.countryObj = Country(phoneCode: "91", isoCode: "IN")
        }
        .sheet(isPresented: $showCountryPicker) {
            CountryPickerUI(country: $countryObj)
        }
        
        .navigationTitle("")
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden()
        .ignoresSafeArea()
    }
}

#Preview {
    MobileNumberView()
}
