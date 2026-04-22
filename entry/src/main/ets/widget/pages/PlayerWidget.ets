@Entry
@ComponentV2
struct PlayerWidget {
  @Local title: string = 'HarmonyBeats';
  @Local artist: string = 'Tap to play';
  @Local isPlaying: boolean = false;

  build() {
    Row({ space: 12 }) {
      Stack() {
        Text(this.title.substring(0, 1))
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White);
      }
      .size({ width: 72, height: 72 })
      .borderRadius(24)
      .backgroundColor('#E94560');

      Column({ space: 8 }) {
        Text(this.title)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis });
        Text(this.artist)
          .fontSize(12)
          .fontColor('#D8D8E5')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis });
        Row({ space: 8 }) {
          Button('⏮')
            .fontSize(14)
            .height(28)
            .width(44)
            .backgroundColor('#232340')
            .fontColor(Color.White)
            .onClick(() => {
              postCardAction(this, {
                action: 'message',
                params: { command: 'previous' }
              });
            });
          Button(this.isPlaying ? '⏸' : '▶')
            .fontSize(14)
            .height(28)
            .width(44)
            .backgroundColor('#E94560')
            .fontColor(Color.White)
            .onClick(() => {
              postCardAction(this, {
                action: 'message',
                params: { command: this.isPlaying ? 'pause' : 'play' }
              });
            });
          Button('⏭')
            .fontSize(14)
            .height(28)
            .width(44)
            .backgroundColor('#232340')
            .fontColor(Color.White)
            .onClick(() => {
              postCardAction(this, {
                action: 'message',
                params: { command: 'next' }
              });
            });
        }
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1);
    }
    .width('100%')
    .height('100%')
    .padding(16)
    .backgroundColor('#1A1A2E');
  }
}
