//
//  MyProfileView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct MyProfileView: View {
    @Binding var userInfo: UserInfo

    var body: some View {
        HStack {
            Text(userInfo.nickname)
                .bold()
            
            Image(userInfo.profileImage)
                .resizable()
                .frame(width: 40, height: 40)
                .clipShape(RoundedRectangle(cornerRadius: 100))
        }
    }
}

#Preview {
    MyProfileView(userInfo: .constant(UserInfo(nickname: "이은지", profileImage: "Avatar")))
}
