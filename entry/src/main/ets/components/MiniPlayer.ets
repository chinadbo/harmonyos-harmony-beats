import router from '@ohos.router';
import { AppState } from '../store/AppState';
import { PlayerService } from '../service/PlayerService';

@ComponentV2
export struct MiniPlayer {
  private readonly playerService: PlayerService = PlayerService.getInstance();

  build() {
    if (AppState.currentSong) {
      Row({ space: 12 }) {
        Stack() {
          Text((AppState.currentSong?.title ?? '♪').substring(0, 1))
            .fontSize(24)
            .fontColor(Color.White);
        }
        .size({ width: 48, height: 48 })
        .borderRadius(16)
        .backgroundColor($r('app.color.app_primary'));

        Column({ space: 4 }) {
          Text(AppState.currentSong?.title ?? '')
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.app_text_primary'))
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis });
          Text(AppState.currentSong?.artist ?? '')
            .fontSize(12)
            .fontColor($r('app.color.app_text_secondary'))
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis });
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1);

        Button(AppState.isPlaying ? '暂停' : '播放')
          .type(ButtonType.Circle)
          .backgroundColor($r('app.color.app_primary'))
          .onClick(async () => {
            await this.playerService.toggle();
          });

        Button('下一首')
          .type(ButtonType.Capsule)
          .backgroundColor($r('app.color.app_surface'))
          .fontColor($r('app.color.app_text_primary'))
          .onClick(async () => {
            await this.playerService.next();
          });
      }
      .width('100%')
      .padding(12)
      .borderRadius(24)
      .backgroundColor('#CC232340')
      .onClick(() => {
        router.pushUrl({ url: 'pages/PlayerPage' });
      });
    }
  }
}
