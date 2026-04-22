import { Song } from './Song';

@ObservedV2
export class Playlist {
  @Trace id: string = '';
  @Trace name: string = '';
  @Trace description: string = '';
  @Trace coverUri: string = '';
  @Trace songs: Song[] = [];
  @Trace createdAt: number = Date.now();

  constructor(source?: Partial<Playlist>) {
    if (source) {
      this.id = source.id ?? '';
      this.name = source.name ?? '';
      this.description = source.description ?? '';
      this.coverUri = source.coverUri ?? '';
      this.songs = (source.songs ?? []).map((song: Song) => new Song(song));
      this.createdAt = source.createdAt ?? Date.now();
    }
  }
}
