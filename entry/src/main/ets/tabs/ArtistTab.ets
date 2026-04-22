import router from '@ohos.router';
import { Artist } from '../model/Artist';
import { AppState } from '../store/AppState';
import { ArrayDataSource } from '../common/ArrayDataSource';

@Reusable
@ComponentV2
struct ArtistRow {
  artist: Artist = new Artist();
  onTap: (artist: Artist) => void = () => {};

  build() {
    Row({ space: 12 }) {
      Stack() {
        Text(this.artist.name.length > 0 ? this.artist.name.substring(0, 1) : 'A')
          .fontSize(24)
          .fontColor(Color.White);
      }
      .size({ width: 52, height: 52 })
      .borderRadius(26)
      .backgroundColor($r('app.color.app_primary'));

      Column({ space: 4 }) {
        Text(this.artist.name)
          .fontSize(17)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.app_text_primary'));
        Text(`${this.artist.albums.length} 张专辑 · ${this.artist.songs.length} 首歌曲`)
          .fontSize(12)
          .fontColor($r('app.color.app_text_secondary'));
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1);
    }
    .width('100%')
    .padding(14)
    .borderRadius(20)
    .backgroundColor($r('app.color.app_surface'))
    .onClick(() => {
      this.onTap(this.artist);
    });
  }
}

@ComponentV2
export struct ArtistTab {
  private artistDataSource(): ArrayDataSource<Artist> {
    return new ArrayDataSource<Artist>(AppState.artists);
  }

  build() {
    List({ space: 12 }) {
      LazyForEach(this.artistDataSource(), (artist: Artist) => {
        ListItem() {
          ArtistRow({
            artist,
            onTap: (target: Artist) => {
              AppState.selectArtist(target.id);
              router.pushUrl({ url: 'pages/ArtistDetailPage' });
            }
          });
        }
      }, (artist: Artist) => artist.id);
    }
    .divider({ strokeWidth: 0 })
    .padding({ left: 16, right: 16, top: 16, bottom: 120 });
  }
}
