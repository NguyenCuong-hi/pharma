/**
 * Lấy ngày hiện tại theo múi giờ địa phương định dạng YYYY-MM-DD
 * Dùng làm giá trị khởi tạo mặc định cho <DatePicker />
 */
export const getTodayDateString = (): string => {
    const now = new Date();
    const year = now.getFullYear();
    const month = String(now.getMonth() + 1).padStart(2, '0');
    const day = String(now.getDate()).padStart(2, '0');
    return `${year}-${month}-${day}`;
};

/**
 * Chuyển chuỗi ngày (YYYY-MM-DD hoặc ISO) sang định dạng ISO LocalDateTime (YYYY-MM-DDTHH:mm:ss)
 * Dùng trước khi gửi payload lên Spring Boot Backend
 */
export const toBackendDateTime = (dateInput?: string | Date | null): string | null => {
    if (!dateInput) return null;

    const cleanDate = dateInput instanceof Date
        ? getTodayDateStringFromDate(dateInput)
        : String(dateInput).trim().slice(0, 10);

    // Kiểm tra sơ bộ đúng định dạng YYYY-MM-DD
    if (!/^\d{4}-\d{2}-\d{2}$/.test(cleanDate)) return null;

    const nowTime = new Date().toTimeString().slice(0, 8); // "HH:mm:ss"
    return `${cleanDate}T${nowTime}`;
};

/**
 * Cắt chuỗi LocalDateTime từ Backend (YYYY-MM-DDTHH:mm:ss) về YYYY-MM-DD
 * Dùng để đổ dữ liệu ngược lại vào <DatePicker /> khi mở form chỉnh sửa
 */
export const toDatePickerFormat = (dateTimeStr?: string | null): string => {
    if (!dateTimeStr) return '';
    return String(dateTimeStr).trim().slice(0, 10);
};

// Hàm phụ trợ nội bộ
const getTodayDateStringFromDate = (date: Date): string => {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    return `${year}-${month}-${day}`;
};

/**
 * Chuyển chuỗi ngày giờ từ Backend ("2026-12-30T14:02:54") sang "30/12/2026"
 */
export const formatDisplayDate = (dateTimeStr?: string | null): string => {
    if (!dateTimeStr) return '';

    // Cắt lấy 10 ký tự ngày đầu tiên ("2026-12-30")
    const datePart = String(dateTimeStr).trim().slice(0, 10);
    const parts = datePart.split('-');

    if (parts.length !== 3) return dateTimeStr;

    const [year, month, day] = parts;
    return `${day}/${month}/${year}`;
};