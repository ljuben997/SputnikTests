@testable import SputnikMacros

@QueryOperation(name: "findByType")
struct AnimeQuery {
    @Property(name: "MediaListCollection")
    var mediaList: MediaListCollection

    @QuerySatellite
    struct MediaListCollection {
        @Variable
        var type: MediaType?
        @Variable
        var userId: Int?
        @Variable
        var status: MediaListStatus?
        var hasNextChunk: Bool
        var lists: [MediaListGroup]

        @QuerySatellite
        struct MediaListGroup {
            var name: String
            var entries: [MediaList]

            @QuerySatellite
            struct MediaList {
                var media: Media
                var status: MediaListStatus

                @QuerySatellite
                struct Media {
                    var description: String
                    var type: MediaType
                }
            }
        }
    }
}

@QueryEnum
enum MediaType: String {
    case anime = "ANIME"
    case manga = "MANGA"
}

@QueryEnum
enum MediaListStatus: String {
    case current = "CURRENT"
    case planning = "PLANNING"
    case completed = "COMPLETED"
    case dropped = "DROPPED"
}
