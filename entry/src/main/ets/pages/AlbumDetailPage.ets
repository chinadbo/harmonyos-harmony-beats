import { Album } from '../model/Album';
import { Song } from '../model/Song';
import { AppState } from '../store/AppState';
import { SongItem } from '../components/SongItem';
import { PlayerService } from '../service/PlayerService';
import { ArrayDataSource } from '../common/ArrayDataSource';

@Entry
@ComponentV2
export struct AlbumDetailPage {
  private readonly playerService: PlayerService = PlayerService.getInstance();

  private album(): Album | undefined {
    return AppState.albums.find((item: Album) => item.id === AppState.selectedAlbumId);
  }

  private songDataSource(): ArrayDataSource<Song> {
    return new ArrayDataSource<Song>(this.album()?.songs ?? []);
  }

  build() {
    const currentAlbum: Album | undefined = this.album();
    Column({ space: 16 }) {
      Text(currentAlbum?.name ?? '专辑详情')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.app_text_primary'));

      Text(currentAlbum?.artist ?? '')
        .fontSize(14)
        .fontColor($r('app.color.app_text_secondary'));

      List({ space: 12 }) {
        LazyForEach(this.songDataSource(), (song: Song) => {
          ListItem() {
            SongItem({
              song,
              onPlay: async (target: Song) => {
                await this.playerService.play(target);
              }
            });
          }
        }, (song: Song) => song.id);
      }
      .divider({ strokeWidth: 0 })
      .width('100%');
    }
    .width('100%')
    .height('100%')
    .padding(16)
    .backgroundColor($r('app.color.app_background'));
  }
}
