import express from "express";

const app = express();
app.get("/", (_, res) => res.send("hello world"));
app.get("/healthz", (_, res) => res.json({ status: "ok" }));

export default app;

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`listening on ${port}`));
