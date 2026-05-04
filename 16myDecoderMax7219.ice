{
  "version": "1.2",
  "package": {
    "name": "<font color=\"red\">Dec.M7219</font>",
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
          "id": "78899b3d-5167-4aa0-a845-af2292c3f9ce",
          "type": "basic.input",
          "data": {
            "name": "DI",
            "virtual": false,
            "range": "[15:0]",
            "pins": [
              {
                "index": "15",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "14",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "13",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "12",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "11",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "10",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "9",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "8",
                "name": "NULL",
                "value": "NULL"
              },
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
            "x": -16,
            "y": 112
          }
        },
        {
          "id": "116702bf-fc73-4a0e-a9d4-85101f8881ea",
          "type": "basic.output",
          "data": {
            "name": "DO",
            "virtual": false,
            "range": "[15:0]",
            "pins": [
              {
                "index": "15",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "14",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "13",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "12",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "11",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "10",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "9",
                "name": "NULL",
                "value": "NULL"
              },
              {
                "index": "8",
                "name": "NULL",
                "value": "NULL"
              },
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
            "x": 648,
            "y": 112
          }
        },
        {
          "id": "374bc3d0-83af-4cdf-a34d-c314035afe99",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "DI",
                  "range": "[15:0]",
                  "size": 16
                }
              ],
              "out": [
                {
                  "name": "DO",
                  "range": "[15:0]",
                  "size": 16
                }
              ]
            },
            "params": [],
            "code": "reg [7:0] HDi, LDi;\r\n\r\nalways @(DI) begin\r\n    HDi = DI[15:8];\r\n    LDi = DI[7:0];\r\n    LDi = ( HDi > 8 ) ? LDi :\r\n          (LDi == 8'h00) ? 7'h7E :\r\n          (LDi == 8'h01) ? 7'h30 :\r\n          (LDi == 8'h02) ? 7'h6D :\r\n          (LDi == 8'h03) ? 7'h79 :\r\n          (LDi == 8'h04) ? 7'h33 :\r\n          (LDi == 8'h05) ? 7'h5B :\r\n          (LDi == 8'h06) ? 7'h5F :\r\n          (LDi == 8'h07) ? 7'h70 :\r\n          (LDi == 8'h08) ? 7'h7F :\r\n          (LDi == 8'h09) ? 7'h7B :\r\n          (LDi == 8'h0a) ? 7'h77 :\r\n          (LDi == 8'h0b) ? 7'h1F :\r\n          (LDi == 8'h0c) ? 7'h4E :\r\n          (LDi == 8'h0d) ? 7'h3D :\r\n          (LDi == 8'h0e) ? 7'h4F :\r\n          (LDi == 8'h0f) ? 7'h47 : 7'h00;\r\nend\r\nassign DO = (HDi << 8) | LDi;\r\n\r\n//B6729929\r\n//Mr.Burin Chinapancharaporn"
          },
          "position": {
            "x": 152,
            "y": 152
          },
          "size": {
            "width": 416,
            "height": 464
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "78899b3d-5167-4aa0-a845-af2292c3f9ce",
            "port": "out"
          },
          "target": {
            "block": "374bc3d0-83af-4cdf-a34d-c314035afe99",
            "port": "DI"
          },
          "size": 16
        },
        {
          "source": {
            "block": "374bc3d0-83af-4cdf-a34d-c314035afe99",
            "port": "DO"
          },
          "target": {
            "block": "116702bf-fc73-4a0e-a9d4-85101f8881ea",
            "port": "in"
          },
          "size": 16
        }
      ]
    }
  },
  "dependencies": {}
}