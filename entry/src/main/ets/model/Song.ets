@ObservedV2
export class Song {
  @Trace id: string = '';
  @Trace title: string = '';
  @Trace artist: string = '';
  @Trace album: string = '';
  @Trace duration: number = 0;
  @Trace uri: string = '';
  @Trace albumArtUri: string = '';
  @Trace isFavorite: boolean = false;

  constructor(source?: Partial<Song>) {
    if (source) {
      this.id = source.id ?? '';
      this.title = source.title ?? '';
      this.artist = source.artist ?? '';
      this.album = source.album ?? '';
      this.duration = source.duration ?? 0;
      this.uri = source.uri ?? '';
      this.albumArtUri = source.albumArtUri ?? '';
      this.isFavorite = source.isFavorite ?? false;
    }
  }
}
