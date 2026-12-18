<script setup>
import { useHrmData } from '@/composables/useHrmData'
import { Button, TextInput } from 'frappe-ui'
import { computed, ref } from 'vue'
import ArticleTable from '@/pages/article/table/ArticleTable.vue'
const statusFilter = ref('All')
const showApplyModal = ref(false)
const { leaveRequests, updateLeaveStatus } = useHrmData()

const filteredLeaves = computed(() => {
    if (statusFilter.value === 'All') return leaveRequests.value
    return leaveRequests.value.filter((l) => l.status === statusFilter.value)
})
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
        <ArticleTable />
    </div>



</template>
