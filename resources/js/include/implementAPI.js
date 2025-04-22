import axios from 'axios'

export async function fetchPhotos(username) {
    const res = await axios.get(`/api/list/${username}`)
    return res.data
}

export async function deletePhoto(photo_id, visitor_id) {
    const res = await axios.post('/api/delete/', {
        photo: photo_id,
        visitor: visitor_id
    }, {
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
    })
    return res.data
}

export async function addPhoto(formData) {
    const res = await axios.post('/api/add/', formData, {
        headers: {
            'Content-Type': 'multipart/form-data',
            'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]')?.content,
        }
    })
    return res.data
}
