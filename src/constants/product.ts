export const POST_STATUS = {
  DRAFT: 0,
  AUTO_DRAFT: 1,
  PENDING: 2,
  PRIVATE: 3,
  PUBLISHED: 4,
  FUTURE: 5,
  TRASH: 6,
  INHERIT: 7,
} as const

// Tự động tạo type: 'draft' | 'published' | 'archived'
export type PostStatus = (typeof POST_STATUS)[keyof typeof POST_STATUS]

// Danh sách kèm label/màu sắc dùng cho UI (Dropdown, Badge của frappe-ui)
export const POST_STATUS_OPTIONS = [
  { label: 'Bản nháp', value: POST_STATUS.DRAFT, theme: 'gray' },
  { label: 'Lưu tự động', value: POST_STATUS.AUTO_DRAFT, theme: 'green' },
  { label: 'Chờ duyệt', value: POST_STATUS.PENDING, theme: 'green' },
  { label: 'Chế độ riêng tư', value: POST_STATUS.PUBLISHED, theme: 'green' },
  { label: 'Xuất bản', value: POST_STATUS.PUBLISHED, theme: 'green' },
  { label: 'Lên lịch', value: POST_STATUS.FUTURE, theme: 'green' },
  { label: 'Thùng rác', value: POST_STATUS.TRASH, theme: 'green' },
  { label: 'Kế thừa', value: POST_STATUS.INHERIT, theme: 'green' },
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

