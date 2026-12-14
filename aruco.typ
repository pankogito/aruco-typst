
#let aruco_dict = json("dict.json")

#let is_foreground(data,x,y,n) = {
    let rem = calc.rem(n*n,8)

    // from right bottom corner
    let i = (n -1 - x) +n*(n -1 -y)

    // skip unused bits from last byte
    if i >= rem { i += calc.rem(8-rem,8)}

    // get byte from end to start
    let v = data.rev().at(calc.floor(i/8))

    // check i%8 bit
    0 != v.bit-and(1.bit-lshift(calc.rem(i,8)))
}

#let gen_aruco(data,n,size,back:black,front:white) = {
    let cell =  size/(n+2)
    table(
        columns: (cell,)*(n+2),
        rows: (cell,)*(n+2),
        fill: back,
        gutter: 0pt,
        stroke: 0pt,
    
        ..([],)*(n+2),//upper border
        ..{for y in range(n){
            ([],//left border
            ..{for x in range(n) {
                if is_foreground(data,x,y,n){(table.cell(fill:front)[],)}
                else {([],)}//skip
                }},
            [],)//right border
        }}
    )
}

#let aruco(id,dict:"4x4_1000",size:8cm,back:black,front:white)= {
    let n = int(dict.at(0))
    gen_aruco(aruco_dict.at(dict).at(id),n,size,back:back,front:front)
}