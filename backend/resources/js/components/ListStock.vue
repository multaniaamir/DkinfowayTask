<template>
  <div class="container mt-5">
    <h2>List Stock Entries</h2>
    <input v-model="search" placeholder="Search" class="form-control mb-2" />
    <ag-grid-vue
      style="width: 100%; height: 400px;"
      class="ag-theme-alpine"
      :columnDefs="columnDefs"
      :rowModelType="'serverSide'"
      :serverSideDatasource="serverSideDatasource"
      :pagination="true"
      :paginationPageSize="10"
    ></ag-grid-vue>
    <button @click="logout" class="btn btn-danger mt-3">Logout</button>
    <router-link to="/add-bulk-stock" class="btn btn-primary mt-3 ms-2">Add Bulk Stock</router-link>
  </div>
</template>

<script>
import { AgGridVue } from "ag-grid-vue3";  
import { ModuleRegistry } from "ag-grid-community";  
import { ServerSideRowModelModule } from "ag-grid-enterprise"; 
import axios from 'axios';

ModuleRegistry.registerModules([ServerSideRowModelModule]);

export default {
  components: { AgGridVue },
  data() {
    return {
      search: '',
      columnDefs: [
        { field: 'id' },
        { field: 'stock_no' },
        { field: 'item_code' },
        { field: 'item_name' },
        { field: 'quantity' },
        { field: 'location' },
        { field: 'store_branch.name', headerName: 'Store Name' },
        { field: 'in_stock_date' },
        { field: 'status' },
        {
          headerName: 'Actions',
          cellRenderer: (params) => {
            const eDiv = document.createElement('div');
            const btn = document.createElement('button');
            btn.innerText = 'Delete';
            btn.addEventListener('click', () => this.deleteStock(params.data.id));
            eDiv.appendChild(btn);
            return eDiv;
          },
        },
      ],
    };
  },
  computed: {
    serverSideDatasource() {
      return {
        getRows: async (params) => {
          const request = params.request;
          const data = await axios.get('/api/stocks', {
            headers: { Authorization: `Bearer ${localStorage.getItem('token')}` },
            params: {
              startRow: request.startRow,
              endRow: request.endRow,
              sortBy: request.sortModel[0]?.colId,
              sortDesc: request.sortModel[0]?.sort === 'desc',
              search: this.search,
            },
          });
          params.success({
            rowData: data.data.rowData,
            rowCount: data.data.rowCount,
          });
        },
      };
    },
  },
  methods: {
    async deleteStock(id) {
      if (confirm('Delete?')) {
        await axios.delete(`/api/stocks/${id}`, {
          headers: { Authorization: `Bearer ${localStorage.getItem('token')}` },
        });
        alert('Deleted');
        // Refresh grid
        this.$refs.agGrid.api.refreshServerSide({ purge: true });
      }
    },
    logout() {
      axios.post('/api/logout', {}, {
        headers: { Authorization: `Bearer ${localStorage.getItem('token')}` },
      });
      localStorage.removeItem('token');
      this.$router.push('/login');
    },
  },
};
</script>