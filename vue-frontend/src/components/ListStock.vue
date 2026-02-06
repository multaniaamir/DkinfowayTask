<template>
  <div class="container mt-5">
    <h2>List Stock Entries</h2>

    <input
      v-model="search"
      placeholder="Search"
      class="form-control mb-2"
      @input="refreshGrid"
    />

    <ag-grid-vue
      ref="agGrid"
      style="width: 100%; height: 400px"
      class="ag-theme-alpine"
      :columnDefs="columnDefs"
      :rowModelType="'serverSide'"
      :serverSideDatasource="serverSideDatasource"
      :pagination="true"
      :paginationPageSize="10"
    />

    <button @click="logout" class="btn btn-danger mt-3">Logout</button>
    <router-link to="/add-bulk-stock" class="btn btn-primary mt-3 ms-2">
      Add Bulk Stock
    </router-link>
  </div>
</template>

<script>
import { AgGridVue } from 'ag-grid-vue3'
import { ModuleRegistry } from 'ag-grid-community'
import { ServerSideRowModelModule } from 'ag-grid-enterprise'
import api from '../axios' 

ModuleRegistry.registerModules([ServerSideRowModelModule])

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
            const btn = document.createElement('button')
            btn.innerText = 'Delete'
            btn.className = 'btn btn-sm btn-danger'
            btn.onclick = () => this.deleteStock(params.data.id)
            return btn
          },
        },
      ],
    }
  },

  computed: {
    serverSideDatasource() {
      return {
        getRows: async (params) => {
          const { startRow, endRow, sortModel } = params.request

          const response = await api.get('/stocks', {
            params: {
              startRow,
              endRow,
              sortBy: sortModel[0]?.colId,
              sortDesc: sortModel[0]?.sort === 'desc',
              search: this.search,
            },
          })

          params.success({
            rowData: response.data.rowData,
            rowCount: response.data.rowCount,
          })
        },
      }
    },
  },

  methods: {
    refreshGrid() {
      this.$refs.agGrid.api.refreshServerSide({ purge: true })
    },

    async deleteStock(id) {
      if (!confirm('Delete?')) return

      await api.delete(`/stocks/${id}`)
      alert('Deleted')
      this.refreshGrid()
    },

    async logout() {
      try {
        await api.post('/logout')
      } catch {
        console.warn('Logout API failed, clearing token anyway')
      }

      localStorage.removeItem('token')
      this.$router.push('/login')
    },
  },
}
</script>
