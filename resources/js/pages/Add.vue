<script setup>

import {computed, ref} from "vue";
import {useRoute, useRouter} from "vue-router";
import {useStore} from "vuex";
import {useUsername} from "@/state/helper";
import {addPhoto} from "@/include/implementAPI";

const router = useRouter()
const route = useRoute()
const store = useStore()

const {getUsername} = useUsername(store)
const username = computed(getUsername)

const form = ref({
  photo: null,
  comment: ''
})

const message = ref('')


async function submitForm(){

  const formData = new FormData()
  formData.append('photo', form.value.photo)
  formData.append('comment', form.value.comment)
  formData.append('visitor', username.value)

  try {

    const res = await addPhoto(formData)

    if (!res.success){
      throw new Error(res.message)

    }

    await router.push('/list/' + username.value)

  }catch (e){

    if (!e.message){
      message.value = 'Ошибка, фото не добавлено'

    }else {
      message.value = e.message
    }

    setInterval(() => message.value = '', 5000)
  }

}


function changeFile(e){
  form.value.photo = e.target.files[0]

}


</script>

<template>

    <div class="container" style="margin-top: 10px; margin-bottom: 20px">
        <h1>Загрузите изображение</h1>
    </div>


    <div class="container">

        <div v-if="message !== ''" class="alert alert-danger">{{message}}</div>

        <form @submit.prevent="submitForm" enctype="multipart/form-data">

            <div class="mb-3">
                <label for="formFile" class="form-label">Выбор файла изображения для загрузки</label>
                <input @change="changeFile" class="form-control" name="photo" type="file" id="formFile">
            </div>

            <div class="mb-3">
                <label for="exampleFormControlTextarea1" class="form-label">Комментарий к фотографии</label>
                <textarea v-model="form.comment" name="comment" class="form-control" id="exampleFormControlTextarea1" placeholder="Заполните комментарий" rows="3"></textarea>
            </div>
            <input type="hidden" name="visitor" :value="username">
            <button :disabled="username === ''" type="submit" class="btn btn-primary">Загрузить фотографию</button>

        </form>

    </div>


</template>

<style scoped>

</style>
