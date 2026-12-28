export const toSlug = (str: string): string => {
    if (!str) return '';

    return str
        .toLowerCase() // Chuyển thành chữ thường
        .normalize('NFD') // Tách các ký tự dấu tiếng Việt ra khỏi chữ cái gốc
        .replace(/[\u0300-\u036f]/g, '') // Xóa toàn bộ dấu thanh (sắc, huyền, hỏi, ngã, nặng, mũ, móc...)
        .replace(/[đĐ]/g, 'd') // Chuyển chữ đ/Đ thành d
        .replace(/[^a-z0-9\s-]/g, '') // Xóa các ký tự đặc biệt (chỉ giữ lại chữ cái, số, khoảng trắng và dấu gạch ngang)
        .trim() // Cắt khoảng trắng 2 đầu
        .replace(/\s+/g, '-') // Thay thế 1 hoặc nhiều khoảng trắng thành 1 dấu gạch ngang '-'
        .replace(/-+/g, '-'); // Gộp nhiều dấu gạch ngang liên tiếp thành 1 dấu '-'
};