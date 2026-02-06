import { createApp } from 'vue'
import App from './App.vue'
import router from './router/index.js'  // adjust path if renamed

import 'bootstrap/dist/css/bootstrap.css'  // Bootstrap CSS

const app = createApp(App)
app.use(router)
app.mount('#app')