class Post {
int _userId;
int _id;
String _titlr;
String _body;

Post(this._userId, this._id, this._titlr, this._body);

String get body => _body;

  set body(String value) {
    _body = value;
  }

  String get titlr => _titlr;

  set titlr(String value) {
    _titlr = value;
  }

  int get id => _id;

  set id(int value) {
    _id = value;
  }

  int get userId => _userId;

  set userId(int value) {
    _userId = value;
  }
}