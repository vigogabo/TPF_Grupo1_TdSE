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
        "id": "00ffb6d1-d225-4bc0-8b73-7df9987f57b7",
        "attrs": {
          "name": {
            "text": "set_up_statechart Export"
          },
          "specification": {
            "text": "@EventDriven\n@SuperSteps(no)\n\ninterface:\n    in event EV_SYS_SETUP\n    in event EV_SYS_NORMAL\n    in event EV_SETUP_ENTER\n    in event EV_SETUP_NEXT\n    in event EV_SETUP_ESCAPE\n    \ninternal:\n    var id_param:integer = 1\n    var SYS_ENABLED:boolean = false\n    var vehiculos_speed:integer = 1\n    var vehiculos_block:integer = 1\n    var thr_speed:integer = 1\n    var thr_block:integer = 9"
          }
        },
        "z": 1
      },
      {
        "position": {
          "x": -6,
          "y": -224
        },
        "size": {
          "width": 1774,
          "height": 718
        },
        "type": "Region",
        "attrs": {
          "priority": {
            "text": 1
          },
          "name": {
            "text": "task_set_up",
            "textWrap": {
              "width": 1754
            }
          }
        },
        "id": "b9443d76-5cde-4ab6-8872-7c06e3a9b254",
        "z": 206,
        "embeds": [
          "c8aab1f8-903b-4648-89b3-57ab05bd470c",
          "4a652631-9c39-4262-a7eb-02dfb212d596",
          "d4f42937-028c-40aa-9f69-08e98ebce66a",
          "547b3097-5751-47dd-ad38-664c2611fb5c",
          "a1a3e19c-9e39-42b1-9194-289a4b9ddb17",
          "5f2b449d-65da-4901-aaf8-f608e396b702",
          "84461136-7bc0-4217-b899-9290f037d9a1",
          "89862540-45a9-4748-b34f-22103c96cd5f",
          "381a9004-39e5-4484-9ce5-b4c9ac13c9f0",
          "8fe6c7ff-f4a8-4014-b810-3e82c0a43216",
          "984a175d-e104-43b0-9329-a587c1af23b9",
          "a98d0e54-50e4-4f4e-bf80-41fa0b774fae",
          "67379098-febf-459f-9883-7a7ca8f74049",
          "2287c8f1-f769-429c-bd27-b9749768eb73",
          "73fa6447-d30a-4071-973d-68897bf33881",
          "7a948d6b-3e6f-4a7c-9301-dc58157dbe09",
          "5d4d4c95-c595-4a9d-b84c-68f85124349f"
        ]
      },
      {
        "position": {
          "x": 731,
          "y": 69
        },
        "size": {
          "height": 68,
          "width": 121
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_SETUP_MENU_1",
            "fontSize": 11
          }
        },
        "id": "984a175d-e104-43b0-9329-a587c1af23b9",
        "z": 207,
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254",
        "embeds": [
          "27768599-372e-4380-be7c-b387d58bf33e"
        ]
      },
      {
        "position": {
          "x": 994,
          "y": 63
        },
        "size": {
          "width": 80,
          "height": 80
        },
        "type": "Choice",
        "attrs": {},
        "id": "a98d0e54-50e4-4f4e-bf80-41fa0b774fae",
        "z": 208,
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "position": {
          "x": 1282,
          "y": 229
        },
        "size": {
          "height": 60,
          "width": 145
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_SETUP_MENU_2_BLOCK",
            "fontSize": 11
          }
        },
        "id": "67379098-febf-459f-9883-7a7ca8f74049",
        "z": 209,
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254",
        "embeds": [
          "8e798dab-4d6e-4ad6-b026-75e118459f2d",
          "66a40ce5-2f86-4d13-83a2-3930cb28e1cc"
        ]
      },
      {
        "position": {
          "x": 1284,
          "y": -109
        },
        "size": {
          "height": 60,
          "width": 135
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_SETUP_MENU_2_SPEED",
            "fontSize": 11
          }
        },
        "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
        "z": 210,
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254",
        "embeds": [
          "1f7c0e94-5e93-44cf-abd0-c809ec86202b",
          "fc3ba17c-6ad3-4c54-b15b-74848b739276"
        ]
      },
      {
        "position": {
          "x": 24,
          "y": 106
        },
        "size": {
          "height": 18,
          "width": 18
        },
        "type": "Entry",
        "entryKind": "Initial",
        "attrs": {},
        "id": "73fa6447-d30a-4071-973d-68897bf33881",
        "z": 211,
        "embeds": [
          "96d13545-6ee9-420d-97d2-30864b4a0539"
        ],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "position": {
          "x": 119,
          "y": 66
        },
        "size": {
          "height": 72,
          "width": 95
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_SETUP_IDLE",
            "fontSize": 11
          }
        },
        "id": "7a948d6b-3e6f-4a7c-9301-dc58157dbe09",
        "z": 212,
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "position": {
          "x": 491,
          "y": 72
        },
        "size": {
          "height": 70,
          "width": 121
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_SETUP_MENU_MAIN",
            "fontSize": 11
          }
        },
        "id": "5d4d4c95-c595-4a9d-b84c-68f85124349f",
        "z": 219,
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": 24,
          "y": 121
        },
        "attrs": {
          "label": {
            "refX": "50%",
            "textAnchor": "middle",
            "refY": "50%",
            "textVerticalAnchor": "middle"
          }
        },
        "id": "96d13545-6ee9-420d-97d2-30864b4a0539",
        "z": 229,
        "parent": "73fa6447-d30a-4071-973d-68897bf33881"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "5d4d4c95-c595-4a9d-b84c-68f85124349f"
        },
        "target": {
          "id": "7a948d6b-3e6f-4a7c-9301-dc58157dbe09",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "94.737%",
              "dy": "69.444%",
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
                "text": "[(EV_SYS_NORMAL && SYS_ENABLED) || !SYS_ENABLED]"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "2"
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
        "id": "d4f42937-028c-40aa-9f69-08e98ebce66a",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "7a948d6b-3e6f-4a7c-9301-dc58157dbe09"
        },
        "target": {
          "id": "5d4d4c95-c595-4a9d-b84c-68f85124349f",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "0%",
              "dy": "24.286%",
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
                "text": "[EV_SYS_SETUP && SYS_ENABLED]"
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
        "id": "4a652631-9c39-4262-a7eb-02dfb212d596",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "73fa6447-d30a-4071-973d-68897bf33881"
        },
        "target": {
          "id": "7a948d6b-3e6f-4a7c-9301-dc58157dbe09",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "7.528%",
              "dy": "64.789%",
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
        "id": "a1a3e19c-9e39-42b1-9194-289a4b9ddb17",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "17.037%",
              "dy": "93.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "74.815%",
              "dy": "91.667%",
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
                "text": "EV_SETUP_NEXT / \nvehiculos_speed = (vehiculos_speed % 9) + 1"
              }
            },
            "position": {
              "distance": 0.6503055759272524,
              "offset": 26.86423294397421,
              "angle": 0
            }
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
        "id": "fc3ba17c-6ad3-4c54-b15b-74848b739276",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1332,
            "y": 27
          }
        ],
        "parent": "2287c8f1-f769-429c-bd27-b9749768eb73"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "98.519%",
              "dy": "73.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "98.519%",
              "dy": "21.667%",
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
                "text": "EV_SETUP_ENTER /\nthr_speed = vehiculos_speed"
              }
            },
            "position": {
              "distance": 0.48713333662689595,
              "offset": 83.95135498046875,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "2"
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
        "id": "1f7c0e94-5e93-44cf-abd0-c809ec86202b",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1525,
            "y": -65
          },
          {
            "x": 1525,
            "y": -96
          }
        ],
        "parent": "2287c8f1-f769-429c-bd27-b9749768eb73"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "67379098-febf-459f-9883-7a7ca8f74049",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "27.586%",
              "dy": "98.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "67379098-febf-459f-9883-7a7ca8f74049",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "75.172%",
              "dy": "90%",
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
                "text": "EV_SETUP_NEXT / \nvehiculos_block = (vehiculos_block % 9) + 1"
              }
            },
            "position": {
              "distance": 0.6271316699921807,
              "offset": -17.47316326817536,
              "angle": 0
            }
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
        "id": "66a40ce5-2f86-4d13-83a2-3930cb28e1cc",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1322,
            "y": 164
          },
          {
            "x": 1355,
            "y": 144
          },
          {
            "x": 1391,
            "y": 164
          }
        ],
        "parent": "67379098-febf-459f-9883-7a7ca8f74049"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "67379098-febf-459f-9883-7a7ca8f74049",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "99.31%",
              "dy": "76.667%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "67379098-febf-459f-9883-7a7ca8f74049",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "99.31%",
              "dy": "15%",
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
                "text": "EV_SETUP_ENTER /\nthr_block = vehiculos_block"
              }
            },
            "position": {
              "distance": 0.4936706864839398,
              "offset": 82,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "2"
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
        "id": "8e798dab-4d6e-4ad6-b026-75e118459f2d",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1537,
            "y": 275
          },
          {
            "x": 1509,
            "y": 238
          }
        ],
        "parent": "67379098-febf-459f-9883-7a7ca8f74049"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "a98d0e54-50e4-4f4e-bf80-41fa0b774fae"
        },
        "target": {
          "id": "67379098-febf-459f-9883-7a7ca8f74049",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "18.186%",
              "dy": "62.048%",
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
                "text": "[id_param == 2]"
              }
            },
            "position": {
              "distance": 0.6117200436259601,
              "offset": -15.039629253854239,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "2"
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
        "id": "381a9004-39e5-4484-9ce5-b4c9ac13c9f0",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1034,
            "y": 266.23
          }
        ],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "a98d0e54-50e4-4f4e-bf80-41fa0b774fae"
        },
        "target": {
          "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "13.64%",
              "dy": "66.462%",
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
                "text": "[id_param == 1]"
              }
            },
            "position": {
              "distance": 0.6110299340309905,
              "angle": 0
            }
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
        "id": "89862540-45a9-4748-b34f-22103c96cd5f",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1165,
            "y": -69.12
          }
        ],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "5d4d4c95-c595-4a9d-b84c-68f85124349f"
        },
        "target": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "3.139%",
              "dy": "63.291%",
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
                "text": "EV_SETUP_ENTER"
              }
            },
            "position": {
              "offset": 9.99999328613282,
              "angle": 0
            }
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
        "id": "547b3097-5751-47dd-ad38-664c2611fb5c",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "2287c8f1-f769-429c-bd27-b9749768eb73",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "49.63%",
              "dy": "6.667%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "54.545%",
              "dy": "54.412%",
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
                "text": "[thr_speed < thr_block - 1 && EV_SETUP_ESCAPE] /\nvehiculos_speed = 1"
              }
            },
            "position": {
              "distance": 0.380422109848971,
              "offset": 14,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "3"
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
        "id": "84461136-7bc0-4217-b899-9290f037d9a1",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1231,
            "y": -145
          }
        ],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "67379098-febf-459f-9883-7a7ca8f74049"
        },
        "target": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "88.43%",
              "dy": "94.118%",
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
                "text": "[thr_speed < thr_block - 1 && EV_SETUP_ESCAPE] /\nvehiculos_block = 1"
              }
            },
            "position": {
              "distance": 0.4574060877207443,
              "offset": -23,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "3"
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
        "id": "5f2b449d-65da-4901-aaf8-f608e396b702",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 1096,
            "y": 334
          }
        ],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9"
        },
        "target": {
          "id": "5d4d4c95-c595-4a9d-b84c-68f85124349f",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "95.041%",
              "dy": "44.286%",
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
                "text": "EV_SETUP_ESCAPE /\nid_param = 1"
              }
            },
            "position": {
              "distance": 0.4517241379310345,
              "offset": 13,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "2"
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
        "id": "c8aab1f8-903b-4648-89b3-57ab05bd470c",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9"
        },
        "target": {
          "id": "a98d0e54-50e4-4f4e-bf80-41fa0b774fae"
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_SETUP_ENTER"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "3"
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
        "id": "8fe6c7ff-f4a8-4014-b810-3e82c0a43216",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "b9443d76-5cde-4ab6-8872-7c06e3a9b254"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "18.182%",
              "dy": "79.412%",
              "rotate": true
            }
          },
          "priority": true
        },
        "target": {
          "id": "984a175d-e104-43b0-9329-a587c1af23b9",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "77.686%",
              "dy": "88.235%",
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
                "text": "EV_SETUP_NEXT / \nid_param = (id_param % 2) + 1 "
              }
            },
            "position": {
              "distance": 0.3486794018113422,
              "offset": 22.79981706464286,
              "angle": 0
            }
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
        "id": "27768599-372e-4380-be7c-b387d58bf33e",
        "z": 230,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [
          {
            "x": 784,
            "y": 202
          },
          {
            "x": 825,
            "y": 202
          }
        ],
        "parent": "984a175d-e104-43b0-9329-a587c1af23b9"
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
          "moduleName": "SetUpStatechart",
          "statemachinePrefix": "setUpStatechart",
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