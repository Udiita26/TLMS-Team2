import SwiftUI

struct RecommendationsView: View {
    @StateObject private var viewModel = RecommendationsViewModel()
    @State private var showSettings = false // For demo purposes to toggle user skill level
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Header / Welcome
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome back, Learner!")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        
                        Text("Here are some courses picked just for you.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Section 1: Continue Learning (If any)
                    if !viewModel.inProgressCourses.isEmpty {
                        VStack(alignment: .leading) {
                            SectionHeader(title: "Jump Back In")
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(viewModel.inProgressCourses) { course in
                                        CourseProgressCard(course: course)
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    
                    // Section 2: Recommended for You
                    VStack(alignment: .leading) {
                        HStack {
                            SectionHeader(title: "Recommended for You")
                            Spacer()
                            // Interactive demo element to change skill level
                            Button(action: { showSettings.toggle() }) {
                                Image(systemName: "slider.horizontal.3")
                                    .font(.headline)
                            }
                            .padding(.trailing)
                        }
                        
                        if viewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity, minHeight: 150)
                        } else if viewModel.recommendedCourses.isEmpty {
                            EmptyStateView()
                        } else {
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                                ForEach(viewModel.recommendedCourses) { course in
                                    CourseRecommendationCard(course: course)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                .padding(.bottom, 20)
            }
            .navigationTitle("Discover")
            .navigationBarHidden(true)
            .background(Color(UIColor.systemGroupedBackground))
            .sheet(isPresented: $showSettings) {
                RecommendationSettingsView(viewModel: viewModel)
            }
        }
    }
}

// MARK: - Subviews

struct SectionHeader: View {
    let title: String
    var body: some View {
        Text(title)
            .font(.headline)
            .fontWeight(.bold)
            .padding(.horizontal)
    }
}

struct CourseProgressCard: View {
    let course: RecommendedCourse
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: course.imageName) // Using SF Symbols for now
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 30, height: 30)
                    .foregroundColor(.blue)
                    .padding(8)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(8)
                
                Spacer()
                
                Text(course.level.rawValue)
                    .font(.caption2)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(4)
            }
            
            Text(course.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .lineLimit(2)
                .padding(.top, 4)
            
            Spacer()
            
            // Progress Bar
            VStack(alignment: .leading, spacing: 4) {
                ProgressView(value: course.progress ?? 0.0)
                    .progressViewStyle(LinearProgressViewStyle())
                Text("\(Int((course.progress ?? 0.0) * 100))% Complete")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(width: 160, height: 160)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

struct CourseRecommendationCard: View {
    let course: RecommendedCourse
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(Color.blue.opacity(0.1))
                    .frame(height: 100)
                    .cornerRadius(12) // Top corners visual
                
                Image(systemName: course.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40, height: 40)
                    .foregroundColor(.blue)
                    .offset(x: -12, y: 50) // Creative positioning
                    .opacity(0.8)
                    
                Text(course.category)
                    .font(.caption2)
                    .bold()
                    .foregroundColor(.white)
                    .padding(6)
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(6)
                    .padding(8)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(course.title)
                    .font(.system(size: 16, weight: .bold))
                    .lineLimit(2)
                    .foregroundColor(.primary)
                
                Text(course.instructor)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack {
                    Image(systemName: "clock")
                        .font(.caption2)
                    Text(course.duration)
                        .font(.caption2)
                    
                    Spacer()
                    
                    Text(course.level.rawValue)
                        .font(.caption2)
                        .bold()
                        .foregroundColor(.blue)
                }
                .padding(.top, 4)
                .foregroundColor(.gray)
            }
            .padding(12)
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "books.vertical")
                .font(.system(size: 50))
                .foregroundColor(.gray)
            Text("No recommendations yet")
                .font(.headline)
            Text("Start learning to get personalized suggestions!")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
    }
}

// Demo Settings View to changing "Persona"
struct RecommendationSettingsView: View {
    @ObservedObject var viewModel: RecommendationsViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Simulate User Profile")) {
                    Picker("Skill Level", selection: $viewModel.userSkillLevel) {
                        ForEach(CourseLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                    .onChange(of: viewModel.userSkillLevel) { newValue in
                        viewModel.updateUserSkillLevel(to: newValue)
                    }
                    
                    Button("Trigger Dynamic Update") {
                        viewModel.simulateProgressUpdate()
                    }
                }
                
                Section(footer: Text("This menu is for demo purposes to test dynamic recommendations.")) {
                    EmptyView()
                }
            }
            .navigationTitle("Dev Settings")
            .navigationBarItems(trailing: Button("Done") {
                presentationMode.wrappedValue.dismiss()
            })
        }
    }
}
