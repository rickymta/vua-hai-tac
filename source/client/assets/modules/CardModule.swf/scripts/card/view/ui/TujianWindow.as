package card.view.ui
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   
   public class TujianWindow extends WindowModel
   {
      
      public static const NAME:String = "TujianWindow";
      
      private var zuoBtn:Button;
      
      private var youBtn:Button;
      
      private var zuizuoBtn:Button;
      
      private var zuiyouBtn:Button;
      
      private var textBg:UISkin;
      
      private var pageText:Label;
      
      private var cardHeroInfo:CardHeroInfo;
      
      private var closeBtn:Button;
      
      private var cardXMLList:Array;
      
      private var selectCard:CardBook;
      
      private var cardList:Array;
      
      private var currentPage:int;
      
      private var pageMax:int = 6;
      
      public function TujianWindow()
      {
         var list:XMLList;
         var bg:UISkin = null;
         var bg2:UISkin = null;
         var bg3:UISkin = null;
         var i:int = 0;
         var z:int = 0;
         var cardBook:CardBook = null;
         super();
         this.isLive = false;
         bg = UIManager.getUISkin("card_book");
         this.addChild(bg);
         bg2 = UIManager.getUISkin("card_di");
         bg2.x = 96;
         bg2.y = 104;
         this.addChild(bg2);
         bg3 = UIManager.getUISkin("card_di");
         bg3.x = 96;
         bg3.y = 292;
         this.addChild(bg3);
         this.cardHeroInfo = new CardHeroInfo();
         this.cardHeroInfo.x = 534;
         this.cardHeroInfo.y = 88;
         this.addChild(this.cardHeroInfo);
         this.zuoBtn = new Button("",null,120,UIManager.getMultiUISkin("xiangzuo_btn"));
         this.zuoBtn.x = 197;
         this.zuoBtn.y = 484;
         this.zuoBtn.addEventListener(MouseEvent.CLICK,this.onZuoClickHandler);
         this.addChild(this.zuoBtn);
         this.youBtn = new Button("",null,120,UIManager.getMultiUISkin("xiangyou_btn"));
         this.youBtn.x = 306;
         this.youBtn.y = 484;
         this.youBtn.addEventListener(MouseEvent.CLICK,this.onYouClickHandler);
         this.addChild(this.youBtn);
         this.zuizuoBtn = new Button("",null,120,UIManager.getMultiUISkin("zuizuo_btn"));
         this.zuizuoBtn.x = 154;
         this.zuizuoBtn.y = 484;
         this.zuizuoBtn.addEventListener(MouseEvent.CLICK,this.onZuiZuoClickHandler);
         this.addChild(this.zuizuoBtn);
         this.zuiyouBtn = new Button("",null,120,UIManager.getMultiUISkin("zuiyou_btn"));
         this.zuiyouBtn.x = 338;
         this.zuiyouBtn.y = 484;
         this.zuiyouBtn.addEventListener(MouseEvent.CLICK,this.onZuiYouClickHandler);
         this.addChild(this.zuiyouBtn);
         this.textBg = UIManager.getUISkin("card_kuang");
         this.textBg.x = 236;
         this.textBg.y = 490;
         this.addChild(this.textBg);
         this.pageText = new Label("",TextFormatLib.format_0xffc62b_14px_center,[FilterLib.glow_0x272727],false);
         this.pageText.x = 235;
         this.pageText.y = 491;
         this.pageText.width = 60;
         this.pageText.height = 24;
         this.addChild(this.pageText);
         this.closeBtn = new Button("",null,120,UIManager.getMultiUISkin("card_guanbi_btn"));
         this.closeBtn.x = 866;
         this.closeBtn.y = 85;
         this.closeBtn.addEventListener(MouseEvent.CLICK,this.onCloseClickHandler);
         this.addChild(this.closeBtn);
         this.cardList = [];
         i = 0;
         while(i < 6)
         {
            cardBook = new CardBook();
            if(i >= 3)
            {
               cardBook.x = 108 + (i - 3) * 117;
               cardBook.y = 307;
            }
            else
            {
               cardBook.x = 108 + i * 117;
               cardBook.y = 121;
            }
            this.addChild(cardBook);
            cardBook.addEventListener(MouseEvent.CLICK,this.onCardClickHandler);
            this.cardList.push(cardBook);
            i++;
         }
         list = XmlManager.cardHeroXML.card_hero.(@sign == "1");
         this.cardXMLList = [];
         z = 0;
         while(z < list.length())
         {
            this.cardXMLList.push(list[z]);
            z++;
         }
         this.currentPage = 0;
         this.getDataByPage();
      }
      
      private function onCardClickHandler(param1:MouseEvent) : void
      {
         if(this.selectCard != null)
         {
            this.selectCard.select = false;
         }
         (param1.target as CardBook).select = true;
         this.selectCard = param1.target as CardBook;
         this.cardHeroInfo.setData(this.selectCard.htid);
      }
      
      private function setData(param1:Array) : void
      {
         var _loc3_:CardBook = null;
         var _loc2_:int = 0;
         while(_loc2_ < 6)
         {
            _loc3_ = this.cardList[_loc2_];
            if(param1[_loc2_] == null || param1[_loc2_] == undefined)
            {
               _loc3_.visible = false;
            }
            else
            {
               _loc3_.visible = true;
               _loc3_.setData(param1[_loc2_].@cardid);
            }
            if(_loc2_ == 0)
            {
               _loc3_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            _loc2_++;
         }
      }
      
      private function onZuoClickHandler(param1:MouseEvent) : void
      {
         --this.currentPage;
         this.getDataByPage();
      }
      
      private function onYouClickHandler(param1:MouseEvent) : void
      {
         ++this.currentPage;
         this.getDataByPage();
      }
      
      private function onZuiZuoClickHandler(param1:MouseEvent) : void
      {
         this.currentPage = 0;
         this.getDataByPage();
      }
      
      private function onZuiYouClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.cardXMLList.length);
         this.currentPage = Math.ceil(_loc2_ / this.pageMax);
         this.getDataByPage();
      }
      
      private function getDataByPage() : void
      {
         var _loc1_:int = int(this.cardXMLList.length);
         if(this.currentPage <= 0)
         {
            this.currentPage = 0;
         }
         if(this.currentPage >= Math.ceil(_loc1_ / this.pageMax) - 1)
         {
            this.currentPage = Math.ceil(_loc1_ / this.pageMax) - 1;
         }
         this.pageText.text = this.currentPage + 1 + "/" + Math.ceil(_loc1_ / this.pageMax);
         var _loc2_:Array = this.cardXMLList.slice(this.currentPage * this.pageMax,(this.currentPage + 1) * this.pageMax);
         this.setData(_loc2_);
      }
      
      private function onCloseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

