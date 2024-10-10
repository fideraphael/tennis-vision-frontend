class FullReportPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 360,
          height: 800,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: Color(0xFF314D65)),
          child: Stack(
            children: [
              Positioned(
                left: -1,
                top: 0,
                child: Container(
                  width: 361,
                  height: 25,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 361,
                          height: 25,
                          decoration: BoxDecoration(color: Colors.white),
                        ),
                      ),
                      Positioned(
                        left: 278.87,
                        top: 6.50,
                        child: Container(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 18,
                                height: 12,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage("https://via.placeholder.com/18x12"),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 16,
                                height: 12,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage("https://via.placeholder.com/16x12"),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 24,
                                height: 12,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: 0,
                                      top: 0,
                                      child: Opacity(
                                        opacity: 0.40,
                                        child: Container(
                                          width: 24,
                                          height: 12,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: NetworkImage("https://via.placeholder.com/24x12"),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 1.97,
                                      top: 2.12,
                                      child: Container(
                                        width: 17.76,
                                        height: 7.76,
                                        decoration: ShapeDecoration(
                                          color: Color(0xFF170E2B),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(1.33),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12.03,
                        top: 4.17,
                        child: Text(
                          '12:30',
                          style: TextStyle(
                            color: Color(0xFF170E2B),
                            fontSize: 14,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                            height: 0,
                            letterSpacing: 0.01,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: -1,
                top: 25,
                child: Container(
                  width: 361,
                  height: 38,
                  decoration: BoxDecoration(color: Colors.white),
                ),
              ),
              Positioned(
                left: 12,
                top: 25,
                child: Container(
                  width: 35,
                  height: 35,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(),
                  child: FlutterLogo(),
                ),
              ),
              Positioned(
                left: 126,
                top: 35,
                child: SizedBox(
                  width: 107,
                  height: 15,
                  child: Text(
                    'Full Report',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Secular One',
                      fontWeight: FontWeight.w400,
                      height: 0,
                      letterSpacing: 0.01,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 353,
                top: 25,
                child: Transform(
                  transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(3.14),
                  child: Container(
                    width: 37,
                    height: 37,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage("https://via.placeholder.com/37x37"),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 31,
                top: 325,
                child: SizedBox(
                  width: 298,
                  height: 137,
                  child: Text(
                    'feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Rounded Mplus 1c Bold',
                      fontWeight: FontWeight.w700,
                      height: 0,
                      letterSpacing: 0.01,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 31,
                top: 721,
                child: SizedBox(
                  width: 298,
                  height: 252,
                  child: Text(
                    'feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback feedback ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Rounded Mplus 1c Bold',
                      fontWeight: FontWeight.w700,
                      height: 0,
                      letterSpacing: 0.01,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 7,
                top: 88,
                child: Container(
                  width: 346,
                  height: 212,
                  padding: const EdgeInsets.all(15),
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://via.placeholder.com/346x212"),
                      fit: BoxFit.fill,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 7,
                top: 486,
                child: Container(
                  width: 346,
                  height: 212,
                  padding: const EdgeInsets.all(15),
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://via.placeholder.com/346x212"),
                      fit: BoxFit.fill,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}