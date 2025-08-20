import { Position, Size } from '@kit.ArkUI'
import { ImagePreviewConfig, PreviewDirection } from '../common/ExportModel'

export const FULL_PERCENT = "100%"

export const ANIMATE_TIME = 300

/**
 * 日期：2025/6/7
 */
@ObservedV2
export class ImagePreviewState {
  public static readonly ACCURACY: number = 0.000001
  private static readonly MIN_SCALE: number = 1
  private static readonly MAX_SCALE: number = 5
  public readonly config?: ImagePreviewConfig
  @Trace public scale: number = 1 // 缩放比例
  @Trace public offset: ImagePreviewPosition = new ImagePreviewPosition()
  @Trace public imageSize: ImagePreviewSize = new ImagePreviewSize() // 图片尺寸
  @Trace public previewSize: ImagePreviewSize = new ImagePreviewSize() // 预览尺寸
  public touchPosition: ImagePreviewPosition = new ImagePreviewPosition()
  public lastScale: number = 1 // 上一次缩放比例
  public lastOffset: ImagePreviewPosition = new ImagePreviewPosition() // 上一次偏移X
  public lastDistance: EdgeDistance = {
    top: 0,
    bottom: 0,
    left: 0,
    right: 0
  }

  constructor(config: ImagePreviewConfig | undefined) {
    this.config = config
  }

  getRealImageSize(scale: number = this.scale): ImagePreviewSize {
    return this.imageSize.multiply(scale)
  }

  getRealOffset(scale: number = this.scale): ImagePreviewPosition {
    return this.offset.multiply(scale)
  }

  getEdgeDistance(scale: number = this.scale, offset = this.offset): EdgeDistance {
    const previewSize = this.previewSize
    const imageSize = this.imageSize
    const realImageSize = this.getRealImageSize(scale)
    const halfHeight = (previewSize.height - imageSize.height) / 2
    const halfWidth = (previewSize.width - imageSize.width) / 2

    // 精度丢失，接近 0 时则认为时 0
    const truncateToZero = (value: number) => Math.abs(value) < ImagePreviewState.ACCURACY ? 0 : value;
    const top = truncateToZero(halfHeight + offset.y)
    const bottom = truncateToZero(previewSize.height - (top + realImageSize.height))
    const left = truncateToZero(halfWidth + offset.x)
    const right = truncateToZero(previewSize.width - (left + realImageSize.width))
    return {
      top: top,
      bottom: bottom,
      left: left,
      right: right
    }
  }


  get minScale(): number {
    return this.config?.minScale ?? ImagePreviewState.MIN_SCALE
  }

  get maxScale(): number {
    return this.config?.maxScale ?? ImagePreviewState.MAX_SCALE
  }

  get doubleClickDefaultScale(): number {
    return this.config?.doubleClickDefaultScale ?? this.maxScale
  }

  get autoReset(): boolean {
    return this.config?.autoReset ?? true
  }

  get direction(): PreviewDirection {
    return this.config?.direction ?? PreviewDirection.Both
  }
}

export class ImagePreviewPosition implements Position {
  readonly x: number
  readonly y: number

  constructor(x: number = 0, y: number = 0) {
    this.x = x
    this.y = y
  }

  add(offset: Position): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x + offset.x, this.y + offset.y)
  }

  subtract(offset: Position): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x - offset.x, this.y - offset.y)
  }

  multiply(factor: number): ImagePreviewPosition {
    return new ImagePreviewPosition(this.x * factor, this.y * factor)
  }

  divide(factor: number): ImagePreviewPosition {
    // 避免除数为 0
    if (factor === 0) {
      factor = ImagePreviewState.ACCURACY
    }
    return new ImagePreviewPosition(this.x / factor, this.y / factor)
  }
}

export class ImagePreviewSize implements Size {
  readonly width: number
  readonly height: number

  constructor(width: number = 0, height: number = 0) {
    this.width = width
    this.height = height
  }

  multiply(factor: number): ImagePreviewSize {
    return new ImagePreviewSize(this.width * factor, this.height * factor)
  }
}

// 边缘距离
interface EdgeDistance {
  top: number
  bottom: number
  left: number
  right: number
}

export enum ImagePreviewGestureTag {
  DoubleClick = "DoubleClick",
  SingleClick = "SingleClick",
  LongPress = "LongPress",
  Pan = "Pan",
  Pinch = "Pinch",
}

