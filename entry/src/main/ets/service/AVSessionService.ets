import avSession from '@ohos.multimedia.avsession';
import common from '@ohos.app.ability.common';
import { AppState } from '../store/AppState';
import { Song } from '../model/Song';
import { PlayerService } from './PlayerService';

export class AVSessionService {
  private static instance: AVSessionService = new AVSessionService();
  private session: avSession.AVSession | null = null;

  static getInstance(): AVSessionService {
    return AVSessionService.instance;
  }

  async init(context: common.UIAbilityContext): Promise<void> {
    try {
      if (this.session) {
        return;
      }
      this.session = await avSession.createAVSession(context, 'HarmonyBeatsSession', 'audio');
      this.registerCallbacks();
    } catch (error) {
      console.error(`create av session failed: ${JSON.stringify(error)}`);
    }
  }

  private registerCallbacks(): void {
    if (!this.session) {
      return;
    }
    this.session.on('play', async () => {
      await PlayerService.getInstance().play();
    });
    this.session.on('pause', async () => {
      await PlayerService.getInstance().pause();
    });
    this.session.on('seek', async (position: number) => {
      await PlayerService.getInstance().seekTo(position);
    });
    this.session.on('skipToNext', async () => {
      await PlayerService.getInstance().next();
    });
    this.session.on('skipToPrevious', async () => {
      await PlayerService.getInstance().previous();
    });
  }

  async setAVMetadata(song: Song | null): Promise<void> {
    try {
      if (!this.session || !song) {
        return;
      }
      await this.session.setAVMetadata({
        assetId: song.id,
        title: song.title,
        artist: song.artist,
        album: song.album,
        duration: song.duration,
        mediaImage: song.albumArtUri
      });
    } catch (error) {
      console.error(`setAVMetadata failed: ${JSON.stringify(error)}`);
    }
  }

  async setAVPlaybackState(): Promise<void> {
    try {
      if (!this.session) {
        return;
      }
      await this.session.setAVPlaybackState({
        state: AppState.isPlaying ? avSession.PlaybackState.PLAYBACK_STATE_PLAY : avSession.PlaybackState.PLAYBACK_STATE_PAUSE,
        position: {
          elapsedTime: AppState.position,
          updateTime: Date.now()
        },
        speed: 1.0
      });
    } catch (error) {
      console.error(`setAVPlaybackState failed: ${JSON.stringify(error)}`);
    }
  }
}
