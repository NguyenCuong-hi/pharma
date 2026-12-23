<script setup lang="ts">
import { useHrmData } from '@/composables/useHrmData'
import { Avatar, Badge, Button, ListHeader, ListHeaderItem, ListRow, ListRowItem, ListRows, ListSelectBanner, ListView, TextInput } from 'frappe-ui'
import { computed, reactive, ref } from 'vue'
import ArticleTable from '@/pages/article/table/ArticleTable.vue'
import { Pane, Splitpanes } from 'splitpanes'
const statusFilter = ref('All')
const showApplyModal = ref(false)
const { leaveRequests, updateLeaveStatus } = useHrmData()

const filteredLeaves = computed(() => {
    if (statusFilter.value === 'All') return leaveRequests.value
    return leaveRequests.value.filter((l) => l.status === statusFilter.value)
})

const custom_columns = reactive([
    { label: 'Name', key: 'name', width: 3, icon: 'lucide-user' },
    { label: 'Email', key: 'email', width: '200px', icon: 'lucide-at-sign' },
    { label: 'Role', key: 'role', icon: 'lucide-users' },
    { label: 'Status', key: 'status', icon: 'lucide-check-circle' },
])

const custom_rows = [
    {
        id: 1,
        name: {
            label: 'John Doe',
            image: 'https://avatars.githubusercontent.com/u/499550',
        },
        email: 'john@doe.com',
        status: { label: 'Active', bg_color: 'bg-surface-green-3' },
        role: { label: 'Developer', color: 'green' },
    },
    {
        id: 2,
        name: {
            label: 'Jane Doe',
            image: 'https://avatars.githubusercontent.com/u/499120',
        },
        email: 'jane@doe.com',
        status: { label: 'Inactive', bg_color: 'bg-surface-red-7' },
        role: { label: 'HR', color: 'red' },
    },
]

const newMessage = ref('')
const chatContainer = ref(null)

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
                <Button variant="solid" theme="gray" size="sm" label="Tạo bài viết mới" />
                <Button variant="solid" theme="gray" size="sm" label="Ẩn bài viết" />
            </div>
        </div>

        <splitpanes class="default-theme h-full ">
            <pane min-size="20" size="30">
                <ListView class="h-full" :columns="custom_columns" :rows="custom_rows" :options="{
                    onRowClick: (row) => console.log(row),
                    selectable: true,
                    showTooltip: true,
                    resizeColumn: true,
                }" row-key="id">
                    <ListHeader>
                        <ListHeaderItem v-for="column in custom_columns" :key="column.key" :item="column">
                            <template #prefix="{ item }">
                                <span class="size-4" :class="item.icon" />
                            </template>
                        </ListHeaderItem>
                    </ListHeader>
                    <ListRows>
                        <ListRow v-for="row in custom_rows" :key="row.id" v-slot="{ column, item }" :row="row">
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
                        <ListView class="h-full" :columns="custom_columns" :rows="custom_rows" :options="{
                            onRowClick: (row) => console.log(row),
                            selectable: true,
                            showTooltip: true,
                            resizeColumn: true,
                        }" row-key="id">
                            <ListHeader>
                                <ListHeaderItem v-for="column in custom_columns" :key="column.key" :item="column">
                                    <template #prefix="{ item }">
                                        <span class="size-4" :class="item.icon" />
                                    </template>
                                </ListHeaderItem>
                            </ListHeader>
                            <ListRows>
                                <ListRow v-for="row in custom_rows" :key="row.id" v-slot="{ column, item }" :row="row">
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

                            <!-- 1. Header ô chat (Cố định ở trên) -->
                            <div
                                class="px-4 py-2.5 border-b border-gray-200 flex items-center justify-between shrink-0">
                                <span class="font-semibold text-sm text-gray-700">Trợ lý AI / Chat</span>
                                <span class="text-xs text-green-600 bg-green-50 px-2 py-0.5 rounded-full">Online</span>
                            </div>

                            <!-- 2. Danh sách tin nhắn (Tự giãn hết khoảng trống và có thanh cuộn riêng) -->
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

                            <!-- 3. Khung nhập tin nhắn (Cố định ở đáy) -->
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
