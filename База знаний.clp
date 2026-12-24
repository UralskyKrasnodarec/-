(deftemplate student
   (slot name (type STRING))
   (slot report_uploaded (type SYMBOL) (allowed-symbols yes no))
   (slot formatting_ok (type SYMBOL) (allowed-symbols yes no))
   (slot safety_briefing (type SYMBOL) (allowed-symbols yes no))
   (slot cases_completed (type INTEGER))
   (slot presentation_ready (type SYMBOL) (allowed-symbols yes no)))

   (defrule check-report
   (student (name ?n) (report_uploaded no))
   =>
   (assert (readiness ?n "Отчёт не загружен")))

   (defrule check-cases
   (student (name ?n) (cases_completed ?c))
   (test (< ?c 5))
   =>
   (assert (readiness ?n "Выполнены не все кейс-задачи")))

   (defrule ready-for-defense
   (student (name ?n) (report_uploaded yes) (formatting_ok yes)
            (safety_briefing yes) (cases_completed 5)
            (presentation_ready yes))
   =>
   (assert (readiness ?n "Готов к защите")))