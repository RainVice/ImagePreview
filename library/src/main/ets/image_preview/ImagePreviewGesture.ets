/**
 * 日期：2025/6/7
 */
export class ImagePreviewGesture implements GestureModifier {
  private readonly option: ImagePreviewGestureOption

  constructor(option: ImagePreviewGestureOption) {
    this.option = option
  }


  applyGesture(event: UIGestureEvent): void {
    // 缩放
    event.addGesture(
      new PinchGestureHandler()
        .tag(ImagePreviewGestureTag.Pinch)
        .onActionStart(this.option.onPinchStart)
        .onActionUpdate(this.option.onPinchUpdate)
        .onActionEnd(this.option.onPinchEnd)
    )
    // 拖拽
    event.addGesture(
      new PanGestureHandler()
        .tag(ImagePreviewGestureTag.Pan)
        .onActionStart(this.option.onPanStart)
        .onActionUpdate(this.option.onPanUpdate)
        .onActionEnd(this.option.onPanEnd)
    )
    // 双击
    event.addGesture(
      new TapGestureHandler({ count: 2 })
        .tag(ImagePreviewGestureTag.DoubleClick)
        .onAction(this.option.onDoubleClick)
    )
  }
}


interface ImagePreviewGestureOption {
  onDoubleClick?: Callback<GestureEvent>
  onPinchStart?: Callback<GestureEvent>
  onPinchUpdate?: Callback<GestureEvent>
  onPinchEnd?: Callback<GestureEvent>
  onPanStart?: Callback<GestureEvent>
  onPanUpdate?: Callback<GestureEvent>
  onPanEnd?: Callback<GestureEvent>
}


enum ImagePreviewGestureTag {
  DoubleClick = "DoubleClick",
  SingleClick = "SingleClick",
  LongPress = "LongPress",
  Pan = "Pan",
  Pinch = "Pinch",
  // Rotate = "Rotate",
}