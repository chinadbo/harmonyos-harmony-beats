import relationalStore from '@ohos.data.relationalStore';
import common from '@ohos.app.ability.common';
import { DatabaseHelper } from './DatabaseHelper';
import { Playlist } from '../model/Playlist';
import { Song } from '../model/Song';

export class PlaylistDao {
  private readonly helper: DatabaseHelper = DatabaseHelper.getInstance();

  async create(context: common.UIAbilityContext, playlist: Playlist): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      const values: relationalStore.ValuesBucket = {
        id: playlist.id,
        name: playlist.name,
        description: playlist.description,
        cover_uri: playlist.coverUri,
        created_at: playlist.createdAt
      };
      return store.insert('playlists', values);
    } catch (error) {
      console.error(`create playlist failed: ${JSON.stringify(error)}`);
      return -1;
    }
  }

  async queryAll(context: common.UIAbilityContext): Promise<Playlist[]> {
    const playlists: Playlist[] = [];
    try {
      const store = await this.helper.getStore(context);
      const resultSet = await store.querySql('SELECT * FROM playlists ORDER BY created_at DESC');
      while (resultSet.goToNextRow()) {
        playlists.push(new Playlist({
          id: resultSet.getString(resultSet.getColumnIndex('id')),
          name: resultSet.getString(resultSet.getColumnIndex('name')),
          description: resultSet.getString(resultSet.getColumnIndex('description')),
          coverUri: resultSet.getString(resultSet.getColumnIndex('cover_uri')),
          createdAt: resultSet.getLong(resultSet.getColumnIndex('created_at'))
        }));
      }
      resultSet.close();
    } catch (error) {
      console.error(`query playlists failed: ${JSON.stringify(error)}`);
    }
    return playlists;
  }

  async update(context: common.UIAbilityContext, playlist: Playlist): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      const values: relationalStore.ValuesBucket = {
        name: playlist.name,
        description: playlist.description,
        cover_uri: playlist.coverUri
      };
      return store.update(values, new relationalStore.RdbPredicates('playlists').equalTo('id', playlist.id));
    } catch (error) {
      console.error(`update playlist failed: ${JSON.stringify(error)}`);
      return 0;
    }
  }

  async delete(context: common.UIAbilityContext, playlistId: string): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      await store.delete(new relationalStore.RdbPredicates('playlist_songs').equalTo('playlist_id', playlistId));
      return store.delete(new relationalStore.RdbPredicates('playlists').equalTo('id', playlistId));
    } catch (error) {
      console.error(`delete playlist failed: ${JSON.stringify(error)}`);
      return 0;
    }
  }

  async addSongToPlaylist(context: common.UIAbilityContext, playlistId: string, songId: string, sortOrder: number): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      const values: relationalStore.ValuesBucket = {
        playlist_id: playlistId,
        song_id: songId,
        sort_order: sortOrder
      };
      return store.insert('playlist_songs', values);
    } catch (error) {
      console.error(`add song to playlist failed: ${JSON.stringify(error)}`);
      return -1;
    }
  }

  async removeSongFromPlaylist(context: common.UIAbilityContext, playlistId: string, songId: string): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      return store.delete(new relationalStore.RdbPredicates('playlist_songs').equalTo('playlist_id', playlistId).equalTo('song_id', songId));
    } catch (error) {
      console.error(`remove song from playlist failed: ${JSON.stringify(error)}`);
      return 0;
    }
  }

  async querySongs(context: common.UIAbilityContext, playlistId: string): Promise<Song[]> {
    const songs: Song[] = [];
    try {
      const store = await this.helper.getStore(context);
      const resultSet = await store.querySql(`SELECT s.* FROM playlist_songs ps INNER JOIN songs s ON s.id = ps.song_id WHERE ps.playlist_id = ? ORDER BY ps.sort_order ASC`, [playlistId]);
      while (resultSet.goToNextRow()) {
        songs.push(new Song({
          id: resultSet.getString(resultSet.getColumnIndex('id')),
          title: resultSet.getString(resultSet.getColumnIndex('title')),
          artist: resultSet.getString(resultSet.getColumnIndex('artist')),
          album: resultSet.getString(resultSet.getColumnIndex('album')),
          duration: resultSet.getLong(resultSet.getColumnIndex('duration')),
          uri: resultSet.getString(resultSet.getColumnIndex('uri')),
          albumArtUri: resultSet.getString(resultSet.getColumnIndex('album_art_uri')),
          isFavorite: resultSet.getLong(resultSet.getColumnIndex('is_favorite')) === 1
        }));
      }
      resultSet.close();
    } catch (error) {
      console.error(`query songs for playlist failed: ${JSON.stringify(error)}`);
    }
    return songs;
  }
}
