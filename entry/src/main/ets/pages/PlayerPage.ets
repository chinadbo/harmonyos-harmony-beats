import { AppState, PlayMode } from '../store/AppState';
import { PlayerService } from '../service/PlayerService';
import { TimeUtils } from '../utils/TimeUtils';

@Entry
@ComponentV2
export struct PlayerPage {
  private readonly playerService: PlayerService = PlayerService.getInstance();
  @Local rotation: number = 0;

  aboutToAppear(): void {
    if (AppState.isPlaying) {
      this.rotation = 360;
    }
  }

  private modeLabel(): ResourceStr {
    if (AppState.playMode === PlayMode.SINGLE) {
      return $r('app.string.play_mode_single');
    }
    if (AppState.playMode === PlayMode.SHUFFLE) {
      return $r('app.string.play_mode_shuffle');
    }
    return $r('app.string.play_mode_order');
  }

  private nextMode(): PlayMode {
    if (AppState.playMode === PlayMode.ORDER) {
      return PlayMode.SINGLE;
    }
    if (AppState.playMode === PlayMode.SINGLE) {
      return PlayMode.SHUFFLE;
    }
    return PlayMode.ORDER;
  }

  build() {
    Column({ space: 24 }) {
      Text($r('app.string.player_title'))
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.app_text_primary'));

      Stack() {
        Text((AppState.currentSong?.title ?? '♪').substring(0, 1))
          .fontSize(72)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White);
      }
      .size({ width: 240, height: 240 })
      .borderRadius(120)
      .backgroundColor($r('app.color.app_primary'))
      .rotate({ x: 0, y: 0, z: 1, angle: this.rotation });

      Column({ space: 8 }) {
        Text(AppState.currentSong?.title ?? 'HarmonyBeats')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.app_text_primary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis });
        Text(`${AppState.currentSong?.artist ?? '未知艺术家'} · ${AppState.currentSong?.album ?? '未知专辑'}`)
          .fontSize(14)
          .fontColor($r('app.color.app_text_secondary'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis });
      }

      Slider({
        value: AppState.position,
        min: 0,
        max: Math.max(AppState.duration, 1),
        step: 1000,
        style: SliderStyle.OutSet
      })
        .width('100%')
        .blockColor($r('app.color.app_primary'))
        .trackColor($r('app.color.app_surface'))
        .selectedColor($r('app.color.app_primary'))
        .onChange(async (value: number) => {
          await this.playerService.seekTo(value);
        });

      Row() {
        Text(TimeUtils.formatDuration(AppState.position))
          .fontSize(12)
          .fontColor($r('app.color.app_text_secondary'));
        Blank();
        Text(TimeUtils.formatDuration(AppState.duration))
          .fontSize(12)
          .fontColor($r('app.color.app_text_secondary'));
      }
      .width('100%');

      Row({ space: 18 }) {
        Button('上一首')
          .type(ButtonType.Capsule)
          .backgroundColor($r('app.color.app_surface'))
          .fontColor($r('app.color.app_text_primary'))
          .onClick(async () => {
            await this.playerService.previous();
          });

        Button(AppState.isPlaying ? '暂停' : '播放')
          .type(ButtonType.Circle)
          .width(72)
          .height(72)
          .backgroundColor($r('app.color.app_primary'))
          .fontColor(Color.White)
          .onClick(async () => {
            await this.playerService.toggle();
            this.rotation = AppState.isPlaying ? 360 : 0;
          });

        Button('下一首')
          .type(ButtonType.Capsule)
          .backgroundColor($r('app.color.app_surface'))
          .fontColor($r('app.color.app_text_primary'))
          .onClick(async () => {
            await this.playerService.next();
          });
      }

      Button(this.modeLabel())
        .type(ButtonType.Capsule)
        .backgroundColor($r('app.color.app_surface'))
        .fontColor($r('app.color.app_text_primary'))
        .onClick(async () => {
          await this.playerService.setPlayMode(this.nextMode());
        });
    }
    .width('100%')
    .height('100%')
    .padding(24)
    .justifyContent(FlexAlign.Center)
    .backgroundColor($r('app.color.app_background'));
  }
}
