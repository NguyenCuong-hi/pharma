<script setup lang="ts">
import { useHrmData } from '@/composables/useHrmData'
import { Button, Dialog, FormControl, Tabs, TextEditor, TextInput } from 'frappe-ui'
import { computed, reactive, ref, watch } from 'vue'
import ProductAttributeTable from './table/ProductAttributeTable.vue'
const statusFilter = ref('All')
const showApplyModal = ref(false)
const { leaveRequests, updateLeaveStatus } = useHrmData()

const filteredLeaves = computed(() => {
    if (statusFilter.value === 'All') return leaveRequests.value
    return leaveRequests.value.filter((l) => l.status === statusFilter.value)
})

const errors = computed(() => {
    if (!submitted.value) return {}
    const e = {}
    if (!form.fullName.trim()) e.fullName = 'Full name is required.'
    if (!form.email.trim()) e.email = 'Email is required.'
    else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email))
        e.email = 'Enter a valid email.'
    if (!form.password) e.password = 'Pick a password.'
    else if (form.password.length < 8) e.password = 'Use at least 8 characters.'
    if (!form.role) e.role = 'Pick a role.'
    if (!form.team) e.team = 'Pick a team.'
    if (form.skills.length === 0) e.skills = 'Pick at least one skill.'
    if (!form.startDate) e.startDate = 'Pick a start date.'
    if (!form.acceptTerms) e.acceptTerms = 'You must accept the terms.'
    return e
})

const form = reactive({
    fullName: '',
    email: '',
    password: '',
    role: '',
    team: '',
    skills: [],
    startDate: '',
    availability: [],
    bio: '',
    acceptTerms: false,
})

const submitted = ref(false)

function submit() {
    submitted.value = true
}


const toolbar = [
    'Heading 1',
    'Heading 2',
    'Heading 3',
    'Paragraph',
    'Separator',
    'Bold',
    'Italic',
    'Underline',
    'Strike',
    'Separator',
    'Bullet List',
    'Numbered List',
    'Blockquote',
    'Code',
    'Separator',
    'Align Left',
    'Align Center',
    'Align Right',
    'Separator',
    'Link',
    'Image',
    'Table',
]

// Thanh công cụ nổi khi bôi đen chữ
const bubbleToolbar = [
    'Heading 2',
    'Bold',
    'Italic',
    'Underline',
    'Strike',
    'Link',
    'Code',
]

// Hàm xử lý upload ảnh (tùy chọn)
const uploadFunction = async (file) => {
    // Ví dụ trả về URL ảnh tạm để xem trước, bạn thay bằng API upload thực tế của mình
    return {
        uploaded_file_url: URL.createObjectURL(file),
    }
}


const showTasks = ref(true)

const tabs = [
    {
        label: 'Thông tin tổng quát sản phẩm',
        data: { content: 'Discussions for this project show up here.' },
    },
    {
        label: 'Chi tiết sản phẩm',
        data: { content: 'Pages for this project show up here.' },
    },
    {
        label: 'Thông tin bổ sung',
        data: { content: 'Tasks for this project show up here.' },
    },
]

const tab = ref(0)

console.log('tab', tab)
const group_columns = reactive([
    { label: 'ID', key: 'metaId', width: '60px' },
    { label: 'Tên chuyên mục', key: 'name', width: '200px' },
    { label: 'Thẻ chuyên mục', key: 'metaKey', width: '280px' },
    { label: 'Nhóm chuyên mục', key: 'metaValue', width: '280px' },

])


const grouped_rows = ref([
    {
        id: 2,
        name: 'Tên sản phẩm',
        metaKey: 'productName',
        metaValue: 'Sữa DHA mắt sáng dáng cao',

    },
    {
        id: 2,
        name: 'Giá sản phẩm',
        metaKey: 'salePrice',
        metaValue: '179.000đ',
    }
])

watch(tab, (newTab) => {
    console.log('Đang mở tab số:', newTab)
})

const open = ref(false)

const formDialog = ref({
    name:'',
    slug: '',
    termGroup:''
})

function openDialog() {
    open.value = true
}


function onClickPublish(){
    console.log({form})
}
</script>

<template>

    <div class=" h-full flex flex-col px-2 mx-auto space-y-2">
        <div class="shrink-0 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 border-b py-2 ">
            <div />

            <div class=" flex gap-2">
                <Button variant="solid" theme="gray" size="sm" label="Phát hành" @click = "onClickPublish"/>
                <Button variant="solid" theme="gray" size="sm" label="Lưu nháp" />
                <Button variant="solid" theme="gray" size="sm" label="Gỡ bài" />
                <Button variant="solid" theme="gray" size="sm" label="Làm mới" />

                <Button v-if="tab === 1" variant="solid" theme="gray" size="sm" label="Thêm thuộc tính"
                    @click="openDialog" />
            </div>
        </div>

        <Tabs v-model="tab" :tabs="tabs" variant="subtle"
            class="[&_[role=tablist]]:!h-8 [&_[role=tablist]_button]:!h-8 [&_[role=tablist]_button]:!py-0">
            <template #tab-panel="{ tab: t }">
                <div class="px-2 py-2 text-base text-ink-gray-7">

                    <form v-show="tab === 0" class="w-full  flex flex-col lg:flex-row gap-2 items-start"
                        @submit.prevent="submit">

                        <div class="w-full lg:w-80 shrink-0 flex flex-col gap-3">
                            <div class="flex gap-2">

                                <FormControl v-model="form.group" type="select" label="Chuyên mục sản phẩm"
                                    :options="groupOptions" :error="errors.group" required />
                                <FormControl v-model="form.postType" type="select" label="Phân loại sản phẩm"
                                    :options="postTypeOptions" :error="errors.postType" required />
                            </div>

                            <FormControl v-model="form.postTitle" type="text" label="Tiêu đề sản phẩm"
                                placeholder="Nhập tiêu đề bài viết" :error="errors.postTitle" required />

                            <FormControl v-model="form.postName" type="text" label="Đường dẫn sản phẩm (Slug)"
                                placeholder="duong-dan-bai-viet" :error="errors.postName" required />

                            <FormControl v-model="form.postAuthor" type="text" label="Người đăng"
                                placeholder="Ví dụ: Nguyễn Văn Ninh" :error="errors.postAuthor" required />

                            <div class="flex gap-2 ">
                                <FormControl v-model="form.postStatus" type="select" label="Trạng thái"
                                    :options="statusOptions" :error="errors.postStatus" required />
                                <FormControl v-model="form.postDate" type="date" label="Ngày xuất bản"
                                    :error="errors.postDate" required />
                            </div>


                            <FormControl v-model="form.postExcerpt" type="textarea" label="Tóm tắt sản phẩm" :rows="4"
                                placeholder="Nhập nội dung tóm tắt ngắn gọn..." :error="errors.postExcerpt" required />

                            <FormControl v-model="form.commentStatus" type="checkbox"
                                label="Cho phép người đọc bình luận bài viết này" />
                        </div>

                        <div class="flex-1 w-full flex justify-center">
                            <div class="w-full text-left">
                                <TextEditor :content="content" @change="(val) => (content = val)" placeholder="Viết bài"
                                    :fixed-menu="toolbar" :bubble-menu="bubbleToolbar" :upload-function="uploadFunction"
                                    editor-class="prose-sm max-w-none h-[450px]  overflow-y-auto px-5 py-2 text-left focus:outline-none"
                                    class="w-full rounded-md border border-gray-300 bg-white" />
                            </div>
                        </div>

                    </form>

                    <div v-show="tab === 1">
                        <ProductAttributeTable :cols="group_columns" :row="grouped_rows" />
                    </div>


                </div>

            </template>

        </Tabs>

        <Dialog v-model="open" :options="{
            title: 'Tạo mới thuộc tính',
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
                    <FormControl v-model="formDialog.name" type="text" label="Mô tả"
                        placeholder="Nhập mô tả" required />

                    <FormControl v-model="formDialog.metaKey" type="text" label="Trường dữ liệu"
                        placeholder="Nhập trường dữ liệu" required />

                    <FormControl v-model="formDialog.metaValue" type="text" label="Giá trị" placeholder="Nhập giá trị"
                        required />
                </form>
            </template>
        </Dialog>
    </div>



</template>
