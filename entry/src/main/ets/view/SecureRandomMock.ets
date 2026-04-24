@Component
export default struct RandomNumberComponent {
  @State randomValue: string = '000000';
  @State seconds: number = 0
  private intervalId: number | undefined = undefined;

  generateSixDigitNumber(): string {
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
        .width($r('app.float.progress_width'))
        .style({ enableScanEffect: true })
        .color($r('app.color.primary_red'))
      Text($r('app.string.random_number_label'))
        .fontSize($r('app.float.label_font_size'))
        .margin({ bottom: $r('app.float.common_margin'), top: $r('app.float.common_margin') })

      Text(this.randomValue)
        .fontSize($r('app.float.otp_font_size'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.primary_red'))
        .margin({ bottom: $r('app.float.common_margin') })

      Text($r('app.string.change_interval_label'))
        .fontSize($r('app.float.hint_font_size'))
        .fontColor($r('app.color.primary_grey'))
    }.padding($r('app.float.component_padding'))
  }
}
