<script setup lang="ts">
import { ListView } from 'frappe-ui';
import { reactive, ref } from 'vue'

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
                { label: 'Mô tả', key: 'name', width: '200px' },
                { label: 'Trường dữ liệu', key: 'metaKey', width: '280px' },
                { label: 'Giá trị', key: 'metaValue', width: '280px' },
            ]
        },
        baseRoute: {
            type: String,
            default: '/'
        },
    }
)

const selectedRow = defineModel('selected', { default: () => new Set() })


</script>

<template>

    <ListView class="h-full" :columns="props.columns" :rows="props.row" :options="{
        getRowRoute: (row) => `${props.baseRoute}/${row.id}`,
        selectable: true,
        showTooltip: true,
        resizeColumn: true,
    }" row-key="id" v-model:selections="selectedRow" />

</template>