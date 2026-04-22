import { Album } from './Album';
import { Song } from './Song';

@ObservedV2
export class Artist {
  @Trace id: string = '';
  @Trace name: string = '';
  @Trace coverUri: string = '';
  @Trace albums: Album[] = [];
  @Trace songs: Song[] = [];

  constructor(source?: Partial<Artist>) {
    if (source) {
      this.id = source.id ?? '';
      this.name = source.name ?? '';
      this.coverUri = source.coverUri ?? '';
      this.albums = (source.albums ?? []).map((album: Album) => new Album(album));
      this.songs = (source.songs ?? []).map((song: Song) => new Song(song));
    }
  }
}
