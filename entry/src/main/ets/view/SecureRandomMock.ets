@ComponentV2
export default struct RandomNumberComponent {
  @Local randomValue: string = '000000';
  @Local seconds: number = 0
  private intervalId: number | undefined = undefined;

  generateSixDigitNumber(): string {
    // Note: In a production app, use CryptoArchitectureKit for true TOTP
    let t = Date.now();
    let val = (t * 0.12345 + t / 3.1415 - 98765.4321) | 0;
    val = val % 1000000;
    if (val < 0) {val = -val}
    return val.toString().padStart(6, '0');
  }

  aboutToAppear() {
    this.randomValue = this.generateSixDigitNumber();
    this.intervalId = setInterval(() => {
      this.seconds += 1;

      if (this.seconds >= 30) {
        this.seconds = 0;
        this.randomValue = this.generateSixDigitNumber();
      }
    }, 1000);
  }

  aboutToDisappear() {
    if (this.intervalId !== undefined) {
      clearInterval(this.intervalId);
      this.intervalId = undefined;
    }
  }

  build() {
    Column() {
      Progress({ value: this.seconds, total: 30, type: ProgressType.Ring })
        .width($r('app.float.progress_size'))
        .color($r('app.color.primary_red'))
        .style({ strokeWidth: 4 })

      Text($r('app.string.random_number_label'))
        .fontSize($r('app.float.font_size_small'))
        .margin({ bottom: $r('app.float.margin_small'), top: $r('app.float.margin_small') })

      Text(this.randomValue)
        .fontSize($r('app.float.font_size_xlarge'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.primary_red'))

      Text($r('app.string.change_interval_label'))
        .fontSize($r('app.float.font_size_small'))
        .fontColor($r('app.color.text_grey'))
    }
    .padding($r('app.float.page_padding'))
    .width('100%')
  }
}
