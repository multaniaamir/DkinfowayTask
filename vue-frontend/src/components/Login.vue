<template>
  <div class="container mt-5">
    <h2>Login</h2>
    <form @submit.prevent="login">
      <div class="mb-3">
        <label class="form-label">Email</label>
        <input type="email" v-model="email" class="form-control" required />
      </div>
      <div class="mb-3">
        <label class="form-label">Password</label>
        <input type="password" v-model="password" class="form-control" required />
      </div>
      <button type="submit" class="btn btn-primary">Login</button>
      <p v-if="error" class="text-danger mt-2">{{ error }}</p>
    </form>
  </div>
</template>

<script>
import api from '../axios'

export default {
  data() {
    return {
      email: '',
      password: '',
      error: null
    }
  },

  methods: {
    async login() {
      this.error = null

      try {
        const response = await api.post('/login', {
          email: this.email,
          password: this.password
        })

        // Passport returns access_token
        const token = response.data.access_token

        if (!token) {
          throw new Error('No access token received')
        }

        localStorage.setItem('token', token)
        console.log('Passport token stored:', token.substring(0, 20) + '...')

        // Redirect to protected page
        this.$router.push('/list-stock')
      } catch (err) {
        this.error = err.response?.data?.message || 'Login failed. Please check credentials.'
        console.error('Login error:', err)
      }
    }
  }
}
</script>