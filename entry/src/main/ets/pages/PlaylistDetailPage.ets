import { Playlist } from '../model/Playlist';
import { Song } from '../model/Song';
import { AppState } from '../store/AppState';
import { SongItem } from '../components/SongItem';
import { PlayerService } from '../service/PlayerService';
import { ArrayDataSource } from '../common/ArrayDataSource';

@Entry
@ComponentV2
export struct PlaylistDetailPage {
  private readonly playerService: PlayerService = PlayerService.getInstance();

  private playlist(): Playlist | undefined {
    return AppState.playlists.find((item: Playlist) => item.id === AppState.selectedPlaylistId);
  }

  private songDataSource(): ArrayDataSource<Song> {
    return new ArrayDataSource<Song>(this.playlist()?.songs ?? []);
  }

  build() {
    const currentPlaylist: Playlist | undefined = this.playlist();
    Column({ space: 16 }) {
      Text(currentPlaylist?.name ?? '歌单详情')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.app_text_primary'));

      Text(currentPlaylist?.description ?? '')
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
