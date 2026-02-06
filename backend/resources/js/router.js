import { createRouter, createWebHistory } from 'vue-router';
import Login from './components/Login.vue';
import ListStock from './components/ListStock.vue';
import AddBulkStock from './components/AddBulkStock.vue';

const routes = [
  { path: '/', redirect: '/login' },
  { path: '/login', component: Login },
  { path: '/list-stock', component: ListStock, meta: { requiresAuth: true } },
  { path: '/add-bulk-stock', component: AddBulkStock, meta: { requiresAuth: true } },
];

const router = createRouter({
  history: createWebHistory(),
  routes,
});

router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token');
  if (to.meta.requiresAuth && !token) {
    next('/login');
  } else {
    next();
  }
});

export default router;