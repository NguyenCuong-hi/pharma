<script setup lang="ts">
import ArticleTable from '@/pages/article/table/ArticleTable.vue'
import articleApi from '@/services/articleApi'
import { SearchPayload } from '@/services/termApi'
import { checkError } from '@/utils/errorsUtils'
import { Button, Dialog, TextInput, toast } from 'frappe-ui'
import { onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'


const isLoading = ref(false)
const editingRecord = ref<any>(null)
const selectedRows = ref<Set<string | number>>(new Set())
const openHide = ref(false)
const keyword = ref('')
const router = useRouter()

const group_columns = reactive([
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
])


const grouped_rows = ref([])

async function fetchData() {
    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }

        const body: SearchPayload = {
            keyword: keyword.value || null,
            pageIndex: 1,
            pageSize: 20,
            taxonomy: 'blog'
        }
        const data: any = await articleApi.searchPage(body);

        grouped_rows.value = data.content || []
    } catch (error) {
        console.error('Failed to fetch data:', error)
    }
    finally {
        isLoading.value = false
    }
}

onMounted(() => {
    fetchData()
})

async function handleDelete() {
    deleteByIds()
}

async function deleteByIds() {
    try {

        isLoading.value = true
        const ids = Array.from(selectedRows.value)

        const res: any = await articleApi.deleteIds(ids)
        if (checkError(res)) {
            toast.error(res.message || 'Đã có lỗi xảy ra, thử lại.')
            return
        }

        selectedRows.value = null
    } catch (e) {
        console.error(e)
        toast.error('Không thể tải dữ liệu, vui lòng thử lại.')
    } finally {
        isLoading.value = false
    }
}

function handleOnClickRow(row: any) {
    editingRecord.value = { ...row }
    router.push(`/admin/article/${editingRecord.value.id}`)
}

</script>

<template>

    <div class=" h-full flex flex-col px-2 mx-auto space-y-2">
        <div class="shrink-0 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 border-b py-2 ">
            <div />

            <div class=" flex gap-2">

                <TextInput v-model="keyword" type="search" placeholder="Search" aria-label="Search"
                    class="w-full max-w-md">
                    <template #prefix>
                        <span class="lucide-search size-4 " aria-hidden="true" />
                    </template>
                </TextInput>
                <Button variant="solid" theme="gray" size="sm" label="Tìm kiếm" />
                <Button variant="solid" theme="gray" size="sm" label="Tạo bài viết mới" />
                <Button variant="solid" theme="gray" size="sm" label="Ẩn bài viết" />
            </div>
        </div>
        <ArticleTable :cols="group_columns" :rows="grouped_rows" baseRoute="/admin/article/:id" v-on:row-click="handleOnClickRow" v-model:selected="selectedRows" />
    </div>

    <Dialog v-model="openHide" :options="{
        title: 'Xác nhận ẩn bài viết ?',
        message: 'This will permanently remove the project. This action cannot be undone.',
        size: 'md',
        actions: [
            { label: 'Hủy' },
            {
                label: 'Ẩn',
                variant: 'solid',
                theme: 'red',
                onClick: handleDelete,
            },
        ],
    }" />



</template>
