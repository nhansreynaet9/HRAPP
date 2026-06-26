
//
//  ProfileView.swift
//

import SwiftUI

private let teal      = Color(red: 0.06, green: 0.43, blue: 0.34)
private let tealLight = Color(red: 0.88, green: 0.96, blue: 0.93)

struct ProfileView: View {

    @EnvironmentObject var appCoordinator: AppCoordinator
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var viewModel: ProfileViewModel

    @State private var showEditSheet  = false
    @State private var editableName:  String = ""
    @State private var editableRole:  String = ""
    @State private var editableEmail: String = ""

    init(coordinator: AppCoordinator) {
        self._viewModel = StateObject(wrappedValue: ProfileViewModel(appCoordinator: coordinator))
    }

    var body: some View {
        ZStack {
            (colorScheme == .dark ? Color(.systemBackground) : tealLight)
                .ignoresSafeArea()

            if viewModel.isLoading {
                ProfileSkeletonView()

            } else if let user = viewModel.user {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {

                        // MARK: Header — no horizontal padding, cover bleeds edge to edge
                        ProfileHeaderView(
                            username: editableName.isEmpty ? user.username : editableName,
                            role:     editableRole.isEmpty  ? user.role     : editableRole,
                            avatar:   user.avatar,
                            onCameraTap: {
                                editableName  = editableName.isEmpty  ? user.username : editableName
                                editableRole  = editableRole.isEmpty  ? user.role     : editableRole
                                editableEmail = editableEmail.isEmpty ? user.email    : editableEmail
                                showEditSheet = true
                            },
                            onCoverTap: { viewModel.handleCameraTap() }
                        )
                        // Tap name/avatar area to open edit sheet
                        .contentShape(Rectangle())
                        .onTapGesture {
                            editableName  = editableName.isEmpty  ? user.username : editableName
                            editableRole  = editableRole.isEmpty  ? user.role     : editableRole
                            editableEmail = editableEmail.isEmpty ? user.email    : editableEmail
                            showEditSheet = true
                        }

                        // MARK: Content
                        VStack(spacing: 20) {

                            InfoMatrixCard(
                                joinDate: editableEmail.isEmpty ? user.email : editableEmail
                            )

                            ProfileSectionGroup(title: "Account settings") {
                                NavigationLink(destination: Text("Edit Profile")) {
                                    ProfileRow(
                                        icon: "person.fill",
                                        title: "Personal information",
                                        iconColor: teal
                                    )
                                }
                                .simultaneousGesture(TapGesture().onEnded {
                                    viewModel.handleRowNavigationTap()
                                })

                                ProfileDivider()

                                ProfileToggleRow(
                                    icon: "bell.badge.fill",
                                    title: "Notifications",
                                    iconColor: Color(.systemOrange),
                                    isOn: $viewModel.notificationsEnabled
                                )

                                ProfileDivider()

                                ProfileToggleRow(
                                    icon: "moon.fill",
                                    title: "Dark mode",
                                    iconColor: teal,
                                    isOn: $viewModel.darkMode
                                )
                            }

                            ProfileSectionGroup(title: "Support") {
                                NavigationLink(destination: Text("Help Center")) {
                                    ProfileRow(
                                        icon: "questionmark.circle.fill",
                                        title: "Help center",
                                        iconColor: teal
                                    )
                                }
                                .simultaneousGesture(TapGesture().onEnded {
                                    viewModel.handleRowNavigationTap()
                                })

                                ProfileDivider()

                                Button { viewModel.presentLogoutConfirmation() } label: {
                                    ProfileRow(
                                        icon: "arrow.right.circle.fill",
                                        title: "Log out",
                                        iconColor: Color(.systemGray3),
                                        isDestructive: true
                                    )
                                }
                            }

                            Text("App Version 1.0.4 (Beta)")
                                .font(.system(size: 11, weight: .medium, design: .monospaced))
                                .foregroundColor(.secondary.opacity(0.5))
                                .padding(.bottom, 40)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                    }
                }

            } else if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.secondary)
                    .font(.system(.subheadline, design: .rounded))
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Log out", isPresented: $viewModel.showLogoutAlert) {
            Button("Log out", role: .destructive) { viewModel.executeLogout() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to log out of your workspace?")
        }
        .sheet(isPresented: $showEditSheet) {
            EditProfileSheet(
                isPresented: $showEditSheet,
                username:    $editableName,
                role:        $editableRole,
                email:       $editableEmail
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.hidden)
        }
    }
}

