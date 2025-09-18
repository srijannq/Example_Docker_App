import express from 'express'


const app=express();
const port=process.env.PORT || 3000;

app.use("/",(req,res)=>{
    console.log("Hello World");
    res.send("Hi Visitor\n");

})

app.listen(port,()=>{
    console.log(`The server is listening on port ${port}`)
})