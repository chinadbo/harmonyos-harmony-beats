import relationalStore from '@ohos.data.relationalStore';
import common from '@ohos.app.ability.common';
import { DatabaseHelper } from './DatabaseHelper';
import { Song } from '../model/Song';

export class SongDao {
  private readonly helper: DatabaseHelper = DatabaseHelper.getInstance();

  private mapRow(result: relationalStore.ResultSet): Song {
    return new Song({
      id: result.getString(result.getColumnIndex('id')),
      title: result.getString(result.getColumnIndex('title')),
      artist: result.getString(result.getColumnIndex('artist')),
      album: result.getString(result.getColumnIndex('album')),
      duration: result.getLong(result.getColumnIndex('duration')),
      uri: result.getString(result.getColumnIndex('uri')),
      albumArtUri: result.getString(result.getColumnIndex('album_art_uri')),
      isFavorite: result.getLong(result.getColumnIndex('is_favorite')) === 1
    });
  }

  async insert(context: common.UIAbilityContext, song: Song): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      const values: relationalStore.ValuesBucket = {
        id: song.id,
        title: song.title,
        artist: song.artist,
        album: song.album,
        duration: song.duration,
        uri: song.uri,
        album_art_uri: song.albumArtUri,
        is_favorite: song.isFavorite ? 1 : 0
      };
      return store.insert('songs', values);
    } catch (error) {
      console.error(`insert song failed: ${JSON.stringify(error)}`);
      return -1;
    }
  }

  async queryAll(context: common.UIAbilityContext): Promise<Song[]> {
    const songs: Song[] = [];
    try {
      const store = await this.helper.getStore(context);
      const resultSet = await store.querySql('SELECT * FROM songs ORDER BY title COLLATE NOCASE ASC');
      while (resultSet.goToNextRow()) {
        songs.push(this.mapRow(resultSet));
      }
      resultSet.close();
    } catch (error) {
      console.error(`query songs failed: ${JSON.stringify(error)}`);
    }
    return songs;
  }

  async update(context: common.UIAbilityContext, song: Song): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      const values: relationalStore.ValuesBucket = {
        title: song.title,
        artist: song.artist,
        album: song.album,
        duration: song.duration,
        uri: song.uri,
        album_art_uri: song.albumArtUri,
        is_favorite: song.isFavorite ? 1 : 0
      };
      return store.update(values, new relationalStore.RdbPredicates('songs').equalTo('id', song.id));
    } catch (error) {
      console.error(`update song failed: ${JSON.stringify(error)}`);
      return 0;
    }
  }

  async delete(context: common.UIAbilityContext, songId: string): Promise<number> {
    try {
      const store = await this.helper.getStore(context);
      return store.delete(new relationalStore.RdbPredicates('songs').equalTo('id', songId));
    } catch (error) {
      console.error(`delete song failed: ${JSON.stringify(error)}`);
      return 0;
    }
  }
}
