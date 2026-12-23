export const POST_STATUS = {
  DRAFT: 'draft',
  PUBLISHED: 'published',
  ARCHIVED: 'archived',
} as const

// Tự động tạo type: 'draft' | 'published' | 'archived'
export type PostStatus = (typeof POST_STATUS)[keyof typeof POST_STATUS]

// Danh sách kèm label/màu sắc dùng cho UI (Dropdown, Badge của frappe-ui)
export const POST_STATUS_OPTIONS = [
  { label: 'Bản nháp', value: POST_STATUS.DRAFT, theme: 'gray' },
  { label: 'Đã đăng', value: POST_STATUS.PUBLISHED, theme: 'green' },
  { label: 'Đã lưu trữ', value: POST_STATUS.ARCHIVED, theme: 'orange' },
] as const


export const TAXONOMY = {
    PRODUCT: 'product',
    TAG: 'tag',
    BLOG: 'blog',
    CATEGORY: 'category', // Danh mục cha chung
}

export type Taxonomy = (typeof TAXONOMY) [keyof typeof TAXONOMY]

export const TAXONOMY_OPTIONS = [
    {label: 'Sản phẩm', value: TAXONOMY.PRODUCT, theme: 'gray'},
    {label: 'Thẻ', value: TAXONOMY.TAG, theme: 'green'},
    {label: 'Bài viết', value: TAXONOMY.BLOG, theme: 'blue'},
    {label: 'Danh mục', value: TAXONOMY.CATEGORY, theme: 'blue'},
]