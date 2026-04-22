import { Artist } from '../model/Artist';
import { Album } from '../model/Album';
import { AppState } from '../store/AppState';
import { AlbumCard } from '../components/AlbumCard';
import { ArrayDataSource } from '../common/ArrayDataSource';

@Entry
@ComponentV2
export struct ArtistDetailPage {
  private artist(): Artist | undefined {
    return AppState.artists.find((item: Artist) => item.id === AppState.selectedArtistId);
  }

  private albumDataSource(): ArrayDataSource<Album> {
    return new ArrayDataSource<Album>(this.artist()?.albums ?? []);
  }

  build() {
    const currentArtist: Artist | undefined = this.artist();
    Column({ space: 16 }) {
      Text(currentArtist?.name ?? '艺术家详情')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.app_text_primary'));

      Text(`${currentArtist?.songs.length ?? 0} 首歌曲`)
        .fontSize(14)
        .fontColor($r('app.color.app_text_secondary'));

      Grid() {
        LazyForEach(this.albumDataSource(), (album: Album) => {
          GridItem() {
            AlbumCard({ album });
          }
        }, (album: Album) => album.id);
      }
      .columnsTemplate('1fr 1fr')
      .columnsGap(12)
      .rowsGap(12)
      .width('100%');
    }
    .width('100%')
    .height('100%')
    .padding(16)
    .backgroundColor($r('app.color.app_background'));
  }
}
