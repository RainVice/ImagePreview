import { ImagePreview, ImagePreviewConfig, ImagePreviewSwiper } from '@rv/image-preview';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  private config = new ImagePreviewConfig()
    .setMaxScale(3)
    .setMinScale(0.5)
    .setDoubleClickDefaultScale(3)
    .setInitialIndex(1)
    .setOnScrollIndex((start, end, center) => {
      this.getUIContext().getPromptAction().showToast({ message: "当前图片索引：" + center })
    })
    .setOnClick(() => {
      this.getUIContext().getPromptAction().showToast({ message: "父组件点击了图片" })
    })
    .setOnLongPress(() => {
      this.getUIContext().getPromptAction().showToast({ message: "长按事件" })
    })

  build() {
    Column() {
      Flex() {
        Button("上一页").onClick(() => {
          this.config.prevPage()
        })
        Button("下一页").onClick(() => {
          this.config.nextPage()
        })
      }
      Stack(){
        ImagePreviewSwiper({
          imagesBuilder: this.imagesBuilder,
          config: this.config
        })
      }.layoutWeight(1)
    }
    .backgroundColor(Color.Pink)
    .height('100%')
    .width('100%')
  }

  @Builder
  imagesBuilder() {
    ImagePreview({
      config: new ImagePreviewConfig()
        .setOnClick(() => {
          this.getUIContext().getPromptAction().showToast({ message: "子aaaa组件点击了图片" })
        })
    }) {
      Image("https://tc.alcy.cc/i/2024/04/21/6624167024283.webp").fitOriginalSize(true)
    }

    ImagePreview({ config: new ImagePreviewConfig() }) {
      Image($r("app.media.foreground")).width('100%')
    }
  }

}