// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import TesteController from "controllers/teste_controller"

// Attach the actions before Turbo emits the initial turbo:load.
application.register("teste", TesteController)
eagerLoadControllersFrom("controllers", application)
