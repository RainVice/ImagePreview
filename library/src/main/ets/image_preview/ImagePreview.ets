import { FULL_PERCENT } from '../common/CommonUtil'
import { ImagePreviewOption } from '../common/ExportModel'
import { ImagePreviewGesture } from './ImagePreviewGesture'
import { ImagePreviewState } from './ImagePreviewState'
import { ImagePreviewViewModel } from './ImagePreviewViewModel'

/**
 * 日期：2025/6/7
 */
@ComponentV2
export struct ImagePreview {
  @Param option: ImagePreviewOption = new ImagePreviewOption()
  @BuilderParam imageBuilder: CustomBuilder
  private readonly state: ImagePreviewState = new ImagePreviewState(this.getUIContext())
  private readonly viewModel: ImagePreviewViewModel =
    new ImagePreviewViewModel(this.state, this.option, this.getUIContext())
  private readonly imagePreviewGesture: ImagePreviewGesture = new ImagePreviewGesture({
    onDoubleClick: this.viewModel.onDoubleClick,
    onPinchStart: this.viewModel.onPinchStart,
    onPinchUpdate: this.viewModel.onPinchUpdate,
    onPinchEnd: this.viewModel.onPinchEnd,
    onPanStart: this.viewModel.onPanStart,
    onPanUpdate: this.viewModel.onPanUpdate,
    onPanEnd: this.viewModel.onPanEnd,
  })

  build() {
    if (this.imageBuilder) {
      Stack() {
        Stack() {
          this.imageBuilder()
        }
        .onAreaChange((_, area) => {
          this.state.imageWidth = area.width as number
          this.state.imageHeight = area.height as number
        })
        .scale({ x: this.state.scale, y: this.state.scale })
        .translate({ x: this.state.offsetX, y: this.state.offsetY })
      }
      .gestureModifier(this.imagePreviewGesture)
      .onAreaChange((_, area) => {
        this.state.previewWidth = area.width as number
        this.state.previewHeight = area.height as number
      })
      .width(FULL_PERCENT)
      .height(FULL_PERCENT)
    }
  }
}
