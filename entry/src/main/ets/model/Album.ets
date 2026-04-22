import { Song } from './Song';

@ObservedV2
export class Album {
  @Trace id: string = '';
  @Trace name: string = '';
  @Trace artist: string = '';
  @Trace coverUri: string = '';
  @Trace songs: Song[] = [];

  constructor(source?: Partial<Album>) {
    if (source) {
      this.id = source.id ?? '';
      this.name = source.name ?? '';
      this.artist = source.artist ?? '';
      this.coverUri = source.coverUri ?? '';
      this.songs = (source.songs ?? []).map((song: Song) => new Song(song));
    }
  }
}
