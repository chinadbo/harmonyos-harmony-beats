import router from '@ohos.router';
import { Playlist } from '../model/Playlist';
import { AppState } from '../store/AppState';
import { ArrayDataSource } from '../common/ArrayDataSource';

@Reusable
@ComponentV2
struct PlaylistRow {
  playlist: Playlist = new Playlist();
  onTap: (playlist: Playlist) => void = () => {};

  build() {
    Row({ space: 12 }) {
      Stack() {
        Text(this.playlist.name.length > 0 ? this.playlist.name.substring(0, 1) : 'P')
          .fontSize(24)
          .fontColor(Color.White);
      }
      .size({ width: 56, height: 56 })
      .borderRadius(20)
      .backgroundColor($r('app.color.app_primary'));

      Column({ space: 4 }) {
        Text(this.playlist.name)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.app_text_primary'));
        Text(`${this.playlist.songs.length} 首歌曲`)
          .fontSize(12)
          .fontColor($r('app.color.app_text_secondary'));
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1);
    }
    .padding(14)
    .borderRadius(20)
    .backgroundColor($r('app.color.app_surface'))
    .onClick(() => {
      this.onTap(this.playlist);
    });
  }
}

@ComponentV2
export struct PlaylistTab {
  private playlistDataSource(): ArrayDataSource<Playlist> {
    return new ArrayDataSource<Playlist>(AppState.playlists);
  }

  build() {
    List({ space: 12 }) {
      LazyForEach(this.playlistDataSource(), (playlist: Playlist) => {
        ListItem() {
          PlaylistRow({
            playlist,
            onTap: (target: Playlist) => {
              AppState.selectPlaylist(target.id);
              router.pushUrl({ url: 'pages/PlaylistDetailPage' });
            }
          });
        }
      }, (playlist: Playlist) => playlist.id);
    }
    .divider({ strokeWidth: 0 })
    .padding({ left: 16, right: 16, top: 16, bottom: 120 });
  }
}
