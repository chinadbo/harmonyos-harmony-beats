import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import { MiniPlayer } from '../components/MiniPlayer';
import { SongTab } from '../tabs/SongTab';
import { AlbumTab } from '../tabs/AlbumTab';
import { ArtistTab } from '../tabs/ArtistTab';
import { PlaylistTab } from '../tabs/PlaylistTab';
import { MediaScanService } from '../service/MediaScanService';
import { Playlist } from '../model/Playlist';
import { AppState } from '../store/AppState';
import { AppContext } from '../common/AppContext';

@Entry
@ComponentV2
export struct MainPage {
  @Local currentIndex: number = 0;
  private readonly scanService: MediaScanService = MediaScanService.getInstance();

  async aboutToAppear(): Promise<void> {
    try {
      if (AppState.playlists.length === 0) {
        AppState.setPlaylists([
          new Playlist({
            id: 'favorite',
            name: '我喜欢的音乐',
            description: '默认收藏歌单',
            songs: []
          })
        ]);
      }
      if (AppState.songs.length === 0) {
        await this.scanMedia();
      }
    } catch (error) {
      console.error(`MainPage aboutToAppear failed: ${JSON.stringify(error)}`);
    }
  }

  private async scanMedia(): Promise<void> {
    try {
      const context = AppContext.getContext();
      if (!context) {
        return;
      }
      const result = await this.scanService.scan(context);
      if (result.songs.length > 0) {
        promptAction.showToast({ message: $r('app.string.scan_success') });
      }
    } catch (error) {
      console.error(`scanMedia failed: ${JSON.stringify(error)}`);
      promptAction.showToast({ message: $r('app.string.scan_failed') });
    }
  }

  build() {
    Stack({ alignContent: Alignment.Bottom }) {
      Column({ space: 16 }) {
        Row() {
          Text('HarmonyBeats')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.app_text_primary'));
          Blank();
          Button('设置')
            .type(ButtonType.Capsule)
            .backgroundColor($r('app.color.app_surface'))
            .fontColor($r('app.color.app_text_primary'))
            .onClick(() => {
              router.pushUrl({ url: 'pages/SettingsPage' });
            });
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 16 });

        Tabs({ barPosition: BarPosition.Start, controller: new TabsController() }) {
          TabContent() {
            SongTab();
          }
          .tabBar($r('app.string.tab_songs'));

          TabContent() {
            AlbumTab();
          }
          .tabBar($r('app.string.tab_albums'));

          TabContent() {
            ArtistTab();
          }
          .tabBar($r('app.string.tab_artists'));

          TabContent() {
            PlaylistTab();
          }
          .tabBar($r('app.string.tab_playlists'));
        }
        .vertical(false)
        .barMode(BarMode.Scrollable)
        .animationDuration(250)
        .onChange((index: number) => {
          this.currentIndex = index;
        })
        .layoutWeight(1);
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.app_background'));

      Column() {
        MiniPlayer();
      }
      .width('100%')
      .padding(16);
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.app_background'));
  }
}
