<script setup>
import {computed, onMounted, ref, watch} from "vue";
import {useRoute, useRouter} from "vue-router";
import {useStore} from "vuex";
import {parseComment} from "@/include/parseComment";
import {fetchPhotos as apiFetchPhotos, deletePhoto as apiDeletePhoto} from "@/include/implementAPI";
import {useUsername} from "@/state/helper";

const router = useRouter()
const route = useRoute()
const store = useStore()

const {getUsername, setUsername} = useUsername(store)

const username = computed(getUsername)
setUsername(route.params.username ?? '')

const allVisitors = ref([])
const photo = ref([])

let isLoading = ref(false)

fetchPhotos(username.value)

/*onMounted(() => {

})*/


async function deletePhoto(photo_id, visitor_id){

  try {

    const res = await apiDeletePhoto(photo_id, visitor_id)

    if (!res){
      throw new Error('Фото не удаленно')

    }else {
        delete photo.value[photo_id]
    }

  }catch (error){
    alert(error.message || 'Ошибка удаления')

  }

}


async function fetchPhotos (currentUserName){

       try {

          isLoading = true

           const res = await apiFetchPhotos(currentUserName)

           photo.value = res.photo
           allVisitors.value = res.allVisitors

           if(!res.visitorName){
               setUsername(allVisitors.value[0].name)
               throw new Error('Не правильно')
           }

           setUsername(res.visitorName)

          if (Object.keys(photo.value).length > 0){

            for (let item in photo.value) {
              photo.value[item].parts = parseComment(photo.value[item].comment)
            }

          }

       }catch (error){
           alert(error)

       }finally {
         isLoading = false
       }

}


function changeOption(event){
    fetchPhotos(event.target.value)
    router.push('/list/'+ event.target.value)
}

watch(() => route.params.username, (newId, oldId) => {
  if (newId !== oldId) {
      fetchPhotos(newId)
  }
})

</script>




<template>

    <div class="album py-5 bg-body-tertiary">

        <template v-if="allVisitors.length">

            <div class="container" style="margin-bottom: 20px">
                <label for="formFile" class="form-label">Выбор пользователя</label>
                <select @change="changeOption" class="choice-visitor form-select" name="choice-v">

                    <option v-for="visitor in allVisitors" :key="visitor.id"  :value="visitor.name" :selected="username === visitor.name"  >{{visitor.name}}</option>

                </select>

            </div>

        </template>

        <div class="container" style="margin-bottom: 20px">
            <router-link :to="{name: 'add', params: {username: username}}" class="btn btn-primary">Добавить фото в альбом</router-link>
        </div>

        <div class="container">

            <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 g-3">

                <template v-if="Object.keys(photo).length > 0 && !isLoading">

                    <transition-group name="photo-list">

                        <template v-for="item in photo" :key="item.id">

                            <div class="col">
                                <div class="card shadow-sm">
                                    <div class="card-body">Автор: <strong>{{item.name}}</strong> </div>
                                    <div style="height: 350px">
                                        <img :src="item.img" class="img-fluid" alt="..." style="height: 100%; width: 100%; object-fit: cover;">
                                    </div>
                                    <div class="card-body">
                                        <div class="card-text" style="margin-bottom: 10px">
                                            <p>
                                                <span v-for="(part, index) in item.parts" :key="index">
                                                  <router-link v-if="part.type === 'mention'" :to="`/list/${part.username}`">@{{ part.username }}</router-link>
                                                  <span v-else>{{ part.text }}</span>
                                                </span>
                                            </p>
                                        </div>
                                        <div class="d-flex justify-content-between align-items-center">

                                            <template v-if="username === item.name">

                                                <div class="btn-group">
                                                    <button @click="deletePhoto(item.id, item.visitors_id)" class="btn btn-sm btn-outline-secondary">Удалить фото</button>
                                                </div>

                                            </template>


                                        </div>
                                    </div>
                                </div>
                            </div>

                        </template>

                    </transition-group>

                </template>

                <template v-else-if="isLoading">
                  <div class="col">Подождите, идет загрузка</div>
                </template>

                <template v-else>
                    <div class="col">Нет ни одной фотографии</div>
                </template>

            </div>
        </div>
    </div>


</template>

<style scoped>

.photo-list-enter-active,
.photo-list-leave-active {
    transition: opacity 0.5s ease;
}
.photo-list-enter-from,
.photo-list-leave-to {
    opacity: 0;
}




</style>
