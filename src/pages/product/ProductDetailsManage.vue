<script setup lang="ts">
import { POST_STATUS_OPTIONS, TAXONOMY_OPTIONS } from '@/constants/product.js'
import { Button, DatePicker, Dialog, FormControl, Tabs, TextEditor, toast, useList } from 'frappe-ui'
import { computed, onMounted, reactive, ref, watch } from 'vue'
import ProductAttributeTable from './table/ProductAttributeTable.vue'
import termApi, { SearchPayload } from '@/services/termApi.js'
import productApi from '@/services/productApi.js'
import RecordPickerModal, { TableColumn } from '@/components/tables/RecordPickerModal.vue'
import userApi, { PaginationParams } from '@/services/userApi.js'
import { checkError } from '@/utils/errorsUtils.js'
import { useRoute } from 'vue-router'
import postMetaApi from '@/services/postMetaApi.js'
import { Table } from 'lucide-vue-next'
import imageCompression from 'browser-image-compression'
import attachmentApi from '@/services/attachmentApi.js'
interface FormErrors {
    postType?: string
    postTitle?: string
    postName?: string
    postAuthor?: string
    postStatus?: string
    postExcerpt?: string
    commentStatus?: string
    postDate?: string

}

const errors = computed<FormErrors>(() => {
    if (!submitted.value) return {}

    const e: FormErrors = {}

    if (!form.postType.trim()) e.postType = 'Full name is required.'
    if (!form.postTitle.trim()) e.postTitle = 'Email is required.'
    if (!form.postName.trim()) e.postName = 'Email is required.'
    if (!form.postAuthor.trim()) e.postAuthor = 'Email is required.'
    if (!form.postStatus) e.postStatus = 'Email is required.'
    if (!form.postExcerpt.trim()) e.postExcerpt = 'Email is required.'
    if (!form.commentStatus.trim()) e.commentStatus = 'Email is required.'
    return e
})

const form = reactive({
    postTypeId: '',
    postType: '',
    postTitle: '',
    postName: '',
    postAuthor: '',
    postAuthorId: '',
    postStatus: '',
    postExcerpt: '',
    commentStatus: '',
    postDate: new Date().toISOString().split('T')[0],
})
const route = useRoute()
const content = ref('')
const submitted = ref(false)
const productId = computed(() => route.params.id as string)

const itemsResource = ref([])
const authorResource = ref([])
const tab = ref(0)
const pendingImages = new Map<string, File>()
const open = ref(false)

const formDialog = ref({
    name: '',
    metaKey: '',
    metaValue: ''
})

const keyword = ref('')
const isLoading = ref(false)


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
    {
        label: 'Insert Table',
        icon: Table,
        action: (editor) =>
            editor.chain().focus().insertTable({ rows: 3, cols: 3, withHeaderRow: true }).run(),
        isActive: (editor) => editor.isActive('table'),
    },
]

const bubbleToolbar = [
    'Heading 2',
    'Bold',
    'Italic',
    'Underline',
    'Strike',
    'Link',
    'Code',
]



const tabs = [
    {
        label: 'Thông tin tổng quát sản phẩm',
        data: { content: 'Discussions for this project show up here.' },
    },
    {
        label: 'Chi tiết sản phẩm',
        data: { content: 'Pages for this project show up here.' },
    },

]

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

const postTypeColumns: TableColumn[] = [
    { label: 'ID', key: 'id', width: '60px' },
    { label: 'Tên chuyên mục', key: 'name', width: '200px' },
    { label: 'Thẻ chuyên mục', key: 'slug', width: '280px' },
    { label: 'Nhóm chuyên mục', key: 'termGroup', width: '280px' },
]


const postAuthorColumns: TableColumn[] = [
    { label: 'ID', key: 'id', width: '60px' },
    { label: 'Tên tác giả', key: 'fullName', width: '200px' },
    { label: 'Vai trò', key: 'role', width: '280px' },
    { label: 'Ghi chú', key: 'des', width: '280px' },
]

watch(tab, (newTab) => {
    console.log('Đang mở tab số:', newTab)
})



function saveAttribute() {
    submitted.value = true
    onClickSaveAtribute(formDialog.value)
}

async function fetchDataCategory() {
    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }

        const body: SearchPayload = {
            keyword: keyword.value || null,
            pageIndex: 1,
            pageSize: 20,
        }
        const data: any = await termApi.searchPage(body);
        itemsResource.value = data.content || [];

    } catch (error) {
        console.error('Failed to fetch data:', error)
    }
    finally {
        isLoading.value === false
    }
}

async function fetchDataAuthor() {
    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }

        const body: PaginationParams = {
            keyword: keyword.value || null,
            pageIndex: 1,
            pageSize: 20,
        }
        const data: any = await userApi.getAllUsers(body);

        authorResource.value = data.content || [];

    } catch (error) {
        console.error('Failed to fetch data:', error)
    }
    finally {
        isLoading.value === false
    }
}

async function fetchProductById(productId: any) {
    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }

        const data: any = await productApi.getById(productId);
        const {
            postType,
            postTitle,
            postName,
            postAuthor,
            postStatus,
            postExcerpt,
            commentStatus,
            postDate

        } = data;
        setValueForm(
            postType,
            postTitle,
            postName,
            postAuthor,
            postStatus,
            postExcerpt,
            commentStatus,
            postDate
        )


    } catch (error) {
        console.error('Failed to fetch data:', error)
    }
    finally {
        isLoading.value === false
    }
}

onMounted(() => {

    if (productId.value) {
        fetchProductById(productId.value)
    }
})

function openDialog() {
    open.value = true
}

async function uploadConcurrency<T>(
    items: T[],
    limit: number,
    worker: (item: T) => Promise<void>
): Promise<void> {
    const queue = [...items];
    const workers = Array.from({ length: Math.min(limit, queue.length) }, async () => {
        while (queue.length > 0) {
            const item = queue.shift()!;
            await worker(item);
        }
    });
    await Promise.all(workers);
}

async function uploadImage(file: File) {
    let fileUpload: File = file;
    const isCompress = ['image/jpeg', 'image/png', 'image/webp'].includes(file.type);
    if (isCompress) {
        const options = {
            maxSizeMB: 0.8,
            maxWidthOrHeight: 1920,
            useWebWorker: true,
            fileType: 'image/webp',
        }
        fileUpload = await imageCompression(file, options)
    }
    const formData = new FormData();

    const uploadFilename = fileUpload.type === 'image/webp' ? file.name.replace(/\.[^/.]+$/, '.webp') : file.name;
    formData.append('file', fileUpload, uploadFilename)

    const response = await attachmentApi.uploadFiles(formData);

    if (!response) {
        toast.error('Tải ảnh lên thất bại')
    }
    return response.url;
}

async function replaceRawHtml(rawHtml: string) {
    const parse = new DOMParser();
    const doc = parse.parseFromString(rawHtml, 'text/html');
    const imgElements = Array.from(doc.querySelectorAll('img'));

    const uploadKeyCache = new Set<string>();

    for (const img of imgElements) {
        const src = img.getAttribute('src');
        if (src && pendingImages.has(src)) {
            uploadKeyCache.add(src);
        }
    }

    for (const blob of pendingImages.keys()) {
        if (!uploadKeyCache.has(blob)) {
            URL.revokeObjectURL(blob);
            pendingImages.delete(blob);
        }
    }
    if (uploadKeyCache.size === 0) {
        return doc.body.innerHTML;
    }

    const uploadedUrlMap = new Map<string, string>();

    const blobs = Array.from(uploadKeyCache);
    await uploadConcurrency(blobs, 4, async (blob) => {
        const originalFile = pendingImages.get(blob)!;
        const newPathFile = await uploadImage(originalFile);
        uploadedUrlMap.set(blob, newPathFile);
    })

    for (const img of imgElements) {
        const src = img.getAttribute('src');
        if (src && uploadedUrlMap.has(src)) {
            img.setAttribute('src', uploadedUrlMap.get('src')!)
        }
    }

    for (const blobUrl of uploadKeyCache) {
        URL.revokeObjectURL(blobUrl);
        pendingImages.delete(blobUrl);
    }

    return doc.body.innerHTML;
}

async function onClickPublish() {

    if (!form.postName) {
        alert('Vui lòng nhập tên sản phẩm!')
        return
    }

    submitted.value = true
    try {

        const finalHtml = await replaceRawHtml(content.value);
        content.value = finalHtml;

        console.log(finalHtml)
        const body = {
            ...form,
            content: finalHtml
        }

        const result: any = await productApi.create(body)
        if (checkError(result)) {
            toast.error(result.message)
            return
        }

        const {
            postType,
            postTitle,
            postName,
            postAuthor,
            postStatus,
            postExcerpt,
            commentStatus,
            postDate

        } = result;
        setValueForm(
            postType,
            postTitle,
            postName,
            postAuthor,
            postStatus,
            postExcerpt,
            commentStatus,
            postDate
        )

        toast.success('Lưu thành công.')

    } catch (e) {
        toast.error('Có lỗi xảy ra, vui lòng thử lại!')
    } finally {
        submitted.value = false
    }
}

async function onClickSaveAtribute(meta: any) {

    if (!meta.metaKey) {
        alert('Vui lòng nhập key thuộc tính')
        return
    }

    if (!meta.metaKey) {
        alert('Vui lòng nhập giá trị thuộc tính')
        return
    }

    submitted.value = true
    try {
        const body = { ...meta }

        const result: any = await postMetaApi.create(body)
        if (checkError(result)) {
            toast.error(result.message)
            return
        }



        const {
            name,
            metaKey,
            metaValue,

        } = result;

        formDialog.value.name = name;
        formDialog.value.metaKey = metaKey;
        formDialog.value.metaValue = metaValue;
        toast.success('Lưu thành công.')

    } catch (e) {
        toast.error('Có lỗi xảy ra, vui lòng thử lại!')
    } finally {
        submitted.value = false
    }
}

function setValueForm(
    postType: string,
    postTitle: string,
    postName: string,
    postAuthor: string,
    postStatus: string,
    postExcerpt: string,
    commentStatus: string,
    postDate: string) {
    form.postType = postType;
    form.postName = postName;
    form.postTitle = postTitle;
    form.postAuthor = postAuthor;
    form.postStatus = postStatus;
    form.postExcerpt = postExcerpt;
    form.commentStatus = commentStatus;
    form.postDate = postDate;
}

watch(productId, (newId) => {
    if (newId) {
        fetchProductById(newId)
    }
})


async function handleUpload(file: File) {
    const url = URL.createObjectURL(file)
    pendingImages.set(url, file)
    return {
        file_name: file.name,
        file_size: file.size,
        file_url: url,
    }
}

const onProductSelected = (row: Record<string, any>) => {
    console.log('Bản ghi đã chọn:', row)

    form.postType = row.name;
    form.postTypeId =  row.termId;
    // form.itemCode = row.name
}

const onAuthorSelected = (row: Record<string, any>) => {
    console.log('Bản ghi đã chọn:', row)

    form.postAuthor = row.name;
    form.postAuthorId = row.id;
    // form.itemCode = row.name
}

</script>

<template>

    <div class=" h-full flex flex-col px-2 mx-auto space-y-2">
        <div class="shrink-0 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3 border-b py-2 ">
            <div />

            <div class=" flex gap-2">
                <Button variant="solid" theme="gray" size="sm" label="Phát hành" @click="onClickPublish" />
                <Button variant="solid" theme="gray" size="sm" label="Lưu" />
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
                        @submit.prevent="onClickPublish">

                        <div class="w-full lg:w-80 shrink-0 flex flex-col gap-3">
                            <RecordPickerModal v-model="form.postType" label="Danh mục sản phẩm"
                                placeholder="Nhấn để chọn danh mục sản phẩm" modal-title="Danh mục sản phẩm"
                                :error="errors.postType" required :columns="postTypeColumns" :rows="itemsResource || []"
                                row-key="id" display-field="item_name" :search-fields="['name', 'slug']"
                                @open="fetchDataCategory" @select="onProductSelected" />

                            <FormControl v-model="form.postTitle" type="text" label="Tiêu đề sản phẩm"
                                placeholder="Nhập tiêu đề bài viết" :error="errors.postTitle" />

                            <FormControl v-model="form.postName" type="text" label="Đường dẫn sản phẩm (Slug)"
                                placeholder="duong-dan-bai-viet" :error="errors.postName" />

                            <RecordPickerModal v-model="form.postAuthor" label="Người đăng"
                                placeholder="Nhấn để chọn tài khoản đăng tin" modal-title="Danh sách người đăng"
                                :error="errors.postAuthor" :columns="postAuthorColumns" :rows="authorResource || []"
                                row-key="id" display-field="fullName" :search-fields="['fullName', 'slug']"
                                @open="fetchDataAuthor" @select="onAuthorSelected" />

                            <div class="flex gap-2 ">
                                <FormControl v-model="form.postStatus" type="select" label="Trạng thái" class="w-full"
                                    :options="POST_STATUS_OPTIONS" :error="errors.postStatus" />

                                <div class="space-y-1.5">
                                    <label class="block text-xs text-gray-600">
                                        Ngày xuất bản
                                    </label>
                                    <DatePicker v-model="form.postDate" placeholder="Nhập ngày xuất bản" />
                                    <p v-if="errors.postDate" class="text-xs text-red-600">
                                        {{ errors.postDate }}
                                    </p>
                                </div>

                            </div>


                            <FormControl v-model="form.postExcerpt" type="textarea" label="Tóm tắt sản phẩm" :rows="4"
                                placeholder="Nhập nội dung tóm tắt ngắn gọn..." :error="errors.postExcerpt" />

                            <FormControl v-model="form.commentStatus" type="checkbox"
                                label="Cho phép người đọc bình luận bài viết này" />
                        </div>

                        <div class="flex-1 min-w-0 w-full">
                            <div class="w-full min-w-0 text-left">
                                <TextEditor :content="content" @change="(val) => (content = val)" placeholder="Viết bài"
                                    :fixed-menu="toolbar" :bubble-menu="bubbleToolbar" :upload-function="handleUpload"
                                    editor-class="prose-sm max-w-none h-[650px] overflow-y-auto overflow-x-hidden px-5 py-2 text-left focus:outline-none"
                                    class="w-full min-w-0 rounded-md border border-gray-300 bg-white overflow-hidden" />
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
                    onClick: () => saveAttribute(),
                },
            ],
        }">
            <template #body-content>
                <form class="w-full flex flex-col gap-3 [&_select]:w-full" @submit.prevent="saveAttribute">
                    <FormControl v-model="formDialog.name" type="text" label="Mô tả" placeholder="Nhập mô tả"
                        required />

                    <FormControl v-model="formDialog.metaKey" type="text" label="Trường dữ liệu"
                        placeholder="Nhập trường dữ liệu" required />

                    <FormControl v-model="formDialog.metaValue" type="text" label="Giá trị" placeholder="Nhập giá trị"
                        required />
                </form>
            </template>
        </Dialog>
    </div>



</template>
<style lang="css" scoped>
:deep(.ProseMirror img) {
    max-width: 100% !important;
    height: auto !important;
    display: block;
}

:deep(.ProseMirror) {
    max-width: 100%;
    word-break: break-word;
}
</style>
