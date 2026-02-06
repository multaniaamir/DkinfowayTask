import axios from 'axios'

// Create Axios instance
const api = axios.create({
  baseURL: 'http://dkinfowaybackend.test/api',
  headers: {
    'Accept': 'application/json',
    'Content-Type': 'application/json'
  }
})

// Request interceptor – attach token + force JSON headers
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token')

    if (token) {
      config.headers = {
        ...config.headers,
        Authorization: `Bearer ${token}`,
        Accept: 'application/json',
        'Content-Type': 'application/json'
      }
    }

    console.log('Request config:', config)
    return config
  },
  (error) => Promise.reject(error)
)

// Response interceptor – handle auth errors
api.interceptors.response.use(
  (response) => {
    console.log('Response:', response.data)
    return response
  },
  (error) => {
    console.error('API error:', error.response?.data || error.message)

    if (error.response?.status === 401) {
      console.warn('401 Unauthorized – Token invalid or expired')

      localStorage.removeItem('token')
      window.location.href = '/login'
    }

    return Promise.reject(error)
  }
)

export default api
