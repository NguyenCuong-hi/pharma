<script setup lang="ts">
import { useHrmData } from '@/composables/useHrmData'
import { Button, Dialog, FormControl, TextInput } from 'frappe-ui'
import { computed, reactive, ref } from 'vue'
import ArticleTable from '@/pages/article/table/ArticleTable.vue'
import ArticleCategoryTable from './table/ArticleCategoryTable.vue'
const statusFilter = ref('All')
const showApplyModal = ref(false)
const { leaveRequests, updateLeaveStatus } = useHrmData()

const filteredLeaves = computed(() => {
    if (statusFilter.value === 'All') return leaveRequests.value
    return leaveRequests.value.filter((l) => l.status === statusFilter.value)
})

const open = ref(false)

const form = ref({
    name:'',
    slug: '',
    termGroup:''
})

const keyword  = ref('')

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

function submit() {

}


function openDialog() {
    open.value = true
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
                <Button variant="solid" theme="gray" size="sm" label="Tạo chuyên mục bài viết" @click="openDialog" />
            </div>
        </div>
        <ArticleCategoryTable 
            :columns="group_columns"
            :row="grouped_rows"
            base-route="/article"
        />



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
                    placeholder="Nhóm danh mục" required />
                </form>
            </template>
        </Dialog>


    </div>


</template>
