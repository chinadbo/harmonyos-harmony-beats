import { Song } from '../model/Song';
import { SongItem } from '../components/SongItem';
import { AppState } from '../store/AppState';
import { PlayerService } from '../service/PlayerService';
import { ArrayDataSource } from '../common/ArrayDataSource';

@ComponentV2
export struct SongTab {
  private readonly playerService: PlayerService = PlayerService.getInstance();

  private songDataSource(): ArrayDataSource<Song> {
    return new ArrayDataSource<Song>(AppState.songs);
  }

  build() {
    Column() {
      if (AppState.songs.length === 0) {
        Blank()
          .height(16);
        Text($r('app.string.no_song_hint'))
          .fontSize(15)
          .fontColor($r('app.color.app_text_secondary'));
      } else {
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
        .edgeEffect(EdgeEffect.None)
        .width('100%');
      }
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16, bottom: 120 });
  }
}
