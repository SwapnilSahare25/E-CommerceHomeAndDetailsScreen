//
//  ContentView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 19/06/26.
//

import SwiftUI

struct HomeView: View {

  @State var selectedIndex: Int = 0

  let categoryArray: [String] = ["All","Cacual","Denim","Aloha","Button","Cowboy","Baggy","Campus","Nike","Adidas","Hero"]

  @State var searchTxtStr: String = ""

 // @State var gridLayout = [GridItem(.adaptive(minimum: 100)), GridItem(.flexible())]

  private let gridLayout = [GridItem(.flexible()),GridItem(.flexible())]

    var body: some View {

     // GeometryReader { geometry in

        NavigationStack {

          ZStack(alignment: .bottom) {

            Color("backgroundColor").ignoresSafeArea()

            ScrollView(.vertical) {


              VStack(alignment: .leading) {

                TopBarView()
                SloganView()
                  .padding()

                SearchView(searchTxtStr: $searchTxtStr)

                ScrollView(.horizontal) {


                  LazyHStack {

                    ForEach(categoryArray.indices, id: \.self) { i in

                      Button(action: {
                        selectedIndex = i

                      }, label: {

                        CategoriesView(isActive: selectedIndex == i, text: categoryArray[i])

                      })

                    }

                  }
                  .padding()
                }

                Text("Trending")
                  .font(.title)
                  .fontWeight(.semibold)
                  .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {

                  LazyHStack(spacing: 15) {

                    ForEach(0..<4) { i in

                      NavigationLink {

                        ProductDetailsView()

                      } label: {
                        ProductView(image: Image("shirt\(i+1)"), size: 130)
                      }
                      .buttonStyle(.plain)

                    }

                  }
                  .padding(.horizontal)
                }
                .padding(.bottom)


                Text("Popular")
                  .font(.title)
                  .fontWeight(.semibold)
                  .padding(.horizontal)

                //ScrollView {

                  LazyVGrid(columns: gridLayout, alignment: .center, spacing: 20, content: {

                    ForEach(0..<4) { i in


                      NavigationLink {
                        ProductDetailsView()
                      } label: {
                        
                        ProductView(image: Image("shirt\(i+1)"), size: 150)
                      }
                      .buttonStyle(.plain)

                    }

                  })
                  .padding(.horizontal)

                //}

              }
              .padding(.top)
              .padding(.bottom, 100)

            }

           // Spacer()
            TabbarView()
              .padding(.horizontal)
              .padding(.bottom, 10)


          }

        }
        .toolbar(.hidden, for: .navigationBar)

//        VStack {
//          Spacer()
//          TabbarView()
//        }
//      //}


    }
}

#Preview {

    HomeView()

}



// For specific Corner Radius
extension View {

  func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {


    clipShape(RoundedCorner(radius: radius, corners: corners))

  }


}


struct RoundedCorner: Shape {


  var radius: CGFloat = .infinity
  var corners: UIRectCorner = .allCorners

  func path(in rect: CGRect) -> Path {

    let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))


    return Path(path.cgPath)
  }

}



