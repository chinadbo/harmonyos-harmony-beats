import media from '@ohos.multimedia.media';
import { AppState, PlayMode } from '../store/AppState';
import { Song } from '../model/Song';
import { AVSessionService } from './AVSessionService';

export class PlayerService {
  private static instance: PlayerService = new PlayerService();
  private player: media.AVPlayer | null = null;
  private sessionService: AVSessionService = AVSessionService.getInstance();
  private progressTimer: number = -1;

  static getInstance(): PlayerService {
    return PlayerService.instance;
  }

  async init(): Promise<void> {
    try {
      if (this.player) {
        return;
      }
      this.player = await media.createAVPlayer();
      this.bindEvents();
    } catch (error) {
      console.error(`createAVPlayer failed: ${JSON.stringify(error)}`);
    }
  }

  private bindEvents(): void {
    if (!this.player) {
      return;
    }
    this.player.on('stateChange', async (state: string) => {
      AppState.isPlaying = state === 'playing';
      if (state === 'completed') {
        await this.next();
      }
      await this.sessionService.setAVPlaybackState();
    });
    this.player.on('timeUpdate', async (time: number) => {
      AppState.position = time;
      await this.sessionService.setAVPlaybackState();
    });
  }

  async play(song?: Song): Promise<void> {
    try {
      await this.init();
      if (!this.player) {
        return;
      }
      const targetSong: Song | null = song ?? AppState.currentSong;
      if (!targetSong) {
        return;
      }
      AppState.setCurrentSong(targetSong);
      this.player.url = targetSong.uri;
      await this.player.prepare();
      await this.player.play();
      AppState.isPlaying = true;
      AppState.duration = targetSong.duration;
      await this.sessionService.setAVMetadata(targetSong);
      await this.sessionService.setAVPlaybackState();
    } catch (error) {
      console.error(`play failed: ${JSON.stringify(error)}`);
    }
  }

  async pause(): Promise<void> {
    try {
      if (!this.player) {
        return;
      }
      await this.player.pause();
      AppState.isPlaying = false;
      await this.sessionService.setAVPlaybackState();
    } catch (error) {
      console.error(`pause failed: ${JSON.stringify(error)}`);
    }
  }

  async toggle(): Promise<void> {
    if (AppState.isPlaying) {
      await this.pause();
    } else {
      await this.play();
    }
  }

  async next(): Promise<void> {
    try {
      if (AppState.songs.length === 0) {
        return;
      }
      let nextIndex: number = AppState.currentIndex + 1;
      if (AppState.playMode === PlayMode.SHUFFLE) {
        nextIndex = Math.floor(Math.random() * AppState.songs.length);
      } else if (AppState.playMode === PlayMode.SINGLE) {
        nextIndex = AppState.currentIndex >= 0 ? AppState.currentIndex : 0;
      } else if (nextIndex >= AppState.songs.length) {
        nextIndex = 0;
      }
      AppState.setCurrentSongByIndex(nextIndex);
      await this.play(AppState.currentSong ?? undefined);
    } catch (error) {
      console.error(`next failed: ${JSON.stringify(error)}`);
    }
  }

  async previous(): Promise<void> {
    try {
      if (AppState.songs.length === 0) {
        return;
      }
      let prevIndex: number = AppState.currentIndex - 1;
      if (AppState.playMode === PlayMode.SHUFFLE) {
        prevIndex = Math.floor(Math.random() * AppState.songs.length);
      } else if (AppState.playMode === PlayMode.SINGLE) {
        prevIndex = AppState.currentIndex >= 0 ? AppState.currentIndex : 0;
      } else if (prevIndex < 0) {
        prevIndex = AppState.songs.length - 1;
      }
      AppState.setCurrentSongByIndex(prevIndex);
      await this.play(AppState.currentSong ?? undefined);
    } catch (error) {
      console.error(`previous failed: ${JSON.stringify(error)}`);
    }
  }

  async seekTo(position: number): Promise<void> {
    try {
      if (!this.player) {
        return;
      }
      await this.player.seek(position);
      AppState.position = position;
      await this.sessionService.setAVPlaybackState();
    } catch (error) {
      console.error(`seekTo failed: ${JSON.stringify(error)}`);
    }
  }

  async setPlayMode(mode: PlayMode): Promise<void> {
    try {
      AppState.setPlayMode(mode);
    } catch (error) {
      console.error(`setPlayMode failed: ${JSON.stringify(error)}`);
    }
  }
}
