const express = require('express')
const app = express()
require('dotenv').config()
const port = process.env.PORT ?? 3000;
const message = process.env.MESSAGE ?? 'from Node App!';;


app.get('/' , (req,res)=>{
    res.send(`Hello World ${message}`)
})
app.get('/health' , (req,res)=>{
    res.json({status:'ok'})
})

app.listen(port, ()=>{
    console.log(`Example App Listening on Port ${port}`)
})