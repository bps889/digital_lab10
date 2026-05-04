{
  "version": "1.2",
  "package": {
    "name": "<font color=\"red\">Trigger</font>",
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
          "id": "d3dd3fed-452c-4672-b8ea-bceb6249a99f",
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
            "x": 32,
            "y": 304
          }
        },
        {
          "id": "a8e023e3-d05b-4948-9223-05daf2bab936",
          "type": "basic.output",
          "data": {
            "name": "",
            "virtual": false,
            "pins": [
              {
                "index": "0",
                "name": "LEDG",
                "value": "37"
              }
            ]
          },
          "position": {
            "x": 728,
            "y": 304
          }
        },
        {
          "id": "36b84231-55d9-4a90-a1bf-f2e4eb86fbb9",
          "type": "basic.constant",
          "data": {
            "name": "ms",
            "value": "100",
            "local": false
          },
          "position": {
            "x": 392,
            "y": 32
          }
        },
        {
          "id": "ac2b5de8-63ef-42f7-8626-70ffd044b6f6",
          "type": "basic.code",
          "data": {
            "ports": {
              "in": [
                {
                  "name": "clk"
                }
              ],
              "out": [
                {
                  "name": "o"
                }
              ]
            },
            "params": [
              {
                "name": "MS"
              }
            ],
            "code": "\nlocalparam M = 12000*MS;\nlocalparam N = $clog2(M);\n\nwire reset;\nreg [N-1:0] divcounter;\n\nalways @(posedge clk)\n    if (reset)\n        divcounter <= 0;\n    else\n        divcounter <= (divcounter == M-1);\n        \nassign reset = (divcounter == M-1);\nassign o = reset;\n\n//B6729929\n//Mr.Burin Chinapancharaporn"
          },
          "position": {
            "x": 184,
            "y": 160
          },
          "size": {
            "width": 504,
            "height": 344
          }
        }
      ],
      "wires": [
        {
          "source": {
            "block": "36b84231-55d9-4a90-a1bf-f2e4eb86fbb9",
            "port": "constant-out"
          },
          "target": {
            "block": "ac2b5de8-63ef-42f7-8626-70ffd044b6f6",
            "port": "MS"
          }
        },
        {
          "source": {
            "block": "d3dd3fed-452c-4672-b8ea-bceb6249a99f",
            "port": "out"
          },
          "target": {
            "block": "ac2b5de8-63ef-42f7-8626-70ffd044b6f6",
            "port": "clk"
          }
        },
        {
          "source": {
            "block": "ac2b5de8-63ef-42f7-8626-70ffd044b6f6",
            "port": "o"
          },
          "target": {
            "block": "a8e023e3-d05b-4948-9223-05daf2bab936",
            "port": "in"
          }
        }
      ]
    }
  },
  "dependencies": {}
}