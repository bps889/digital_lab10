{
  "version": "1.2",
  "package": {
    "name": "",
    "version": "",
    "description": "",
    "author": "",
    "image": ""
  },
  "design": {
    "board": "iCEBreaker",
    "graph": {
      "blocks": [
        {
          "id": "5c823023-ae57-4648-8fc8-3fab6d5f6f94",
          "type": "basic.output",
          "data": {
            "name": "",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "P1_B1",
                "value": "43"
              }
            ]
          },
          "position": {
            "x": 888,
            "y": 144
          }
        },
        {
          "id": "e36bbdba-bb52-4412-b188-d6c44b3fc1e1",
          "type": "basic.output",
          "data": {
            "name": "",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "P1_B2",
                "value": "38"
              }
            ]
          },
          "position": {
            "x": 888,
            "y": 264
          }
        },
        {
          "id": "2bc66c88-5d6a-4531-bc1a-4200cbd6ec1d",
          "type": "basic.input",
          "data": {
            "name": "",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "P1_B3",
                "value": "34"
              }
            ],
            "clock": false
          },
          "position": {
            "x": -40,
            "y": 456
          }
        },
        {
          "id": "3f98b655-63a4-4257-a6ca-36ab4ea0c5c1",
          "type": "basic.output",
          "data": {
            "name": "SERIAL",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "TX",
                "value": "9"
              }
            ]
          },
          "position": {
            "x": 1296,
            "y": 544
          }
        },
        {
          "id": "c56461bc-903b-42fd-9da1-e96f979163d0",
          "type": "basic.input",
          "data": {
            "name": "",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "CLK",
                "value": "35"
              }
            ],
            "clock": false
          },
          "position": {
            "x": -40,
            "y": 600
          }
        },
        {
          "id": "8406be86-a4bf-4f38-8ec0-acd265702cd3",
          "type": "basic.constant",
          "data": {
            "name": "",
            "value": "115200",
            "local": false
          },
          "position": {
            "x": 1128,
            "y": 464
          }
        },
        {
          "id": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "Clk_i"
                },
                {
                  "name": "Data_i"
                }
              ],
              "out": [
                {
                  "name": "Clk_o"
                },
                {
                  "name": "ShiftLoad"
                },
                {
                  "name": "Data",
                  "range": "[7:0]",
                  "size": 8
                },
                {
                  "name": "newData"
                }
              ]
            },
            "params": [],
            "code": "\nreg [7:0] Clk_Counter;\nreg [7:0] rP_Data, rOldData, rNewData;\nreg rShiftLoad, rUpdateDate, rClkOut;\n\nalways @(posedge Clk_i) begin\n    Clk_Counter = (Clk_Counter>=22)? 0 : Clk_Counter+1;\n    case(Clk_Counter)\n        0 : rShiftLoad <= 0;\n        1 : rShiftLoad <= 1;\n        2,4,6,8,10,12,14,16: rClkOut = 0;\n        3,5,7,9,11,13,15,17: begin\n            rClkOut = 1;\n            rNewData = ( rNewData<<1 ) + Data_i;\n            end\n        18: rP_Data = rNewData;\n        19: rUpdateData = (rNewData==rOldData) ? 0 : 1;\n        20: rOldData = rNewData;\n        21: rUpdateData = 0;\n        endcase\n    end\n\nassign  Data        = rP_Data;\nassign  Clk_o       = rClkOut;\nassign  newData     = rUpdateData;\nassign  rShiftLoad  = rShiftLoad;\n\n//B6729929\n//Mr.Burin Chinapancharaporn"
          },
          "position": {
            "x": 152,
            "y": 112
          },
          "size": {
            "width": 624,
            "height": 496
          }
        },
        {
          "id": "46e8d6c9-ecb3-46fb-9100-32b233d06b3d",
          "type": "c6459cf10c1547cd019a1270349def563247dd01",
          "position": {
            "x": 1128,
            "y": 560
          },
          "size": {
            "width": 96,
            "height": 96
          }
        },
        {
          "id": "4ebe12a8-89e3-4b5e-8897-008a7eedaac4",
          "type": "282e4f154439f4030f95ef8d9d37001f592fcde2",
          "position": {
            "x": 896,
            "y": 584
          },
          "size": {
            "width": 96,
            "height": 96
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "8406be86-a4bf-4f38-8ec0-acd265702cd3",
            "port": "constant-out"
          },
          "target": {
            "block": "46e8d6c9-ecb3-46fb-9100-32b233d06b3d",
            "port": "671d0b4d-317d-4aef-8422-8b9a400211a4"
          }
        },
        {
          "source": {
            "block": "46e8d6c9-ecb3-46fb-9100-32b233d06b3d",
            "port": "09701eaa-8d79-487f-b003-267e04095bb1"
          },
          "target": {
            "block": "3f98b655-63a4-4257-a6ca-36ab4ea0c5c1",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "c56461bc-903b-42fd-9da1-e96f979163d0",
            "port": "out"
          },
          "target": {
            "block": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
            "port": "Clk_i"
          }
        },
        {
          "source": {
            "block": "2bc66c88-5d6a-4531-bc1a-4200cbd6ec1d",
            "port": "out"
          },
          "target": {
            "block": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
            "port": "Data_i"
          }
        },
        {
          "source": {
            "block": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
            "port": "Clk_o"
          },
          "target": {
            "block": "5c823023-ae57-4648-8fc8-3fab6d5f6f94",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
            "port": "ShiftLoad"
          },
          "target": {
            "block": "e36bbdba-bb52-4412-b188-d6c44b3fc1e1",
            "port": "in"
          }
        },
        {
          "source": {
            "block": "4ebe12a8-89e3-4b5e-8897-008a7eedaac4",
            "port": "c8b08a26-a432-47f4-b73a-53270c24ae04"
          },
          "target": {
            "block": "46e8d6c9-ecb3-46fb-9100-32b233d06b3d",
            "port": "27183891-b385-412b-bc55-21df1dd0280e"
          },
          "size": 8
        },
        {
          "source": {
            "block": "4ebe12a8-89e3-4b5e-8897-008a7eedaac4",
            "port": "811baf10-aa3b-4438-a5d6-69d355034bae"
          },
          "target": {
            "block": "46e8d6c9-ecb3-46fb-9100-32b233d06b3d",
            "port": "6bb28a95-e6e4-4044-9c22-c4404693b6b1"
          }
        },
        {
          "source": {
            "block": "c56461bc-903b-42fd-9da1-e96f979163d0",
            "port": "out"
          },
          "target": {
            "block": "4ebe12a8-89e3-4b5e-8897-008a7eedaac4",
            "port": "f8db6d80-2abe-4440-9795-dbc15626e061"
          }
        },
        {
          "source": {
            "block": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
            "port": "newData"
          },
          "target": {
            "block": "4ebe12a8-89e3-4b5e-8897-008a7eedaac4",
            "port": "515289ab-7356-4705-9ce9-c3c2c92fe1b7"
          },
          "vertices": [
            {
              "x": 800,
              "y": 624
            }
          ]
        },
        {
          "source": {
            "block": "b70fe0d1-4c11-4403-9b3f-fff7fdd97f9d",
            "port": "Data"
          },
          "target": {
            "block": "4ebe12a8-89e3-4b5e-8897-008a7eedaac4",
            "port": "142e8ffc-9322-46f2-96bc-b6199e2b4a18"
          },
          "size": 8
        }
      ]
    }
  },
  "dependencies": {
    "c6459cf10c1547cd019a1270349def563247dd01": {
      "package": {
        "name": "Serial-tx",
        "version": "0.2",
        "description": "Transmisor serie",
        "author": "Juan Gonzalez-Gómez (Obijuan)",
        "image": "%3Csvg%20xmlns=%22http://www.w3.org/2000/svg%22%20height=%22223.269%22%20width=%22293.137%22%20viewBox=%220%200%20274.81662%20209.31615%22%3E%3Cg%20transform=%22translate(347.142%20-102.544)%20scale(1.04907)%22%20stroke=%22#000%22%3E%3Cpath%20d=%22M-170.798%20177.526l.315%2036.011%2040.397-37.263v-33.51z%22%20fill=%22#fff%22%20stroke-width=%223.541%22%20stroke-linecap=%22round%22%20stroke-linejoin=%22round%22/%3E%3Cpath%20d=%22M-308.584%20177.892l53.235-35.7%20124.635.628-39.456%2035.7%22%20fill=%22#fff%22%20stroke-width=%223.541%22%20stroke-linecap=%22round%22%20stroke-linejoin=%22round%22/%3E%3Crect%20ry=%223.509%22%20height=%2236.325%22%20width=%22139.039%22%20y=%22178.153%22%20x=%22-308.895%22%20fill=%22#fff%22%20stroke-width=%223.541%22%20stroke-linecap=%22square%22/%3E%3Cg%20transform=%22matrix(1.88858%200%200%201.88858%20-312.436%20138.651)%22%20stroke-width=%22.938%22%20stroke-linecap=%22square%22%3E%3Ccircle%20cy=%2230.367%22%20cx=%2211.326%22%20r=%223.15%22%20fill=%22red%22/%3E%3Ccircle%20cy=%2230.367%22%20cx=%2220.611%22%20r=%223.15%22%20fill=%22#faa%22/%3E%3Ccircle%20cy=%2230.367%22%20cx=%2262.82%22%20r=%223.15%22%20fill=%22green%22/%3E%3Ccircle%20cy=%2230.367%22%20cx=%2230.554%22%20r=%223.15%22%20fill=%22red%22/%3E%3C/g%3E%3C/g%3E%3Ctext%20y=%2228.295%22%20x=%2270.801%22%20style=%22line-height:0%25%22%20font-weight=%22400%22%20font-size=%2265.172%22%20letter-spacing=%220%22%20word-spacing=%220%22%20transform=%22scale(.99853%201.00147)%22%20font-family=%22sans-serif%22%20fill=%22#00f%22%20stroke-width=%221.209%22%3E%3Ctspan%20style=%22-inkscape-font-specification:'sans-serif%20Bold'%22%20y=%2228.295%22%20x=%2270.801%22%20font-weight=%22700%22%20font-size=%2237.241%22%3ESerial%3C/tspan%3E%3C/text%3E%3Cg%20transform=%22translate(-49.71%20-39.925)%20scale(2.8106)%22%20stroke=%22green%22%20stroke-linecap=%22round%22%3E%3Ccircle%20r=%2214.559%22%20cy=%2273.815%22%20cx=%22100.602%22%20fill=%22#ececec%22%20stroke-width=%22.608%22%20stroke-linejoin=%22round%22/%3E%3Cpath%20d=%22M106.978%2082.142h-3.353V63.316H97.54v18.678h-3.652%22%20fill=%22none%22%20stroke-width=%221.521%22/%3E%3C/g%3E%3Cg%20transform=%22translate(-240.978%20-39.925)%20scale(2.8106)%22%20stroke=%22green%22%20stroke-linecap=%22round%22%3E%3Ccircle%20r=%2214.559%22%20cy=%2273.815%22%20cx=%22100.602%22%20fill=%22#ececec%22%20stroke-width=%22.608%22%20stroke-linejoin=%22round%22/%3E%3Cpath%20d=%22M106.978%2082.142h-3.353V63.316H97.54v18.678h-3.652%22%20fill=%22none%22%20stroke-width=%221.521%22/%3E%3C/g%3E%3Ccircle%20cx=%22233.043%22%20cy=%2281.071%22%20r=%2240.92%22%20fill=%22#ececec%22%20stroke=%22green%22%20stroke-width=%221.71%22%20stroke-linecap=%22round%22%20stroke-linejoin=%22round%22/%3E%3Cpath%20d=%22M261.766%2092.931h-4.696V67.437h-48.103v25.295h-5.116%22%20fill=%22none%22%20stroke=%22green%22%20stroke-width=%224.275%22%20stroke-linecap=%22round%22/%3E%3Ctext%20y=%22165.6%22%20x=%22108.068%22%20style=%22line-height:0%25%22%20font-weight=%22400%22%20font-size=%2265.172%22%20letter-spacing=%220%22%20word-spacing=%220%22%20transform=%22scale(.99853%201.00147)%22%20font-family=%22sans-serif%22%20fill=%22#00f%22%20stroke-width=%221.209%22%3E%3Ctspan%20style=%22-inkscape-font-specification:'sans-serif%20Bold'%22%20y=%22165.6%22%20x=%22108.068%22%20font-weight=%22700%22%20font-size=%2237.241%22%3ETX%3C/tspan%3E%3C/text%3E%3C/svg%3E"
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "09701eaa-8d79-487f-b003-267e04095bb1",
              "type": "basic.output",
              "data": {
                "name": "TX"
              },
              "position": {
                "x": 960,
                "y": 120
              }
            },
            {
              "id": "4c296e24-7312-407a-8fb0-f3a6d4feb3ab",
              "type": "basic.input",
              "data": {
                "name": "",
                "clock": true
              },
              "position": {
                "x": -16,
                "y": 120
              }
            },
            {
              "id": "27183891-b385-412b-bc55-21df1dd0280e",
              "type": "basic.input",
              "data": {
                "name": "",
                "range": "[7:0]",
                "clock": false,
                "size": 8
              },
              "position": {
                "x": -16,
                "y": 272
              }
            },
            {
              "id": "75d4695e-f445-4762-9ae9-c9bf0e51974f",
              "type": "basic.output",
              "data": {
                "name": "busy"
              },
              "position": {
                "x": 960,
                "y": 272
              }
            },
            {
              "id": "6bb28a95-e6e4-4044-9c22-c4404693b6b1",
              "type": "basic.input",
              "data": {
                "name": "txmit",
                "clock": false
              },
              "position": {
                "x": 0,
                "y": 424
              }
            },
            {
              "id": "42306dfc-8702-4c9a-98d6-56b4c86fff21",
              "type": "basic.output",
              "data": {
                "name": "done"
              },
              "position": {
                "x": 960,
                "y": 424
              }
            },
            {
              "id": "671d0b4d-317d-4aef-8422-8b9a400211a4",
              "type": "basic.constant",
              "data": {
                "name": "",
                "value": "115200",
                "local": false
              },
              "position": {
                "x": 480,
                "y": -72
              }
            },
            {
              "id": "3238443f-338d-4796-b54a-c463c5f191aa",
              "type": "basic.code",
              "data": {
                "code": "//-- Constantes para obtener las velocidades estándares\n`define B115200 104 \n`define B57600  208\n`define B38400  313\n`define B19200  625\n`define B9600   1250\n`define B4800   2500\n`define B2400   5000\n`define B1200   10000\n`define B600    20000\n`define B300    40000\n\n//-- Constante para calcular los baudios\nlocalparam BAUDRATE = (BAUD==115200) ? `B115200 : //-- OK\n                      (BAUD==57600)  ? `B57600  : //-- OK\n                      (BAUD==38400)  ? `B38400  : //-- Ok\n                      (BAUD==19200)  ? `B19200  : //-- OK\n                      (BAUD==9600)   ? `B9600   : //-- OK\n                      (BAUD==4800)   ? `B4800   : //-- OK \n                      (BAUD==2400)   ? `B2400   : //-- OK\n                      (BAUD==1200)   ? `B1200   : //-- OK\n                      (BAUD==600)    ? `B600    : //-- OK\n                      (BAUD==300)    ? `B300    : //-- OK\n                      `B115200 ;  //-- Por defecto 115200 baudios\n\n\n//---- GENERADOR DE BAUDIOS\n\n//-- Calcular el numero dde bits para almacenar el divisor\nlocalparam N = $clog2(BAUDRATE);\n\n//-- Contador para implementar el divisor\n//-- Es un contador modulo BAUDRATE\nreg [N-1:0] divcounter = 0;\n\n//-- Cable de reset para el contador\n//-- Comparador que resetea el contador cuando se alcanza el tope\n//-- o cuando el estado del biestable es 0 (apagado)\nwire reset = ov_gen | (state == 0);\n\n//-- Contador con reset\nalways @(posedge clk)\n  if (reset)\n    divcounter <= 0;\n  else\n    divcounter <= divcounter + 1;\n\n//-- Hemos llegado al final\nwire ov_gen = (divcounter == BAUDRATE-1);\n\n\n\n//-- REGISTRO DESPLAZAMIENTO\n\n//-- Salida serie. Inicialmete a 1 (reposo) \nreg TX = 1;\n\n//-- Registro de desplazamiento de 9 bits\n//-- Inicializado todo a 1s\nreg [8:0] q = 9'h1FF;\n\n//-- La entrada de shift es la salida del generador de baudios\nwire shift = ov_gen;\n\nalways @(posedge clk)\n  if (txmit_tic)\n  //-- Carga del registro\n    q <= {data, 1'b0};\n    \n  else if (shift)\n    //-- Desplazamiento. Rellenar con 1 (bit de stop)\n    q <= {1'b1, q[8:1]};\n    \n//-- Sacar el bit de menor peso por serial-out    \nwire so;\nassign so = q[0];\n\n//-- La salida tx la registramos\nalways @(posedge clk)\n  TX <= so;\n  \n//-- La señal de entrada txmit se pasa por un \n//-- detector de flancos de subida para generar un tic\nreg q_re = 0;\nwire txmit_tic;\n\nalways @(posedge clk)\n  q_re <= txmit;\n  \nassign txmit_tic = (~q_re & txmit);  \n\n\n\n//-- Estado de transmisor\n//-- 0: Parado\n//-- 1: Ocupado (transmitiendo)\nreg state = 0;\n  \nalways @(posedge clk)\n  //-- Empieza la transmision: ocupado\n  if (txmit)\n    state <= 1'b1;\n    \n  //-- Acaba la transmision: libre    \n  else if (ov)\n    state <= 1'b0;\n\n//-- Contador de bits enviados\nreg [3:0] bits = 0;\nalways @(posedge clk)\n  //-- Si la cuenta ha terminado... volver a 0\n  if (ov)\n    bits <= 2'b00;\n  else\n    if (shift)\n      bits <= bits + 1;\n\n//-- Comprobar si se ha transmitido el último bit (overflow)\n//-- 1 bit de start + 8 bits de datos + 1 bit de stop\nwire ov = (bits == 10);\n\n//-- La señal de ocupado es el estado del transmisor\nassign busy = state;\n\n//-- La señal de done es la de overflow pero retrasada un\n//-- periodo de reloj del sistema y que el biestable \n//-- llegue al estado de parado antes de que se \n//-- empiece otra transmision\n\nreg done=0;\n\nalways @(posedge clk)\n  done <= ov;\n",
                "params": [
                  {
                    "name": "BAUD"
                  }
                ],
                "ports": {
                  "in": [
                    {
                      "name": "clk"
                    },
                    {
                      "name": "data",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "txmit"
                    }
                  ],
                  "out": [
                    {
                      "name": "TX"
                    },
                    {
                      "name": "busy"
                    },
                    {
                      "name": "done"
                    }
                  ]
                }
              },
              "position": {
                "x": 248,
                "y": 72
              },
              "size": {
                "width": 560,
                "height": 456
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "TX"
              },
              "target": {
                "block": "09701eaa-8d79-487f-b003-267e04095bb1",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "671d0b4d-317d-4aef-8422-8b9a400211a4",
                "port": "constant-out"
              },
              "target": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "BAUD"
              }
            },
            {
              "source": {
                "block": "4c296e24-7312-407a-8fb0-f3a6d4feb3ab",
                "port": "out"
              },
              "target": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "clk"
              }
            },
            {
              "source": {
                "block": "27183891-b385-412b-bc55-21df1dd0280e",
                "port": "out"
              },
              "target": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "data"
              },
              "size": 8
            },
            {
              "source": {
                "block": "6bb28a95-e6e4-4044-9c22-c4404693b6b1",
                "port": "out"
              },
              "target": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "txmit"
              }
            },
            {
              "source": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "busy"
              },
              "target": {
                "block": "75d4695e-f445-4762-9ae9-c9bf0e51974f",
                "port": "in"
              }
            },
            {
              "source": {
                "block": "3238443f-338d-4796-b54a-c463c5f191aa",
                "port": "done"
              },
              "target": {
                "block": "42306dfc-8702-4c9a-98d6-56b4c86fff21",
                "port": "in"
              }
            }
          ]
        }
      }
    },
    "282e4f154439f4030f95ef8d9d37001f592fcde2": {
      "package": {
        "name": "<font color=\"red\">8Bit_Tx</font>",
        "version": "",
        "description": "",
        "author": "",
        "image": ""
      },
      "design": {
        "graph": {
          "blocks": [
            {
              "id": "142e8ffc-9322-46f2-96bc-b6199e2b4a18",
              "type": "basic.input",
              "data": {
                "name": "DI",
                "range": "[7:0]",
                "clock": false,
                "size": 8
              },
              "position": {
                "x": 80,
                "y": -24
              }
            },
            {
              "id": "c8b08a26-a432-47f4-b73a-53270c24ae04",
              "type": "basic.output",
              "data": {
                "name": "DO",
                "range": "[7:0]",
                "size": 8
              },
              "position": {
                "x": 1016,
                "y": 24
              }
            },
            {
              "id": "f8db6d80-2abe-4440-9795-dbc15626e061",
              "type": "basic.input",
              "data": {
                "name": "CLK_I",
                "clock": false
              },
              "position": {
                "x": 80,
                "y": 280
              }
            },
            {
              "id": "811baf10-aa3b-4438-a5d6-69d355034bae",
              "type": "basic.output",
              "data": {
                "name": "TX_CTRL"
              },
              "position": {
                "x": 1016,
                "y": 424
              }
            },
            {
              "id": "515289ab-7356-4705-9ce9-c3c2c92fe1b7",
              "type": "basic.input",
              "data": {
                "name": "TX_CTRL",
                "clock": false
              },
              "position": {
                "x": 72,
                "y": 472
              }
            },
            {
              "id": "3ba007bb-e5bd-4016-bde9-f8b31a14adf5",
              "type": "basic.code",
              "data": {
                "ports": {
                  "in": [
                    {
                      "name": "D",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "Clk_i"
                    },
                    {
                      "name": "tx_ctrl_i"
                    }
                  ],
                  "out": [
                    {
                      "name": "aDO",
                      "range": "[7:0]",
                      "size": 8
                    },
                    {
                      "name": "tx_ctrl_o"
                    }
                  ]
                },
                "params": [],
                "code": "\nreg [15:0] Clk_TxDelay;\nreg [7:0] CLk_Counter;\nreg [7:0] rASCIOut;\nreg rOnSendData,rTxOut;\n\nalways @(posedge Clk_i ) begin\n    if(tx_ctrl_i==1) rOnSendData = 1;\n    Clk_TxDelay = (Clk_TxDelay>=10000) ? 0 : Clk_TxDelay+1;\n    if(tx_ctrl_i==0 & rOnSendData == 1) begin\n        Clk_Counter = (Clk_Counter>=30) ? 0 : Clk_Counter+1;\n        case(Clk_Counter)\n            0   : rASCIIOut = 8'h0a;\n            3   : rASCIIOut = 8'h0d;\n            6   : rASCIIOut = 8'h30 + DI[7];\n            9   : rASCIIOut = 8'h30 + DI[6];\n            12   : rASCIIOut = 8'h30 + DI[5];\n            15   : rASCIIOut = 8'h30 + DI[4];\n            18   : rASCIIOut = 8'h30 + DI[3];\n            21   : rASCIIOut = 8'h30 + DI[2];\n            24   : rASCIIOut = 8'h30 + DI[1];\n            27   : rASCIIOut = 8'h30 + DI[0];\n            1,4,7,10,13,16,19,22,25,28: rTxOut = 1;\n            2,5,8,11,14,17,20,23,26,29: rTxOut = 0;\n            30 : rOnSendData = 0;\n            endcase\n        end\n    end\n\nassign aDo = rASCIIOut;\nassign tx_ctrl_o = rTxOut;\n\n//B6729929\n//Mr.Burin Chinapancharaporn"
              },
              "position": {
                "x": 248,
                "y": 24
              },
              "size": {
                "width": 672,
                "height": 576
              }
            }
          ],
          "wires": [
            {
              "source": {
                "block": "142e8ffc-9322-46f2-96bc-b6199e2b4a18",
                "port": "out"
              },
              "target": {
                "block": "3ba007bb-e5bd-4016-bde9-f8b31a14adf5",
                "port": "D"
              },
              "size": 8
            },
            {
              "source": {
                "block": "f8db6d80-2abe-4440-9795-dbc15626e061",
                "port": "out"
              },
              "target": {
                "block": "3ba007bb-e5bd-4016-bde9-f8b31a14adf5",
                "port": "Clk_i"
              }
            },
            {
              "source": {
                "block": "515289ab-7356-4705-9ce9-c3c2c92fe1b7",
                "port": "out"
              },
              "target": {
                "block": "3ba007bb-e5bd-4016-bde9-f8b31a14adf5",
                "port": "tx_ctrl_i"
              }
            },
            {
              "source": {
                "block": "3ba007bb-e5bd-4016-bde9-f8b31a14adf5",
                "port": "aDO"
              },
              "target": {
                "block": "c8b08a26-a432-47f4-b73a-53270c24ae04",
                "port": "in"
              },
              "size": 8
            },
            {
              "source": {
                "block": "3ba007bb-e5bd-4016-bde9-f8b31a14adf5",
                "port": "tx_ctrl_o"
              },
              "target": {
                "block": "811baf10-aa3b-4438-a5d6-69d355034bae",
                "port": "in"
              }
            }
          ]
        }
      }
    }
  }
}