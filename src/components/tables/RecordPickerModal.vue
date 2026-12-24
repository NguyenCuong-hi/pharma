<!-- RecordPickerModal.vue -->
<script setup lang="ts">
import { ref, computed } from 'vue'
import { Dialog, FormControl, ListView, FeatherIcon } from 'frappe-ui'

export interface TableColumn {
  label: string
  key: string
  width?: string | number
}

interface Props {
  modelValue: string
  label?: string
  placeholder?: string
  error?: string
  required?: boolean
  modalTitle?: string
  searchPlaceholder?: string
  columns: TableColumn[]
  rows: Record<string, any>[]
  rowKey?: string
  displayField?: string // Trường dữ liệu sẽ điền vào ô input khi chọn
  searchFields?: string[] // Các trường được phép tìm kiếm
}

const props = withDefaults(defineProps<Props>(), {
  label: '',
  placeholder: 'Nhấn để chọn...',
  modalTitle: 'Chọn bản ghi',
  searchPlaceholder: 'Nhập từ khóa tìm kiếm...',
  rowKey: 'name',
  displayField: 'title',
  searchFields: () => ['name', 'title'],
})

const emit = defineEmits<{
  (e: 'update:modelValue', value: string): void
  (e: 'select', row: Record<string, any>): void
  (e: 'open'): void
}>()

const isOpen = ref(false)
const searchQuery = ref('')

// Lọc danh sách theo từ khóa
const filteredRows = computed(() => {
  const keyword = searchQuery.value.trim().toLowerCase()
  if (!keyword) return props.rows

  return props.rows.filter((row) =>
    props.searchFields.some((field) =>
      String(row[field] ?? '')
        .toLowerCase()
        .includes(keyword)
    )
  )
})

const openModal = () => {
  searchQuery.value = ''
  isOpen.value = true
  emit('open')
}

const handleSelectRow = (row: Record<string, any>) => {
  const selectedText = String(row[props.displayField] ?? '')
  emit('update:modelValue', selectedText)
  emit('select', row)
  isOpen.value = false
}
</script>

<template>
  <div>
    <div @click="openModal" @keydown.prevent class="cursor-pointer">
      <FormControl
        :modelValue="modelValue"
        type="text"
        :label="label"
        :placeholder="placeholder"
        :error="error"
        :required="required"
        readonly
        class="blue-input-trigger"
      />
    </div>

    <Dialog
      v-model="isOpen"
      :options="{
        title: modalTitle,
        size: '4xl',
        actions: [
          {
            label: 'Đóng',
            variant: 'subtle',
            onClick: () =>{isOpen = false},
          },
        ],
      }"
    >
      <template #body-content>
        <div class="space-y-2 h-[550px]">
          <!-- Ô tìm kiếm -->
          <FormControl
            v-model="searchQuery"
            type="text"
            :placeholder="searchPlaceholder"
            :debounce="300"
          >
            <template #prefix>
              <FeatherIcon name="search" class="h-4 w-4 text-gray-500" />
            </template>
          </FormControl>

          <!-- Bảng dữ liệu ListView -->
          <div class="border rounded-lg overflow-hidden h-full overflow-y-auto">
            <ListView
              :columns="columns"
              :rows="filteredRows"
              :row-key="rowKey"
              :options="{
                selectable: false,
                showTooltip: true,
                onRowClick: handleSelectRow,
                emptyState: {
                  title: 'Không có dữ liệu',
                  description: 'Không tìm thấy bản ghi nào phù hợp với từ khóa.',
                },
              }"
            />
          </div>
        </div>
      </template>
    </Dialog>
  </div>
</template>



<style scoped>
:deep(.blue-input-trigger input) {
  background-color: #eff6ff;
  border-color: #3b82f6;
  color: #1e40af;
  cursor: pointer;
}

:deep(.blue-input-trigger input:hover) {
  background-color: #dbeafe;
}
</style>
