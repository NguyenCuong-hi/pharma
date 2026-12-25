<script setup lang="ts">
import articleApi from '@/services/articleApi'
import commentApi from '@/services/commentApi'
import { SearchPayload } from '@/services/termApi'
import { Avatar, Badge, Button, ListHeader, ListHeaderItem, ListRow, ListRowItem, ListRows, ListSelectBanner, ListView, TextInput, toast } from 'frappe-ui'
import { Pane, Splitpanes } from 'splitpanes'
import { nextTick, onMounted, reactive, ref } from 'vue'

const articleColumns = reactive([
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

const usersColumns = reactive([
    { label: 'ID', key: 'id', width: '60px' },
    { label: 'Email', key: 'email', width: '200px' },
    { label: 'Họ và tên', key: 'fullName', width: '280px' },
    { label: 'Số điện thoại', key: 'phoneNumber', width: '320px' },
    { label: 'Trạng thái', key: 'status', width: '110px' },
    { label: 'Bình luận cuối', key: 'lastComment', width: '150px' },
])

const userRows = ref([
    {
        id: 1,
        email: 'john@doe.com',
        fullName: 'Jonny Nguyen',
        phoneNumber: '0987231311',
        status: 'Đã trả lời',
        lastComment: ''
    },
    {
        id: 2,
        email: 'john@doe.com',
        fullName: 'Jonny Nguyen',
        phoneNumber: '0987231311',
        status: 'Đã trả lời',
        lastComment: '',
    },
])

const newMessage = ref('')
const chatContainer = ref(null)
const keyword = ref('')

const messages = ref([
    { sender: 'bot', text: 'Xin chào! Tôi có thể giúp gì cho bạn?' },
    { sender: 'user', text: 'Giúp tôi kiểm tra đoạn code này nhé.' }
])

const sendMessage = async () => {
    if (!newMessage.value.trim()) return

    // Thêm tin nhắn của người dùng
    messages.value.push({
        sender: 'user',
        text: newMessage.value
    })
    newMessage.value = ''

    // Tự động cuộn xuống tin nhắn mới nhất
    await nextTick()
    if (chatContainer.value) {
        chatContainer.value.scrollTop = chatContainer.value.scrollHeight
    }
}

const isLoading = ref(false)
const articleResource = ref([])

async function fetchDataArticle() {
    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }

        const body: SearchPayload = {
            keyword: keyword.value || null,
            pageIndex: 1,
            pageSize: 20,
        }
        const data: any = await articleApi.searchPage(body);

        articleResource.value = data;

    } catch (error) {
        console.error('Failed to fetch data:', error)
    }
    finally {
        isLoading.value === false
    }
}

onMounted(() => {
    fetchDataArticle()
})

async function handleCickArticle(row: any) {
    console.log(row)

    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }
        if (row && row.id) {
            const response = await articleApi.getListUserCommentByPostId(row.id);
            userRows.value = response.data;
        }
    } catch (e) {
        console.log(e)
    }
    finally {
        isLoading.value = false
    }
}

async function handleCickUser(row: any) {

    console.log(row)

    try {
        if (isLoading.value === true) {
            toast.error('Đang xử lý, vui lòng chờ.')
        }
        if (row && row.id) {
            const response = await commentApi.getCommentByUser(row.id);
            messages.value = response.data;
        }
    } catch (e) {
        console.log(e)
    }
    finally {
        isLoading.value = false
    }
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

            </div>
        </div>

        <splitpanes class="default-theme h-full ">
            <pane min-size="20" size="30">
                <ListView class="h-full" :columns="articleColumns" :rows="articleResource" :options="{
                    onRowClick: (row: any) => handleCickArticle(row),
                    selectable: true,
                    showTooltip: true,
                    resizeColumn: true,
                }" row-key="id">
                    <ListHeader>
                        <ListHeaderItem v-for="column in articleColumns" :key="column.key" :item="column">
                            <template #prefix="{ item }">
                                <span class="size-4" :class="item.icon" />
                            </template>
                        </ListHeaderItem>
                    </ListHeader>
                    <ListRows>
                        <ListRow v-for="row in articleResource" :key="row.id" v-slot="{ column, item }" :row="row">
                            <ListRowItem :item="item" :align="column.align">
                                <template #prefix>
                                    <div v-if="column.key === 'status'" class="h-3 w-3 rounded-full"
                                        :class="item.bg_color" />
                                    <Avatar v-if="column.key === 'name'" shape="circle" :image="item.image" size="sm" />
                                </template>
                                <Badge v-if="column.key === 'role'" variant="subtle" :theme="item.color" size="md"
                                    :label="item.label" />
                            </ListRowItem>
                        </ListRow>
                    </ListRows>
                    <ListSelectBanner>
                        <template #actions="{ unselectAll }">
                            <div class="flex gap-2">
                                <Button variant="ghost" label="Delete" />
                                <Button variant="ghost" label="Unselect all" @click="unselectAll" />
                            </div>
                        </template>
                    </ListSelectBanner>
                </ListView>
            </pane>

            <pane>
                <splitpanes horizontal>
                    <pane size="70">
                        <ListView class="h-full" :columns="usersColumns" :rows="userRows" :options="{
                            onRowClick: (row: any) => handleCickUser(row),
                            selectable: true,
                            showTooltip: true,
                            resizeColumn: true,
                        }" row-key="id">
                            <ListHeader>
                                <ListHeaderItem v-for="column in usersColumns" :key="column.key" :item="column">
                                    <template #prefix="{ item }">
                                        <span class="size-4" :class="item.icon" />
                                    </template>
                                </ListHeaderItem>
                            </ListHeader>
                            <ListRows>
                                <ListRow v-for="row in userRows" :key="row.id" v-slot="{ column, item }" :row="row">
                                    <ListRowItem :item="item" :align="column.align">
                                        <template #prefix>
                                            <div v-if="column.key === 'status'" class="h-3 w-3 rounded-full"
                                                :class="item.bg_color" />
                                            <Avatar v-if="column.key === 'name'" shape="circle" :image="item.image"
                                                size="sm" />
                                        </template>
                                        <Badge v-if="column.key === 'role'" variant="subtle" :theme="item.color"
                                            size="md" :label="item.label" />
                                    </ListRowItem>
                                </ListRow>
                            </ListRows>
                            <ListSelectBanner>
                                <template #actions="{ unselectAll }">
                                    <div class="flex gap-2">
                                        <Button variant="ghost" label="Delete" />
                                        <Button variant="ghost" label="Unselect all" @click="unselectAll" />
                                    </div>
                                </template>
                            </ListSelectBanner>
                        </ListView>
                    </pane>
                    <pane size="30">
                        <div class="flex flex-col h-full bg-white">

                            <div
                                class="px-4 py-2.5 border-b border-gray-200 flex items-center justify-between shrink-0">
                                <span class="font-semibold text-sm text-gray-700">Trợ lý AI / Chat</span>
                                <span class="text-xs text-green-600 bg-green-50 px-2 py-0.5 rounded-full">Online</span>
                            </div>

                            <div ref="chatContainer" class="flex-1 overflow-y-auto p-4 space-y-3 bg-gray-50/50">
                                <div v-for="(msg, index) in messages" :key="index" class="flex"
                                    :class="msg.sender === 'user' ? 'justify-end' : 'justify-start'">
                                    <div class="max-w-[80%] px-3 py-2 rounded-2xl text-sm leading-relaxed" :class="msg.sender === 'user'
                                        ? 'bg-blue-600 text-white rounded-br-sm'
                                        : 'bg-white border border-gray-200 text-gray-800 rounded-bl-sm shadow-xs'
                                        ">
                                        {{ msg.text }}
                                    </div>
                                </div>
                            </div>

                            <form @submit.prevent="sendMessage"
                                class="p-3 border-t border-gray-200 bg-white flex gap-2 shrink-0">
                                <input v-model="newMessage" type="text" placeholder="Nhập tin nhắn..."
                                    class="flex-1 text-sm border border-gray-300 rounded-lg px-3 py-2 focus:outline-none focus:border-blue-500" />
                                <button type="submit" :disabled="!newMessage.trim()"
                                    class="px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50 transition-colors cursor-pointer">
                                    Gửi
                                </button>
                            </form>

                        </div>
                    </pane>
                </splitpanes>
            </pane>
        </splitpanes>
        <!-- <ArticleTable /> -->
    </div>



</template>
