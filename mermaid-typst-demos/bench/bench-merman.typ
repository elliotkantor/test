#import "@preview/merman:0.1.0": mermaid

#set page(width: auto, height: auto, margin: 1cm)
#set text(font: "DejaVu Sans", size: 11pt)

#mermaid("graph TD
  A0[Client 0] -->|HTTP request| B0(API Gateway)
  B0 --> C0{Auth valid?}
  C0 -->|yes| D0[Service Layer]
  C0 -->|no| E0[401 Unauthorized]
  D0 --> F0[(Database)]
  D0 --> G0[Cache]
  F0 --> H0[Response]
  G0 --> H0
  H0 --> A0")

#mermaid("graph TD
  A1[Client 1] -->|HTTP request| B1(API Gateway)
  B1 --> C1{Auth valid?}
  C1 -->|yes| D1[Service Layer]
  C1 -->|no| E1[401 Unauthorized]
  D1 --> F1[(Database)]
  D1 --> G1[Cache]
  F1 --> H1[Response]
  G1 --> H1
  H1 --> A1")

#mermaid("graph TD
  A2[Client 2] -->|HTTP request| B2(API Gateway)
  B2 --> C2{Auth valid?}
  C2 -->|yes| D2[Service Layer]
  C2 -->|no| E2[401 Unauthorized]
  D2 --> F2[(Database)]
  D2 --> G2[Cache]
  F2 --> H2[Response]
  G2 --> H2
  H2 --> A2")

#mermaid("graph TD
  A3[Client 3] -->|HTTP request| B3(API Gateway)
  B3 --> C3{Auth valid?}
  C3 -->|yes| D3[Service Layer]
  C3 -->|no| E3[401 Unauthorized]
  D3 --> F3[(Database)]
  D3 --> G3[Cache]
  F3 --> H3[Response]
  G3 --> H3
  H3 --> A3")

#mermaid("graph TD
  A4[Client 4] -->|HTTP request| B4(API Gateway)
  B4 --> C4{Auth valid?}
  C4 -->|yes| D4[Service Layer]
  C4 -->|no| E4[401 Unauthorized]
  D4 --> F4[(Database)]
  D4 --> G4[Cache]
  F4 --> H4[Response]
  G4 --> H4
  H4 --> A4")

#mermaid("graph TD
  A5[Client 5] -->|HTTP request| B5(API Gateway)
  B5 --> C5{Auth valid?}
  C5 -->|yes| D5[Service Layer]
  C5 -->|no| E5[401 Unauthorized]
  D5 --> F5[(Database)]
  D5 --> G5[Cache]
  F5 --> H5[Response]
  G5 --> H5
  H5 --> A5")

#mermaid("graph TD
  A6[Client 6] -->|HTTP request| B6(API Gateway)
  B6 --> C6{Auth valid?}
  C6 -->|yes| D6[Service Layer]
  C6 -->|no| E6[401 Unauthorized]
  D6 --> F6[(Database)]
  D6 --> G6[Cache]
  F6 --> H6[Response]
  G6 --> H6
  H6 --> A6")

#mermaid("graph TD
  A7[Client 7] -->|HTTP request| B7(API Gateway)
  B7 --> C7{Auth valid?}
  C7 -->|yes| D7[Service Layer]
  C7 -->|no| E7[401 Unauthorized]
  D7 --> F7[(Database)]
  D7 --> G7[Cache]
  F7 --> H7[Response]
  G7 --> H7
  H7 --> A7")

#mermaid("graph TD
  A8[Client 8] -->|HTTP request| B8(API Gateway)
  B8 --> C8{Auth valid?}
  C8 -->|yes| D8[Service Layer]
  C8 -->|no| E8[401 Unauthorized]
  D8 --> F8[(Database)]
  D8 --> G8[Cache]
  F8 --> H8[Response]
  G8 --> H8
  H8 --> A8")

#mermaid("graph TD
  A9[Client 9] -->|HTTP request| B9(API Gateway)
  B9 --> C9{Auth valid?}
  C9 -->|yes| D9[Service Layer]
  C9 -->|no| E9[401 Unauthorized]
  D9 --> F9[(Database)]
  D9 --> G9[Cache]
  F9 --> H9[Response]
  G9 --> H9
  H9 --> A9")

#mermaid("graph TD
  A10[Client 10] -->|HTTP request| B10(API Gateway)
  B10 --> C10{Auth valid?}
  C10 -->|yes| D10[Service Layer]
  C10 -->|no| E10[401 Unauthorized]
  D10 --> F10[(Database)]
  D10 --> G10[Cache]
  F10 --> H10[Response]
  G10 --> H10
  H10 --> A10")

#mermaid("graph TD
  A11[Client 11] -->|HTTP request| B11(API Gateway)
  B11 --> C11{Auth valid?}
  C11 -->|yes| D11[Service Layer]
  C11 -->|no| E11[401 Unauthorized]
  D11 --> F11[(Database)]
  D11 --> G11[Cache]
  F11 --> H11[Response]
  G11 --> H11
  H11 --> A11")

#mermaid("graph TD
  A12[Client 12] -->|HTTP request| B12(API Gateway)
  B12 --> C12{Auth valid?}
  C12 -->|yes| D12[Service Layer]
  C12 -->|no| E12[401 Unauthorized]
  D12 --> F12[(Database)]
  D12 --> G12[Cache]
  F12 --> H12[Response]
  G12 --> H12
  H12 --> A12")

#mermaid("graph TD
  A13[Client 13] -->|HTTP request| B13(API Gateway)
  B13 --> C13{Auth valid?}
  C13 -->|yes| D13[Service Layer]
  C13 -->|no| E13[401 Unauthorized]
  D13 --> F13[(Database)]
  D13 --> G13[Cache]
  F13 --> H13[Response]
  G13 --> H13
  H13 --> A13")

#mermaid("graph TD
  A14[Client 14] -->|HTTP request| B14(API Gateway)
  B14 --> C14{Auth valid?}
  C14 -->|yes| D14[Service Layer]
  C14 -->|no| E14[401 Unauthorized]
  D14 --> F14[(Database)]
  D14 --> G14[Cache]
  F14 --> H14[Response]
  G14 --> H14
  H14 --> A14")

#mermaid("graph TD
  A15[Client 15] -->|HTTP request| B15(API Gateway)
  B15 --> C15{Auth valid?}
  C15 -->|yes| D15[Service Layer]
  C15 -->|no| E15[401 Unauthorized]
  D15 --> F15[(Database)]
  D15 --> G15[Cache]
  F15 --> H15[Response]
  G15 --> H15
  H15 --> A15")

#mermaid("graph TD
  A16[Client 16] -->|HTTP request| B16(API Gateway)
  B16 --> C16{Auth valid?}
  C16 -->|yes| D16[Service Layer]
  C16 -->|no| E16[401 Unauthorized]
  D16 --> F16[(Database)]
  D16 --> G16[Cache]
  F16 --> H16[Response]
  G16 --> H16
  H16 --> A16")

#mermaid("graph TD
  A17[Client 17] -->|HTTP request| B17(API Gateway)
  B17 --> C17{Auth valid?}
  C17 -->|yes| D17[Service Layer]
  C17 -->|no| E17[401 Unauthorized]
  D17 --> F17[(Database)]
  D17 --> G17[Cache]
  F17 --> H17[Response]
  G17 --> H17
  H17 --> A17")

#mermaid("graph TD
  A18[Client 18] -->|HTTP request| B18(API Gateway)
  B18 --> C18{Auth valid?}
  C18 -->|yes| D18[Service Layer]
  C18 -->|no| E18[401 Unauthorized]
  D18 --> F18[(Database)]
  D18 --> G18[Cache]
  F18 --> H18[Response]
  G18 --> H18
  H18 --> A18")

#mermaid("graph TD
  A19[Client 19] -->|HTTP request| B19(API Gateway)
  B19 --> C19{Auth valid?}
  C19 -->|yes| D19[Service Layer]
  C19 -->|no| E19[401 Unauthorized]
  D19 --> F19[(Database)]
  D19 --> G19[Cache]
  F19 --> H19[Response]
  G19 --> H19
  H19 --> A19")

#mermaid("graph TD
  A20[Client 20] -->|HTTP request| B20(API Gateway)
  B20 --> C20{Auth valid?}
  C20 -->|yes| D20[Service Layer]
  C20 -->|no| E20[401 Unauthorized]
  D20 --> F20[(Database)]
  D20 --> G20[Cache]
  F20 --> H20[Response]
  G20 --> H20
  H20 --> A20")

#mermaid("graph TD
  A21[Client 21] -->|HTTP request| B21(API Gateway)
  B21 --> C21{Auth valid?}
  C21 -->|yes| D21[Service Layer]
  C21 -->|no| E21[401 Unauthorized]
  D21 --> F21[(Database)]
  D21 --> G21[Cache]
  F21 --> H21[Response]
  G21 --> H21
  H21 --> A21")

#mermaid("graph TD
  A22[Client 22] -->|HTTP request| B22(API Gateway)
  B22 --> C22{Auth valid?}
  C22 -->|yes| D22[Service Layer]
  C22 -->|no| E22[401 Unauthorized]
  D22 --> F22[(Database)]
  D22 --> G22[Cache]
  F22 --> H22[Response]
  G22 --> H22
  H22 --> A22")

#mermaid("graph TD
  A23[Client 23] -->|HTTP request| B23(API Gateway)
  B23 --> C23{Auth valid?}
  C23 -->|yes| D23[Service Layer]
  C23 -->|no| E23[401 Unauthorized]
  D23 --> F23[(Database)]
  D23 --> G23[Cache]
  F23 --> H23[Response]
  G23 --> H23
  H23 --> A23")

#mermaid("graph TD
  A24[Client 24] -->|HTTP request| B24(API Gateway)
  B24 --> C24{Auth valid?}
  C24 -->|yes| D24[Service Layer]
  C24 -->|no| E24[401 Unauthorized]
  D24 --> F24[(Database)]
  D24 --> G24[Cache]
  F24 --> H24[Response]
  G24 --> H24
  H24 --> A24")

#mermaid("graph TD
  A25[Client 25] -->|HTTP request| B25(API Gateway)
  B25 --> C25{Auth valid?}
  C25 -->|yes| D25[Service Layer]
  C25 -->|no| E25[401 Unauthorized]
  D25 --> F25[(Database)]
  D25 --> G25[Cache]
  F25 --> H25[Response]
  G25 --> H25
  H25 --> A25")

#mermaid("graph TD
  A26[Client 26] -->|HTTP request| B26(API Gateway)
  B26 --> C26{Auth valid?}
  C26 -->|yes| D26[Service Layer]
  C26 -->|no| E26[401 Unauthorized]
  D26 --> F26[(Database)]
  D26 --> G26[Cache]
  F26 --> H26[Response]
  G26 --> H26
  H26 --> A26")

#mermaid("graph TD
  A27[Client 27] -->|HTTP request| B27(API Gateway)
  B27 --> C27{Auth valid?}
  C27 -->|yes| D27[Service Layer]
  C27 -->|no| E27[401 Unauthorized]
  D27 --> F27[(Database)]
  D27 --> G27[Cache]
  F27 --> H27[Response]
  G27 --> H27
  H27 --> A27")

#mermaid("graph TD
  A28[Client 28] -->|HTTP request| B28(API Gateway)
  B28 --> C28{Auth valid?}
  C28 -->|yes| D28[Service Layer]
  C28 -->|no| E28[401 Unauthorized]
  D28 --> F28[(Database)]
  D28 --> G28[Cache]
  F28 --> H28[Response]
  G28 --> H28
  H28 --> A28")

#mermaid("graph TD
  A29[Client 29] -->|HTTP request| B29(API Gateway)
  B29 --> C29{Auth valid?}
  C29 -->|yes| D29[Service Layer]
  C29 -->|no| E29[401 Unauthorized]
  D29 --> F29[(Database)]
  D29 --> G29[Cache]
  F29 --> H29[Response]
  G29 --> H29
  H29 --> A29")

