import SwiftUI

let sampleJSON = """
    {
        "user": "Alex",
        "exportedAt": "2026-12-27"
    }
    """

struct ProfileView: View {
    @State private var medicationsPlansViewModel = MedicationsPlansViewModel()
    @State var tableHeight = Constants.Height.ht80
    @State private var selectedIDs = Set<UUID>()
    @State private var editMode: EditMode = .inactive
    @State private var showOptions = false
    @State private var showShareSheet = false
    @State private var showModal = false
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack(spacing: 20) {
                    ZStack {
                        Circle()
                            .frame(width: 72, height: 72)
                            .foregroundStyle(Color.profileAvatar)
                        Text("SM")
                            .font(Font.system(size: 28, weight: .bold))
                            .foregroundStyle(Color.white)
                    }
                    VStack(alignment: .leading) {
                        Text("Sarowar Alam Minhaj")
                            .font(Font.system(size: 22, weight: .semibold))
                        Text("sarowar.alam@gmail.com")
                    }

                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                VStack {
                    HStack {
                        Text(
                            "My Medication Plans (\(medicationsPlansViewModel.plans.count))"
                        )
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Button {
                            // Action here
                        } label: {
                            HStack(spacing: 4) {
                                Text("See All")
                                Image(systemName: "arrow.up.right")
                            }
                        }
                    }
                    .padding(.horizontal)
                 
                    if medicationsPlansViewModel.plans.count == 0 {
                        EmptyPlanView()
                    } else {
                        MedicationPlansListView(
                            medicationsPlansViewModel: medicationsPlansViewModel,
                            selectedIDs: $selectedIDs,
                            editMode: $editMode,
                            tableHeight: tableHeight
                        )
                    }
                    
                    HStack {
                        Button {
                            print("Tapped")
                        } label: {
                            Label(
                                "Import Plans",
                                systemImage: "square.and.arrow.down"
                            )
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .frame(height: Constants.Height.ht26)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color.accentColor)
                        .padding(medicationsPlansViewModel.plans.count == 0 ? .horizontal : .leading)

                        if medicationsPlansViewModel.plans.count > 0 {
                            ExportButton(
                                selectedIDs: $selectedIDs,
                                editMode: $editMode,
                                showShareSheet: $showShareSheet
                            )
                        }
  
                    }
                }
                .padding(.vertical)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.gray, lineWidth: 0.5)
                )
                .padding(.horizontal)
                .onAppear {
                    medicationsPlansViewModel.loadMedicationPlans()
                }
                Spacer()
            }
            .navigationTitle("Profile")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showModal = true
                    } label: {
                        Image(systemName: "gear")
                    }
                    .sheet(isPresented: $showModal) {
                        ProfileSettings()
                    }
                }
            }

        }
    }

    func delete(_ item: MedicationPlan) {
        //        people.removeAll { $0.id == item.id }
    }
}

#Preview {
    ProfileView()
}

struct CustomUIKitViewWrapper: UIViewRepresentable {
    var plan: MedicationPlan

    func makeUIView(context: Context) -> PlanRowView {
        let view = PlanRowView()
        return view
    }

    func updateUIView(_ uiView: PlanRowView, context: Context) {
        uiView.configure(
            title: plan.title,
            subTitle: "\(plan.reminders.count) medicines",
            isActive: plan.isActive
        )
    }
}

struct ActivityView: UIViewControllerRepresentable {
    let activityItems: [Any]
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(
            activityItems: activityItems,
            applicationActivities: nil
        )
    }
    func updateUIViewController(
        _ uiViewController: UIActivityViewController,
        context: Context
    ) {}
}

func createTempJSONFile(content: String, fileName: String) -> URL? {
    let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(
        fileName
    )
    do {
        try content.write(to: tempURL, atomically: true, encoding: .utf8)
        return tempURL
    } catch {
        print("Failed to write JSON file: \(error)")
        return nil
    }
}

struct MedicationPlansListView: View {
    var medicationsPlansViewModel: MedicationsPlansViewModel

    @Binding var selectedIDs: Set<UUID>
    @Binding var editMode: EditMode
    let tableHeight: CGFloat

    var body: some View {
        List(
            medicationsPlansViewModel.plans,
            selection: $selectedIDs
        ) { plan in
            CustomUIKitViewWrapper(plan: plan)
                .listRowInsets(EdgeInsets())
                .frame(height: tableHeight)
                .swipeActions(
                    edge: .trailing,
                    allowsFullSwipe: false
                ) {
                    Button(role: .destructive) {
                        medicationsPlansViewModel.removePlan(
                            forId: plan.id
                        )
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
        }
        .environment(\.editMode, $editMode)
        .listStyle(.plain)
        .frame(
            height: tableHeight * CGFloat(
                min(medicationsPlansViewModel.plans.count, 3)
            )
        )
    }
}

struct EmptyPlanView: View {
    var body: some View {
        VStack {
            Image(systemName: "text.page.slash")
                .foregroundStyle(Color.gray)
                .font(Font.system(size: 30))
            Text("You don't have any plans")
        }
        .padding(.vertical, 12)
    }
}

struct ExportButton: View {
    @Binding var selectedIDs: Set<UUID>
    @Binding var editMode: EditMode
    @Binding var showShareSheet: Bool
    var jsonFileURL: URL? = createTempJSONFile(
        content: sampleJSON,
        fileName: "dogesh.json"
    )
    var body: some View {
        Button {
            withAnimation {
                editMode =
                editMode.isEditing ? .inactive : .active
                showShareSheet = true
            }
        } label: {
            Label(
                editMode == .active
                ? "Export \(selectedIDs.count)"
                : "Export Plans",
                systemImage: "square.and.arrow.up"
            )
            .foregroundStyle(Color.black)
            .font(.headline)
            .frame(maxWidth: .infinity)
            .frame(height: Constants.Height.ht26)
        }
        .buttonStyle(.borderedProminent)
        .tint(.brightGray)
        .padding(.trailing)
        .sheet(isPresented: $showShareSheet) {
            if let jsonFileURL {
                ActivityView(activityItems: [jsonFileURL])
                    .presentationDetents([.medium, .large])
            }
        }
    }
}
