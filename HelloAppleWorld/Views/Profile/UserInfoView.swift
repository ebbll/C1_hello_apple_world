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
            Image("Avatar")
                .resizable()
                .frame(width: 200, height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 100))
            
            Text(userInfo.nickname ?? "닉네임 없음")
                .font(.title)
        }
    }
}

//#Preview {
//    UserInfoView(userInfo: .constant(UserInfo(nickname: "이은지")))
//}
