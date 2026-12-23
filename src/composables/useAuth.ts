import { ref, computed } from 'vue'

interface CurrentUser {
  name: string
  fullName: string
  initials: string
  email: string
  role: string
  department: string
  avatar: string
}

interface FrappeWindow extends Window {
  frappe?: {
    session?: { user?: string }
    boot?: { user_info?: Record<string, { fullname?: string }> }
    app?: { logout?: () => void }
  }
}

const currentUser = ref<CurrentUser>({
  name: 'Nguyen',
  fullName: 'Nguyen Van',
  initials: 'NV',
  email: 'nguyen@company.com',
  role: 'HR Administrator',
  department: 'Human Resources',
  avatar: '',
})

export function useAuth() {
  // Sync with Frappe window session if available
  const frappeWindow = window as FrappeWindow
  if (typeof window !== 'undefined' && frappeWindow.frappe?.session?.user && frappeWindow.frappe.session.user !== 'Guest') {
    const userEmail = frappeWindow.frappe.session.user
    currentUser.value.email = userEmail
    const fullName = frappeWindow.frappe.boot?.user_info?.[userEmail]?.fullname || userEmail
    currentUser.value.name = fullName.split(' ')[0] || fullName
    currentUser.value.fullName = fullName
    currentUser.value.initials = fullName
      .split(' ')
      .map((n) => n[0])
      .slice(0, 2)
      .join('')
      .toUpperCase()
  }

  const user = computed(() => currentUser.value)
  const isAuthenticated = computed(() => Boolean(currentUser.value?.email))

  function logout() {
    if (typeof window !== 'undefined' && frappeWindow.frappe?.app?.logout) {
      frappeWindow.frappe.app.logout()
    } else {
      window.location.href = '/login'
    }
  }

  return {
    user,
    isAuthenticated,
    logout,
  }
}
