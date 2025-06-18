/**
 * 日期：2025/6/7
 */
export class ImagePreviewGesture implements GestureModifier {
  private readonly option: ImagePreviewGestureOption
  private readonly pinchGestureHandler: PinchGestureHandler
  private readonly panGestureHandler: PanGestureHandler
  private readonly tap2GestureHandler: TapGestureHandler
  private readonly longPressGestureHandler: LongPressGestureHandler
  private readonly tap1GestureHandler: TapGestureHandler
  private gestureEvent?: UIGestureEvent

  constructor(option: ImagePreviewGestureOption) {
    this.option = option
    this.pinchGestureHandler = new PinchGestureHandler()
      .tag(ImagePreviewGestureTag.Pinch)
      .onActionStart(this.option.onPinchStart)
      .onActionUpdate(this.option.onPinchUpdate)
      .onActionEnd(this.option.onPinchEnd)

    this.panGestureHandler = new PanGestureHandler()
      .tag(ImagePreviewGestureTag.Pan)
      .onActionStart(this.option.onPanStart)
      .onActionUpdate(this.option.onPanUpdate)
      .onActionEnd(this.option.onPanEnd)

    this.tap2GestureHandler = new TapGestureHandler({ count: 2 })
      .tag(ImagePreviewGestureTag.DoubleClick)
      .onAction(this.option.onDoubleClick)

    this.longPressGestureHandler = new LongPressGestureHandler()
      .tag(ImagePreviewGestureTag.LongPress)
      .onAction(this.option.onLongPress)

    this.tap1GestureHandler = new TapGestureHandler()
      .tag(ImagePreviewGestureTag.SingleClick)
      .onAction(this.option.onSingleClick)
  }


  applyGesture(event: UIGestureEvent): void {
    this.gestureEvent = event
    this.resetGesture()
  }

  // 清除
  clearGesture(): void {
    this.gestureEvent?.clearGestures()
  }

  // 重置
  resetGesture(): void {
    // 缩放
    this.gestureEvent?.addGesture(this.pinchGestureHandler)
    // 拖拽
    this.gestureEvent?.addGesture(this.panGestureHandler)
    // 双击
    this.gestureEvent?.addGesture(this.tap2GestureHandler)
    // 单击
    this.gestureEvent?.addGesture(this.tap1GestureHandler)
    // 长按
    this.gestureEvent?.addGesture(this.longPressGestureHandler)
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
  onLongPress?: Callback<GestureEvent>
  onSingleClick?: Callback<GestureEvent>
}


enum ImagePreviewGestureTag {
  DoubleClick = "DoubleClick",
  SingleClick = "SingleClick",
  LongPress = "LongPress",
  Pan = "Pan",
  Pinch = "Pinch",
  // Rotate = "Rotate",
}