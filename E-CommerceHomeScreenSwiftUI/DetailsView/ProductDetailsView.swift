//
//  ProductDetailsView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct ProductDetailsView: View {

  @Environment(\.dismiss) var dismiss

    var body: some View {

      NavigationStack {

        ZStack {

          Color.white

          ScrollView {


            Image("shirt4")
              .resizable()
              .aspectRatio(contentMode: .fit)
              .ignoresSafeArea(.container,edges: .top)



            DescriptionView()

          }
          .ignoresSafeArea(.container,edges: .top)

          VStack {

            HStack {

              Text("Add to cart")
                .font(.title)
                .fontWeight(.semibold)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

              Spacer()

              HStack(spacing: 2) {

                Text("$")
                  .font(.subheadline)
                  .foregroundStyle(Color.white)
                  .padding(.top, 5)


                Text("1200")
                  .font(.title)
                  .foregroundStyle(Color.white)


              }

            }
            .foregroundStyle(Color.white)
            .padding()
            .padding(.horizontal, 8)
            .background(Color("primaryColor"))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

          }
          .padding(.horizontal, 40)
          .shadow(color: .blue.opacity(0.15), radius: 8, x: 2, y: 6)
          .frame(maxHeight: .infinity, alignment: .bottom)

        }
        .navigationBarBackButtonHidden(true)
        .toolbar {

          ToolbarItem(placement: .topBarLeading) {
            BackButton {
              dismiss.callAsFunction()
            }

          }

          ToolbarItem(placement: .topBarTrailing) {
            Image("heartIcon1")
              .padding(.all, 8)
              .background(Color.white)
              .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
          }


        }

      }

    }
}

#Preview {
    ProductDetailsView()
}

struct BackButton: View {

  let action: () -> Void

  var body: some View {


    Button(action: {

      action()

    }, label: {
     Image(systemName: "chevron.backward")
        .foregroundStyle(Color("primaryColor"))
        .padding(.vertical, 10)
        .padding(.horizontal, 15)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    })


  }
}

struct DescriptionView: View {


  var body: some View {

    VStack(alignment: .leading) {

      Text("Brown Casual \nShirt")
        .font(.title)
        .fontWeight(.bold)

        // Rating

      HStack(spacing: 4) {

        ForEach(0..<5) { _ in

          Image("star")

        }

        Text("5.0")
          .opacity(0.5)
          .padding(.leading, 8)

        Spacer()

        HStack {


          Button(action: {

          }, label: {
            Image(systemName: "minus")
              .padding(.all, 8)
          })
          .frame(width: 30, height: 30)
          .overlay(RoundedCorner(radius: 9).stroke())
          .foregroundStyle(Color.black)



          Text("5")
            .opacity(0.5)
            .padding(.leading, 8)


          Button(action: {

          }, label: {
            Image(systemName: "plus")
              .foregroundStyle(Color.white)
              .padding(.all, 8)
              .background(Color("primaryColor"))
              .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

          })

        }

      }
      Text("Description")
        .fontWeight(.medium)
        .padding(.vertical, 8)


      Text("Pay securely using multiple payment options including cards, UPI, and digital wallets for a hassle-free checkout.")
        .lineSpacing(8.0)
        .opacity(0.5)


      HStack {

        VStack(alignment: .leading) {


          Text("Size")
            .font(.system(size: 16))
            .fontWeight(.semibold)

          Text("Length: 130 cm")
            .opacity(0.6)


          Text("Shoulder width: 90 cm")
            .opacity(0.6)


          Text("Sleeve Lenght: 82 cm")
            .opacity(0.6)

        }
        .frame(maxWidth: .infinity, alignment: .leading)

        Spacer()

        VStack(alignment: .leading) {

          Text("Colors")
            .fontWeight(.semibold)

          HStack {

            ColorView(color: Color.blue)
            ColorView(color: Color.red)
            ColorView(color: Color.green)

          }

        }
        .frame(maxWidth: .infinity, alignment: .leading)

      }

    }
    .padding()
    .padding(.top)
    .background(Color.white)
    .cornerRadius(30, corners: [.topLeft,.topRight])
    .offset(x: 0, y: -30)
  }
}


struct ColorView: View {

  let color: Color

  var body: some View {

    color
      .frame(width: 24, height: 24)
      .clipShape(Circle())

  }
}
