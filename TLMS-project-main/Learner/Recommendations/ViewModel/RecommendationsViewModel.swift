import SwiftUI
import Combine

class RecommendationsViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var recommendedCourses: [RecommendedCourse] = []
    @Published var inProgressCourses: [RecommendedCourse] = []
    @Published var userSkillLevel: CourseLevel = .beginner
    @Published var isLoading: Bool = false
    
    // MARK: - Initialization
    init() {
        print("DEBUG: RecommendationsViewModel init")
        fetchRecommendations()
    }
    
    // MARK: - Business Logic
    
    /// Simulates fetching recommendation algorithms
    func fetchRecommendations() {
        isLoading = true
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            self.generateMockData()
            self.isLoading = false
        }
    }
    
    /// Generates mock data based on the current "User Profile" (Skill Level)
    private func generateMockData() {
        let allCourses = RecommendationMockData.allCourses
        
        // 1. Filter by Skill Level for "Recommended"
        // Logic: Show courses matching user level or one level above (stretch goals)
        let relevantCourses = allCourses.filter { course in
            course.level == self.userSkillLevel || (
                self.userSkillLevel == .beginner && course.level == .intermediate
            ) || (
                self.userSkillLevel == .intermediate && course.level == .advanced
            )
        }
        
        // 2. Identify "In Progress" courses (mock logic: just pick a few with progress value)
        // In a real app, this comes from a different endpoint
        let active = allCourses.filter { ($0.progress ?? 0) > 0 && ($0.progress ?? 0) < 1.0 }
        
        // 3. Assign to published properties
        self.recommendedCourses = relevantCourses.shuffled()
        self.inProgressCourses = active
    }
    
    /// Updates the user's skill level and refreshes recommendations
    func updateUserSkillLevel(to level: CourseLevel) {
        self.userSkillLevel = level
        fetchRecommendations()
    }
    
    /// Simulates completing a course progress step
    func simulateProgressUpdate() {
        // Just purely for demo: Shuffle recommendations to show "dynamic" aspect
        withAnimation {
            self.recommendedCourses.shuffle()
        }
    }
}

// MARK: - Mock Data Helper
struct RecommendationMockData {
    static let allCourses: [RecommendedCourse] = [
        RecommendedCourse(
            title: "SwiftUI Basics",
            description: "Master the fundamentals of declarative UI in iOS.",
            instructor: "Sarah Code",
            duration: "4h 30m",
            level: .beginner,
            imageName: "swift",
            category: "Development",
            progress: 0.1,
            tags: ["iOS", "Mobile"]
        ),
        RecommendedCourse(
            title: "Advanced Combine",
            description: "Deep dive into reactive programming patterns.",
            instructor: "John Reactive",
            duration: "6h 15m",
            level: .advanced,
            imageName: "function",
            category: "Development",
            progress: nil,
            tags: ["Architecture", "Reactive"]
        ),
        RecommendedCourse(
            title: "UX Design Principles",
            description: "Learn how to design user-friendly interfaces.",
            instructor: "Emily Pixel",
            duration: "3h 45m",
            level: .beginner,
            imageName: "paintbrush",
            category: "Design",
            progress: nil,
            tags: ["UI/UX", "Creative"]
        ),
        RecommendedCourse(
            title: "Machine Learning 101",
            description: "Introduction to CoreML and CreateML.",
            instructor: "Data Dave",
            duration: "8h 00m",
            level: .intermediate,
            imageName: "brain.head.profile",
            category: "Data Science",
            progress: 0.45,
            tags: ["AI", "Future"]
        ),
        RecommendedCourse(
            title: "Project Management",
            description: "Agile methodologies for software teams.",
            instructor: "Scrum Steve",
            duration: "5h 20m",
            level: .beginner,
            imageName: "chart.bar.doc.horizontal",
            category: "Business",
            progress: 0.8,
            tags: ["Soft Skills", "Leadership"]
        ),
        RecommendedCourse(
            title: "Data Structures in Swift",
            description: "Ace your coding interviews with optimized algorithms.",
            instructor: "Algo Alex",
            duration: "10h 10m",
            level: .intermediate,
            imageName: "checkerboard.rectangle",
            category: "Computer Science",
            progress: nil,
            tags: ["Algorithms", "CS"]
        ),
        RecommendedCourse(
            title: "iOS Security Best Practices",
            description: "Securing user data and authentication flows.",
            instructor: "Secure Sally",
            duration: "5h 50m",
            level: .advanced,
            imageName: "lock.shield",
            category: "Security",
            progress: nil,
            tags: ["Security", "Encryption"]
        ),
        RecommendedCourse(
            title: "Accessibility for Everyone",
            description: "Making apps usable for all audiences.",
            instructor: "Inclusive Ian",
            duration: "2h 30m",
            level: .beginner,
            imageName: "figure.roll",
            category: "Accessibility",
            progress: nil,
            tags: ["A11y", "Inclusive"]
        )
    ]
}
