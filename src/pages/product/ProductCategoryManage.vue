<script setup lang="ts">
import { Badge, BadgeProps, Button, Dialog, FormControl, MultiSelect, TextInput, Toast, toast } from 'frappe-ui'
import { computed, onMounted, reactive, ref } from 'vue'
import ArticleCategoryTable from '../article/table/ArticleCategoryTable.vue'
import termApi, { SearchPayload } from '@/services/termApi'
import { checkError } from '@/utils/errorsUtils'
import { TAXONOMY_OPTIONS } from '@/constants/product.js'

const keyword = ref('')

const open = ref(false)
const openDelete = ref(false)

const selectedRows = ref<Set<string | number>>(new Set())

const form = ref({
    termId: '',
    name: '',
    slug: '',
    termGroup: '',
    taxonomy: [],
    description: '',
    parent: ''

})

const group_columns = reactive([
    { label: 'ID', key: 'termId', width: '60px' },
    { label: 'Chuyên mục sản phẩm', key: 'name', width: '200px' },
    { label: 'Thẻ tên chuyên mục sản phẩm', key: 'slug', width: '280px' },
    { label: 'Nhóm chuyên mục', key: 'termGroup', width: '280px' },

])

type Tag = {
    label: string
    value: string
    theme: BadgeProps['theme']
}

const isLoading = ref(false)
const items = ref<any[]>([])
const total = ref(0)
const tags = ref<string[]>([])
const isSubmitting = ref(false)
const editingRecord = ref<any>(null)

async function submit() {
    if (!form.value.name) {
        alert('Bắt buộc nhập tên chuyên mục.')
        return
    }

    isSubmitting.value = true
    try {
        const body = [{ ...form.value }]

        const result: any = await termApi.create(body)
        if (checkError(result)) {
            toast.error(result.message)
            return
        }

        toast.success('Thêm mới thành công.')
        fetchData();
        resetForm();


    } catch (e) {
        toast.error('Có lỗi xảy ra, vui lòng thử lại!')
    } finally {
        isSubmitting.value = false
    }
}

function resetForm() {
    form.value.name = '';
    form.value.slug = '';
    form.value.taxonomy = [''];
    form.value.description = '';
    form.value.termGroup = '';

}

function removeTag(value: string | number) {
    tags.value = tags.value.filter((v) => v !== value)
}

async function fetchData() {
    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }
        isLoading.value = true

        const body: SearchPayload = {
            keyword: keyword.value || null,
            pageIndex: 1,
            pageSize: 1000,
            taxonomy: 'product'
        }

        const res: any = await termApi.searchPage(body)
        if (checkError(res)) {
            toast.error(res.message || 'Đã có lỗi xảy ra, thử lại.')
            return
        }

        const { content = [], totalElements = 0, totalPages = 0 } = res || {}
        items.value = content
        total.value = totalElements

    } catch (e) {
        console.error(e)
        toast.error('Không thể tải dữ liệu, vui lòng thử lại.')
    } finally {
        isLoading.value = false

    }
}

onMounted(() => {
    fetchData()
})



function handleOpenModal(row: any) {
    editingRecord.value = { ...row }
    open.value = true
    getById()
}

async function getById() {
    try {

        isLoading.value = true
        resetForm();

        const id = editingRecord.value.termId;

        const res: any = await termApi.getById(id)
        if (checkError(res)) {
            toast.error(res.message || 'Đã có lỗi xảy ra, thử lại.')
            return
        }

        form.value.termId = res.termId;
        form.value.name = res.name;
        form.value.slug = res.slug;
        form.value.taxonomy = res.taxonomy;
        form.value.description = res.description;
        form.value.termGroup = res.termGroup;
        form.value.parent = res.parentId
    } catch (e) {
        console.error(e)
        toast.error('Không thể tải dữ liệu, vui lòng thử lại.')
    } finally {
        isLoading.value = false
    }
}


function openDialog() {
    resetForm()
    open.value = true
}

function openDeleteDialog() {
    openDelete.value = true
}


async function handleDelete() {
    deleteByIds()
}

async function deleteByIds() {
    try {

        isLoading.value = true
        const ids = Array.from(selectedRows.value)

        const res: any = await termApi.deleteIds(ids)
        if (checkError(res)) {
            toast.error(res.message || 'Đã có lỗi xảy ra, thử lại.')
            return
        }
        fetchData()
        toast.success('Xóa dữ liệu thành công.')

        selectedRows.value = null
    } catch (e) {
        console.error(e)
        toast.error('Không thể tải dữ liệu, vui lòng thử lại.')
    } finally {
        openDelete.value = false
        isLoading.value = false
    }
}

const dataParent = computed(() => {
    return (items.value || []).map(v => ({
        label: v.name,
        value: v.termId
    }))
})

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
                <Button variant="solid" theme="gray" size="sm" label="Tìm kiếm" @click="fetchData" />
                <Button variant="solid" theme="gray" size="sm" label="Tạo chuyên mục sản phẩm" @click="openDialog" />
                <Button variant="solid" theme="red" size="sm" label="Xóa" @click="openDeleteDialog" />
            </div>
        </div>
        <ArticleCategoryTable :row="items" :columns="group_columns" base-route="/" :options="{
            selectable: true,
            showTooltip: true,
            resizeColumn: true,

        }" v-on:row-click="handleOpenModal" v-model:selected="selectedRows" />



        <Dialog v-model="open" :options="{
            title: 'Tạo mới chuyên mục',
            size: 'lg',
            actions: [
                {
                    label: 'Lưu',
                    variant: 'solid',
                    onClick: () => submit(),
                },
            ],
        }">
            <template #body-content>
                <form class="w-full flex flex-col gap-4 [&_select]:w-full" @submit.prevent="submit">

                    <div class="grid grid-cols-1 gap-4 md:grid-cols-2">
                        <FormControl v-model="form.name" type="text" label="Tên chuyên mục"
                            placeholder="Nhập tên chuyên mục" required />

                        <FormControl v-model="form.slug" type="text" label="Đường dẫn (Slug)"
                            placeholder="duong-dan-chuyen-muc" required />
                    </div>


                    <div class="grid grid-cols-1 gap-4 md:grid-cols-2">
                        <FormControl v-model="form.termGroup" type="text" label="Nhóm danh mục"
                            placeholder="Nhập nhóm danh mục" />

                        <FormControl v-model="form.parent" type="select" :options="dataParent" clear
                            label="Chuyên mục cha" placeholder="Chọn chuyên mục cha" />
                    </div>


                    <div class="flex flex-col gap-1.5">
                        <label class="block text-xs font-medium text-ink-gray-5">
                            Phân loại chuyên mục
                        </label>

                        <MultiSelect v-model="form.taxonomy" :options="TAXONOMY_OPTIONS">
                            <template #trigger="{ open, selectedOptions }">
                                <button type="button" :data-state="open ? 'open' : 'closed'"
                                    class="flex w-full min-h-[30px] cursor-pointer items-center gap-1.5 rounded bg-surface-gray-2 px-2 py-1 text-left text-base transition-colors hover:bg-surface-gray-3 border border-transparent focus:border-outline-gray-4 focus:bg-surface-white focus:outline-none data-[state=open]:border-outline-gray-4 data-[state=open]:bg-surface-white">
                                    <div class="flex min-w-0 flex-1 flex-wrap items-center gap-1">
                                        <Badge v-for="option in selectedOptions" :key="option.value"
                                            :theme="(option as Tag).theme" size="sm">
                                            {{ option.label }}
                                            <template #suffix>
                                                <span role="button" tabindex="-1"
                                                    class="-mr-0.5 inline-flex cursor-pointer items-center justify-center rounded p-0.5 opacity-70 hover:opacity-100"
                                                    @click.stop="removeTag(option.value)" @pointerdown.stop>
                                                    <span class="lucide-x size-3" />
                                                </span>
                                            </template>
                                        </Badge>

                                        <span v-if="!selectedOptions.length" class="px-0.5 text-base text-ink-gray-4">
                                            Chọn phân loại chuyên mục…
                                        </span>
                                    </div>

                                    <span :class="[
                                        'lucide-chevron-down size-4 shrink-0 text-ink-gray-4 transition-transform duration-150',
                                        open && 'rotate-180',
                                    ]" />
                                </button>
                            </template>
                        </MultiSelect>
                    </div>


                    <FormControl v-model="form.description" type="textarea" :rows="3" label="Mô tả chuyên mục"
                        placeholder="Nhập mô tả chi tiết cho chuyên mục..." />
                </form>


            </template>
        </Dialog>

        <Dialog v-model="openDelete" :options="{
            title: 'Xác nhận xóa bản ghi ?',
            message: 'This will permanently remove the project. This action cannot be undone.',
            size: 'md',
            actions: [
                { label: 'Hủy' },
                {
                    label: 'Xóa',
                    variant: 'solid',
                    theme: 'red',
                    onClick: handleDelete,
                },
            ],
        }" />



    </div>


</template>
