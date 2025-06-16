import { ImagePreview, ImagePreviewOption, ImagePreviewSwiper } from '@rv/image-preview';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Stack() {
      ImagePreviewSwiper(){
        ImagePreview({ option: new ImagePreviewOption() }) {
          Image($r("app.media.foreground")).width('100%')
        }
        ImagePreview({ option: new ImagePreviewOption() }) {
          Image("https://tc.alcy.cc/i/2024/04/21/6624167024283.webp").fitOriginalSize(true)
        }
      }
    }
    .backgroundColor(Color.Pink)
    .height('100%')
    .width('100%')
  }
}