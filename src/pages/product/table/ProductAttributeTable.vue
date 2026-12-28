<script setup lang="ts">
import { ListView } from 'frappe-ui';
import { PropType } from 'vue';

const props = defineProps(
    {
        row: {
            type: Array,
            required: true,
            default: () => []
        },
        columns: {
            type: Array,
            required: true,
            default: () => [
                { label: 'ID', key: 'metaId', width: '60px' },
                { label: 'Mô tả', key: 'label', width: '200px' },
                { label: 'Trường dữ liệu', key: 'metaKey', width: '280px' },
                { label: 'Giá trị', key: 'metaValue', width: '280px' },
            ]
        },
        baseRoute: {
            type: String,
            default: '/detail'
        },
        options: {
            type: Object as PropType<Record<string, any>>,
            default: () => ({}),
        },
    }
)

const emit = defineEmits<{
    (e: 'rowClick', row: any): void
}>()

const selectedRow = defineModel<Set<string | number>>('selected', {
    default: () => new Set(),
})

function handleCreate(){

}

</script>

<template>

    <ListView class="h-full" :columns="props.columns" :rows="props.row" :options="{
         onRowClick: (row: any) => emit('rowClick', row),
        selectable: true,
        showTooltip: true,
        resizeColumn: true,
        emptyState: {
            title: 'No records found',
            description: 'Create a new record to get started',
            button: {
                label: 'New Record',
                variant: 'solid',
                onClick: () => handleCreate(),
            },
        },
    }" row-key="metaId" v-model:selections="selectedRow" />

</template>