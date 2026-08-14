const express = require("express");

const app = express();
const PORT = process.env.PORT || 3000;

app.get("/", (req, res) =>
  res.json({
    name: "Manav",
    activity: "learning Docker!",
  }),
);

app.listen(PORT, () => console.log(`the server is running on port ${PORT}`));
