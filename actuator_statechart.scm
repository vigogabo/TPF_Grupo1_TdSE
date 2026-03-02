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
            "text": "actuator_statechart Export"
          },
          "specification": {
            "text": "@EventDriven\n@SuperSteps(no)\n\ninterface: \n    in event EV_LED_XX_BLINK_OFF\n    in event EV_LED_XX_OFF\n    in event EV_LED_XX_STAY_ON\n    in event EV_LED_XX_BLINK_ON\n    in event EV_LED_XX_PULSE_ON\ninternal:\n    var tick:integer\n    var tick_sys:integer\n    var cant_puls:integer\n \n"
          }
        },
        "z": 1
      },
      {
        "position": {
          "x": 2801,
          "y": 296
        },
        "size": {
          "height": 510.29998779296875,
          "width": 1211
        },
        "type": "Region",
        "attrs": {
          "priority": {
            "text": 1
          },
          "name": {
            "text": "Actuator",
            "textWrap": {
              "width": 1191
            }
          }
        },
        "id": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "z": 673,
        "embeds": [
          "0e80ec9d-8dd4-402b-8cc2-b4344fd26f2d",
          "cee5bc99-0fb5-49ec-8f38-32ac431aad9a",
          "7efe0e29-ccce-43e9-8e8c-2d8b4af9199a",
          "8deb3c72-7e6f-4a44-a6ff-1321f40c5456",
          "7a5a74d7-1408-47c9-bffb-5b40bdb69936",
          "5d52c235-51e5-4f7e-9b02-ab2228e3ec10",
          "a47daac8-4ff4-4f28-b029-f1c1225da695",
          "e1b0104b-8d72-42aa-a794-993a37f19381",
          "4b1b1f05-76db-4dca-a5f7-2af7920f2567",
          "821dfaae-9be1-474a-b182-661a55fa5b96",
          "531fc300-7946-439c-9dae-63f6da3f5471",
          "47571621-9437-4156-9a39-57bb7c8993dd",
          "17e49246-6bac-4e15-a645-847b7811a009",
          "2eef3262-3b67-49de-bc63-29cf18648da7"
        ]
      },
      {
        "position": {
          "x": 3630.5,
          "y": 373.8999710083008
        },
        "size": {
          "height": 60,
          "width": 108.02083587646484
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_LED_XX_OFF",
            "fontSize": 11
          }
        },
        "id": "821dfaae-9be1-474a-b182-661a55fa5b96",
        "z": 674,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "position": {
          "x": 3417,
          "y": 527.8000030517578
        },
        "size": {
          "height": 236.5,
          "width": 491
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "SST_BLINK",
            "fontSize": 11
          }
        },
        "id": "531fc300-7946-439c-9dae-63f6da3f5471",
        "z": 675,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "embeds": [
          "3de58034-6ab4-44b1-a5ac-906e22259dd0"
        ]
      },
      {
        "position": {
          "x": 3677.0104179382324,
          "y": 313.89998626708984
        },
        "size": {
          "height": 15,
          "width": 15
        },
        "type": "Entry",
        "entryKind": "Initial",
        "attrs": {},
        "id": "47571621-9437-4156-9a39-57bb7c8993dd",
        "z": 676,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "embeds": [
          "0da0be80-d021-47bb-9f9d-a7f92d078583",
          "33b8b951-2124-4f02-85e1-d22a90ddcc70"
        ]
      },
      {
        "position": {
          "x": 3192,
          "y": 461.88333892822266
        },
        "size": {
          "height": 60.01667022705078,
          "width": 125
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_LED_XX_ON",
            "fontSize": 11
          }
        },
        "id": "17e49246-6bac-4e15-a645-847b7811a009",
        "z": 679,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "position": {
          "x": 2962,
          "y": 521.9000091552734
        },
        "size": {
          "height": 85.09999084472656,
          "width": 171.828125
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_LED_XX_PULSE",
            "fontSize": 11
          }
        },
        "id": "2eef3262-3b67-49de-bc63-29cf18648da7",
        "z": 685,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "position": {
          "x": 3418,
          "y": 566.4000091552734
        },
        "size": {
          "height": 196.89999389648438,
          "width": 489
        },
        "type": "Region",
        "attrs": {
          "name": {
            "textWrap": {
              "width": 469
            }
          }
        },
        "id": "3de58034-6ab4-44b1-a5ac-906e22259dd0",
        "z": 688,
        "embeds": [
          "dc386040-5fd5-43e0-8795-47e3964c9ca8",
          "0ea4ed16-1f7b-41b8-abbd-733d1509de08",
          "c2550dd2-650b-482e-9e3e-4563f61a5231",
          "790383ec-a62b-4d78-aa65-fa3c28188d2a",
          "e12e8ca6-66ad-4b2b-acc3-f98abc3f9a3f",
          "f562f179-80e9-4839-af17-33625bb47cd2"
        ],
        "parent": "531fc300-7946-439c-9dae-63f6da3f5471"
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": 3677.0104179382324,
          "y": 328.89998626708984
        },
        "attrs": {
          "label": {
            "fill": "#C5C8C6",
            "refX": "50%",
            "textAnchor": "middle",
            "refY": "50%",
            "textVerticalAnchor": "middle"
          }
        },
        "id": "0da0be80-d021-47bb-9f9d-a7f92d078583",
        "z": 689,
        "parent": "47571621-9437-4156-9a39-57bb7c8993dd"
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": 3677.0104179382324,
          "y": 328.89998626708984
        },
        "attrs": {
          "label": {
            "refX": "50%",
            "textAnchor": "middle",
            "refY": "50%",
            "textVerticalAnchor": "middle"
          }
        },
        "id": "33b8b951-2124-4f02-85e1-d22a90ddcc70",
        "z": 690,
        "parent": "47571621-9437-4156-9a39-57bb7c8993dd"
      },
      {
        "position": {
          "x": 3746,
          "y": 614.4166641235352
        },
        "size": {
          "height": 60,
          "width": 129.625
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_LED_XX_BLINK_ON",
            "fontSize": 11
          }
        },
        "id": "790383ec-a62b-4d78-aa65-fa3c28188d2a",
        "z": 691,
        "parent": "3de58034-6ab4-44b1-a5ac-906e22259dd0"
      },
      {
        "position": {
          "x": 3487.5,
          "y": 614.4166641235352
        },
        "size": {
          "height": 60,
          "width": 143
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_LED_XX_BLINK_OFF",
            "fontSize": 11
          }
        },
        "id": "e12e8ca6-66ad-4b2b-acc3-f98abc3f9a3f",
        "z": 692,
        "parent": "3de58034-6ab4-44b1-a5ac-906e22259dd0"
      },
      {
        "position": {
          "x": 3836,
          "y": 709.3166580200195
        },
        "size": {
          "height": 15,
          "width": 15
        },
        "type": "Entry",
        "entryKind": "Initial",
        "attrs": {},
        "id": "f562f179-80e9-4839-af17-33625bb47cd2",
        "z": 693,
        "embeds": [
          "0d82d579-ed21-45d2-94d3-e6ee5b6dd991"
        ],
        "parent": "3de58034-6ab4-44b1-a5ac-906e22259dd0"
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": 3836,
          "y": 724.3166580200195
        },
        "attrs": {
          "label": {
            "fill": "#C5C8C6",
            "refX": "50%",
            "textAnchor": "middle",
            "refY": "50%",
            "textVerticalAnchor": "middle"
          }
        },
        "id": "0d82d579-ed21-45d2-94d3-e6ee5b6dd991",
        "z": 697,
        "parent": "f562f179-80e9-4839-af17-33625bb47cd2"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "f562f179-80e9-4839-af17-33625bb47cd2"
        },
        "target": {
          "id": "790383ec-a62b-4d78-aa65-fa3c28188d2a",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 97.3037109375,
              "dy": 53.5,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "c2550dd2-650b-482e-9e3e-4563f61a5231",
        "z": 698,
        "parent": "3de58034-6ab4-44b1-a5ac-906e22259dd0"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "e12e8ca6-66ad-4b2b-acc3-f98abc3f9a3f"
        },
        "target": {
          "id": "790383ec-a62b-4d78-aa65-fa3c28188d2a",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 64,
              "dy": 52.5,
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
                "text": "after 1s",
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "0ea4ed16-1f7b-41b8-abbd-733d1509de08",
        "z": 698,
        "parent": "3de58034-6ab4-44b1-a5ac-906e22259dd0",
        "vertices": [
          {
            "x": 3550,
            "y": 723.9166641235352
          }
        ]
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "790383ec-a62b-4d78-aa65-fa3c28188d2a"
        },
        "target": {
          "id": "e12e8ca6-66ad-4b2b-acc3-f98abc3f9a3f",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 62.5,
              "dy": 25.816680908203125,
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
                "text": "after 1s",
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "dc386040-5fd5-43e0-8795-47e3964c9ca8",
        "z": 698,
        "vertices": [
          {
            "x": 3693,
            "y": 587.8999938964844
          }
        ],
        "parent": "3de58034-6ab4-44b1-a5ac-906e22259dd0"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "17e49246-6bac-4e15-a645-847b7811a009"
        },
        "target": {
          "x": 3881,
          "y": 466,
          "id": "531fc300-7946-439c-9dae-63f6da3f5471",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 27,
              "dy": 47.5999755859375,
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
                "text": "EV_LED_XX_BLINK_ON",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.39333177387696716,
              "offset": 19.015966342787465,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "a47daac8-4ff4-4f28-b029-f1c1225da695",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "531fc300-7946-439c-9dae-63f6da3f5471"
        },
        "target": {
          "id": "17e49246-6bac-4e15-a645-847b7811a009",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 75,
              "dy": 61.933349609375,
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
                "text": "EV_LED_XX_STAY_ON",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.4507117408687759,
              "offset": -21.261356458849654,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "5d52c235-51e5-4f7e-9b02-ab2228e3ec10",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "vertices": [
          {
            "x": 3281,
            "y": 697
          }
        ]
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "2eef3262-3b67-49de-bc63-29cf18648da7"
        },
        "target": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 9.5,
              "dy": 29.10003662109375,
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
                "text": "after 1s\n/ cant_puls--",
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "cee5bc99-0fb5-49ec-8f38-32ac431aad9a",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "vertices": [
          {
            "x": 3233,
            "y": 357
          },
          {
            "x": 3300,
            "y": 357
          }
        ]
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "17e49246-6bac-4e15-a645-847b7811a009"
        },
        "target": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 7.5,
              "dy": 34.10003662109375,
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
                "text": "EV_LED_XX_OFF",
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "7efe0e29-ccce-43e9-8e8c-2d8b4af9199a",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "vertices": [
          {
            "x": 3486,
            "y": 471
          }
        ]
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "531fc300-7946-439c-9dae-63f6da3f5471"
        },
        "target": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 24.5,
              "dy": 50.10003662109375,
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
                "text": "EV_LED_XX_BLINK_OFF",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.5212991895259251,
              "offset": 73,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "8deb3c72-7e6f-4a44-a6ff-1321f40c5456",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "47571621-9437-4156-9a39-57bb7c8993dd"
        },
        "target": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 53.510498046875,
              "dy": 13.333358764648438,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "e1b0104b-8d72-42aa-a794-993a37f19381",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96"
        },
        "target": {
          "id": "2eef3262-3b67-49de-bc63-29cf18648da7",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 114,
              "dy": 25.433319091796875,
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
                "text": "EV_LED_XX_PULSE_ON [cant_puls>0]",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.5232009959916475,
              "offset": -8,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "0e80ec9d-8dd4-402b-8cc2-b4344fd26f2d",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f",
        "vertices": [
          {
            "x": 3206,
            "y": 383
          }
        ]
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96"
        },
        "target": {
          "id": "17e49246-6bac-4e15-a645-847b7811a009",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 53,
              "dy": 31.933349609375,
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
                "text": "EV_LED_XX_STAY_ON",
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "7a5a74d7-1408-47c9-bffb-5b40bdb69936",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "821dfaae-9be1-474a-b182-661a55fa5b96"
        },
        "target": {
          "x": 4263,
          "y": 415,
          "id": "531fc300-7946-439c-9dae-63f6da3f5471",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": 417,
              "dy": 2.51666259765625,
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
                "text": "EV_LED_XX_BLINK_ON",
                "fill": "#555555"
              }
            },
            "position": {
              "distance": 0.4020756261732675,
              "offset": -21.948250804184816,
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
          "name": "orthogonal",
          "args": {
            "padding": 8
          }
        },
        "id": "4b1b1f05-76db-4dca-a5f7-2af7920f2567",
        "z": 698,
        "parent": "2e421210-2901-4d7e-8914-3a4d7506d27f"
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
          "moduleName": "SensorSystemActuatorStatechartExport",
          "statemachinePrefix": "sensorSystemActuatorStatechartExport",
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