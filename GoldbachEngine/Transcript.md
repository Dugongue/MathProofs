# Verification transcript

~~~json
{
  "universal": {
    "rating": "unresolved",
    "attempt_cost": 0
  },
  "tail": {
    "task": {
      "kind": "tail_cover",
      "d": 8,
      "alpha": "7/10",
      "overhead": 289,
      "start": 724,
      "through": 524288
    },
    "implication": {
      "answer": true,
      "conditional": true,
      "first_shell": 724,
      "slope": "2/5",
      "valid_from": 724,
      "needed_through": 524178
    },
    "estimate": "unproved"
  },
  "finite": {
    "through": 524288,
    "four": true,
    "covered": true,
    "windows": [
      {
        "e": 3,
        "answer": true,
        "lower": 1,
        "at": 6,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          1,
          2,
          6
        ]
      },
      {
        "e": 4,
        "answer": false,
        "lower": 0,
        "at": 14,
        "empty": 0,
        "below": 1,
        "gaps": [
          14,
          16
        ],
        "least_rate": [
          0,
          1,
          16
        ]
      },
      {
        "e": 5,
        "answer": true,
        "lower": 2,
        "at": 20,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          2,
          4,
          20
        ]
      },
      {
        "e": 6,
        "answer": false,
        "lower": 0,
        "at": 62,
        "empty": 0,
        "below": 0,
        "gaps": [
          62,
          64
        ],
        "least_rate": [
          1,
          4,
          62
        ]
      },
      {
        "e": 7,
        "answer": true,
        "lower": 1,
        "at": 124,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          2,
          8,
          124
        ]
      },
      {
        "e": 8,
        "answer": true,
        "lower": 1,
        "at": 242,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          2,
          15,
          242
        ]
      },
      {
        "e": 9,
        "answer": true,
        "lower": 3,
        "at": 292,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          7,
          45,
          398
        ]
      },
      {
        "e": 10,
        "answer": true,
        "lower": 5,
        "at": 992,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          10,
          67,
          866
        ]
      },
      {
        "e": 11,
        "answer": true,
        "lower": 8,
        "at": 1994,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          15,
          71,
          1052
        ]
      },
      {
        "e": 12,
        "answer": true,
        "lower": 13,
        "at": 4058,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          17,
          67,
          4072
        ]
      },
      {
        "e": 13,
        "answer": true,
        "lower": 30,
        "at": 8116,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          52,
          194,
          7058
        ]
      },
      {
        "e": 14,
        "answer": true,
        "lower": 50,
        "at": 16274,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          62,
          255,
          15898
        ]
      },
      {
        "e": 15,
        "answer": true,
        "lower": 96,
        "at": 32498,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          130,
          488,
          17008
        ]
      },
      {
        "e": 16,
        "answer": true,
        "lower": 167,
        "at": 65074,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          265,
          879,
          57544
        ]
      },
      {
        "e": 17,
        "answer": true,
        "lower": 296,
        "at": 129968,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          359,
          1203,
          128042
        ]
      },
      {
        "e": 18,
        "answer": true,
        "lower": 546,
        "at": 261722,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          797,
          2507,
          143266
        ]
      },
      {
        "e": 19,
        "answer": true,
        "lower": 1003,
        "at": 523244,
        "empty": 0,
        "below": 0,
        "gaps": [],
        "least_rate": [
          1313,
          3921,
          499654
        ]
      }
    ],
    "lifts": [
      {
        "task": {
          "kind": "digit_transfer",
          "t": 7,
          "base": 2,
          "depth": 2
        },
        "result": {
          "answer": true,
          "modulus": 3,
          "s": 28,
          "p": 3,
          "child_partner": 53,
          "parent_partner": 11
        }
      },
      {
        "task": {
          "kind": "digit_transfer",
          "t": 8,
          "base": 2,
          "depth": 1
        },
        "result": {
          "answer": true,
          "modulus": 3,
          "s": 17,
          "p": 3,
          "child_partner": 31,
          "parent_partner": 13
        }
      },
      {
        "task": {
          "kind": "digit_transfer",
          "t": 31,
          "base": 2,
          "depth": 6
        },
        "result": {
          "answer": true,
          "modulus": 105,
          "s": 2026,
          "p": 3,
          "child_partner": 4049,
          "parent_partner": 59
        }
      },
      {
        "task": {
          "kind": "digit_transfer",
          "t": 32,
          "base": 2,
          "depth": 7
        },
        "result": {
          "answer": true,
          "modulus": 105,
          "s": 4127,
          "p": 11,
          "child_partner": 8243,
          "parent_partner": 53
        }
      }
    ]
  },
  "parity": {
    "task": {
      "kind": "parity_budget",
      "a": ".17",
      "b": ".382",
      "period": 3,
      "threshold": ".1263"
    },
    "model": {
      "answer": true,
      "floor": "23045296021561194183069260761893974227970151207708343201696392038100608428462871246883917886271837823988399164992/8685925271419598027479168143757917028843554336998468281837471429820463943161090725197936990298330783843994140625",
      "signs": [
        1,
        1,
        -1
      ],
      "worst": "195218309030523916517290718069685916022033216332985870403494909924714120760878659222026243469372275285422801971435546875/1546543636550691248109186123050479098884353873457534955587967742575576549342968555556643269216984231560093417141161689088",
      "rows": [
        [
          1,
          2,
          "35782755587281557327/256000000000000000000",
          "35782755587281557327/256000000000000000000"
        ],
        [
          3,
          0,
          "37465128503617862147/192000000000000000000",
          "37465128503617862147/192000000000000000000"
        ],
        [
          0,
          2,
          "118000/59019",
          "118000/59019"
        ],
        [
          1,
          1,
          "17920/1411",
          "3657121776652390203283826495678899175847218453333799358224448785423938896474400739544778169407770015791595012234022395756349/11467442412151705307871184099053475577819416909518822919687025541080060975218657404184341430664062500000000000000000000000000"
        ],
        [
          2,
          1,
          "38642/9537",
          "0"
        ],
        [
          3,
          1,
          "69984/1203685",
          "0"
        ],
        [
          4,
          0,
          "819200/2166633",
          "0"
        ],
        [
          5,
          0,
          "28125/10690688",
          "0"
        ]
      ],
      "exact_detector": false
    }
  },
  "margin": {
    "answer": true,
    "S_lower": "4867964335536267/1000000000000000",
    "T_upper": "78501705063165957/10000000000000000",
    "J_upper": "2593877029151177/10000000000000000",
    "margin": "25284910543894677469/1000000000000000000000",
    "signed_threshold": "25284910543894677469/500000000000000000000"
  },
  "combined": {
    "conditional": true,
    "switched_floor": "18857581647559383/20000000000000000",
    "corrected_floor": "25284910543894677469/500000000000000000000",
    "population": "7521152106804353/2500000000000000",
    "triple_volume": "257208780776316120569/3072000000000000000000",
    "rate": "44240681919868701686229707/462099585442059448320000000"
  },
  "remaining": "Uniform arithmetic inequality and effective overlap with finite range."
}
~~~
