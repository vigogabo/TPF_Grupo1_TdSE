{
  "graph": {
    "cells": [
      {
        "position": {
          "x": 0,
          "y": 0
        },
        "size": {
          "height": 10,
          "width": 10
        },
        "type": "Statechart",
        "id": "78749915-0da0-40a2-862f-9e8d94c7c68e",
        "attrs": {
          "name": {
            "text": "sensor_statechart Export"
          },
          "specification": {
            "text": "@EventDriven\n@SuperSteps(no)\n\ninterface: \n    in event EV_BTN_XX_UP\n    in event EV_BTN_XX_DOWN\n    in event EV_DIP_XX_ON\n    in event EV_DIP_XX_OFF\n    \ninternal: \n    var tick_btn:integer\n    const DEL_BTN_XX_MAX:integer = 50\n"
          }
        },
        "z": 1
      },
      {
        "position": {
          "x": -339,
          "y": 124
        },
        "size": {
          "height": 773,
          "width": 1210
        },
        "type": "Region",
        "attrs": {
          "priority": {
            "text": 1,
            "fill": "#555555"
          },
          "name": {
            "text": "task_sensor_btn",
            "textWrap": {
              "width": 1190
            }
          }
        },
        "z": 2,
        "id": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef",
        "embeds": [
          "2fef205f-968f-4ce0-9c4c-c59d9cba119e",
          "849e89c5-988f-43ca-be89-896c5ea4898e",
          "fd80ba21-0705-4d4c-be64-099829ea13d4",
          "83a945fc-5dde-4b24-878f-66e0651ff359",
          "1874fbcf-83df-4a15-af3d-58761484a685",
          "ffa81a37-cdee-43db-889e-9aa7caed0715",
          "5d953ca2-f057-46b1-8ae9-326861ffe87b",
          "971a374b-6a90-4c3d-a725-2f62f784785f",
          "2c56e9f0-e0ff-48a1-ab3d-07985f28ca0c",
          "d5f84bda-a86f-4b0d-a782-df65d8118599",
          "6457677f-8fc7-4f86-a970-5794b28e699e",
          "eadf1d28-1c54-4517-a9d8-07b687ca5ee6",
          "86e12c18-f224-4e52-9162-b97942bf2ba9"
        ]
      },
      {
        "position": {
          "x": 595,
          "y": 479
        },
        "size": {
          "height": 76.80000305175781,
          "width": 236.6354217529297
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_XX_DOWN",
            "fontSize": 11
          }
        },
        "z": 3,
        "id": "971a374b-6a90-4c3d-a725-2f62f784785f",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "position": {
          "x": -184,
          "y": 432.1000061035156
        },
        "size": {
          "height": 76.80000305175781,
          "width": 98
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_XX_UP",
            "fontSize": 11
          }
        },
        "z": 5,
        "id": "2c56e9f0-e0ff-48a1-ab3d-07985f28ca0c",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "position": {
          "x": 175.9000015258789,
          "y": 662
        },
        "size": {
          "height": 76.80000305175781,
          "width": 115.21875
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_XX_RISING",
            "fontSize": 11
          }
        },
        "z": 6,
        "id": "d5f84bda-a86f-4b0d-a782-df65d8118599",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef",
        "embeds": [
          "310e42a6-92e6-470a-828c-17ec3ff1d41e"
        ]
      },
      {
        "type": "Note",
        "attrs": {
          "root": {
            "display": ""
          },
          "body": {
            "filter": {
              "args": {}
            }
          },
          "label": {
            "text": "Unidad de tiempo: ms"
          }
        },
        "position": {
          "x": -310,
          "y": 149.5
        },
        "size": {
          "width": 153.98782348632812,
          "height": 111
        },
        "angle": 0,
        "linkable": false,
        "z": 8,
        "id": "6457677f-8fc7-4f86-a970-5794b28e699e",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "971a374b-6a90-4c3d-a725-2f62f784785f"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 108.4000244140625,
              "dy": 31.8963623046875
            },
            "name": "topLeft"
          },
          "id": "d5f84bda-a86f-4b0d-a782-df65d8118599",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_XX_UP\n/\ntick_btn = DEL_BTN_XX_MAX",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.47263087251740804,
              "offset": -35.01608654341646,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "1",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 654,
            "y": 652
          }
        ],
        "z": 11,
        "id": "1874fbcf-83df-4a15-af3d-58761484a685",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "d5f84bda-a86f-4b0d-a782-df65d8118599"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 51,
              "dy": 43
            },
            "name": "topLeft"
          },
          "id": "2c56e9f0-e0ff-48a1-ab3d-07985f28ca0c",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_XX_UP\n[tick_btn == 0]",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.41867264304204954,
              "offset": -33.07063890356486,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "1",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "z": 12,
        "id": "ffa81a37-cdee-43db-889e-9aa7caed0715",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "d5f84bda-a86f-4b0d-a782-df65d8118599"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 6,
              "dy": 33.8963623046875
            },
            "name": "topLeft"
          },
          "id": "971a374b-6a90-4c3d-a725-2f62f784785f",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_XX_DOWN\n[tick_btn == 0]\n\n",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.6934317196911228,
              "offset": -12.458269703319205,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "2",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 245,
            "y": 512.9
          }
        ],
        "z": 13,
        "id": "5d953ca2-f057-46b1-8ae9-326861ffe87b",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "d5f84bda-a86f-4b0d-a782-df65d8118599"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 25.0999755859375,
              "dy": 52.5
            },
            "name": "topLeft"
          },
          "id": "d5f84bda-a86f-4b0d-a782-df65d8118599",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "[tick_btn > 0]\n/\ntick_btn --\n\n\n\n",
                "fill": "#555555"
              }
            },
            "position": {
              "offset": -83,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "3",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 275,
            "y": 803.5
          },
          {
            "x": 201,
            "y": 803.5
          }
        ],
        "z": 18,
        "id": "310e42a6-92e6-470a-828c-17ec3ff1d41e",
        "parent": "d5f84bda-a86f-4b0d-a782-df65d8118599"
      },
      {
        "position": {
          "x": -278,
          "y": 457
        },
        "size": {
          "height": 15,
          "width": 15
        },
        "type": "Entry",
        "entryKind": "Initial",
        "attrs": {},
        "z": 22,
        "id": "eadf1d28-1c54-4517-a9d8-07b687ca5ee6",
        "embeds": [
          "534c0878-20a8-4e4e-8ac4-6198a1dbece9"
        ],
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": -278,
          "y": 472
        },
        "attrs": {
          "label": {
            "fill": "#C5C8C6",
            "refX": "50%",
            "refY": "50%",
            "textVerticalAnchor": "middle",
            "textAnchor": "middle"
          }
        },
        "z": 23,
        "id": "534c0878-20a8-4e4e-8ac4-6198a1dbece9",
        "parent": "eadf1d28-1c54-4517-a9d8-07b687ca5ee6"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "eadf1d28-1c54-4517-a9d8-07b687ca5ee6"
        },
        "target": {
          "id": "2c56e9f0-e0ff-48a1-ab3d-07985f28ca0c",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "3.061%",
              "dy": "41.536%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "fill": "#555555"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "1",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "z": 24,
        "id": "83a945fc-5dde-4b24-878f-66e0651ff359",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "position": {
          "x": 195,
          "y": 275
        },
        "size": {
          "height": 60,
          "width": 154
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_XX_FALLING",
            "fontSize": 11
          }
        },
        "z": 29,
        "id": "86e12c18-f224-4e52-9162-b97942bf2ba9",
        "embeds": [
          "560cad50-4dfd-4182-8e74-c27439de80e9"
        ],
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "2c56e9f0-e0ff-48a1-ab3d-07985f28ca0c"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 1,
              "dy": 40.3963623046875
            },
            "name": "topLeft"
          },
          "id": "86e12c18-f224-4e52-9162-b97942bf2ba9",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_XX_DOWN\n/\ntick_btn = DEL_BTN_XX_MAX",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.6508799631134182,
              "offset": -31.974025158168807,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "1",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": -131,
            "y": 323.9000000000001
          }
        ],
        "z": 30,
        "id": "2fef205f-968f-4ce0-9c4c-c59d9cba119e",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "86e12c18-f224-4e52-9162-b97942bf2ba9"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 58,
              "dy": 9.8963623046875
            },
            "name": "topLeft"
          },
          "id": "971a374b-6a90-4c3d-a725-2f62f784785f",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_XX_DOWN\n[tick_btn == 0]",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.3037912249402152,
              "offset": -28,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "2",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 653,
            "y": 335.5
          }
        ],
        "z": 30,
        "id": "849e89c5-988f-43ca-be89-896c5ea4898e",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "86e12c18-f224-4e52-9162-b97942bf2ba9"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 95,
              "dy": 36.5
            },
            "name": "topLeft"
          },
          "id": "2c56e9f0-e0ff-48a1-ab3d-07985f28ca0c",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_XX_UP \n[tick_btn == 0]",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.7010876627298219,
              "offset": -25.790130615234375,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "1",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 240,
            "y": 468.6
          }
        ],
        "z": 30,
        "id": "fd80ba21-0705-4d4c-be64-099829ea13d4",
        "parent": "e3b542b9-ff5b-42a2-a8ac-5e1ad9627aef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "86e12c18-f224-4e52-9162-b97942bf2ba9"
        },
        "target": {
          "anchor": {
            "args": {
              "rotate": true,
              "dx": 43,
              "dy": 10.5
            },
            "name": "topLeft"
          },
          "id": "86e12c18-f224-4e52-9162-b97942bf2ba9",
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "[tick_btn > 0]\n/\ntick_btn --",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.47844577313007847,
              "offset": 22.83074951171875,
              "angle": 0
            }
          },
          {
            "attrs": {
              "root": {
                "opacity": 1
              },
              "label": {
                "text": "3",
                "fill": "#555555"
              },
              "circleBody": {
                "fill": "#F0F0F0",
                "stroke": "#555555"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 297,
            "y": 237.5
          },
          {
            "x": 238,
            "y": 237.5
          }
        ],
        "z": 30,
        "id": "560cad50-4dfd-4182-8e74-c27439de80e9",
        "parent": "86e12c18-f224-4e52-9162-b97942bf2ba9"
      },
      {
        "position": {
          "x": 995,
          "y": 125
        },
        "size": {
          "width": 727,
          "height": 481
        },
        "type": "Region",
        "attrs": {
          "priority": {
            "text": 2
          },
          "name": {
            "text": "task_sensor_dip",
            "textWrap": {
              "width": 707
            }
          }
        },
        "id": "85b218e1-5160-4d56-a7b3-b864e568f8ef",
        "z": 60,
        "embeds": [
          "69770bcd-5860-4411-bb6b-561b5b465dfd",
          "c2a016cf-e766-4b77-83a5-b09030d56596",
          "afe4ff23-822a-4c1e-b96f-334b3a6a629f",
          "f2481dd0-b8d9-41fc-b6b3-f78f03cdad45",
          "79002567-360c-4d7c-a0e8-7e8554861fa1",
          "7883d885-a271-49d8-91eb-27e9fa642af3"
        ]
      },
      {
        "position": {
          "x": 1095,
          "y": 356
        },
        "size": {
          "height": 75,
          "width": 148
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_DIP_XX_OFF",
            "fontSize": 11
          }
        },
        "id": "f2481dd0-b8d9-41fc-b6b3-f78f03cdad45",
        "z": 62,
        "parent": "85b218e1-5160-4d56-a7b3-b864e568f8ef",
        "embeds": []
      },
      {
        "position": {
          "x": 1029,
          "y": 390
        },
        "size": {
          "height": 18,
          "width": 18
        },
        "type": "Entry",
        "entryKind": "Initial",
        "attrs": {},
        "id": "79002567-360c-4d7c-a0e8-7e8554861fa1",
        "z": 63,
        "embeds": [
          "b6321f44-923d-478a-a5ad-97826d693c2a"
        ],
        "parent": "85b218e1-5160-4d56-a7b3-b864e568f8ef"
      },
      {
        "position": {
          "x": 1468,
          "y": 359
        },
        "size": {
          "height": 75,
          "width": 148
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_DIP_XX_ON",
            "fontSize": 11
          }
        },
        "id": "7883d885-a271-49d8-91eb-27e9fa642af3",
        "z": 65,
        "parent": "85b218e1-5160-4d56-a7b3-b864e568f8ef"
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": 1029,
          "y": 405
        },
        "attrs": {
          "label": {
            "refX": "50%",
            "textAnchor": "middle",
            "refY": "50%",
            "textVerticalAnchor": "middle"
          }
        },
        "id": "b6321f44-923d-478a-a5ad-97826d693c2a",
        "z": 67,
        "parent": "79002567-360c-4d7c-a0e8-7e8554861fa1"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "79002567-360c-4d7c-a0e8-7e8554861fa1"
        },
        "target": {
          "id": "f2481dd0-b8d9-41fc-b6b3-f78f03cdad45",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "10.229%",
              "dy": "56.322%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {},
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "afe4ff23-822a-4c1e-b96f-334b3a6a629f",
        "z": 68,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "85b218e1-5160-4d56-a7b3-b864e568f8ef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "f2481dd0-b8d9-41fc-b6b3-f78f03cdad45",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "48.587%",
              "dy": "21.839%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "7883d885-a271-49d8-91eb-27e9fa642af3",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "47.237%",
              "dy": "15.021%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_DIP_XX_ON"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "c2a016cf-e766-4b77-83a5-b09030d56596",
        "z": 68,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1344,
            "y": 287
          },
          {
            "x": 1537.91,
            "y": 317
          }
        ],
        "parent": "85b218e1-5160-4d56-a7b3-b864e568f8ef"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "7883d885-a271-49d8-91eb-27e9fa642af3"
        },
        "target": {
          "id": "f2481dd0-b8d9-41fc-b6b3-f78f03cdad45",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "46.669%",
              "dy": "100%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_DIP_XX_OFF"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "69770bcd-5860-4411-bb6b-561b5b465dfd",
        "z": 69,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1359,
            "y": 520
          }
        ],
        "parent": "85b218e1-5160-4d56-a7b3-b864e568f8ef"
      }
    ]
  },
  "genModel": {
    "generator": {
      "type": "create::c",
      "features": {
        "Outlet": {
          "targetProject": "",
          "targetFolder": "",
          "libraryTargetFolder": "",
          "skipLibraryFiles": "",
          "apiTargetFolder": ""
        },
        "LicenseHeader": {
          "licenseText": ""
        },
        "FunctionInlining": {
          "inlineReactions": false,
          "inlineEntryActions": false,
          "inlineExitActions": false,
          "inlineEnterSequences": false,
          "inlineExitSequences": false,
          "inlineChoices": false,
          "inlineEnterRegion": false,
          "inlineExitRegion": false,
          "inlineEntries": false
        },
        "OutEventAPI": {
          "observables": false,
          "getters": false
        },
        "IdentifierSettings": {
          "moduleName": "SensorStatechart",
          "statemachinePrefix": "sensorStatechart",
          "separator": "_",
          "headerFilenameExtension": "h",
          "sourceFilenameExtension": "c"
        },
        "Tracing": {
          "enterState": false,
          "exitState": false,
          "generic": false
        },
        "Includes": {
          "useRelativePaths": false,
          "generateAllSpecifiedIncludes": false
        },
        "GeneratorOptions": {
          "userAllocatedQueue": false,
          "metaSource": false
        },
        "GeneralFeatures": {
          "timerService": false,
          "timerServiceTimeType": ""
        },
        "Debug": {
          "dumpSexec": false
        }
      }
    }
  }
}