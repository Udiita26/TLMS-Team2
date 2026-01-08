import Foundation

/// Represents a course recommended to the learner
struct RecommendedCourse: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let description: String
    let instructor: String
    let duration: String
    let level: CourseLevel
    let imageName: String // SF Symbol or Asset name
    let category: String
    let progress: Double? // 0.0 to 1.0, nil if not started
    let tags: [String]
    
    init(id: UUID = UUID(), 
         title: String, 
         description: String, 
         instructor: String, 
         duration: String, 
         level: CourseLevel, 
         imageName: String, 
         category: String, 
         progress: Double? = nil,
         tags: [String] = []) {
        self.id = id
        self.title = title
        self.description = description
        self.instructor = instructor
        self.duration = duration
        self.level = level
        self.imageName = imageName
        self.category = category
        self.progress = progress
        self.tags = tags
    }
}

enum CourseLevel: String, Codable, CaseIterable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
}
