<script setup lang="ts">
import { ListView } from 'frappe-ui';
import { PropType, reactive, ref } from 'vue'

const props = defineProps(
    {
        row: {
            type: Array as PropType<any[]>,
            required: true,
            default: () => [],
        },
        columns: {
            type: Array,
            required: true,
            default: () => [
                { label: 'ID', key: 'termId', width: '60px' },
                { label: 'Tên chuyên mục', key: 'name', width: '200px' },
                { label: 'Thẻ chuyên mục', key: 'slug', width: '280px' },
                { label: 'Nhóm chuyên mục', key: 'termGroup', width: '280px' },
            ]
        },
        baseRoute: {
            type: String,
            default: '/'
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
                onClick: () => console.log('New Record'),
            },
        },

    }" row-key="termId" v-model:selections="selectedRow" />

</template>