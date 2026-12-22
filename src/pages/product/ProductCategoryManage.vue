<script setup>
import { useHrmData } from '@/composables/useHrmData'
import { Button, Dialog, FormControl, TextInput, toast } from 'frappe-ui'
import { computed, reactive, ref } from 'vue'
import ArticleCategoryTable from '../article/table/ArticleCategoryTable.vue'
import termApi from '../../services/termApi.js'
import { checkError } from '../../utils/errorsUtils.js'
const statusFilter = ref('All')
const showApplyModal = ref(false)
const { leaveRequests, updateLeaveStatus } = useHrmData()

const filteredLeaves = computed(() => {
    if (statusFilter.value === 'All') return leaveRequests.value
    return leaveRequests.value.filter((l) => l.status === statusFilter.value)
})

const open = ref(false)

const form = ref({
    termId:'',
    name: '',
    slug: '',
    termGroup: '',
    taxonomy: '',
    description: '',
    parent: ''
})

const group_columns = reactive([
    { label: 'ID', key: 'id', width: '60px' },
    { label: 'Chuyên mục sản phẩm', key: 'name', width: '200px' },
    { label: 'Thẻ tên chuyên mục sản phẩm', key: 'slug', width: '280px' },
    { label: 'Nhóm chuyên mục', key: 'termGroup', width: '280px' },

])


const grouped_rows = ref([
    {
        id: 2,
        name: 'Thực phẩm chức năng',
        slug: 'thuc-pham-chuc-nang',
        termGroup: '',

    },
    {
        id: 3,
        name: 'Sữa',
        slug: 'sua',
        termGroup: '',

    }
])

const isSubmitting = ref(false)

async function submit() {
    if (!form.value.termGroup) {
        alert('Vui lòng chọn phân loại chuyên mục!')
        return
    }

    isSubmitting.value = true
    try {
        const body = { ...form.value }

        const result = await termApi.createTerm(body)
        if (checkError(result)) {
            toast(result.message)
            return
        }

        toast.success('Post archived', {
            action: {
                label: 'Undo',
            },
        })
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
    form.value.taxonomy = '';
    form.value.description = '';
    form.value.termGroup = ''; // Reset lại form

}

const optionsTaxonomy = [
    {
        label: 'Sản phẩm',
        value: '1'
    },
    {
        label: 'Blog',
        value: '2'
    },
]


function openDialog() {
    open.value = true
}

</script>

<template>

    <div class=" h-full flex flex-col px-2 mx-auto space-y-2">
        <div class="shrink-0 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 border-b py-2 ">
            <div />

            <div class=" flex gap-2">

                <TextInput v-model="query" type="search" placeholder="Search" aria-label="Search"
                    class="w-full max-w-md">
                    <template #prefix>
                        <span class="lucide-search size-4 " aria-hidden="true" />
                    </template>
                </TextInput>
                <Button variant="solid" theme="gray" size="sm" label="Tìm kiếm" />
                <Button variant="solid" theme="gray" size="sm" label="Tạo chuyên mục sản phẩm" @click="openDialog" />
            </div>
        </div>
        <ArticleCategoryTable :row="grouped_rows" :columns="group_columns" base-route="/" />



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
                <form class="w-full flex flex-col gap-3 [&_select]:w-full" @submit.prevent="submit">
                    <FormControl v-model="form.name" type="text" label="Tên chuyên mục"
                        placeholder="Nhập tên chuyên mục" required />

                    <FormControl v-model="form.slug" type="text" label="Đường dẫn (Slug)"
                        placeholder="duong-dan-chuyen-muc" required />

                    <FormControl v-model="form.termGroup" type="text" label="Nhóm danh mục"
                        placeholder="Nhóm danh mục" />
                    <div class="flex gap-3">
                        <FormControl v-model="form.taxonomy" type="select" :options="optionsTaxonomy"
                            label="Phân loại chuyên mục" placeholder="Chọn phân loại danh mục" />

                        <FormControl v-model="form.parent" type="select" :options="optionsTaxonomy" clear
                            label="Chuyên mục cha" placeholder="Chọn chuyên mục cha" />
                    </div>

                    <FormControl v-model="form.description" type="text" label="Mô tả chuyên mục"
                        placeholder="Nhập mô tả chuyên mục" />




                </form>
            </template>
        </Dialog>


    </div>


</template>
