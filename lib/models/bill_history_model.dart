class BillHistoryModel {
  String? method;
  String? paymethod;
  String? price;
  String? time;
  BillHistoryModel(this.method, this.paymethod, this.price, this.time);
}

List<BillHistoryModel> billHistory = [
  BillHistoryModel("Skilld 90 Day Free Trial", "Apple pay ending in 2354",
      "FREE", "Apr, 01 2022"),
  BillHistoryModel("Skilld Premium Subcription", "Master Card ending in 2354",
      "£395.00", "Jul, 01 2022"),
  BillHistoryModel("Skilld Premium Subcription", "Apple pay ending in 2354",
      "£395.00", "Aug, 01 2022"),
  BillHistoryModel("Skilld Premium Subcription", "Apple pay ending in 2354",
      "£395.00", "Apr, 01 2022"),
  BillHistoryModel("Skilld 90 Day Free Trial", "Apple pay ending in 2354",
      "FREE", "Apr, 01 2022"),
];
