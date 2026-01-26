import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["list", "template", "row", "destroy", "position"]

  add() {
    const content = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, Date.now())
    this.listTarget.insertAdjacentHTML("beforeend", content)
    this.updatePositions()
  }

  remove(event) {
    const row = event.target.closest("[data-hiring-flow-stages-target='row']")
    if (!row) return

    const destroyField = row.querySelector("[data-hiring-flow-stages-target='destroy']")
    if (destroyField) {
      destroyField.value = "1"
    }
    row.classList.add("hidden")
    this.updatePositions()
  }

  dragStart(event) {
    this.draggedRow = event.target.closest("[data-hiring-flow-stages-target='row']")
    event.dataTransfer.effectAllowed = "move"
  }

  dragOver(event) {
    event.preventDefault()
    const row = event.target.closest("[data-hiring-flow-stages-target='row']")
    if (!row || row === this.draggedRow) return

    const rect = row.getBoundingClientRect()
    const offset = event.clientY - rect.top
    const midpoint = rect.height / 2
    if (offset < midpoint) {
      row.before(this.draggedRow)
    } else {
      row.after(this.draggedRow)
    }
  }

  drop(event) {
    event.preventDefault()
    this.updatePositions()
  }

  dragEnd() {
    this.draggedRow = null
    this.updatePositions()
  }

  updatePositions() {
    const visibleRows = this.rowTargets.filter((row) => !row.classList.contains("hidden"))
    visibleRows.forEach((row, index) => {
      const input = row.querySelector("[data-hiring-flow-stages-target='position']")
      if (input) {
        input.value = index + 1
      }
    })
  }
}
