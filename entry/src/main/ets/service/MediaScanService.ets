import photoAccessHelper from '@ohos.file.photoAccessHelper';
import common from '@ohos.app.ability.common';
import { Album } from '../model/Album';
import { Artist } from '../model/Artist';
import { Song } from '../model/Song';
import { AppState } from '../store/AppState';
import { PermissionUtils } from '../utils/PermissionUtils';

interface ScanResult {
  songs: Song[];
  albums: Album[];
  artists: Artist[];
}

export class MediaScanService {
  private static instance: MediaScanService = new MediaScanService();

  static getInstance(): MediaScanService {
    return MediaScanService.instance;
  }

  async scan(context: common.UIAbilityContext): Promise<ScanResult> {
    try {
      const granted = await PermissionUtils.requestPermissions(context, ['ohos.permission.READ_MEDIA']);
      if (!granted) {
        return { songs: [], albums: [], artists: [] };
      }
      const helper = photoAccessHelper.getPhotoAccessHelper(context);
      const fetchOptions: photoAccessHelper.FetchOptions = {
        selections: `${photoAccessHelper.PhotoKeys.MEDIA_TYPE} = ?`,
        selectionArgs: [`${photoAccessHelper.PhotoType.AUDIO}`]
      };
      const result = await helper.getAssets(fetchOptions);
      const songs: Song[] = [];
      const albumMap: Map<string, Album> = new Map();
      const artistMap: Map<string, Artist> = new Map();
      for (let index = 0; index < result.getCount(); index++) {
        const asset = await result.getAsset(index);
        const title: string = String(asset.displayName ?? `Track ${index + 1}`);
        const artistName: string = String(asset.artist ?? '未知艺术家');
        const albumName: string = String(asset.albumName ?? '未知专辑');
        const song = new Song({
          id: String(asset.uri),
          title,
          artist: artistName,
          album: albumName,
          duration: Number(asset.duration ?? 0),
          uri: String(asset.uri),
          albumArtUri: String(asset.uri),
          isFavorite: false
        });
        songs.push(song);
        if (!albumMap.has(albumName)) {
          albumMap.set(albumName, new Album({
            id: albumName,
            name: albumName,
            artist: artistName,
            coverUri: song.albumArtUri,
            songs: []
          }));
        }
        albumMap.get(albumName)?.songs.push(song);
        if (!artistMap.has(artistName)) {
          artistMap.set(artistName, new Artist({
            id: artistName,
            name: artistName,
            coverUri: song.albumArtUri,
            albums: [],
            songs: []
          }));
        }
        artistMap.get(artistName)?.songs.push(song);
      }
      const albums: Album[] = Array.from(albumMap.values());
      const artists: Artist[] = Array.from(artistMap.values()).map((artist: Artist) => {
        artist.albums = albums.filter((album: Album) => album.artist === artist.name);
        return artist;
      });
      AppState.setLibrary(songs, albums, artists);
      return { songs, albums, artists };
    } catch (error) {
      console.error(`scan media failed: ${JSON.stringify(error)}`);
      return { songs: [], albums: [], artists: [] };
    }
  }
}
