{
  "version": "1.2",
  "package": {
    "name": "<font color=\"red\">8Bit_Tx</font>",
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
          "id": "142e8ffc-9322-46f2-96bc-b6199e2b4a18",
          "type": "basic.input",
          "data": {
            "name": "DI",
            "virtual": false,
            "range": "[7:0]",
            "pins": [
              {
                "index": "7",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "6",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "5",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "4",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ],
            "clock": false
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
            "virtual": false,
            "range": "[7:0]",
            "pins": [
              {
                "index": "7",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "6",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "5",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "4",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "3",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "2",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "1",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ]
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
            "x": 80,
            "y": 280
          }
        },
        {
          "id": "811baf10-aa3b-4438-a5d6-69d355034bae",
          "type": "basic.output",
          "data": {
            "name": "TX_CTRL",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "NULL",
                "value": "NULL"
              }
            ]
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
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "BTN1",
                "value": "20"
              }
            ],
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
  },
  "dependencies": {}
}