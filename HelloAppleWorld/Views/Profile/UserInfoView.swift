//
//  UserInfoView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct UserInfoView: View {
    @Binding var userInfo: UserInfo
    
    var body: some View {
        VStack {
            VStack(spacing: 10) {
                Image(userInfo.profileImage)
                    .resizable()
                    .frame(width: 160, height: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 100))
                
                Text(userInfo.nickname)
                    .font(.title.bold())
                
                Text("5기 러너")
            }
            .padding()
            
            VStack {
                Label("벅뚜벅뚜 걸어가는중...🦛", systemImage: "progress.indicator")
                    .font(.title3)
                    .labelStyle(.titleOnly)

                ProgressView(value: 0.3)
                    .padding()
            }
            .padding()
        }
    }
}

//#Preview {
//    UserInfoView(userInfo: .constant(UserInfo(nickname: "이은지")))
//}
