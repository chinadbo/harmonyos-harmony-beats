import { Album } from '../model/Album';
import { Artist } from '../model/Artist';
import { Playlist } from '../model/Playlist';
import { Song } from '../model/Song';

export enum PlayMode {
  ORDER = 'ORDER',
  SINGLE = 'SINGLE',
  SHUFFLE = 'SHUFFLE'
}

@ObservedV2
class AppStateStore {
  @Trace currentSong: Song | null = null;
  @Trace isPlaying: boolean = false;
  @Trace position: number = 0;
  @Trace duration: number = 0;
  @Trace playMode: PlayMode = PlayMode.ORDER;
  @Trace songs: Song[] = [];
  @Trace albums: Album[] = [];
  @Trace artists: Artist[] = [];
  @Trace playlists: Playlist[] = [];
  @Trace currentPlaylistId: string = 'all-songs';
  @Trace currentIndex: number = -1;
  @Trace selectedAlbumId: string = '';
  @Trace selectedArtistId: string = '';
  @Trace selectedPlaylistId: string = '';

  setLibrary(songs: Song[], albums: Album[], artists: Artist[]): void {
    this.songs = songs;
    this.albums = albums;
    this.artists = artists;
    if (songs.length > 0 && this.currentSong === null) {
      this.setCurrentSongByIndex(0);
    }
  }

  setPlaylists(playlists: Playlist[]): void {
    this.playlists = playlists;
  }

  setCurrentSong(song: Song | null): void {
    this.currentSong = song;
    if (song) {
      this.duration = song.duration;
      this.currentIndex = this.songs.findIndex((item: Song) => item.id === song.id);
    } else {
      this.duration = 0;
      this.currentIndex = -1;
    }
  }

  setCurrentSongByIndex(index: number): void {
    if (index < 0 || index >= this.songs.length) {
      return;
    }
    this.currentIndex = index;
    this.currentSong = this.songs[index];
    this.duration = this.currentSong.duration;
  }

  setPlaybackState(isPlaying: boolean, position: number): void {
    this.isPlaying = isPlaying;
    this.position = position;
  }

  setPosition(position: number): void {
    this.position = position;
  }

  setDuration(duration: number): void {
    this.duration = duration;
  }

  setPlayMode(mode: PlayMode): void {
    this.playMode = mode;
  }

  selectAlbum(id: string): void {
    this.selectedAlbumId = id;
  }

  selectArtist(id: string): void {
    this.selectedArtistId = id;
  }

  selectPlaylist(id: string): void {
    this.selectedPlaylistId = id;
  }
}

export const AppState: AppStateStore = new AppStateStore();
