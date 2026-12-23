<script setup lang="ts">
import { useHrmData } from '@/composables/useHrmData'
import { Button, TextInput } from 'frappe-ui'
import { computed, reactive, ref } from 'vue'
import ArticleTable from '@/pages/article/table/ArticleTable.vue'
const statusFilter = ref('All')
const showApplyModal = ref(false)
const { leaveRequests, updateLeaveStatus } = useHrmData()

const filteredLeaves = computed(() => {
    if (statusFilter.value === 'All') return leaveRequests.value
    return leaveRequests.value.filter((l) => l.status === statusFilter.value)
})

const group_columns = reactive([
    { label: 'ID', key: 'id', width: '60px' },
    { label: 'Đường dẫn', key: 'postName', width: '200px' },
    { label: 'Tiêu đề sản phẩm', key: 'postTitle', width: '280px' },
    { label: 'Tóm tắt', key: 'postExcerpt', width: '320px' },
    { label: 'Trạng thái', key: 'postStatus', width: '110px' },
    { label: 'Người đăng', key: 'postAuthor', width: '150px' },
    { label: 'Ngày xuất bản', key: 'postDate', width: '130px' },
    { label: 'Ngày chỉnh sửa bài viết', key: 'postModified', width: '170px' },
    { label: 'Phân loại bài viết', key: 'postType', width: '140px' },
    { label: 'Brand', key: 'brand', width: '140px' },
    { label: 'Nguồn gốc', key: 'origin', width: '150px' },
    { label: 'Giá bán', key: 'salePrice', width: '150px' },
    { label: 'Đơn vị', key: 'unit', width: '150px' },
    { label: 'Mã số đăng ký', key: 'registrationNumber', width: '150px' },
    { label: 'Thành phần', key: 'ingredients', width: '150px' },
])


const grouped_rows = ref([
    {
        group: 'Biệt dược',
        collapsed: false,
        rows: [
            {
                id: 2,
                postName: 'benh-dau-mua',
                postTitle: 'Những dấu hiệu bệnh đậu mùa để phát hiện sớm',
                postExcerpt: 'Đừng chủ quan với những dấu hiệu sau, bạn sẽ sớm phát hiện ra bệnh đậu mùa',
                postStatus: 'Inactive',
                postAuthor: 'Nguyễn Văn Ninh',
                postDate: '2026-12-18',
                postModified: '',
                postType: 'Blog',
                commentStatus: true,
                commentCount: 12,
            },
            {
                id: 6,
                postName: 'benh-tieu-duong-tuyp-2',
                postTitle: 'Chế độ ăn uống khoa học cho người bệnh tiểu đường tuýp 2',
                postExcerpt: 'Kiểm soát đường huyết hiệu quả thông qua thực đơn hàng ngày cân bằng dinh dưỡng',
                postStatus: 'Active',
                postAuthor: 'Trần Thị Mai',
                postDate: '2026-12-15',
                postModified: '2026-12-16',
                postType: 'Blog',
                commentStatus: true,
                commentCount: 25,
            },
            {
                id: 9,
                postName: 'cao-huyet-ap-o-nguoi-tre',
                postTitle: 'Nguyên nhân gây cao huyết áp ở người trẻ và cách phòng ngừa',
                postExcerpt: 'Áp lực công việc và lối sống ít vận động đang làm trẻ hóa căn bệnh tim mạch nguy hiểm',
                postStatus: 'Inactive',
                postAuthor: 'Lê Hoàng Nam',
                postDate: '2026-12-10',
                postModified: '',
                postType: 'News',
                commentStatus: false,
                commentCount: 0,
            },
        ],
    },
    {
        group: 'Thực phẩm chức năng',
        collapsed: false,
        rows: [
            {
                id: 3,
                postName: 'phong-tranh-cam-cum-mua-dong',
                postTitle: 'Cách phòng tránh cảm cúm hiệu quả khi thời tiết chuyển lạnh',
                postExcerpt: 'Giữ ấm cơ thể và tăng cường sức đề kháng là chìa khóa bảo vệ gia đình bạn vào mùa đông',
                postStatus: 'Active',
                postAuthor: 'Phạm Minh Tuấn',
                postDate: '2026-12-14',
                postModified: '2026-12-17',
                postType: 'Blog',
                commentStatus: true,
                commentCount: 18,
            },
            {
                id: 8,
                postName: 'sot-xuat-huyet-mua-mua',
                postTitle: 'Nhận biết sớm triệu chứng sốt xuất huyết để tránh biến chứng',
                postExcerpt: 'Phân biệt sốt xuất huyết với sốt virus thông thường giúp người bệnh xử lý kịp thời',
                postStatus: 'Active',
                postAuthor: 'Nguyễn Văn Ninh',
                postDate: '2026-12-08',
                postModified: '',
                postType: 'Blog',
                commentStatus: true,
                commentCount: 34,
            },
        ],
    },
    {
        group: 'Bài thuốc dân gian',
        collapsed: false,
        rows: [
            {
                id: 4,
                postName: 'tri-ho-bang-la-he-duong-phen',
                postTitle: 'Bài thuốc trị ho, tiêu đờm tại nhà bằng lá hẹ hấp đường phèn',
                postExcerpt: 'Phương pháp dân gian lành tính, an toàn và dễ thực hiện cho cả trẻ nhỏ lẫn người lớn',
                postStatus: 'Active',
                postAuthor: 'Đỗ Thị Lan',
                postDate: '2026-12-12',
                postModified: '',
                postType: 'Blog',
                commentStatus: true,
                commentCount: 41,
            },
            {
                id: 10,
                postName: 'giam-dau-da-day-tu-nghe-mat-ong',
                postTitle: 'Bí quyết giảm đau dạ dày hiệu quả từ tinh bột nghệ và mật ong',
                postExcerpt: 'Hoạt chất Curcumin kết hợp cùng mật ong giúp làm lành niêm mạc dạ dày tự nhiên',
                postStatus: 'Active',
                postAuthor: 'Vũ Quốc Bảo',
                postDate: '2026-12-05',
                postModified: '2026-12-09',
                postType: 'Blog',
                commentStatus: true,
                commentCount: 19,
            },
        ],
    },
    {
        group: 'Thuốc theo đơn',
        collapsed: false,
        rows: [
            {
                id: 1,
                postName: 'meo-chua-nac-cut-nhanh-chong',
                postTitle: '5 mẹo chữa nấc cụt tức thì chỉ sau 30 giây không cần dùng thuốc',
                postExcerpt: 'Những thao tác đơn giản giúp điều hòa lại cơ hoành và chấm dứt cơn nấc khó chịu',
                postStatus: 'Inactive',
                postAuthor: 'Trần Thị Mai',
                postDate: '2026-12-01',
                postModified: '',
                postType: 'Tips',
                commentStatus: true,
                commentCount: 7,
            },
            {
                id: 7,
                postName: 'meo-ngu-ngon-giac-sau-5-phut',
                postTitle: 'Mẹo dễ đi vào giấc ngủ sâu cho người thường xuyên mất ngủ',
                postExcerpt: 'Áp dụng kỹ thuật thở 4-7-8 giúp thư giãn hệ thần kinh trước khi lên giường',
                postStatus: 'Inactive',
                postAuthor: 'Lê Hoàng Nam',
                postDate: '2026-12-11',
                postModified: '2026-12-12',
                postType: 'Tips',
                commentStatus: false,
                commentCount: 3,
            },
            {
                id: 12,
                postName: 'giam-nhuc-moi-mat-khi-dung-may-tinh',
                postTitle: 'Quy tắc 20-20-20 giúp dân văn phòng giảm nhức mỏi mắt hiệu quả',
                postExcerpt: 'Bảo vệ thị lực trước ánh sáng xanh bằng thói quen nghỉ ngơi mắt khoa học mỗi ngày',
                postStatus: 'Active',
                postAuthor: 'Phạm Minh Tuấn',
                postDate: '2026-12-17',
                postModified: '',
                postType: 'Tips',
                commentStatus: true,
                commentCount: 15,
            },
        ],
    },
    {
        group: 'Tester',
        collapsed: false,
        rows: [
            {
                id: 5,
                postName: 'bai-viet-kiem-thu-he-thong-01',
                postTitle: '[Test] Kiểm tra hiển thị định dạng bài viết dài trên giao diện',
                postExcerpt: 'Dữ liệu mẫu phục vụ kiểm thử giao diện bảng danh sách bài viết và phân trang',
                postStatus: 'Inactive',
                postAuthor: 'Admin Tester',
                postDate: '2026-12-02',
                postModified: '',
                postType: 'Test',
                commentStatus: false,
                commentCount: 0,
            },
            {
                id: 11,
                postName: 'bai-viet-kiem-thu-he-thong-02',
                postTitle: '[Test] Kiểm thử tính năng bình luận và bộ lọc trạng thái bài viết',
                postExcerpt: 'Bản ghi dùng để kiểm tra luồng cập nhật trạng thái Active/Inactive và đếm số bình luận',
                postStatus: 'Inactive',
                postAuthor: 'QA Team',
                postDate: '2026-12-03',
                postModified: '2026-12-04',
                postType: 'Test',
                commentStatus: true,
                commentCount: 2,
            },
        ],
    },
])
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
        <ArticleTable :cols="group_columns" :rows="grouped_rows" baseRoute="/admin/product/detail" />
    </div>



</template>
