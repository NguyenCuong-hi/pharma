<script setup lang="ts">
import { useHrmData } from '@/composables/useHrmData'
import { Button, FormControl, TextEditor, TextInput } from 'frappe-ui'
import { computed, reactive, ref } from 'vue'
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
</script>

<template>

    <div class=" h-full flex flex-col px-2 mx-auto space-y-2">
        <div class="shrink-0 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 border-b py-2 ">
            <div />

            <div class=" flex gap-2">
                <Button variant="solid" theme="gray" size="sm" label="Phát hành" />
                <Button variant="solid" theme="gray" size="sm" label="Lưu nháp" />
                <Button variant="solid" theme="gray" size="sm" label="Gỡ bài" />
                <Button variant="solid" theme="gray" size="sm" label="Làm mới" />
            </div>
        </div>
        <form class="w-full  flex flex-col lg:flex-row gap-2 items-start" @submit.prevent="submit">

            <!-- Cột bên trái: Các trường thông tin bài viết -->
            <div class="w-full lg:w-80 shrink-0 flex flex-col gap-3">
                <div class="flex gap-2">

                    <FormControl v-model="form.group" type="select" label="Nhóm chuyên mục" :options="groupOptions"
                        :error="errors.group" required />
                    <FormControl v-model="form.postType" type="select" label="Phân loại bài viết"
                        :options="postTypeOptions" :error="errors.postType" required />
                </div>

                <!-- Tiêu đề bài viết -->
                <FormControl v-model="form.postTitle" type="text" label="Tiêu đề bài viết"
                    placeholder="Nhập tiêu đề bài viết" :error="errors.postTitle" required />

                <!-- Đường dẫn bài viết (tự động tạo theo tiêu đề hoặc nhập tay) -->
                <FormControl v-model="form.postName" type="text" label="Đường dẫn (Slug)"
                    placeholder="duong-dan-bai-viet" :error="errors.postName" required />

                <FormControl v-model="form.postAuthor" type="text" label="Người đăng"
                    placeholder="Ví dụ: Nguyễn Văn Ninh" :error="errors.postAuthor" required />

                <div class="flex gap-2 ">
                    <FormControl v-model="form.postStatus" type="select" label="Trạng thái" :options="statusOptions"
                        :error="errors.postStatus" required />
                    <FormControl v-model="form.postDate" type="date" label="Ngày xuất bản" :error="errors.postDate"
                        required />
                </div>


                <!-- Tóm tắt bài viết -->
                <FormControl v-model="form.postExcerpt" type="textarea" label="Tóm tắt bài viết" :rows="6"
                    placeholder="Nhập nội dung tóm tắt ngắn gọn..." :error="errors.postExcerpt" required />

                <FormControl v-model="form.commentStatus" type="checkbox"
                    label="Cho phép người đọc bình luận bài viết này" />
            </div>

            <!-- Cột bên phải: Khung chứa Editor căn giữa -->
            <div class="flex-1 w-full flex justify-center">
                    <div class="w-full text-left">
                        <TextEditor :content="content" @change="(val) => (content = val)" placeholder="Write something…"
                            :fixed-menu="toolbar" :bubble-menu="bubbleToolbar" :upload-function="uploadFunction"
                            editor-class="prose-sm max-w-none h-[500px]  overflow-y-auto px-5 py-2 text-left focus:outline-none"
                            class="w-full rounded-md border border-gray-300 bg-white" />
                    </div>
                </div>

        </form>
    </div>



</template>
