// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import HiringFlowStagesController from "controllers/hiring-flow-stages_controller"

eagerLoadControllersFrom("controllers", application)
application.register("hiring-flow-stages", HiringFlowStagesController)
