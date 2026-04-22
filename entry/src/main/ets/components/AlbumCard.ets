import { Album } from '../model/Album';

@Reusable
@ComponentV2
export struct AlbumCard {
  album: Album = new Album();
  onTap: (album: Album) => void = () => {};

  build() {
    Column({ space: 10 }) {
      Stack() {
        Text(this.album.name.length > 0 ? this.album.name.substring(0, 1) : 'A')
          .fontSize(36)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White);
      }
      .width('100%')
      .aspectRatio(1)
      .borderRadius(24)
      .backgroundColor($r('app.color.app_primary'));

      Text(this.album.name)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.app_text_primary'))
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis });

      Text(this.album.artist)
        .fontSize(12)
        .fontColor($r('app.color.app_text_secondary'))
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis });
    }
    .alignItems(HorizontalAlign.Start)
    .padding(12)
    .borderRadius(24)
    .backgroundColor($r('app.color.app_surface'))
    .onClick(() => {
      this.onTap(this.album);
    });
  }
}
