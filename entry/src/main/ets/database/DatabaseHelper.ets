import relationalStore from '@ohos.data.relationalStore';
import common from '@ohos.app.ability.common';

export class DatabaseHelper {
  private static instance: DatabaseHelper = new DatabaseHelper();
  private store: relationalStore.RdbStore | null = null;
  private readonly config: relationalStore.StoreConfig = {
    name: 'harmonybeats.db',
    securityLevel: relationalStore.SecurityLevel.S1
  };

  static getInstance(): DatabaseHelper {
    return DatabaseHelper.instance;
  }

  async init(context: common.UIAbilityContext): Promise<relationalStore.RdbStore> {
    try {
      if (this.store) {
        return this.store;
      }
      const store = await relationalStore.getRdbStore(context, this.config);
      await store.executeSql('CREATE TABLE IF NOT EXISTS songs(id TEXT PRIMARY KEY, title TEXT, artist TEXT, album TEXT, duration INTEGER, uri TEXT, album_art_uri TEXT, is_favorite INTEGER DEFAULT 0)');
      await store.executeSql('CREATE TABLE IF NOT EXISTS playlists(id TEXT PRIMARY KEY, name TEXT, description TEXT, cover_uri TEXT, created_at INTEGER)');
      await store.executeSql('CREATE TABLE IF NOT EXISTS playlist_songs(id INTEGER PRIMARY KEY AUTOINCREMENT, playlist_id TEXT, song_id TEXT, sort_order INTEGER DEFAULT 0)');
      await store.executeSql('CREATE TABLE IF NOT EXISTS play_history(id INTEGER PRIMARY KEY AUTOINCREMENT, song_id TEXT, played_at INTEGER, position INTEGER DEFAULT 0)');
      this.store = store;
      return store;
    } catch (error) {
      console.error(`init database failed: ${JSON.stringify(error)}`);
      throw error;
    }
  }

  async getStore(context: common.UIAbilityContext): Promise<relationalStore.RdbStore> {
    return this.init(context);
  }
}
