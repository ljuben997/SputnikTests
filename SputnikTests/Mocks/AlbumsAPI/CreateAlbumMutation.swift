@testable import SputnikMacros

@QueryMutation(name: "CreateAlbum")
struct CreateAlbumMutation {
    @Property(name: "createAlbum")
    var album: Album

    @QuerySatellite
    struct Album {
        @Variable var input: CreateAlbumInput
        var title: String
    }
}

@QuerySatellite
struct CreateAlbumInput {
    var title: String
    var userId: String
}
