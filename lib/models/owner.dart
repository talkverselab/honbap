import 'store.dart';

/// 사장님 계정(Worker owners).
class Owner {
  const Owner({required this.id, required this.email, this.name, this.phone});
  final String id;
  final String email;
  final String? name;
  final String? phone;

  factory Owner.fromJson(Map<String, dynamic> j) =>
      Owner(id: j['id'] as String, email: j['email'] as String, name: j['name'] as String?, phone: j['phone'] as String?);
}

/// 결제 상품(가게 등록·스폰서 노출…). price 0 = 상담 후(앱에서 광고 신청으로).
class Product {
  const Product({required this.id, required this.kind, required this.name, required this.nameEn, required this.description, required this.descriptionEn,
      required this.price, required this.perMonth});
  final String id;
  final String kind; // registration | ad
  final String name;
  final String nameEn;
  final String description;
  final String descriptionEn;
  final int price;
  final bool perMonth;

  factory Product.fromJson(Map<String, dynamic> j) => Product(
        id: j['id'] as String, kind: j['kind'] as String, name: j['name'] as String, nameEn: j['name_en'] as String,
        description: (j['description'] ?? '') as String, descriptionEn: (j['description_en'] ?? '') as String,
        price: (j['price'] as num).toInt(), perMonth: (j['per_month'] ?? 1) != 0);
}

/// 주문(결제).
class Order {
  const Order({required this.id, required this.productId, required this.productName, required this.productNameEn, this.storeName, required this.amount,
      required this.months, required this.status, this.checkoutUrl, this.failReason, required this.createdAt});
  final String id;
  final String productId;
  final String productName;
  final String productNameEn;
  final String? storeName;
  final int amount;
  final int months;
  final String status; // pending | paid | failed
  final String? checkoutUrl;
  final String? failReason;
  final String createdAt;

  factory Order.fromJson(Map<String, dynamic> j) => Order(
        id: j['id'] as String, productId: (j['product_id'] ?? j['product']?['id'] ?? '') as String,
        productName: (j['product_name'] ?? j['product']?['name'] ?? '') as String, productNameEn: (j['product_name_en'] ?? j['product']?['name_en'] ?? '') as String,
        storeName: j['store_name'] as String?, amount: (j['amount'] as num).toInt(), months: ((j['months'] ?? 1) as num).toInt(),
        status: (j['status'] ?? 'pending') as String, checkoutUrl: j['checkout_url'] as String?, failReason: j['fail_reason'] as String?,
        createdAt: (j['created_at'] ?? '') as String);
}

/// 사장님 첫 화면 데이터(/auth/me).
class OwnerDashboard {
  const OwnerDashboard({required this.owner, required this.stores, required this.registrations, required this.orders, this.partners = const [], this.qrs = const []});
  final Owner owner;
  final List<Store> stores;
  final List<RegistrationRow> registrations;
  final List<Order> orders;
  final List<PartnerRow> partners;
  final List<QrRow> qrs;
}

/// 가게에 연결한 QR 스티커 한 장. label = 'door'(문) 또는 테이블 번호.
class QrRow {
  const QrRow({required this.code, required this.storeId, required this.label, required this.scans, required this.scans30});
  final String code;
  final String storeId;
  final String label;
  final int scans;
  final int scans30;
}

/// 제휴 요청 한 건(요청 번호 no = HB-YYMMDD-0001, 운영자가 직접 승인).
class PartnerRow {
  const PartnerRow({required this.no, required this.storeName, required this.status, this.reason, required this.createdAt, this.hasBiz = true, this.menus = 0});
  final bool hasBiz;
  final int menus;
  final String no;
  final String storeName;
  final String status; // pending | approved | rejected
  final String? reason;
  final String createdAt;
}

class RegistrationRow {
  const RegistrationRow({required this.id, required this.name, required this.status, this.rejectReason, required this.createdAt});
  final int id;
  final String name;
  final String status;
  final String? rejectReason;
  final String createdAt;
}

/// 사장님 메뉴(상품) 한 줄. [how] = 외국어 이름이 어디서 왔는지: dict(사전) · part(이름 일부만 사전) · owner(직접 넣은 이름) · roman(소리대로).
class OwnerMenu {
  const OwnerMenu({required this.name, required this.price, this.isSoloMain = false, this.isSide = false, this.en = '', this.how = '', this.local = '', this.summary});
  final String name;
  final int price;
  final bool isSoloMain;
  final bool isSide;
  final String en; // 사장님이 직접 넣은 영어 이름(없으면 빈 글)
  final String how;
  final String local; // 고른 언어로 손님에게 보이는 이름
  final String? summary;

  Map<String, Object?> toJson() => {'name': name, 'price': price, 'is_solo_main': isSoloMain, 'is_side': isSide, if (en.trim().isNotEmpty) 'names': {'en': en.trim()}};
}

/// 내 가게 메뉴 + 그 가게의 QR 번호.
class OwnerMenuSheet {
  const OwnerMenuSheet({required this.items, required this.codes});
  final List<OwnerMenu> items;
  final List<QrRow> codes;
}
