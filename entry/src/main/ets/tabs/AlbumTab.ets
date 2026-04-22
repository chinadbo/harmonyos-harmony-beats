import router from '@ohos.router';
import { Album } from '../model/Album';
import { AppState } from '../store/AppState';
import { AlbumCard } from '../components/AlbumCard';
import { ArrayDataSource } from '../common/ArrayDataSource';

@ComponentV2
export struct AlbumTab {
  private albumDataSource(): ArrayDataSource<Album> {
    return new ArrayDataSource<Album>(AppState.albums);
  }

  build() {
    Grid() {
      LazyForEach(this.albumDataSource(), (album: Album) => {
        GridItem() {
          AlbumCard({
            album,
            onTap: (target: Album) => {
              AppState.selectAlbum(target.id);
              router.pushUrl({ url: 'pages/AlbumDetailPage' });
            }
          });
        }
      }, (album: Album) => album.id);
    }
    .columnsTemplate('1fr 1fr')
    .columnsGap(12)
    .rowsGap(12)
    .padding({ left: 16, right: 16, top: 16, bottom: 120 });
  }
}
