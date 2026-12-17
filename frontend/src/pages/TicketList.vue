<script setup>
import TicketTable from '../components/TicketTable.vue'
import {onMounted} from 'vue'
import {tickets,load,loading,error} from '../ticketsStore'
import {states} from '../domain'
onMounted(load)
</script>
<template><div class="line"><h1>Журнал ремонтов</h1><RouterLink class="action" to="/new">+ Заявка</RouterLink></div>
<aside v-if="loading">Загрузка…</aside>
<aside v-else-if="error" class="error">{{error}} <button @click="load">Повторить</button></aside>
<aside v-else-if="!tickets.length">Пока нет записей</aside>
<template v-else><TicketTable :rows="tickets"/></template></template>
