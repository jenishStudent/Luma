//
//  MockDataService.swift
//  Luma
//
//  Created by AI PC on 11/21/25.
//

import Foundation

class MockDataService {
    static let shared = MockDataService()

    private init() {}

    lazy var currentUser: User = {
        User(
            name: "Alex Johnson",
            username: "alexj",
            bio: "Adventure seeker | Foodie | Music lover 🎵",
            profileImage: "person.circle.fill",
            followers: 2543,
            following: 847,
            posts: 124,
            isVerified: true,
            interests: ["Food", "Music", "Travel", "Art"],
            photos: ["photo1", "photo2", "photo3", "photo4", "photo5", "photo6", "photo7", "photo8", "photo9"]
        )
    }()

    lazy var suggestedUsers: [User] = [
        User(name: "Inna", username: "inna", bio: "Creative soul ✨ | Digital artist", profileImage: "paintbrush.pointed.fill", followers: 12567, following: 834, posts: 289, interests: ["Art", "Photography", "Design"]),
        User(name: "Amanda", username: "amanda", bio: "Lifestyle & travel blogger 🌍", profileImage: "airplane.circle.fill", followers: 45234, following: 1456, posts: 1234, isVerified: true, interests: ["Fashion", "Travel", "Photography"]),
        User(name: "Luiz", username: "luiz", bio: "Tech enthusiast | Coffee addict ☕", profileImage: "laptopcomputer", followers: 8890, following: 645, posts: 456, interests: ["Technology", "Gaming", "Coffee"]),
        User(name: "Nana", username: "nana", bio: "Music producer & DJ 🎧", profileImage: "headphones.circle.fill", followers: 23410, following: 978, posts: 832, isVerified: true, interests: ["Music", "Production", "Nightlife"]),
        User(name: "Izaa", username: "izaa", bio: "Fitness coach | Wellness advocate 💪", profileImage: "figure.run.circle.fill", followers: 34567, following: 534, posts: 967, isVerified: true, interests: ["Fitness", "Health", "Nutrition"]),
        User(name: "Marcus Chen", username: "marcusc", bio: "Food critic & chef 👨‍🍳", profileImage: "fork.knife.circle.fill", followers: 18923, following: 423, posts: 678, isVerified: true, interests: ["Food", "Cooking", "Wine"]),
        User(name: "Sofia Martinez", username: "sofiam", bio: "Photographer | Nature lover 📸", profileImage: "camera.fill", followers: 9876, following: 312, posts: 445, interests: ["Photography", "Nature", "Travel"]),
        User(name: "Jake Thompson", username: "jaket", bio: "Entrepreneur | Sports fan ⚽", profileImage: "sportscourt.fill", followers: 15432, following: 891, posts: 523, interests: ["Business", "Sports", "Tech"])
    ]

    lazy var venues: [Venue] = [
        Venue(
            name: "The Rooftop Garden",
            category: .bar,
            address: "123 Sky Lane, Financial District",
            city: "San Francisco",
            description: "Elegant rooftop bar with stunning city views and craft cocktails. Perfect sunset spot! 🌆",
            images: ["https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=800&h=600&fit=crop"],
            rating: 4.8,
            priceLevel: 3,
            latitude: 37.7749,
            longitude: -122.4194,
            interestedUsers: [suggestedUsers[0], suggestedUsers[1], suggestedUsers[3], suggestedUsers[6]],
            popularityScore: 845,
            tags: ["Rooftop", "Cocktails", "Sunset Views", "Date Night", "Happy Hour"],
            phone: "(415) 555-0123",
            website: "www.rooftopgarden.com",
            hours: "Mon-Thu: 5PM-12AM, Fri-Sat: 5PM-2AM, Sun: 4PM-11PM"
        ),
        Venue(
            name: "Artisan Coffee House",
            category: .cafe,
            address: "456 Bean Street, Mission",
            city: "San Francisco",
            description: "Cozy cafe with locally roasted coffee and fresh pastries. WiFi & great vibes! ☕",
            images: ["https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800&h=600&fit=crop"],
            rating: 4.6,
            priceLevel: 2,
            latitude: 37.7849,
            longitude: -122.4094,
            interestedUsers: [suggestedUsers[1], suggestedUsers[2], suggestedUsers[7]],
            popularityScore: 589,
            tags: ["Coffee", "Cozy", "Work-Friendly", "Brunch", "Pastries", "WiFi"]
        ),
        Venue(
            name: "Ember & Oak",
            category: .restaurant,
            address: "789 Fire Road, Nob Hill",
            city: "San Francisco",
            description: "Farm-to-table dining with wood-fired specialties. Michelin recommended! 🔥",
            images: ["https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c?w=800&h=600&fit=crop"],
            rating: 4.9,
            priceLevel: 3,
            latitude: 37.7649,
            longitude: -122.4294,
            interestedUsers: [suggestedUsers[0], suggestedUsers[3], suggestedUsers[4], suggestedUsers[5]],
            popularityScore: 1312,
            tags: ["Fine Dining", "Farm-to-Table", "Romantic", "Chef's Special", "Wine Pairing"]
        ),
        Venue(
            name: "The Beat Club",
            category: .club,
            address: "321 Music Ave, SOMA",
            city: "San Francisco",
            description: "Live music venue featuring local and touring artists. Tonight: DJ Nana spinning! 🎵",
            images: ["https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=800&h=600&fit=crop"],
            rating: 4.7,
            priceLevel: 2,
            latitude: 37.7549,
            longitude: -122.4394,
            interestedUsers: [suggestedUsers[2], suggestedUsers[3], suggestedUsers[4]],
            popularityScore: 998,
            tags: ["Live Music", "Dancing", "Nightlife", "DJ", "Cocktails", "Late Night"]
        ),
        Venue(
            name: "Golden Gate Park Meadow",
            category: .park,
            address: "Golden Gate Park, Outer Sunset",
            city: "San Francisco",
            description: "Beautiful outdoor space perfect for picnics and gatherings. Bring your friends! 🌳",
            images: ["https://images.unsplash.com/photo-1519331379826-f10be5486c6f?w=800&h=600&fit=crop"],
            rating: 4.5,
            priceLevel: 1,
            latitude: 37.7694,
            longitude: -122.4862,
            interestedUsers: [suggestedUsers[0], suggestedUsers[4], suggestedUsers[6]],
            popularityScore: 456,
            tags: ["Outdoor", "Picnic", "Nature", "Free", "Yoga", "Sunset"]
        ),
        Venue(
            name: "Museum of Modern Art",
            category: .museum,
            address: "151 Third St, Downtown",
            city: "San Francisco",
            description: "Contemporary art museum with rotating exhibitions. New exhibition opening Friday! 🎨",
            images: ["https://images.unsplash.com/photo-1554907984-15263bfd63bd?w=800&h=600&fit=crop"],
            rating: 4.8,
            priceLevel: 2,
            latitude: 37.7856,
            longitude: -122.4011,
            interestedUsers: [suggestedUsers[0], suggestedUsers[1], suggestedUsers[2], suggestedUsers[6]],
            popularityScore: 723,
            tags: ["Art", "Culture", "Exhibition", "Photography", "Instagram Worthy"]
        ),
        Venue(
            name: "Sushi Zen",
            category: .restaurant,
            address: "88 Japantown Plaza",
            city: "San Francisco",
            description: "Authentic Japanese cuisine with fresh sashimi and creative rolls. Omakase available! 🍣",
            images: ["https://images.unsplash.com/photo-1553621042-f6e147245754?w=800&h=600&fit=crop"],
            rating: 4.9,
            priceLevel: 3,
            latitude: 37.7853,
            longitude: -122.4306,
            interestedUsers: [suggestedUsers[1], suggestedUsers[5], suggestedUsers[7]],
            popularityScore: 1156,
            tags: ["Sushi", "Japanese", "Omakase", "Fresh Fish", "Sake Bar"]
        ),
        Venue(
            name: "Castro Theatre",
            category: .theater,
            address: "429 Castro St, Castro",
            city: "San Francisco",
            description: "Historic movie palace showing classic films and special events. Tonight: Rocky Horror! 🎬",
            images: ["https://images.unsplash.com/photo-1524985069026-dd778a71c7b4?w=800&h=600&fit=crop"],
            rating: 4.7,
            priceLevel: 2,
            latitude: 37.7620,
            longitude: -122.4350,
            interestedUsers: [suggestedUsers[0], suggestedUsers[2], suggestedUsers[3]],
            popularityScore: 634,
            tags: ["Movies", "Historic", "Classic Films", "Events", "Date Night"]
        ),
        Venue(
            name: "Fitness Lab",
            category: .other,
            address: "567 Valencia St, Mission",
            city: "San Francisco",
            description: "Modern fitness studio with yoga, HIIT, and spin classes. First class free! 💪",
            images: ["https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800&h=600&fit=crop"],
            rating: 4.6,
            priceLevel: 2,
            latitude: 37.7615,
            longitude: -122.4216,
            interestedUsers: [suggestedUsers[4], suggestedUsers[6]],
            popularityScore: 478,
            tags: ["Fitness", "Yoga", "HIIT", "Spin", "Wellness", "Community"]
        ),
        Venue(
            name: "Jazz Alley",
            category: .bar,
            address: "234 Fillmore St, Pacific Heights",
            city: "San Francisco",
            description: "Intimate jazz club with live performances nightly. Craft cocktails & small plates. 🎷",
            images: ["https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=800&h=600&fit=crop"],
            rating: 4.8,
            priceLevel: 3,
            latitude: 37.7850,
            longitude: -122.4330,
            interestedUsers: [suggestedUsers[1], suggestedUsers[3], suggestedUsers[5]],
            popularityScore: 812,
            tags: ["Jazz", "Live Music", "Cocktails", "Date Night", "Intimate"]
        )
    ]

    lazy var posts: [Post] = [
        Post(
            user: suggestedUsers[3],
            venue: venues[3],
            content: "Best live music spot in the city! Can't wait to go back. The energy here is unmatched 🔥",
            media: [PostMedia(
                url: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
                type: .video,
                thumbnailUrl: "https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=600&h=400&fit=crop"
            )],
            timestamp: Date().addingTimeInterval(-7200),
            likes: 2567,
            comments: 234,
            shares: 389,
            hashtags: ["livemusic", "nightlife", "sanfrancisco", "beatclub"]
        ),
        Post(
            user: suggestedUsers[1],
            venue: venues[1],
            content: "Perfect spot for morning coffee and catching up on work. Their matcha latte is to die for! ☕✨",
            images: ["https://images.unsplash.com/photo-1511920170033-f8396924c348?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-14400),
            likes: 1878,
            comments: 189,
            shares: 145,
            hashtags: ["coffeeshop", "morningvibes", "productivity", "matchalatte"]
        ),
        Post(
            user: suggestedUsers[5],
            venue: venues[6],
            content: "Omakase experience was mind-blowing! Chef's selection was perfect. Already planning my next visit 🍣",
            images: ["https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-21600),
            likes: 3245,
            comments: 412,
            shares: 567,
            hashtags: ["sushi", "omakase", "foodie", "sf", "japanesefood"]
        ),
        Post(
            user: suggestedUsers[0],
            venue: venues[0],
            content: "Sunset views from The Rooftop Garden hit different! Best happy hour spot in SF 🌆🍹",
            media: [PostMedia(
                url: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                type: .video,
                thumbnailUrl: "https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?w=600&h=400&fit=crop"
            )],
            timestamp: Date().addingTimeInterval(-28800),
            likes: 4123,
            comments: 523,
            shares: 789,
            hashtags: ["rooftop", "sunset", "sanfrancisco", "happyhour", "views"]
        ),
        Post(
            user: suggestedUsers[4],
            venue: venues[8],
            content: "Just crushed an amazing HIIT session! This place has the best instructors and community vibes 💪",
            media: [PostMedia(
                url: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                type: .video,
                thumbnailUrl: "https://images.unsplash.com/photo-1571902943202-507ec2618e8f?w=600&h=400&fit=crop"
            )],
            timestamp: Date().addingTimeInterval(-36000),
            likes: 1456,
            comments: 167,
            shares: 234,
            hashtags: ["fitness", "hiit", "workout", "wellness", "fitnessgoals"]
        ),
        Post(
            user: suggestedUsers[6],
            venue: venues[5],
            content: "The new photography exhibition at SFMOMA is absolutely stunning! Spent 3 hours here and didn't want to leave 📸",
            images: ["https://images.unsplash.com/photo-1499781350541-7783f6c6a0c8?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-43200),
            likes: 2134,
            comments: 289,
            shares: 456,
            hashtags: ["art", "photography", "museum", "culture", "sfmoma"]
        ),
        Post(
            user: suggestedUsers[2],
            venue: venues[7],
            content: "Rocky Horror Picture Show at Castro Theatre never gets old! The crowd participation is everything 🎬",
            images: ["https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-50400),
            likes: 1823,
            comments: 201,
            shares: 312,
            hashtags: ["movies", "rockyhorror", "castro", "sf", "classicfilm"]
        ),
        Post(
            user: suggestedUsers[7],
            venue: venues[2],
            content: "Ember & Oak's tasting menu was an experience! Every course was perfection. Worth every penny 🔥👨‍🍳",
            images: ["https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-57600),
            likes: 2987,
            comments: 345,
            shares: 478,
            hashtags: ["finedining", "farmtotable", "foodie", "sf", "michelinstar"]
        ),
        Post(
            user: suggestedUsers[1],
            venue: nil,
            content: "Sunday vibes in SF ☀️ Who's down for brunch and exploring new spots today?",
            images: ["https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-64800),
            likes: 1567,
            comments: 234,
            shares: 123,
            hashtags: ["sunday", "brunch", "sanfrancisco", "weekend"]
        ),
        Post(
            user: suggestedUsers[3],
            venue: venues[9],
            content: "Jazz night at Jazz Alley with the crew! The saxophone solo gave me chills 🎷✨",
            images: ["https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-72000),
            likes: 2234,
            comments: 178,
            shares: 267,
            hashtags: ["jazz", "livemusic", "nightout", "sf", "jazzalley"]
        ),
        Post(
            user: suggestedUsers[4],
            venue: venues[4],
            content: "Perfect afternoon for a picnic at Golden Gate Park! Brought the yoga mat too 🧘‍♀️🌳",
            images: ["https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-79200),
            likes: 1923,
            comments: 156,
            shares: 198,
            hashtags: ["park", "picnic", "yoga", "nature", "goldengatepark"]
        ),
        Post(
            user: suggestedUsers[5],
            venue: nil,
            content: "New restaurant recommendations dropping soon! Been trying so many amazing spots this week 🍽️",
            images: ["https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=600&h=400&fit=crop"],
            timestamp: Date().addingTimeInterval(-86400),
            likes: 2456,
            comments: 312,
            shares: 423,
            hashtags: ["foodie", "restaurants", "sf", "foodcritic"]
        )
    ]

    lazy var stories: [Story] = [
        Story(
            venue: venues[0],
            mediaUrl: "https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?w=600&h=1000&fit=crop",
            mediaType: .image,
            timestamp: Date().addingTimeInterval(-1800)
        ),
        Story(
            venue: venues[3],
            mediaUrl: "https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=600&h=1000&fit=crop",
            mediaType: .image,
            timestamp: Date().addingTimeInterval(-3600)
        ),
        Story(
            venue: venues[2],
            mediaUrl: "https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c?w=600&h=1000&fit=crop",
            mediaType: .image,
            timestamp: Date().addingTimeInterval(-5400)
        ),
        Story(
            venue: venues[1],
            mediaUrl: "https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=600&h=1000&fit=crop",
            mediaType: .image,
            timestamp: Date().addingTimeInterval(-7200)
        ),
        Story(
            venue: venues[9],
            mediaUrl: "https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=600&h=1000&fit=crop",
            mediaType: .image,
            timestamp: Date().addingTimeInterval(-9000)
        )
    ]

    lazy var notifications: [AppNotification] = [
        AppNotification(
            type: .like,
            user: suggestedUsers[1],
            post: posts[0],
            timestamp: Date().addingTimeInterval(-300)
        ),
        AppNotification(
            type: .follow,
            user: suggestedUsers[3],
            timestamp: Date().addingTimeInterval(-1200)
        ),
        AppNotification(
            type: .venueInterest,
            user: suggestedUsers[2],
            venue: venues[0],
            timestamp: Date().addingTimeInterval(-2400),
            isRead: true
        ),
        AppNotification(
            type: .comment,
            user: suggestedUsers[5],
            post: posts[1],
            timestamp: Date().addingTimeInterval(-3600),
            isRead: true
        ),
        AppNotification(
            type: .like,
            user: suggestedUsers[4],
            post: posts[2],
            timestamp: Date().addingTimeInterval(-7200),
            isRead: true
        )
    ]
}
