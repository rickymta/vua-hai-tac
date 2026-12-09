package collections.view
{
   import mmo.ui.control.UISprite;
   
   public class TotalAttributesUI extends UISprite
   {
      
      public var tangChiSo:UISprite;
      
      public var tangChiSoPhanTram:UISprite;
      
      public var tangThuocTinh:UISprite;
      
      public var tangThuocTinhPhanTram:UISprite;
      
      public var tangThienPhu:UISprite;
      
      public var tangNguyenTo:UISprite;
      
      public var tangHieuUng:UISprite;
      
      public function TotalAttributesUI()
      {
         super();
         this.tangThienPhu = new UISprite();
         this.tangThienPhu.x = 4;
         this.tangThienPhu.y = 6;
         addChild(this.tangThienPhu);
         this.tangChiSo = new UISprite();
         this.tangChiSo.x = 93;
         this.tangChiSo.y = 6;
         addChild(this.tangChiSo);
         this.tangChiSoPhanTram = new UISprite();
         this.tangChiSoPhanTram.x = 300;
         this.tangChiSoPhanTram.y = 6;
         addChild(this.tangChiSoPhanTram);
         this.tangNguyenTo = new UISprite();
         this.tangNguyenTo.x = 363;
         this.tangNguyenTo.y = 6;
         addChild(this.tangNguyenTo);
         this.tangHieuUng = new UISprite();
         this.tangHieuUng.x = 363;
         this.tangHieuUng.y = 137;
         addChild(this.tangHieuUng);
         this.tangThuocTinhPhanTram = new UISprite();
         this.tangThuocTinhPhanTram.x = 93;
         this.tangThuocTinhPhanTram.y = 137;
         addChild(this.tangThuocTinhPhanTram);
         this.tangThuocTinh = new UISprite();
         this.tangThuocTinh.x = 4;
         this.tangThuocTinh.y = 137;
         addChild(this.tangThuocTinh);
      }
      
      public function clear() : void
      {
         this.tangChiSo.clearAllChild(this.tangChiSo);
         this.tangChiSoPhanTram.clearAllChild(this.tangChiSoPhanTram);
         this.tangThuocTinh.clearAllChild(this.tangThuocTinh);
         this.tangThuocTinhPhanTram.clearAllChild(this.tangThuocTinhPhanTram);
         this.tangThienPhu.clearAllChild(this.tangThienPhu);
         this.tangNguyenTo.clearAllChild(this.tangNguyenTo);
         this.tangHieuUng.clearAllChild(this.tangHieuUng);
      }
   }
}

