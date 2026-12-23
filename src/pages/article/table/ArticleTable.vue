<script setup lang="ts">
import { ListView } from 'frappe-ui';
import { reactive, ref } from 'vue'

const props = defineProps(
    {

        cols: {
            type: Array,
            default: () => [
                { label: 'ID', key: 'id', width: '60px' },
                { label: 'Đường dẫn', key: 'postName', width: '200px' },
                { label: 'Tiêu đề bài viết', key: 'postTitle', width: '280px' },
                { label: 'Tóm tắt', key: 'postExcerpt', width: '320px' },
                { label: 'Trạng thái', key: 'postStatus', width: '110px' },
                { label: 'Người đăng', key: 'postAuthor', width: '150px' },
                { label: 'Ngày xuất bản', key: 'postDate', width: '130px' },
                { label: 'Ngày chỉnh sửa bài viết', key: 'postModified', width: '170px' },
                { label: 'Phân loại bài viết', key: 'postType', width: '140px' },
                { label: 'Bật tắt bình luận', key: 'commentStatus', width: '140px' },
                { label: 'Tổng số bình luận', key: 'commentCount', width: '150px' },
            ]
        },
        rows: {
            type: Array,
            default: [

            ]
        },
        baseRoute:{
            type: String,
            default:'/detail'
        }

    }
)

const selectedRow = defineModel('selected', {default: () => new Set()})


</script>

<template>

    <ListView class="h-full" :columns="props.cols" :rows="props.rows" :options="{
        getRowRoute: (row) => `${props.baseRoute}/${row.id}`,
        selectable: true,
        showTooltip: true,
        resizeColumn: true,
        
    }" row-key="id"
    v-model:selections="selectedRow"
    >
        <template #group-header="{ group }">
            <span class="text-base-medium leading-6 text-ink-gray-9">
                {{ group.group }} ({{ group.rows.length }})
            </span>
        </template>
    </ListView>

</template>