import SwiftUI

struct AdminStatsBarView: View {

    @StateObject private var viewModel =
    AdminLeaveRequestsViewModel()

    @Environment(\.colorScheme)
    var colorScheme

    var body: some View {

        HStack(spacing: 16){

            statCard(
                icon: "clock.fill",
                count:
                viewModel.requests.filter{
                    $0.status=="pending"
                }.count,

                title: "Pending",

                color: .orange
            )

            statCard(
                icon: "checkmark.circle.fill",
                count:
                viewModel.requests.filter{
                    $0.status=="approved"
                }.count,

                title: "Approved",

                color: .green
            )

            statCard(
                icon: "xmark.circle.fill",
                count:
                viewModel.requests.filter{
                    $0.status=="rejected"
                }.count,

                title: "Rejected",

                color: .red
            )

        }
        .padding(.horizontal,20)
        .padding(.vertical,12)

    }


    func statCard(
        icon:String,
        count:Int,
        title:String,
        color:Color
    ) -> some View {

        VStack(
            alignment:.leading,
            spacing:18
        ){

            HStack{

                ZStack{

                    Circle()

                        .fill(
                            color.opacity(0.15)
                        )

                        .frame(
                            width:42,
                            height:42
                        )

                    Image(
                        systemName: icon
                    )

                    .foregroundColor(color)

                }

                Spacer()

            }

            VStack(
                alignment:.leading,
                spacing:4
            ){

                Text("\(count)")

                    .font(
                        .system(
                            size:28,
                            weight:.bold,
                            design:.rounded
                        )
                    )

                Text(title)

                    .font(
                        .system(
                            size:13,
                            weight:.medium,
                            design:.rounded
                        )
                    )

                    .foregroundColor(
                        .secondary
                    )

            }

        }

        .padding(20)

        .frame(
            maxWidth:.infinity,
            minHeight:130
        )

        .background(

            colorScheme == .dark

            ?

            Color(.systemGray6)
                .opacity(0.45)

            :

            Color.white

        )

        .clipShape(

            RoundedRectangle(
                cornerRadius:24,
                style:.continuous
            )

        )

        .overlay(

            RoundedRectangle(
                cornerRadius:24,
                style:.continuous
            )

            .stroke(

                colorScheme == .dark

                ?

                Color.white.opacity(0.08)

                :

                Color.black.opacity(0.04),

                lineWidth:1

            )

        )

        .shadow(

            color:

            colorScheme == .dark

            ?

            .black.opacity(0.28)

            :

            .black.opacity(0.04),

            radius:16,

            x:0,

            y:12

        )

    }

}
