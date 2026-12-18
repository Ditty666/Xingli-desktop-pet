
@Entry
@Component
struct Index {
  @State message: string = ''
  @State reply: string = '你好呀！我是星璃，很高兴见到你。'

  build() {
    Column({ space: 20 }) {
      Text('✦ 星璃 ✦')
        .fontSize(32)
        .fontWeight(FontWeight.Bold)
        .fontColor('#6B8FE8')
        .margin({ top: 55 })

      Text('你的专属 AI 伙伴')
        .fontSize(15)
        .fontColor('#8A9BC5')

      Column() {
        Text('♡')
          .fontSize(65)
          .fontColor('#91B8FF')

        Text(reply)
          .fontSize(17)
          .fontColor('#52658D')
          .textAlign(TextAlign.Center)
          .padding(20)
      }
      .width('88%')
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(24)

      Blank()

      Row() {
        TextInput({ placeholder: '和星璃说点什么吧…', text: this.message })
          .layoutWeight(1)
          .height(48)
          .backgroundColor('#FFFFFF')
          .onChange((value: string) => {
            this.message = value
          })

        Button('发送')
          .backgroundColor('#83A8F5')
          .margin({ left: 8 })
          .onClick(() => {
            if (this.message.trim().length > 0) {
              this.reply = '我收到啦：' + this.message
              this.message = ''
            }
          })
      }
      .width('90%')
      .margin({ bottom: 35 })
    }
    .width('100%')
    .height('100%')
    .padding(16)
    .backgroundColor('#EEF4FF')
    .justifyContent(FlexAlign.Start)
  }
}
