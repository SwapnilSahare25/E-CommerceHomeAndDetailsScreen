//
//  TopBarView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct TopBarView: View {

  var body: some View {

    HStack {

      Button(action: {

      }, label: {

        Image("moreIcon1")
          .padding(.all, 10)
          .background(Color.white)
          .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
          .foregroundStyle(Color("primaryColor"))
          .font(.system(size: 20))

      })


      Spacer()


      Button(action: {

      }, label: {

        Image("userIcon1")
          .resizable()
          .frame(width: 35, height: 35)
          .frame(width: 45,height: 45)
          .background(Color.white)
          .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

      })

    }
    .padding(.horizontal)
  }
}

#Preview {
    TopBarView()
}
