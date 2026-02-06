<template>
  <div class="container mt-5">
    <h2>Login</h2>
    <form @submit.prevent="login">
      <input type="email" v-model="email" placeholder="Email" class="form-control mb-2" required />
      <input type="password" v-model="password" placeholder="Password" class="form-control mb-2" required />
      <button type="submit" class="btn btn-primary">Login</button>
    </form>
  </div>
</template>

<script>
import axios from 'axios';

export default {
  data() {
    return { email: '', password: '' };
  },
  methods: {
    async login() {
      try {
        const response = await axios.post('/api/login', { email: this.email, password: this.password });
        localStorage.setItem('token', response.data.token);
        this.$router.push('/list-stock');
      } catch (error) {
        alert('Login failed');
      }
    },
  },
};
</script>