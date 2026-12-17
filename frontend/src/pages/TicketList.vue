<script setup>
import TicketTable from '../components/TicketTable.vue'
import {tickets} from '../ticketsStore'
import {states} from '../domain'
</script>
<template><div class="line"><h1>Журнал ремонтов</h1><RouterLink class="action" to="/new">+ Заявка</RouterLink></div>
<TicketTable :rows="tickets"/></template>
