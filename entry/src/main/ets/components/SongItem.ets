import { Song } from '../model/Song';
import { TimeUtils } from '../utils/TimeUtils';

@Builder
function SongMeta(song: Song) {
  Column({ space: 4 }) {
    Text(song.title)
      .fontSize(18)
      .fontWeight(FontWeight.Medium)
      .fontColor($r('app.color.app_text_primary'))
      .maxLines(1)
      .textOverflow({ overflow: TextOverflow.Ellipsis });
    Text(song.artist)
      .fontSize(13)
      .fontColor($r('app.color.app_text_secondary'))
      .maxLines(1)
      .textOverflow({ overflow: TextOverflow.Ellipsis });
  }
  .alignItems(HorizontalAlign.Start)
  .layoutWeight(1);
}

@Reusable
@ComponentV2
export struct SongItem {
  song: Song = new Song();
  onPlay: (song: Song) => void = () => {};

  build() {
    Row({ space: 12 }) {
      Stack() {
        Text(this.song.title.length > 0 ? this.song.title.substring(0, 1) : '♪')
          .fontSize(24)
          .fontColor(Color.White);
      }
      .size({ width: 48, height: 48 })
      .borderRadius(16)
      .backgroundColor($r('app.color.app_primary'));

      SongMeta(this.song);

      Text(TimeUtils.formatDuration(this.song.duration))
        .fontSize(13)
        .fontColor($r('app.color.app_text_secondary'));
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .borderRadius(20)
    .backgroundColor($r('app.color.app_surface'))
    .onClick(() => {
      this.onPlay(this.song);
    });
  }
}
