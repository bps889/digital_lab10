{
  "version": "1.2",
  "package": {
    "name": "<font color=\"red\">PinPosition</font>",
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
          "id": "218eb99b-7e72-435c-9c21-88fa0c98a842",
          "type": "basic.input",
          "data": {
            "name": "SEG",
            "virtual": false,
            "range": "[6:0]",
            "pins": [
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
            "x": 56,
            "y": 136
          }
        },
        {
          "id": "2bee77b0-7bdc-4b90-b626-74acc6bd8b74",
          "type": "basic.output",
          "data": {
            "name": "TOP",
            "virtual": false,
            "range": "[5:0]",
            "pins": [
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
            "x": 904,
            "y": 152
          }
        },
        {
          "id": "fea83a02-4745-4a94-9e16-efe79b5f5bc6",
          "type": "basic.output",
          "data": {
            "name": "BUT",
            "virtual": false,
            "range": "[5:0]",
            "pins": [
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
            "x": 904,
            "y": 384
          }
        },
        {
          "id": "15e158af-5df8-481e-83d1-fc6e92cd8eee",
          "type": "basic.input",
          "data": {
            "name": "SEL",
            "virtual": false,
            "range": "[3:0]",
            "pins": [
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
            "x": 56,
            "y": 408
          }
        },
        {
          "id": "3353a6ec-1194-49f8-b549-061f9203ae83",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "Seg",
                  "range": "[6:0]",
                  "size": 7
                },
                {
                  "name": "Sel",
                  "range": "[3:0]",
                  "size": 4
                }
              ],
              "out": [
                {
                  "name": "Tp",
                  "range": "[5:0]",
                  "size": 6
                },
                {
                  "name": "Bt",
                  "range": "[5:0]",
                  "size": 6
                }
              ]
            },
            "params": [],
            "code": "reg [6:0] rTop, rButton;\n\nassign rTop[5] = sel[3] ;\nassign rTop[4] = seg[6] ;\nassign rTop[3] = seg[1] ;\nassign rTop[2] = sel[2] ;\nassign rTop[1] = sel[1] ;\nassign rTop[0] = seg[5] ;\n\nassign rButton[5] = seg[2] ;\nassign rButton[4] = seg[3] ;\nassign rButton[3] = 1 ;\nassign rButton[2] = seg[4] ;\nassign rButton[1] = seg[0] ;\nassign rButton[0] = sel[0] ;\n\nassign Tp = rTop;\nassign Bt = rButton;\n\n//B6729929\n//Mr.Burin CHinapancharaporn"
          },
          "position": {
            "x": 248,
            "y": 168
          },
          "size": {
            "width": 576,
            "height": 368
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "218eb99b-7e72-435c-9c21-88fa0c98a842",
            "port": "out"
          },
          "target": {
            "block": "3353a6ec-1194-49f8-b549-061f9203ae83",
            "port": "Seg"
          },
          "size": 7
        },
        {
          "source": {
            "block": "15e158af-5df8-481e-83d1-fc6e92cd8eee",
            "port": "out"
          },
          "target": {
            "block": "3353a6ec-1194-49f8-b549-061f9203ae83",
            "port": "Sel"
          },
          "size": 4
        },
        {
          "source": {
            "block": "3353a6ec-1194-49f8-b549-061f9203ae83",
            "port": "Tp"
          },
          "target": {
            "block": "2bee77b0-7bdc-4b90-b626-74acc6bd8b74",
            "port": "in"
          },
          "size": 6
        },
        {
          "source": {
            "block": "3353a6ec-1194-49f8-b549-061f9203ae83",
            "port": "Bt"
          },
          "target": {
            "block": "fea83a02-4745-4a94-9e16-efe79b5f5bc6",
            "port": "in"
          },
          "size": 6
        }
      ]
    }
  },
  "dependencies": {}
}