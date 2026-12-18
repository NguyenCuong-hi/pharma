<script setup>
import { ListView } from 'frappe-ui';
import { reactive, ref } from 'vue'


const group_columns = reactive([
    { label: 'ID', key: 'id', width: '60px' },
    { label: 'Tên chuyên mục', key: 'name', width: '200px' },
    { label: 'Thẻ chuyên mục', key: 'slug', width: '280px' },
    { label: 'Nhóm chuyên mục', key: 'termGroup', width: '280px' },

])


const grouped_rows = ref([
    {
        id: 2,
        name: 'Chia sẻ kinh nghiệm',
        slug: 'kinh-nghiem-ca-nhan',
        termGroup: '',

    },
    {
        id: 3,
        name: 'Mẹo vặt cuộc sống',
        slug: 'meo-vat',
        termGroup: '',

    }
])


</script>

<template>

    <ListView class="h-full" :columns="group_columns" :rows="grouped_rows" :options="{
        getRowRoute: (row) => `/users/${row.id}`,
        selectable: true,
        showTooltip: true,
        resizeColumn: true,
    }" row-key="id" />

</template>