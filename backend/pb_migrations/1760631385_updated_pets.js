/// <reference path="../pb_data/types.d.ts" />
migrate((app) => {
  const collection = app.findCollectionByNameOrId("pbc_2704641423")

  // update field
  collection.fields.addAt(3, new Field({
    "hidden": false,
    "id": "bool1141172612",
    "name": "is_adopted_temp",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
}, (app) => {
  const collection = app.findCollectionByNameOrId("pbc_2704641423")

  // update field
  collection.fields.addAt(3, new Field({
    "hidden": false,
    "id": "bool1141172612",
    "name": "is_adopted",
    "presentable": false,
    "required": false,
    "system": false,
    "type": "bool"
  }))

  return app.save(collection)
})
