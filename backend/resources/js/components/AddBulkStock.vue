<template>
  <div class="container mt-5">
    <h2>Add Bulk Stock</h2>

    <ag-grid-vue
      style="width: 100%; height: 450px;"
      class="ag-theme-alpine"
      :columnDefs="columnDefs"
      :rowData="rowData"
      :defaultColDef="defaultColDef"
      :editType="'fullRow'"
      :singleClickEdit="true"
      :stopEditingWhenCellsLoseFocus="true"
      :suppressClickEdit="false"
      @grid-ready="onGridReady"
      @cell-value-changed="onCellValueChanged"
      :rowSelection="'multiple'"
      :animateRows="true"
      :enableCellTextSelection="true"
    ></ag-grid-vue>

    <div class="mt-3">
      <button @click="addRow" class="btn btn-secondary me-2">
        Add New Record
      </button>
      <button @click="save" class="btn btn-primary me-2">
        Save All
      </button>
      <router-link to="/list-stock" class="btn btn-secondary">
        Back to List
      </router-link>
    </div>
  </div>
</template>

<script>
import { AgGridVue } from "ag-grid-vue3"
import { ModuleRegistry } from "ag-grid-community"
import { ClientSideRowModelModule } from "ag-grid-community"
import "ag-grid-enterprise"

ModuleRegistry.registerModules([ClientSideRowModelModule])

import axios from "axios"

export default {
  components: { AgGridVue },

  data() {
    return {
      gridApi: null,
      rowData: [],
      storeBranches: [],
      nextStockNo: 1,

      // Global default for all columns
      defaultColDef: {
        editable: true,              // ← all columns editable by default
        sortable: true,
        filter: true,
        resizable: true,
        flex: 1,
        minWidth: 120
      },

      columnDefs: [
        {
          field: "stock_no",
          headerName: "Stock No",
          editable: false,           // ← override default
          width: 130
        },
        {
          field: "item_code",
          headerName: "Item Code"
        },
        {
          field: "item_name",
          headerName: "Item Name"
        },
        {
          field: "quantity",
          headerName: "Quantity",
          cellEditor: "agNumberCellEditor",
          cellEditorParams: {
            min: 0,
            max: 999999
          }
        },
        {
          field: "location",
          headerName: "Location"
        },
        {
          field: "store_branch_id",
          headerName: "Store Name",
          cellEditor: "agRichSelectCellEditor",
          cellEditorParams: {
            values: [],           // filled in created()
            allowTyping: true,
            newValueHandler: (params) => params.newValue
          },
          valueFormatter: (params) => {
            const branch = this.storeBranches.find(b => b.id === params.value)
            return branch ? branch.name : ""
          }
        },
        {
          field: "in_stock_date",
          headerName: "In-stock Date",
          cellEditor: "agDateStringCellEditor",
          cellEditorParams: {
            min: "2020-01-01",
            max: "2030-12-31"
          }
        }
      ]
    }
  },

  async created() {
    try {
      const response = await axios.get("/api/store-branches", {
        headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
      })

      this.storeBranches = response.data || []

      const storeCol = this.columnDefs.find(c => c.field === "store_branch_id")
      if (storeCol && storeCol.cellEditorParams) {
        storeCol.cellEditorParams.values = this.storeBranches.map(b => b.id)
      }

      console.log("Store branches loaded:", this.storeBranches.length)
    } catch (err) {
      console.error("Failed to load store branches:", err)
    }
  },

  methods: {
    onGridReady(params) {
      this.gridApi = params.api
      console.log("Grid API initialized")
    },

    onCellValueChanged(event) {
      console.log(
        `Cell changed → Column: ${event.colDef.headerName}, ` +
        `Old: ${event.oldValue}, New: ${event.newValue}, ` +
        `Row: ${JSON.stringify(event.data)}`
      )
    },

    addRow() {
      const newRow = {
        stock_no: this.nextStockNo++,
        item_code: "",
        item_name: "",
        quantity: 0,
        location: "",
        store_branch_id: null,
        in_stock_date: new Date().toISOString().split("T")[0]
      }

      this.rowData = [...this.rowData, newRow]

      if (this.gridApi) {
        const idx = this.rowData.length - 1
        this.gridApi.ensureIndexVisible(idx, "middle")

        setTimeout(() => {
          this.gridApi.startEditingCell({
            rowIndex: idx,
            colKey: "item_code"
          })
        }, 80)
      }
    },

    async save() {
      if (this.gridApi) this.gridApi.stopEditing()

      try {
        await axios.post("/api/stocks", this.rowData, {
          headers: { Authorization: `Bearer ${localStorage.getItem("token")}` }
        })
        alert("All records saved successfully")
        this.rowData = []
        this.nextStockNo = 1
      } catch (err) {
        alert(
          "Save failed: " + (err.response?.data?.message || err.message)
        )
      }
    }
  }
}
</script>