<script setup>
import TicketTable from '../components/TicketTable.vue'
import {user} from '../auth'
import {onMounted,ref,computed} from 'vue'
import {tickets,load,loading,error} from '../ticketsStore'
import {states} from '../domain'
const term=ref('')
const filtered=computed(()=>tickets.value.filter(t=>[t.number,t.title,t.description].join(' ').toLowerCase().includes(term.value.trim().toLowerCase())))
onMounted(load)
</script>
<template><div class="line"><h1>Журнал ремонтов</h1><RouterLink v-if="user?.role==='Dispatcher'" class="action" to="/new">+ Заявка</RouterLink></div>
<aside v-if="loading">Загрузка…</aside>
<aside v-else-if="error" class="error">{{error}} <button @click="load">Повторить</button></aside>
<aside v-else-if="!tickets.length">Пока нет записей</aside>
<template v-else><label>Поиск по журналу<input v-model="term" placeholder="Номер, дефект или описание"></label>
<TicketTable v-if="filtered.length" :items="filtered"/><p v-else>Совпадений нет</p></template></template>
