<script setup>
import {sites} from '../domain'
</script><template><form @submit.prevent><h1>Новая заявка</h1><label>Заголовок<input name="title"></label>
<label>Подстанция<select name="siteId"><option value="">Выберите объект</option><option v-for="(site,index) in sites" :key="site" :value="index+1">{{ site }}</option></select></label>
<label>Описание<textarea name="description"></textarea></label><button disabled>Создать</button></form></template>
